Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655497;
	b=CWsSyCQO/hzLkTjDi5ulJcpPjM9gEnGURgVM2ZzsghsiiOXLjPh7hzSvQICwVT8+axhC
	 ngxizFciMFO0AoxKlFmVGX7RKNEB7+XZ+z3YLEsIESkKU5NkmVbQYSyI4Jkr87tXi5TXP
	 CPqdIOmdmWFZXzQDg5jVYGa2kTNnG0Km+l8kArGq+VALkfVJQYFG6wv2+pNCkKPeHHoBC
	 8UQDFHDkOSuIblfC3qr055fKMccFcEgqGANMVdSBW+x5BiliLMaPJkDKAyzxIyaN9ax2z
	 okyTFWa+dqFc5ppvW+fSTw3Kiz+1c/lBRDSAnVX8y0ITLkowN2d1RpvFEzlMBhqHvNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
	b=Q0I8Ik9mzLSXj/i85n4c1JVQ1u5o4ZKgADwzOiQiUxfcLryeHTt91/A0ej1akFY72xXo
	 G5B8/RaHSrSpKvV2YLa+Dmz6QuA0QWX2Ym/SixWsWy+KbrpZE8AnOjiWh7o38Qugdc85W
	 s3wvy14n8JfADns2z3h400StVjsAM7psTeoyGQWjIl8dIzfatzapdB2TbQws+2I040cJo
	 yLDteLs42K0Vr48c31RawD4lpqo/sencyKpgMHtCyOv4sZedT0ymz0SXnrPyRdPJF9/Kj
	 IUDROY7a3WBTV0nkVi6DCoRplPklCebwGB52HPxhd2Q4sLQa2jmxSCrCaSqaDotFnvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gRsL6mC2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0146606A698
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0146606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gRsL6mC2
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso2647131a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:58:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655492; cv=none;
        d=google.com; s=arc-20260327;
        b=r4MbLpxE/42V4vN0vS6X6fBtaGCsiFn35PtPsY7qV9G0Dqf+0ldqgXungEVwYAvS8S
         zpRI4AHEjib7sywuEh8u8G3Xu2GikM+DcoyTNmA73dDN5EoGIt84h9rs9oP75f2A5TxC
         TR1GbFgnQqJC6XGm4Jo6Ap1AiveBbVsAPPlmhHr9KrlPQj5AGg70IvC7/69pdj8deAIt
         k/oune2bqiKol6cVtL8dHikNZIsXwEthqpdzuCj2JYyFvoOIlKLFzOkSuRX7RKnqmyXk
         fcKQ+viCjbjSqdlvvL71pd0SlOkS2MP9ySA5drvuZhB0sswPqPnwbqUoe5rguMjJKFtv
         8Irw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        fh=NzwAB49c1X1L3Z1ibso0E2HkI9D6dmFtWeMHIx5vJLQ=;
        b=fNy4YFg1GFlVHUXegtCPrc1aZWuIwXdJECRFn3OhbO0bAHgeLANjeCX7cl66c0JQst
         qyd/Oto7UgxwZ2YjWxp5x2P1qt4cX45qTPwI29HefKPXgEXAfl0PVVPTyi9mFGb3Po29
         priStZOlWexAwyUhF2HelxNfdQru3fdi/vUfsEZ+5giet/HzbDct5Ywznd7TQBaRpdZA
         9OVefyo16i5/h5hptv/tUm9T8tk4FdmOsVj/uZ82vMcjyDCXToGn2kJGCVfiKChPgrM0
         TKcVn3WhsqjFRtonHoL35CtdvZBpb0jUbWHMaW+1m56YNNMnGD4L/gAhb0lc+CH+z9RB
         mA4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796655492; x=1797260292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        b=gRsL6mC2ZA1CdD8P5AvTIQQ2mAcG1aJxKVb0xlyIVs5/Ctdoi2Q9DRQZfB5mSlG4Nw
         E8b6yHzjRpnofegm9oxdSpFGpyNuZzVFuBtrErGOPNTzhis+tmTFRmMdhW/ON3vhSIHz
         ZZGJyMFW1R8RVsk70w9TnhU7BFp6isQE/gEqg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655492; x=1797260292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        b=2S4F2j7EEqf5VcaaxCjUoLn7w1gH8hxbM8a7zzppQAhnv34dmHKY2gBC3+VZ5hoe86
         bJD3rF/qmoGwuk/39UKgi6tx3GdxlNGN6oGGLyFo8pRQ6iyBBk5HfsWUMTYq0pupqCej
         nDKg7sXRDKQ5QoUq8oMK9YkBRgE1IMbqvcaGvNGu6h+m04+Ty0g+1pVf3TSuxnYU7ef6
         E6WYUsiix5LUcK8Urj1HjTjub5AO7EO3D+2HImP0eSJPu9+axB5CtN+6aIpesrvGTtW0
         J8pVuozCrFKwLFaalRkKNWSlVzoCkDqGfnOSxAxhsdbbJqGeXbZL5nM2yG8SHDXzrLns
         hXSg==
X-Forwarded-Encrypted: i=1; AL+hErElabjOvs3s0xrNs2bAYXa7mnFZDXt/tlg1fv1cjsLiK9YLJ4jfIXpuFXhDSNY+hjo7Q4nDcLcCWe677M0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqIhfJ6hXZMD5Q2yYE+DVF+Z+oRsU5lGLsHzZv/+qb44CzipZn
	KmAE0rk3cQqIknlxrxZKLWzi/5m0YLGfgJTEA01lh4lEnbVxG+sdEOa/IoYbKZ8l7vAu8IcyU55
	BqD6uW7vJKJM0ZdRgLx2BZReUzDW+GRSD0AU2ErMP
X-Gm-Gg: AZFdTZdVDdWgCWs7ffP5GEYSx8FUql3JVpYtwn/3XvcQPw55G/Pzji+f3ND2CPTFD+t
	i4TxJvxBB7Mjfq/WhXDr8dT61MRvSYksX7B9QyCyPTiimjdzqOq1o91mIRv7fzRVbgb4Wyyz6vW
	cX3drJBnUQgIHhHNnof+WlTB5OlvOvKYMRPRpsfXrXvMjU4v2Ew55WueylcEMGFeLlBixZjkfTH
	CdXiH/gfzdnZwiq4lAtnpJk8H8tv/NoAja22gJjdiHtYrbps9IMoIFlHSwnzE7y8h+vcyYPrPx3
	uvIRANF8fDQNdIoyJ7Je4wtEcDwPcKwCz37XeZtk3UHhCxraHc4j2eXPP2JFXrLmkFp3sWoYdtO
	dVC5W3YjixONNfOs6hfDYeH92Zm5fgcvvfpcLYhIi1WkuMb/uT2WahlPu1TbPd7CaW80=
X-Received: by 2002:a17:90a:da83:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3b5e05490efmr6314232a91.1.1796655492072; Mon, 07 Dec 2026
 06:58:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com>
In-Reply-To: <20261204012637.2469388-1-jthies@google.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Mon, 7 Dec 2026 15:58:00 +0100
X-Gm-Features: Aa3M54rBEylbWQ_pSv_EbqFoYyxl-L6HQZvB41VKjxLjHZaWGwcNzdEBF0ChMio
Message-ID: <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jameson,

On Fri, Dec 4, 2026 at 2:26=E2=80=AFAM Jameson Thies <jthies@google.com> wr=
ote:
>
> During ucsi_init(), the UCSI driver registers each connector and queries
> its initial status before sending SET_NOTIFICATION_ENABLE to enable
> connector change notifications. If a port's connection state changes
> after its connector is registered but before notifications are enabled,
> the PPM does not latch the connector change in CCI and the event is
> lost, leaving the port in a stale state.
>
> Move SET_NOTIFICATION_ENABLE before registering connectors, and publish
> ucsi->connector with smp_store_release() only after all connectors are
> registered. ucsi_connector_change() ignores events while ucsi->connector
> is NULL without acknowledging them, so the change stays latched in CCI
> for the existing read_cci() check at the end of ucsi_init(). Also set
> ucsi->ntfy as soon as notifications are enabled, so the PPM reset in
> ucsi_role_cmd() restores the full mask if it runs during registration.
>
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Signed-off-by: Jameson Thies <jthies@google.com>
> ---
> Changes in v2:
>  - Add Fixes: tag.
>  - Gate early connector change events on ucsi->connector using
>    smp_store_release()/smp_load_acquire() instead of ucsi->ntfy.
>  - Set ucsi->ntfy right after enabling notifications.
>
>  drivers/usb/typec/ucsi/ucsi.c | 33 +++++++++++++++------------------
>  1 file changed, 15 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index 9e453d216c16..3c51d1da256e 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1561,7 +1561,9 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 nu=
m)
>  {
>         struct ucsi_connector *con;
>
> -       if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
> +       /* Pairs with smp_store_release() in ucsi_init() */
> +       con =3D smp_load_acquire(&ucsi->connector);
> +       if (!con) {
>                 dev_dbg(ucsi->dev, "Early connector change event\n");
>                 return;
>         }
> @@ -1573,7 +1575,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 nu=
m)
>                 return;
>         }
>
> -       con =3D &ucsi->connector[num - 1];
> +       con =3D &con[num - 1];
>
>         if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
>                 schedule_work(&con->work);
> @@ -2126,22 +2128,6 @@ static int ucsi_init(struct ucsi *ucsi)
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++)
>                 lockdep_register_key(&connector[i].lock_key);
>
> -       /* Register all connectors */
> -       for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> -               connector[i].num =3D i + 1;
> -               ret =3D ucsi_register_port(ucsi, &connector[i]);
> -               if (ret)
> -                       goto err_unregister;
> -       }
> -
> -       /*
> -        * Set ucsi->connector before enabling notifications. A connector
> -        * change event can be handled as soon as the notifications are
> -        * enabled below, and ucsi_connector_change() indexes into
> -        * ucsi->connector, so it must not be NULL at that point.
> -        */
> -       ucsi->connector =3D connector;
> -
>         /* Enable all supported notifications */
>         ntfy =3D ucsi_get_supported_notifications(ucsi);
>         command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> @@ -2151,6 +2137,17 @@ static int ucsi_init(struct ucsi *ucsi)
>
>         ucsi->ntfy =3D ntfy;
>
> +       /* Register all connectors */
> +       for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> +               connector[i].num =3D i + 1;
> +               ret =3D ucsi_register_port(ucsi, &connector[i]);
> +               if (ret)
> +                       goto err_unregister;
> +       }
> +
> +       /* Pairs with smp_load_acquire() in ucsi_connector_change() */
> +       smp_store_release(&ucsi->connector, connector);

The patch looks good.
But it seems to me that here we can simply assign to ucsi->connector
without using any additional memory barriers.

        ucsi->connector =3D connector;

Thanks,
Andrei
