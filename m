Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796312473;
	b=lN6To8thKcQfisp0/2Uf0zRf1IFuy8R/hOGMXeZ3nj0uP8a0hp+82m0fSPLwULg1Dmw1
	 4w5guEizzBzeTlnxJTcgJSDn3mBViG1YG6cVnjNo5HLt7x9CWPzeu3p4OxLaozzUtEugr
	 pQeI2Je7TxW057YMmnZ2gZ4lmlKT3eYc3KW1kQJR2ijTaxbg/w1dsBzbxu0nJIXQCE2HH
	 qPzEMosZGBKWKK4W3VtAdjnxovYsa/mmwNkV2QlA6TPhwWseD5NszSlglb4UG0YMbmiG2
	 Dgp8bVgWwm3phXEr21JJwarDbEbmrn+DaqQZqUo4dX5WS5chzJjRO56cc2IV4F9UohQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZeKq800ywprCskAGivlaolg0M1A+rrCgJsbA5cC7Osc=;
	b=tFd3n2LxHJJqJ7mjZGkgmruVXxzF6KOvNa9RI+x66amZxZKrAZvrIp7EjGsVcwsaaGCc
	 swtQ8Vt9GU7BVkoTATSoGtFddci9XN7r8FmcF58ENSw4m8+KjvyBfl9BUwD1HRNWfXORZ
	 zmKJrA3DeP2GAbIz/wylywDZvUer6eKmMm9NQWhUXSpsn2hFV0aEEYlYSUUjoFjuTElcR
	 4AtwF56buEVEOOd62Ygu+k7yqMfoVLXpTfHb+3AYq/RyA8M8tudaWvg7VZEBtFXTyqFeA
	 i263DxJm8gCGiK2S03TmnuuGWYTW5oaJG4m9+gx3UBQ5ThczZjCIE/ftOdipRp6Kvlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDCweiXI;
	arc=fail smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D6A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D6A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDCweiXI
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso3646491a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:41:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796312470; cv=none;
        d=google.com; s=arc-20260327;
        b=GDlqW7A+DB3M8COi9ZcqfLvKwAHyfz1jNAiuUeRlj+4nhy+0lGNsCmwUC+2oQR62Vz
         cw4GtszSURXKl/duR5fojJLgqegTnpX1Ar43k24jbIC7C49TcbRUoqfI5wZTpzSAw7xV
         kjlWRl7RuTMa1VYTH4IbyrJbjY3XgpX5Gb0VhWrW6k5Uu0TuF8EcgG9EWJr1Nk7PLg3m
         eAy0QQQtspo5KukQG3Lyjr3sCbHz3QROLSLjLS9jmw+VWyu9TCDymvErKRyiQJHho9jn
         CDY/Oy/qf7Zeu0Px0nbZNQp9FNr96U2eL3mmv8szmAPHfvxAv3mLo0UoBWN4bzoFVn4A
         skfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZeKq800ywprCskAGivlaolg0M1A+rrCgJsbA5cC7Osc=;
        fh=KVpCSsUEhHqv3dswWcdSUO6J0iKXeOBIMO2iMTM7BkY=;
        b=bZLuM3naN9WxfKudet0fLGo7ad1UwpbZwZU4NwFz96eP6mpaXpq61HJknZu4CSDiGz
         ARI/Y7ZOsXgxHW+7PiyAy8ogbvgCi0L/GHr5nWAm5ZmrpCzAE5nwUVi6K9A1UpV6yLf5
         nt6kMc9iPtPj699y9j33Jvc11frk+jy9lWnuKRTsPrR0vDigRRXg55nIqw3zmwiE8jta
         4naX4/f2KU1E26YwAVDS/YACxzgNwtmfNA0MUPR2hTCV0Kn9y44rqU8xhejmenJiVgk6
         ZOQA/DZKQitK+W+8MIP7p82e8SOKU/b/xpZ5/CbjlncNl4JWT5zaUrz+DyLP0ElRf51/
         4ckQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312470; x=1796917270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZeKq800ywprCskAGivlaolg0M1A+rrCgJsbA5cC7Osc=;
        b=gDCweiXI8k5LfevoNBrHajpL4X7e4eSUJ/A3KR0HHGMyJ/hrS01kqH5dGwubReVZ7j
         gMPAW2LiVLVYbpx2LO4S3MHF+mZIhIywqUwowiwNmtcJuMh/853Bi5d+j2XDZ30KQ9xQ
         zEoKSXkLaB9Q5gqYTTzZB7JTXWNYP+nxDP80S1KqUIHUn/3gwgv++HYezEI2SHU2jJ9W
         D3hJolovElGfBX8U5poPWPyD95q3jvUeBcCq+0QL/zyBHhI8Lf3TzpjA9u4uIrdbgOxX
         afqBSiJ+kByEHzf2CXqCH4r0QWBUKC2rFElBJCrOQFdmGwDPJEvH4w/HZ5W/qifygLKx
         /rnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312470; x=1796917270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeKq800ywprCskAGivlaolg0M1A+rrCgJsbA5cC7Osc=;
        b=2wBcYHfdXf6VVOqztK14nXQh79MZKlRvQJILpM/Z2bTg1AAnQoZSOM02v9rJ+mdL1O
         ed1Wyqo79iftgWGbKe80+eY5kkhWFD/ZS5Jc7IR9jeQF3sbClo03F4tSdv2IsGgMqDXI
         mFKRUcllmZ97Ff7WhrECqIYURUdG8JSFbTMHDq+qHgWKcqUvzTY8H7e94S91dADW+Z4q
         bh0Tv0htOrh2wgWeATOjdvEI0FWeW1f+gBt+OJbHIZQAN7CyxFFvbJsmNyfSCG2iC17R
         LC11CW9NThhUreek+ExSPCWJnvyS2UESvvi8FEykFxx84O/pOXzp/KKtfcb5057mSclD
         2zKw==
X-Forwarded-Encrypted: i=1; AL+hErFxinPpVDyaBu/CdPDPQyggLTnggbrRoUKVIxtnibr8bwO2HY5gIe0si00LfmozF31PgzhIoOb4Uk8XH3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/YaU/2N1JS0ybOUlMMEeXJSjCpxLEXgcTIN5lU9zxsy/eqivA
	FICg0TGDQtivrvFkszOL7WBD87zAHLaHkpdukA6fBTsvKhbjACPWqblsL+CVIahucWqLItRsJGI
	P91CbsFKj24kXLdfkDGfHFj4WbMsaI0E=
X-Gm-Gg: AZFdTZfGgbGaQrTglSCJeY+NZaHp5PhC4RRSF3TcjQOcfsI/aSC43ll7K34nM2sWKL5
	2L+SjDt/6TuCMKO0BrfcXovpL8qpke9eNcu1bFzkGqVZcHdHFcEaidBQ83N3mjEhNxmZ6/gLNUG
	fNpNv0hTxXn1p3TwVDlwIVw4fvWX+YULOYdJt/OnxTm+iA5lQ4Zn3gpBIh2T+n6Rii3V9Cpspk1
	4aqp2y0pGFWF8kPGyCXj7UP5MSfvn3L0RSzxYJNuNNWgDTk0P4x0SEZqaFhwqCF+E09F8MJvkMp
	XdeGb0EzVGOswmsmqLtss9cHNCA7XCOuPvPfL2yVNJcdX8L0qL0lGxUR2q8w7lUciLzK80eSgsA
	P/uWQf7+ulTjdgB/i9kTGEVNuBwpn4GSsLYUY18s+HpzbVSiz+5cbo5WGeA7FGPykgQ==
X-Received: by 2002:a05:6402:1d4f:b0:6bc:a904:b39f with SMTP id
 4fb4d7f45d1cf-6bca904b9b6mr1132818a12.0.1796312470071; Thu, 03 Dec 2026
 07:41:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
 <CA+m4KrANgBTDgyKsnNHw-DKsqASBi6o=rBLJhXtCGyPa+tPr9Q@mail.gmail.com>
In-Reply-To: <CA+m4KrANgBTDgyKsnNHw-DKsqASBi6o=rBLJhXtCGyPa+tPr9Q@mail.gmail.com>
From: Pengyu Luo <mitltlatltl@gmail.com>
Date: Thu, 3 Dec 2026 23:40:17 +0800
X-Gm-Features: Aa3M54rWsTpFDeJI-ZBQF8F20PGlorb6Tycq6g9CRhGz_KclHLox0yfif7o6fNY
Message-ID: <CAH2e8h6mC0e_RThptXvwNe6WKqq-Dqk=YFszRR++g_Lrze2=mQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] usb: typec: ucsi: gaokun: Distinguish empty
 updates from EC errors
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:52=E2=80=AFPM Lee Youngjoon <getfeus@gmail.com> wr=
ote:
>

Hi, Youngjoon. Patch did not apply cleanly with the base commit you provide=
d.

> A failed port-register read returns the same sentinel as an empty update
> mask. The USB notification handler then acknowledges an update without
> valid register contents. Refresh also overwrites the port count used to
> bound the array allocated at probe.
>
> Validate the port count reported by the EC against the space for port
> records in the D3 reply. Use that count for the lifetime of the device.
> Reject inconsistent counts and out-of-range update bits before using a
> port. On a connector timeout, consume only an update for that connector.
>

Please use the register name or 0xd3, I was just a bit confused about
the only _D3_.

> Build the PAN acknowledgment mask in the UCSI driver after selecting a
> valid port. Write zero for a genuinely empty USB event. This also avoids
> shifting by the negative no-update sentinel in the EC driver. Passing
> the mask to the EC driver leaves it with no need for a second port count
> or another D3 read.
>
> Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi dri=
ver")
> Fixes: 7636f090d02e ("platform: arm64: add Huawei Matebook E Go EC driver=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---
>  drivers/platform/arm64/huawei-gaokun-ec.c     | 16 ++---
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 64 ++++++++++++-------
>  .../linux/platform_data/huawei-gaokun-ec.h    |  4 +-
>  3 files changed, 47 insertions(+), 37 deletions(-)
>
> diff --git a/drivers/platform/arm64/huawei-gaokun-ec.c
> b/drivers/platform/arm64/huawei-gaokun-ec.c
> index ac21f732d..ed9a1deee 100644
> --- a/drivers/platform/arm64/huawei-gaokun-ec.c
> +++ b/drivers/platform/arm64/huawei-gaokun-ec.c
> @@ -445,27 +445,21 @@ int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec,
> struct gaokun_ucsi_reg *ureg)
>  EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_get_reg);
>
>  /**
> - * gaokun_ec_ucsi_pan_ack - Ack pin assignment notifications from EC
> + * gaokun_ec_ucsi_write_pan_ack - Ack pin assignment notifications from =
EC
>   * @ec: The gaokun_ec structure
> - * @port_id: The port id receiving and handling the notifications
> + * @mask: Bit of the port being acknowledged, or zero for an empty updat=
e
>   *
>   * Ack pin assignment notifications (used by UCSI subdriver).
>   *
>   * Return: 0 on success or negative error code.
>   */
> -int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id)
> +int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask)
>  {
> -       u8 ec_req[] =3D MKREQ(0x03, UCSI_REG_WRITE, 1);
> -       u8 data =3D 1 << port_id;
> -
> -       if (port_id =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> -               data =3D 0;
> -
> -       refill_req_byte(ec_req, &data);
> +       u8 ec_req[] =3D MKREQ(0x03, UCSI_REG_WRITE, 1, mask);
>
>         return gaokun_ec_write(ec, ec_req);
>  }
> -EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_pan_ack);
> +EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_write_pan_ack);
>

Then should you update your another series? This conflicts with your
another series. BTW, I didn't read the cover, it is overly verbose, I
think this series is not so complicated, could you please write a
concise one?

>  /* ---------------------------------------------------------------------=
-----
> */
>  /* EC Sysfs */
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab9..ebb58d4f4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -33,6 +33,9 @@
>  #define GAOKUN_HPD_STATE_MASK  BIT(4)
>  #define GAOKUN_HPD_IRQ_MASK    BIT(5)
>
> +#define GAOKUN_UCSI_PORT_DATA_SIZE     2 /* DCC and DDI bytes per port *=
/
> +#define GAOKUN_UCSI_ANY_PORT           (-1)
> +
>  #define GET_IDX(updt) (ffs(updt) - 1)
>
>  #define CCX_TO_ORI(ccx) (++(ccx) % 3) /* convert ccx to enum
> typec_orientation */
> @@ -217,7 +220,7 @@ static void gaokun_ucsi_port_update(struct
> gaokun_ucsi_port *port,
>                                     const u8 *port_data)
>  {
>         struct gaokun_ucsi *uec =3D port->ucsi;
> -       int offset =3D port->idx * 2; /* every port has 2 Bytes data */
> +       int offset =3D port->idx * GAOKUN_UCSI_PORT_DATA_SIZE;
>         unsigned long flags;
>         u8 dcc, ddi;
>
> @@ -273,23 +276,29 @@ static void gaokun_ucsi_port_update(struct
> gaokun_ucsi_port *port,
>         spin_unlock_irqrestore(&port->lock, flags);
>  }
>
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +/* Return a one-based connector number, zero for an empty mask, or an er=
rno. */
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {
> -       struct gaokun_ucsi_reg ureg;
> +       struct gaokun_ucsi_reg reg;
>         int ret, idx;
>
> -       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &reg);

ureg =3D> reg, this adds three lines dummy changes. Please revert it.

>         if (ret)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +               return ret < 0 ? ret : -EIO;
> +       if (reg.num_ports !=3D uec->num_ports)
> +               return -EIO;
>
> -       uec->num_ports =3D ureg.num_ports;
> -       idx =3D GET_IDX(ureg.port_updt);
> +       if (!reg.port_updt)
> +               return 0;
> +       if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
> +               return -EPROTO;
>
> -       if (idx < 0 || idx >=3D ureg.num_ports)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +       idx =3D expected >=3D 0 ? expected : GET_IDX(reg.port_updt);
> +       if (idx < 0 || idx >=3D uec->num_ports || !(reg.port_updt & BIT(i=
dx)))
> +               return -ENODATA;
>

I think this is over-checked, is the i2c communication so unreliable?

> -       gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
> -       return idx;
> +       gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
> +       return idx + 1;
>  }
>
>  static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> @@ -305,7 +314,7 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>         port->state.mode =3D port->mode;
>         port->state.alt =3D &port->dp_alt;
>
> -       if (idx >=3D uec->num_ports) {
> +       if (idx < 0 || idx >=3D uec->num_ports) {
>                 dev_warn(uec->dev, "altmode port out of range: %d\n", idx=
);
>                 return;
>         }
> @@ -321,23 +330,23 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>                                           connector_status_connected :
>                                           connector_status_disconnected);
>
> -       gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
> +       gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
>  }
>
> -static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
> +static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expe=
cted)
>  {
> -       int idx;
> +       int num;
>
>         if (!uec->ucsi->connector) { /* slow to register */
>                 dev_err_ratelimited(uec->dev, "ucsi connector is not init=
ialized yet\n");
>                 return;
>         }
>
> -       idx =3D gaokun_ucsi_refresh(uec);
> -       if (idx =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> -               gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if =
no update */
> -       else
> -               gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
> +       num =3D gaokun_ucsi_refresh(uec, expected);
> +       if (!num && expected =3D=3D GAOKUN_UCSI_ANY_PORT)
> +               gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);

I hardly remember the hardware behaviors. So the empty event is only
passed from the USB event? You can explain this in the commit message
in concise instead of the verbose count and range check explanation.

> +       else if (num > 0)
> +               gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
>  }
>
>  /*
> @@ -366,10 +375,13 @@ static void
> gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
>  {
>         struct gaokun_ucsi_port *port;
>
> +       if (idx < 0 || idx >=3D uec->num_ports)
> +               return;
> +

If we validate the data from EC all the time, then why don't we write
a wrapper and put the basic check in it.

Best wishes,
Pengyu

>         port =3D &uec->ports[idx];
>         if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
>                 dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT=
");
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, idx);
>         }
>  }
>
> @@ -383,7 +395,7 @@ static int gaokun_ucsi_notify(struct notifier_block *=
nb,
>         switch (action) {
>         case EC_EVENT_USB:
>                 gaokun_ucsi_complete_usb_ack(uec);
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
>                 return NOTIFY_OK;
>
>         case EC_EVENT_UCSI:
> @@ -411,8 +423,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi=
 *uec)
>         int i, ret, num_ports;
>         u32 port;
>
> -       gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       if (ret)
> +               return ret < 0 ? ret : -EIO;
>         num_ports =3D ureg.num_ports;
> +       if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) /
> GAOKUN_UCSI_PORT_DATA_SIZE)
> +               return -EINVAL;
> +       uec->num_ports =3D num_ports;
> +
>         uec->ports =3D devm_kzalloc_objs(dev, *uec->ports, num_ports);
>         if (!uec->ports)
>                 return -ENOMEM;
> diff --git a/include/linux/platform_data/huawei-gaokun-ec.h
> b/include/linux/platform_data/huawei-gaokun-ec.h
> index faa15d315..9e7b8ab93 100644
> --- a/include/linux/platform_data/huawei-gaokun-ec.h
> +++ b/include/linux/platform_data/huawei-gaokun-ec.h
> @@ -13,8 +13,6 @@
>  #define GAOKUN_UCSI_READ_SIZE  (GAOKUN_UCSI_CCI_SIZE + GAOKUN_UCSI_MSGI_=
SIZE)
>  #define GAOKUN_UCSI_WRITE_SIZE 24 /* 8B CTRL, 16B MSGO */
>
> -#define GAOKUN_UCSI_NO_PORT_UPDATE     (-1)
> -
>  #define GAOKUN_SMART_CHARGE_DATA_SIZE  4 /* mode, delay, start, end */
>
>  /* ---------------------------------------------------------------------=
-----
> */
> @@ -74,6 +72,6 @@ int gaokun_ec_ucsi_write(struct gaokun_ec *ec,
>                          const u8 req[GAOKUN_UCSI_WRITE_SIZE]);
>
>  int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec, struct gaokun_ucsi_reg =
*ureg);
> -int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id);
> +int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask);
>
>  #endif /* __HUAWEI_GAOKUN_EC_H__ */
