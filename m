Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399000;
	b=wbId+7Bz8G0t5mqqzrYFTmVwmfQUP3b7m+h90rXAhDTvwmMofZ/UwZ2qYsP8sAlI1EHC
	 P4X0VU7BSXqyxqht3W5zETdY1UVCQXlokOC19mXa1WMmnuVJ1vszocRpc4h9uohT2GPMJ
	 UDljqRHzlCvbY0sY28UfKZxYxnQ9QS3PhMdu8EUfl/lFpHtnIh/g0NuVdxJ5prEItarwb
	 vGby6VY2ULy1nrgjDNYcfVhuAOsWWw3+gd2SbtLMOU7vXW0nwIBfbYwI++AuhFQbcaDcl
	 oZ4my1ZYTp4FdYhmCw992JlDDlHED6JMeVWZ5cfFOULVAT542DAbapfJ65/mFe/D8rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
	b=4QXbJ3MuYQLEMMSTFyzwxVd94lWuMiJ72+e6cDswmpWabxVDtCnvMC8Tpxo4IZUCb/pP
	 XL8l+W/fK5XbwvIxaviP8Uze4KsEGlsTvPfk6T4TLLbXAU8eiLqc94oQMEtxWO1MJRMs7
	 5VJhEE8YxoKpSYzhCsySx2K+E3hxKadZJDvmU6by4pEDbYCkLi7P6xNiF1Atv6mWIoe8Y
	 5vo3xlhIGqhq52VveEDSRKTwuLQ+YK+amgX0rXg6VX7JzdoqjIzbmsPZk8XPvAfI5ZFxE
	 TZYKqVhNwVhHuYAPG0lYYmlXFvHHR6pY6j6zi+EK0l8D2ERd0jMfaSE21GpS/64BZ1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5zNzvwh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808D9606A6A5
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808D9606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5zNzvwh
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4cd576f2aso8478987b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796398999; cv=none;
        d=google.com; s=arc-20260327;
        b=VlPNiRvck3zYP7HCrUo+Sjdow0yFRZbh2HpA72xwsgEuySJ+i5KGNQvz2Y+KF+HRXs
         bNcGIhz0aXBQLR/qQwADtEc+sh6yGvMZS6TJK/2EkkmUMNvK/XU4uDWaOhjkiqxLrY/R
         +9TtAonNndLKB3DpjzGrntFcUf1/6e9anjHKgzI73Rs0lp1QMj8xiMhDO6/4Dv0FV9lW
         bXfvYOGm5zu80EatFlojr2s0qP+eT8pZtxgmVtZcV96KxEeRs1jFX3kwBWsVQ7bwjZO5
         xhHIfDnbniXc9d/Ci7mu7/psIDuk8hItptyLK4LOT2R/Xhmwgq+CSv66hIV1ZmnKHFeN
         5Hhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        fh=uo9PE3RuHEcXh+kw0PTjaNqZbtRWtzwPWJJpvnipXOs=;
        b=lcBfGoPHEGOdhgu/rPJoBlCTljeqBGf/J4KCH89DkgJCC+3Yh8IIV3TMZeFWWBU7tY
         DAwkrKg3E7a3NpkV87c5NdJAHMg50TYGiIPqrqMm/Y1qDxaIL18EsDfV4dCK4Liz7+7j
         jUZTNH3eUxntamdT3LtPZRW+Z356k+N4PkiNZBNKkk9eq+LTbf3tVOcn4b0FuKO51MuB
         3Iailm2Nx6ONqVUzyHkvMeqSLiF/UCq1WGRJlE2CJPtAA4a9tlQYowon3sdZIncgAZTy
         2fnvazLck1kWBu/B1WiZY99Y/Op2xtYzib23B1PhTCqhZoGR7TVbNcB0V5iJ9uLzcMzc
         dFgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398999; x=1797003799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        b=p5zNzvwhkZRry5+d8rqwx31euwxsOfwOaxBpg9TSfzQuDWkWVVThKpybS/ZZEBrvVK
         /I3mC3iO4XL4bwSf8Fhcy9pm5WfUMbF49BqEjRYi3GzEsy7yDMcMpTZEP4OtE51czr7j
         2TVM0bUdHb5Q4Zfiz0fGOsKCVeNM90wWZCNJfdReqip90fBuo20UlRFewyLG/DLtKt3a
         ERe6RUNHDGx71wdG11wo3c1CSj1k8nh9sg0Tdv2+co7teAPXwTYOH2KJPfzIxxqF9eL7
         MrB9djn69lx/BqsDHhwor4PxStpZZzmRvwZZTQfqe/+i/6A50/K2NyalQyKGdoXRO8vV
         k0hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398999; x=1797003799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        b=gB1BBjC/62I+61nNHTCeJZrHtZHZIQc7W1pdcWKgRQDqy1aOzz5IqF2ynkcGamJZOg
         lEbN4SWlHB3+2yPdzVrhUmvm515ADnE/kQqPYjuq+V5RSwNPbeUvDkLqXFGoLb1Rwpic
         KPOJ5f/6SAWzozo/EiddBwnK54ohPnIBhyaNVkYT7QOu8eFO7BVLmvVi7eZ0BpshmpMJ
         IWGUtVNEVx0xf5G+q/DUz4Td+TnZaVCRjx2Cav2/Zq03UWTqBNSMChyAGZs3P7sa9Qzc
         H41/UnE4Zng4W+htsfqg90pjNsa4FWRLe28tZ/G39+COOYUgtwge+LSCVPYvBnwzHDwm
         /FDw==
X-Gm-Message-State: AB4q+uEa5mFLMAU869UiFFYUHgM1cyQMNbaOSu8CHZ9qvtopyFzb3aSU
	zkgxh5QY4BPXNALaCGipSKb6PGZjIHSmXoID7DOpUeSJThVe7HyA9Q9yI7j1Z1rk32PMeryb03a
	yUHaFY7tdZrLq2oX1xh07c0hizovCDSA=
X-Gm-Gg: AZFdTZd38uetB29XwM33BwFPU+dl88l9OsPdTO72IHHcih673zHqEGK5hJSj8GioNSH
	stqQe241TELtjBR0S02e7aYq7oZ+OJ9dyJjyRP1Dypp9Gi3QcVLuJfMYXGlZjydrTVQrrai/Um9
	kw7uatwB26Rjm6BCaClDrm4eAfRxwEDvc/1HFthlY2KXiEXGdoSxJUSOAX8zh58OAAOKEJdjozk
	g9EkTr6xBiCCB4jMEggZBWEHUDnkSk1FJmUyIdiaNdkd7g/8eSohN15/CjT+bexo1ABsyErMRvA
	wF/Gljd5cfROG4/tubLLn18PKTwSU1BYR6LEQO/+FPpYCLbJiCh/Ki3fTAo4ZZ8DOasUYVzh3O4
	Qn/7YmzT+dMM0k9oCF73pdlRs86Df3w/o7rLWsKgpSc7XOGhYU4Zp2Jz4W5wk2buVBxR7v6vuLw
	so3XqI5gBdwN1rqa8cys+NAB+4Pqgd9sWG8oLLLmviA0vwcIO7ZPHgFjA5kCQ=
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr13259747b3.41.1796398999519; Fri, 04 Dec 2026
 07:43:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
In-Reply-To: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:43:08 -0500
X-Gm-Features: Aa3M54rpDXI77dv6pVbopRzTznZbaEN0plU_S4rqC0mQjjtdDZoDKRM-VoQRqA0
Message-ID: <CABBYNZLSVNuBrDszWCkUiPWrC3nh_2F+acno03CaO2-1mraw4g@mail.gmail.com>
Subject: Re: [PATCH v1] Bluetooth: btnxpuart: fix power sequencing and
 baudrate on reopen
To: alex.zhou@oss.nxp.com
Cc: linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	sherry.sun@nxp.com, marcel@holtmann.org, lgirdwood@gmail.com, 
	broonie@kernel.org, neeraj.sanjaykale@nxp.com, amitkumar.karwar@nxp.com, 
	song.xue_1@nxp.com, alex.zhou@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alex,

On Tue, Dec 1, 2026 at 1:12=E2=80=AFAM <alex.zhou@oss.nxp.com> wrote:
>
> From: Alex Zhou <alex.zhou@nxp.com>
>
> Manage the optional vcc regulator on HCI open and close instead of
> keeping it enabled for the entire driver lifetime. Track the enable
> state to balance regulator references. Release any retained reference
> on removal.
>
> Separate reset control from regulator state and enable non-persistent
> setup when vcc is present so firmware setup runs again after power loss.
> Close the UART if regulator enable fails.
>
> After firmware download, initialize the UART and tracked baudrate to
> fw_init_baudrate. When firmware is already running, restore the tracked
> baudrate instead of unconditionally switching to fw_init_baudrate.
>
> Signed-off-by: Alex Zhou <alex.zhou@nxp.com>
> ---
>  drivers/bluetooth/btnxpuart.c | 78 ++++++++++++++++++++++++++++++-----
>  1 file changed, 68 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.=
c
> index 5c730e336114..1d8e54229567 100644
> --- a/drivers/bluetooth/btnxpuart.c
> +++ b/drivers/bluetooth/btnxpuart.c
> @@ -210,12 +210,14 @@ struct btnxpuart_dev {
>         enum bootloader_param_change timeout_changed;
>         enum bootloader_param_change baudrate_changed;
>         bool helper_downloaded;
> +       bool supply_enabled;
>
>         struct ps_data psdata;
>         struct btnxpuart_data *nxp_data;
>         struct pwrseq_desc *pwrseq;
>         struct reset_control *pdn;
>         struct hci_uart hu;
> +       struct regulator *supply;
>  };
>
>  #define NXP_V1_FW_REQ_PKT      0xa5
> @@ -890,6 +892,40 @@ static bool fw_dump_in_progress(struct btnxpuart_dev=
 *nxpdev)
>         return test_bit(BTNXPUART_FW_DUMP_IN_PROGRESS, &nxpdev->tx_state)=
;
>  }
>
> +static int btnxpuart_disable_supply(struct btnxpuart_dev *nxpdev)
> +{
> +       int err;
> +
> +       if (!nxpdev->supply || !nxpdev->supply_enabled)
> +               return 0;
> +
> +       err =3D regulator_disable(nxpdev->supply);
> +       if (err)
> +               bt_dev_err(nxpdev->hdev,
> +                          "Failed to disable vcc regulator: %d", err);
> +       else
> +               nxpdev->supply_enabled =3D false;
> +
> +       return err;
> +}
> +
> +static int btnxpuart_enable_supply(struct btnxpuart_dev *nxpdev)
> +{
> +       int err;
> +
> +       if (!nxpdev->supply || nxpdev->supply_enabled)
> +               return 0;
> +
> +       err =3D regulator_enable(nxpdev->supply);
> +       if (err)
> +               bt_dev_err(nxpdev->hdev,
> +                          "Failed to enable vcc regulator: %d", err);
> +       else
> +               nxpdev->supply_enabled =3D true;
> +
> +       return err;
> +}
> +
>  static bool process_boot_signature(struct btnxpuart_dev *nxpdev)
>  {
>         if (test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state)) =
{
> @@ -1458,9 +1494,12 @@ static int nxp_setup(struct hci_dev *hdev)
>                 err =3D nxp_download_firmware(hdev);
>                 if (err < 0)
>                         return err;
> +               serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_ini=
t_baudrate);
> +               nxpdev->current_baudrate =3D nxpdev->fw_init_baudrate;
>         } else {
>                 bt_dev_info(hdev, "FW already running.");
>                 clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
> +               serdev_device_set_baudrate(nxpdev->serdev, nxpdev->curren=
t_baudrate);
>         }
>
>         snprintf(device_string, 30, "BTNXPUART_DEV=3D%s", dev_name(&serde=
v->dev));
> @@ -1469,9 +1508,6 @@ static int nxp_setup(struct hci_dev *hdev)
>                    event_string);
>         kobject_uevent_env(&serdev->dev.kobj, KOBJ_CHANGE, envp);
>
> -       serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_init_baudra=
te);
> -       nxpdev->current_baudrate =3D nxpdev->fw_init_baudrate;
> -
>         ps_init(hdev);
>
>         if (test_and_clear_bit(BTNXPUART_IR_IN_PROGRESS, &nxpdev->tx_stat=
e))
> @@ -1707,9 +1743,24 @@ static int btnxpuart_open(struct hci_dev *hdev)
>         if (err) {
>                 bt_dev_err(hdev, "Unable to open UART device %s",
>                            dev_name(&nxpdev->serdev->dev));
> -       } else {
> -               set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +               return err;
>         }
> +       set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +
> +       if (hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP)) {
> +               clear_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state)=
;
> +               set_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
> +       }
> +
> +       err =3D btnxpuart_enable_supply(nxpdev);
> +       if (err)
> +               goto close_serdev;
> +
> +       return 0;
> +
> +close_serdev:
> +       clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +       serdev_device_close(nxpdev->serdev);
>         return err;
>  }
>
> @@ -1724,7 +1775,7 @@ static int btnxpuart_close(struct hci_dev *hdev)
>                 nxpdev->rx_skb =3D NULL;
>         }
>         clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> -       return 0;
> +       return btnxpuart_disable_supply(nxpdev);
>  }
>
>  static int btnxpuart_flush(struct hci_dev *hdev)
> @@ -1888,10 +1939,13 @@ static int nxp_serdev_probe(struct serdev_device =
*serdev)
>         if (IS_ERR(nxpdev->pdn))
>                 return PTR_ERR(nxpdev->pdn);
>
> -       err =3D devm_regulator_get_enable(&serdev->dev, "vcc");
> -       if (err) {
> -               dev_err(&serdev->dev, "Failed to enable vcc regulator\n")=
;
> -               return err;
> +       nxpdev->supply =3D devm_regulator_get_optional(&serdev->dev, "vcc=
");
> +       if (IS_ERR(nxpdev->supply)) {
> +               err =3D PTR_ERR(nxpdev->supply);
> +               if (err !=3D -ENODEV)
> +                       return dev_err_probe(&serdev->dev, err,
> +                                            "Failed to get vcc regulator=
\n");
> +               nxpdev->supply =3D NULL;
>         }
>
>         if (nxp_m2_connector_is_available(&serdev->ctrl->dev)) {
> @@ -1944,6 +1998,9 @@ static int nxp_serdev_probe(struct serdev_device *s=
erdev)
>         if (bacmp(&ba, BDADDR_ANY))
>                 hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
>
> +       if (nxpdev->supply)
> +               hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
> +
>         err =3D hci_register_dev(hdev);
>         if (err < 0) {
>                 dev_err(&serdev->dev, "Can't register HCI device\n");
> @@ -1993,6 +2050,7 @@ static void nxp_serdev_remove(struct serdev_device =
*serdev)
>         }
>
>         ps_cleanup(nxpdev);
> +       btnxpuart_disable_supply(nxpdev);
>         hci_unregister_dev(hdev);
>         reset_control_assert(nxpdev->pdn);
>         if (nxpdev->pwrseq)
> --
> 2.34.1

Sashiko flagged a couple of problems with these changes:

https://sashiko.dev/#/patchset/20261201061237.1776685-1-alex.zhou%40oss.nxp=
.com

--=20
Luiz Augusto von Dentz
