Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678985;
	b=zVVzulQpfGtDklxWXyTw8Q9xsuzCTOyCE+U98CbHSSin9yMtu7o0wyoUZhz29xFDtpcm
	 EITRp4kN4XqSvzviMnu4zBA/1Vm6mhhsN/GXlhoAmqbMfAMWs1G/YkjEa95mPa7n10fvS
	 FKttVaxEjS+xY7L1Kwri9J2VkpVSkCmDvuTM6t4QbcQKScWEWLuTwNY2JhEuDLvtWId/I
	 CRqOwaeV6B0v3N6Rfv3VqCqH762cQBjCtOcOIJ8I9/YVern32ee1BHlKjJxlgRM0CknU7
	 DZXcqzUcF82uW2IpD5UqRayl6pNIzN6J0f2NWalW1sjWw40MtNieOXalD4iihMWYREA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
	b=AldDetqZMEG3zLWwhrVbOsggnk7MYySDr7ORjBjtS/Ltii5ld/WeAcVHzv30Sz/DpEoQ
	 9oFrRs5jswoB0f60w0kL+X0VnVVoZCOBGDHBuLgSInlQVrnwp+VRRjWEajpACeiIh1Mu+
	 jNmTuT8gjmljJmMaUESPacV8pEa1B8KyCd5jmC5FVXqbUA00Cm8xjqMrWmNdW5aqyrU8q
	 voUsQhKisABvI1jJBnPocdr0wK6EAhefDHZVw+mCtaqtXE4jkSQS8UqxBJXW1XM4mx330
	 IAaK6TG78e0sohDUfKSEumM/GqQhoAixpRNjELYlVQLcU0LxIC8gEjQqmMzsfGy7yyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYLK6zAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC45606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYLK6zAQ
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d6981c67so942947b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:29:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678983; cv=none;
        d=google.com; s=arc-20260327;
        b=m5f/DNZ003am/h6MR8uyBgatAugpb5rZqZXEEsf6G6HbwpdBW0Rs+8f/n3c8kOITVk
         8l+wtrYtKPnNmQzhXV6WduKDEcra1hEihus11Xq3vHboipKt42+T0ToZM4zr34PESu+q
         C8Et1wDvH5hq+VTJLY8+uqbloWaMXXMIveWUaXC7l2Z91Bjr++Umu5mYbvR32p8UKxUE
         22dLISP2CvW7kxQyPKUXO6URLjHZMqWPhfAFavv2nmpnXdZ3bJR0vam2V5wXkLO2swbg
         JommyR7XyR0BEe/2HRMXrwmLhUPkd7Qih8IW6KecfD8zgcOG/CYNmKNxkeBBrhhziZCf
         QqjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        fh=Ygg0yN3BO8jJ2CdhyarukKSUuWEac1snbJ8kPGRg9Fo=;
        b=mAEbEzDsYPqIimHQKW02u0ww3S5jYiuM0ptQtsVJfutcppwIfTOEjxYYybiEzf3MZH
         3nL9g7Bup+EYkTY+m4/dXdsLC80QnMIhJY73PXsv8AsuR3WCdtLhDVVC4XB7CJTutJZd
         ASVbCYV4t1CNhh8j9f1j2Mo9QEbZ7mC00n9v5sLrrOcJxIV2JY0n3KsZfJaxk5ORmQzX
         HLWakWon7+WbUN2tZItO2ECPi1QsEZFL+pvEn3eONTGQ9Cf5knnaEl2aFXU+CaP/q3GV
         kmXdnf9WVcQ9kvZSt+7yAiGcpMsC9J+sI7o7AoE6JBWxm8XUKD5Y7FreNikyD48k0ud+
         Pflw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678983; x=1797283783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=SYLK6zAQ0PFQVC1+SbniRPy/GYie/uuUimEK9jwb/PvNytryfldOMVqMnB0PxkGsbB
         ajwQQf3weFfTi6R4ImpOgcVhoxFkyrDTWYZcPjeXJRa3TgUmbVQpzrxhKp78vhEOITUQ
         usTR2jVh0QUFEODizyVkL2cj+y4KoUEoFIci2UEd5CG8I9WxzaEdGwoUlOnJDKmUghzQ
         2Jyl1EPqWTg8s2Rj4pmh0/jrShqXp7DH6UHdcv2zMYnhp1kZciCEwPYiN3LHEeqzmhx+
         4C6oeqdcefrAzYysAk7Pvv5yD1AqeSxpWJ/BO3sS8H2hy63D9aCvp+X68mwpa8M7Yrov
         iSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678983; x=1797283783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT3DVM4RpDReY2jfQKXjwM1COw7PH/0wSGZ6bJbYdKM=;
        b=SdHjSWJ4m2R9JXZh0pfII3uiYFW9xUk0Wrb147murgLZ3JS8HF5z54OQ65Tc+vNxEb
         lUQ0kZixfS9j2I13cqfvV9E+DDF2pWWBjvftGWna3YkwGDw7Zthq4HGIHBjSHr9IaRVF
         B6dqas0OWwxXoVo8lYGSC/+8eLEZ5jRg0DYzYzMGci3+2800dHT75F0TBoJ16egyBYmG
         kwoCXL6A2St+U4XcM+zBE5gjtpYon1txq4JKVExOBk0dQOH42RsYM1AKUPZibpEHZrQg
         aSfB0SVk13IlvhfwQtRDaIqEgwD8jQC3onq4AdjTNAtJWlIXctkcxeOPkcSQXZsW9CgS
         PP3Q==
X-Forwarded-Encrypted: i=1; AL+hErFSBQKtSlbOdhnNNcbUQNd7WWRKx2QQdb6Dkvt4qlRd+jrcNzgmhmuUbTy/jBvDo3tdUJgoM16A/JIBhSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC8gPIltqNZ7gC3S18fEPTF4Lmjv7ik8AyOabAwi98s+MQ3PSd
	FMyEROmrsLlWYiGhVHl2XQW8HTNfGmXA4ds8GLokXZYXXtthx342GxbSbJemXeG1v/g8q0+Emac
	npcCCjkQkM0GgHp7jxB+1VczhYg4PrVM=
X-Gm-Gg: AZFdTZeu90RR+DNkP4AWK4aPnaOpeuzHLtcHOPDeyi74uYFyVacZ3kM8r4K87DvSY9K
	WZ8US/n03WtzoGFvRsbAaY6dg0Zn3PkGDqGo7ajWsLjLMHoGKPdi6PM+l40octLF9wYBqMl+Jg/
	fFtwqJZPE5EPO74GSVvhdVRCTb1GQPoooiVqi0hH4ib0/voHW1PK8hCvj0FnutVEdpHhN6qumLV
	kztAjMaQ5aQ2AIaoLisSpmAmvARcd1a22BF9TUgvMvMQiMTRpIHePJUDntQd6EmQjxqfa/srzHx
	rH7UPm75TCm8rA/y3dxstmy8T2lbUn4r74AiE3EHqnUNH0c0rZUfZA1BCzn5cYU1BZVipZ5+nNz
	ziLdG5DJmPtjJIVGuzehPTiYqx9ZsIxCuIwC5PgUfGMMgOt9o8A9MO9K0AM+VT7+3TaJby33J8S
	QGoA+7FQDpGBugi3rKDYWs+rD0oXsLAVqDLlRIwJiv9th1Ay4Tw6FCpjuaSgo=
X-Received: by 2002:a05:690c:740a:b0:8b5:e22e:49ef with SMTP id
 00721157ae682-8b659dc8f69mr56755967b3.5.1796678983382; Mon, 07 Dec 2026
 13:29:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020345.22917-1-chris.lu@mediatek.com>
In-Reply-To: <20261207020345.22917-1-chris.lu@mediatek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 16:29:31 -0500
X-Gm-Features: Aa3M54ryU0-vIO6D0QFSTEt8NXDrusfClR2hoI3eJlcQGJBcf68KL5xQQUM_Mpg
Message-ID: <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
To: Chris Lu <chris.lu@mediatek.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg <johan.hedberg@gmail.com>, 
	Hao Qin <hao.qin@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Will Lee <will-cy.Lee@mediatek.com>, SS Wu <ss.wu@mediatek.com>, 
	linux-bluetooth <linux-bluetooth@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-mediatek <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chris,

On Sun, Dec 6, 2026 at 9:03=E2=80=AFPM Chris Lu <chris.lu@mediatek.com> wro=
te:
>
> Add the USB device ID of the MediaTek MT7928 Bluetooth controller.
> MT7928 is the marketing name of the chip, which identifies itself as
> MT7935 (chip ID 0x7935) in hardware.
>
> The hardware ID of the Bluetooth interface is:
>
> USB\VID_0E8D&PID_E028&MI_00

We normally require the contents of /sys/kernel/debug/usb/devices to
attest that the hardware exists.

>
> Signed-off-by: Chris Lu <chris.lu@mediatek.com>
> ---
>  drivers/bluetooth/btusb_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index 7d510c399ec3..349a41b8a48f 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -850,6 +850,10 @@ static const struct usb_device_id quirks_table[] =3D=
 {
>         { USB_DEVICE(0x2c7c, 0x7009), .driver_info =3D BTUSB_MEDIATEK |
>                                                      BTUSB_WIDEBAND_SPEEC=
H },
>
> +       /* MediaTek MT7928 (MT7935) Bluetooth devices */
> +       { USB_DEVICE(0x0e8d, 0xe028), .driver_info =3D BTUSB_MEDIATEK |
> +                                                    BTUSB_WIDEBAND_SPEEC=
H },
> +
>         /* Additional Realtek 8723AE Bluetooth devices */
>         { USB_DEVICE(0x0930, 0x021d), .driver_info =3D BTUSB_REALTEK },
>         { USB_DEVICE(0x13d3, 0x3394), .driver_info =3D BTUSB_REALTEK },
> --
> 2.45.2
>


--=20
Luiz Augusto von Dentz
