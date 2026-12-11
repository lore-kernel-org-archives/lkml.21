Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002936;
	b=q6zQ5v8dHlmc0BNaSrOPoQw7pmmry2E1gIjBSavlJvdEqCLyYYZfw9uq9Q98htjaofaa
	 qj2Z1jeB0dhT0jyACRI4ur5lYGgTBvpiL0KbPRE4BiOLFji0ar6I6oqoko96ZFP373mQa
	 eCBr8rS3e+gMWOxDp5sA6nftb8g4Of15+6eV9ISo8dInHtqEPYlVzrGQpxwT4aYm/tTp7
	 beWfCV7rYyazBxjkFxzB6KPOnPrY89cY0Uuw3R64Wz12wwsP/iafcyWvTsa5LeoWkN1BJ
	 hT62QVBUtYGYZnJKbO3Ft2zbShwymbFLgGwx/12JOIdmfM8IYzccydehBxQLpBUe+3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
	b=GPbf8c/PblKtBsjlIpbT5Vy5GuxrvsRbFh4NgXPHBodai/HaBdKtTJ+oi2kA/rli8PPA
	 IOj1ffZvfD9bGx5MymdovxnK28OA8klEl1OUS5FwIir7OIvQWrpBxmJZZyoxnb5hEm71P
	 XR9egQ/WcpiDQ104s2KlX3dt9y68C08dYpl4685Bq0CAIaou8ym3Yr8lrF3WokX0uQI3z
	 FoU+Qh5u0xlKEhd+SSpyqSgSJdeRY7CxPqgW8rmY6xFb3m/fpYFT8qdf5V6o3TroGjlpE
	 cX+AQP/X8G4dnTj8XYt5DYTICeTE2P96orsoeHNmHlKHMKet0q+g3Y6HUFuh9QYUGyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D7E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4c2da74c0so7991257b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002935; cv=none;
        d=google.com; s=arc-20260327;
        b=fmqI4MLv5UxA4CN5fxwCb9nhTeTnNkj4h3B7NNFfBmlfmrdeqDvyazn1fTnXtEcogx
         tf8Kznm1zlSoervcUd723cX2jW0MOa7Pw+Z2ziaTr3JbrrspCFymOtdQygowv2cufB7p
         /y+b0x3S/4fpEHCftZT1vTR1I+sZ/mSZJixxJxQqrWQTpDfmqhGNgt0KR65gc3yNIfO2
         W19KdakUIEpYSZTMVQWPi8CKL0MjsqZjFzmhgi0HBTUrO6Zz2XcPWO2LamydCKT43c5Q
         mDAN/ySk+gwiqgWi4ado2AvWFcmLLmPj6dfBiCo81LXY4T753b5B9O3Dk08XJfiLC6Q5
         vhlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        fh=a91TVcHoPmcXvBeRwGubmx7xdPcy3KVMbkGC84OgepU=;
        b=SKQ149Q7RlDgcMN204XPV7+LtLNXT86pRcZS/AkBQVhmM2DjOTIufGVO+9SsnaV75V
         Odq6cdWFJ40mZU6oe2+OIxp+ajx7N6a9fFyYpVhBuDKStOvxKfsYoYinZ+a1dWTYiOKe
         4hJTqNsh5eCrygZrzmNNP5MY0GjXwGb/j8mBwooEpMJr0dT9wCbO/0xj1oaWl4mWnXxE
         iJpvBLa6Fl3TzTMWHFVptEMDWqk7gMoGqSBvtgnE1Yw9qGLDngDJsr0rgYnuh3Rn6c1I
         WwcwY77U7cbd/h306zJkfpdnjTwlcGVA3hznYlQFdMY9NCJcDmsP1XBZsKmOzRUzSIdt
         LIJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002935; x=1797607735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=zXj1PYg4Semua7g0Hutn91d4uofds9wrytGDo3adAfaVJXXRArBbqQWbAKM42FKIcm
         EMyAScoHiH3KFZA+SbXj0c08JMdy0V8VRF/IKxDxhmH91+Q1dHg18ws0i1aBr38/4Ka2
         CHO+QiBmLZV/q6GsmjE58BSS8oUJzq+SD2/GinFyWhrYHSrNNElhH+ATsO8eRRRJIKwm
         yDW0l8GS81YfFPU/X7SY0woaNzaybfKLG6b2u4zjSULHzlQL32Fe2ZIupHBa3I/x+4Cl
         +SEDzhl9XTCYJy/J+659cddD/M2swtXIMP4MnG+ywEHjcjRQYzNzJDJMCTTtTDETXtcd
         xDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002935; x=1797607735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=l0A/NaPGkufsczAYMizfdsw/ij3BVoXIeCsEWo1BR1FFab7VNsBSF40JvR9NWPPVx3
         jmDIOmGHyjTdiWOY96/RUobvpe/2DEB3jr34DzHmYP2IalALCeKElqpsclgY/DD06KjH
         ccU+k8d2jTrSyWTaWJbMb0/mSkcATQWPqA75mRw14qGQ1VTgL5XRX8UGs4/nVhcIntep
         OlIv9UZd6T930omdMNmsG88UTVdWYNC6ejXFuEk2yuMYWDK1SwFzR3q7ceeKuP4j7YGv
         NBbPDZ9esCQoTIBc0kOnPf1It+saNsKg2++npfOx88EGXix8G+ts0YAP4pJSt0/V+CLA
         MYlg==
X-Forwarded-Encrypted: i=1; AL+hErHCfff0rjfVELh6le1Vn+SZCTjOB6bNq8xs3aP4OmgzQD/Pgt4Un61tRBKv2d9TCeZBc266kKyGAfGPdvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqonjWl9leK77yyRcKx72bI2+SqyOxCbWnSl7FCj3b8A/Rrb24
	i+9p3szQ2mSnmCnOlW/NQNkvP2idDKrcs7M+P2+3VQLP4RDy+syp47TdtVYLY3fW3hd3jGyV5kH
	k0z7Tnq73WGmZouFmzP1ggkc9U7x9Pot9CbWx
X-Gm-Gg: AZFdTZdOK83zMsyQWfNFj2vdIT7GFa9Aar4owz2hKVwDgJabasnnzuagOkRV7+b8Cyg
	A/zYOkBLAFmg1Z47DSYLQ+nzK9ZMa7yzkovIPkZe5kivnywLelsRZMB1m7Jj7tOe6VqNoULeB+4
	PUONRTsxPlj05VX7PTy/gSP/8JcvO7Tb7hS7xDuqvocu1fvWUW1g4m3XI4dX/2uaiHfwn3CL3tU
	NjwC6nvZdFrqNB0L3VttDxhYnT43Af/2f/7ehSohZwRWEWvsWay1soh+vnCuGsKxfhUrBEeMdgF
	RrvqVydQPznS9GtT3AYNFVqiOQnp9ZSSkIBb4wKpybVaOVmxlSs/9bpJ1Ed3e1WpZYUk2bel3iC
	5wjsYcbDSAtkfUoqfjvLSSc2tzuqMLwyI02YIpnrropwU+tEWomZ/t0HVi5Po2H2sOueQ1L2HOR
	cgblg5/jS0i1NevKEfMiitsDKd5huquOj5dEP1eCf/JMrO0R/odfm3DH/p
X-Received: by 2002:a05:690c:f89:b0:8b4:e10f:bef6 with SMTP id
 00721157ae682-8b75eafed47mr15106117b3.43.1797002935076; Fri, 11 Dec 2026
 07:28:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com> <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:28:43 -0500
X-Gm-Features: Aa3M54rvTE2vF66nsJd2Lh1WUM5rLC1ggfqsLYCydLoa68m774uD8ffunNlL5ws
Message-ID: <CABBYNZ+m3aWD3-XALg_XJt+zHF4symOyUXTvZ6T_2Z1gPVi9Ug@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Zijun Hu <zijun_hu@icloud.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>, 
	Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>, Marton Toth <marton@martontoth.dev>, 
	Jens <kessmeier@t-online.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zihun,

On Fri, Dec 11, 2026 at 12:31=E2=80=AFAM Zijun Hu <zijun.hu@oss.qualcomm.co=
m> wrote:
>
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b
>
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but these controllers reject 0 with "Invalid HCI Command Parameters".
>
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
> btusb controllers, to avoid the same issue on other Intel btusb
> controllers.
>
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Si=
ze for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
> Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
> Reported-by: Marton Toth <marton@martontoth.dev>
> Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.de=
v/
> Reported-by: Jens <kessmeier@t-online.de>
> Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@=
t-online.de/
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  drivers/bluetooth/btusb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e3c5ab..0e4c42904f88 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf=
,
>                 err =3D btintel_configure_setup(hdev, btusb_driver.name);
>                 if (err)
>                         goto err_kill_tx_urbs;
>
>                 /* Transport specific configuration */
>                 hdev->send =3D btusb_send_frame_intel;
>                 hdev->reset =3D btusb_intel_reset;
>
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_S=
IZE);

I don't think we need to set this for all Intel controllers, only for
the EOL ones which will never be fixed (if they not fixed already).

>                 if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
>                         btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SU=
PPORT);
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
>                         btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD)=
;
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
>
> --
> 2.34.1
>


--=20
Luiz Augusto von Dentz
