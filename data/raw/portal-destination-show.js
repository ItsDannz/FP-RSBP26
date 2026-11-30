const __info = $('#day-info')
const __billCard = $('.card-bill > .card')

function shiftSkeleton() {
  __info.html(`
      <div class="d-flex flex-column gap-3">
        <div class="separator separator-content separator-session-content border-main text-nowrap"><div class="custom-content"><span class="py-1 skeleton">${'&nbsp'.repeat(25)}</span></div></div>
        <div class="d-flex flex-column gap-1">
          <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-calendar"></i><div class="w-25 py-1 skeleton">&nbsp;</div></div>
          <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-clock"></i><div class="w-25 py-1 skeleton">&nbsp;</div></div>
          <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-users"></i><div class="w-50 py-1 skeleton">&nbsp;</div></div>
          <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-money-bill"></i><div class="flex-fill py-1 skeleton">&nbsp;</div></div>
        </div>
        <div class="btn skeleton">&nbsp;</div>
      </div>
    `)
}

function changedDate(data, failMessage) {
  const __today = 'object' === typeof data ? data : {}
  const __tran = __today?.trans ?? {}
  const __shifts = __today?.shifts ?? []
  let __status_label_extra = ''

  __info.html('')
  if ('string' === typeof failMessage) {
    __info.append(`
              <div class="alert alert-danger border-left-0 border-right-0 rounded-0 mb-3">
                <div>${failMessage}</div>
              </div>
            `)
    __billCard.addClass('border-danger')
    return;
  }

  if ('' !== __today?.status?.label_extra ?? '') {
    __status_label_extra = `<div>${__today.status.label_extra}.</div>`
  }

  if (__today?.holiday?.status ?? false) {
    __info.append(`
              <div class="alert alert-primary border-left-0 border-right-0 rounded-0 mb-3 text-center">
                <div class="alert-title small">${__tran.holiday_moment}</div>
                <b>${__today.holiday.label}.</b>
              </div>
            `)
    __billCard.addClass('border-primary')
  }

  if (!(__today?.status.is_open ?? false)) {
    if (__today?.status?.message ?? '') {
      __info.append(`
                <div class="alert alert-primary border-left-0 border-right-0 rounded-0 my-5">
                  <div>${__today.status.message}</div>
                </div>
              `)
    } else {
      __info.append(`
                <div class="alert alert-primary border-left-0 border-right-0 rounded-0 my-5">
                  <div class="alert-title">${__tran.sorry}!</div>
                  <div>${$(this).find('option:selected').text()} ${(__tran.currently ?? '').toLowerCase()} <b>${__today.status.label}</b>.</div>${__status_label_extra}
                </div>
              `)
    }
    __billCard.addClass('border-primary')
    return;
  }

  if (!__shifts.length) {
    __info.append(`
              <div class="alert alert-warning border-left-0 border-right-0 rounded-0 my-5">
                <div class="alert-title">${__tran.sorry}!</div>
                <div>${$(this).find('option:selected').text()} ${(__tran.not_available ?? '').toLowerCase()}.</div>${__status_label_extra}
              </div>
            `)
    __billCard.addClass('border-warning')
    return;
  }

  const __actionLabel = `<i class="fad fa-fw fa-ticket fa-rotate-by" style="--fa-rotate-angle:-45deg;"></i><span>${__tran.book_now}</span>`

  let __priceInfo = ''
  let __tmpPriceInfo = ''
  let __pricelist = ''
  $.each(__today.nationality ?? {}, function (k, _n) {
    const __prices = _n.prices ?? []

    if(__prices.length > 1) {
      __pricelist = ''
      $.each(__prices ?? [], (i, v) => {
        __pricelist += `<li><span>${v.label}</span> <span>Rp. ${__nf.format(v[['amount']] ?? 0)},-</span></li>`
      })
      __tmpPriceInfo = `<div class="d-flex flex-column gap-2"><div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-money-bill"></i><span>${__tran.ticket_price} ${_n.label}:</span></div><ul>${__pricelist}</ul></div>`
    } else {
      __tmpPriceInfo = `<div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-money-bill"></i><span>${__tran.ticket_price} ${_n.label} Rp. ${__nf.format(__prices[0]['amount'] ?? 0)},-</span></div>`
    }

    __priceInfo += __tmpPriceInfo
  })

  $.each(__shifts, function (i, _ds) {
    let __actionButton = ''
    let __alert = ''
    if(_ds.action === '#' || moment(_ds.time_close).isBefore(moment(), 'minute')) {
      __actionButton = `<div class="btn btn-secondary d-flex align-items-center justify-content-center gap-2 disabled">${__actionLabel}</div>`
      __alert = _ds?.status.is_open
        ? `<div class="alert alert-danger border-left-0 border-right-0 rounded-0 my-5">${__tran.exceeding_session}.</div>`
        : `<div class="alert alert-${_ds?.status?.color ?? 'secondary'} border-left-0 border-right-0 rounded-0 my-5">${_ds.status.label}.</div>`
    } else {
      __actionButton = `<a href="${_ds.action}" class="btn btn-primary d-flex align-items-center justify-content-center gap-2">${__actionLabel}</a>`
    }

    __info.append(`
        <div class="d-flex flex-column gap-3">
          <div class="separator separator-content separator-session-content border-main text-nowrap"><div class="custom-content">${_ds.name}</div></div>
          <div>${__alert}
            <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-calendar"></i><span>${__today.day}</span></div>
            <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-clock"></i><span>${_ds.time} WIB</span></div>
            <div class="d-flex align-items-center gap-2"><i class="fad fa-fw fa-users"></i><span>${__tran.quota_remaining} ${__nf.format(_ds.quota)} ${(__tran.peoples ?? '').toLowerCase()}</span></div>
            ${__priceInfo}
          </div>
          ${__actionButton}
        </div>
      `)
  })
}

$(function () {
  $('#day-select')
    .on('change', function (e) {
      const _selected = $(this).find('option:selected')
      const _no_shift_message = $('#no-shift-message').html().replace(':xxx:', _selected.text())
      __billCard.removeClass('border-primary border-warning border-danger')
      shiftSkeleton()
      $.get(_selected.attr('data-src')).then(function (_rs) {
        if ('SUCCESS' === _rs.rc && 'object' === typeof _rs.data) {
          changedDate(_rs.data)
          return;
        }
        changedDate(null, _no_shift_message)
      }, function (_fail) {
        changedDate(null, _no_shift_message)
      })
    })
    .change()
})
