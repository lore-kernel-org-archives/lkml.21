Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445397;
	b=xQqlKK2AFpFz4EnZl52cNxnT4oSsR2quNL3DCnUVosnTsGM3lm2Rkqh7/Y9GQPkyEahH
	 wEB6ZA/AGACn35P997LW4le63/dbEfhgue0ZLPUvxVp8rjen6/IBKqV+oiwXKHPktY1H3
	 VbIzHiV/pfpCxRgv5dEKsO4ybni8kGnqofjX7Zv0IXu4okII17ZRmqSmLYfIFBJ/uv6YA
	 ZNJYK7/fEFC19nO6UTh73Jzslzfeg/giE04K7AEmX8jGWN86xKvGbCehu43t3mJSlgv3k
	 tAPxU0394/HUGRiKHMw5uxN83TsLT0eWLRpy/b1NCSDl0Y4Xvitc5pqwJknM/ynbt7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
	b=B9ZOPeLtc4dH68C7Vpeh4BeL6Ap1UbpuftQY0aFX4rQ/vtEc2NctYl4Lj6k8yF4Qj5db
	 fWdYQ12KmyjEXAsSeUYlWQegWhmqC/4cVWuPOSQ3KZdCg+DuECGEUWfVjWnEa26wzjE8d
	 vQlm+zIV1sT+mDzraSKXOXHA9ExZdWhTAVgyQTt+xi84yDeo52xGYvoj4Src2i+2RQwIG
	 nqtx7BHLb09g5oomcXS1ZCrLEjdsLaUlpl1K+sj2RlYXgB0o8owjOq0hyh2fLQrytFPTT
	 wCUhxaJtsoWaPDQHuehEluUFUNUftBYvYjHEuaNtS2AyVYNRtbxFDyzF3Sp+Aj1BH7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcVHxeAW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C07606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C07606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcVHxeAW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso9497589eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445395; cv=none;
        d=google.com; s=arc-20260327;
        b=G1cil29ET1gRFM2UIg9hiqBQuKgIHBLEPPiFylsEey+TV36aFFNH2G879t2VghRQ5t
         +Cc5NzBE/r50rkLIItWDdV7FWhpwbtZusw5ByOk28u6n2V6KMvWnKXmTh9nLfvtp8nfZ
         eP/Dv0liOJris1l8n9yVqPItBJBeyLN9P564dJ8nrwiFMC1koiEpuNlgxY0kJDo9WkRf
         kEe/YBXUupwjgNGrbfGSjA3dl4Hj+9/yD2bqcFlUB1DPK4UwjsylJZAG21AV2fv+YaET
         xo+1mQbfjbbkPzWHmaLxWV1MPkrqHWjWU84vnsqEy2R5/jWZVErg6c+V0Mbp1/ctZ2pm
         onSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        fh=uvC52lofDrRQQSNwubWaS1+7MdvDFJndyQXIOU5Iq7w=;
        b=RB4ZiOPCyvosRM8XmbNIL+Ke+p3yFHbIGaUJ+9SJjFojJ1Mbo81MClBapNP3CQa/bS
         OHU436YH9ovo9eJlDQoaHp16mA2e0AjNSoURDHEewQZmUZhu3a3QbRnBLrwiSncKbs5R
         ivlByFISLDQgUuOEF7xUPK1Q/0gfg0rks802Ahj4HL+Ktl9E4JGdKzjNuZGAkBYbP0FX
         Nd4Imh9aRIIIalG5YNxyjwmN4lbliuif/om37rZjpVfiS2iBVzPikmiPfDd2vLS+g9bX
         9NTNf+lCw88eY+GWGj4oTa/PQ4nnzRjVXIg6XMenbMMaAIaiiCS/Rtjm4QfQGvW09ZZv
         G/sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445395; x=1799050195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        b=dcVHxeAWNw0EPCw06RXZvEFZmK+mAMHRkv2N6Kd/ajLOEck2gr9FTWinovnBNbjdaZ
         /B2PSN9SOS4Ie62xwYBWibS9taAUheKPuXFcLbtLf7RH3FrS8tC5a/21ZkQHHcDpDBg7
         AkmJxQOpHrPKPl8JD4WKAqWitHGOFQUcjN5wvuhPCWmgSrCGPABehkfFgbhcZ/JuIY11
         4jRg48Qec0RIVsJFtcIBIC0/CaYxHEOgKDBf++VxeEQ5KZRXxZ+51mU8hCklo/GHY/Js
         56BVvnLSb1YKmjJYQP5EajQrKP4xlVNocekoTKdPylm/LK0Pv0T7bJOWO92y2D1AJFuR
         vF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445395; x=1799050195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        b=2CAc8htVpwpCQw7s1s0Gaf7dmZMbEX0RhHqQhSEPSWnA64HvfnNT4ctpkzNuRbIrfa
         QcFRji5wgzR7nEuftUpLHUWUOmq61tY9d2jh73qmA0N+uvg578XbkNbBE4kTpZW1Pxba
         uc83l1Xl0cc45s89TV2dNw/Mmpxzt113W1HYmoyf0pf6vWx4L1KzX/bDmiLdRitre/Z9
         7r++unbG41h0sk+tEsxvtzYb7rhMm3C7IoH7EhEqDnS/KengcKLu9HIfV7g7Sq+nK/K0
         SXFO1J6HMZqmBkb5vdnLTkuIcL3WamhM0kwKWloYhwSRJobmafsoxVCrUNMkn7VRF1K2
         BFSg==
X-Forwarded-Encrypted: i=1; AL+hErEv9jR9+EThxHTNdbatN9EtpZ5Ukj46sAPYD36h2XMcoNcpU9BT0KYELOYJbsv8/2Dzj9C9ZQv+B2Q3Hmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGYKd5K4/hicbQIKxkpb1ej0zYZgPd+TNe2RNiS9a6FgKRdo+
	8B4yh4cjgna7fjJ/dK/SZb5tOaL439j2nmA+erej8TQKHbpAUfYGLJgudlyDPDhjXsp/yR63Fzu
	63g/8GRzzeCZSB9bIyYmtveHu1Dg2DglJmM9UmZ+4Cw==
X-Gm-Gg: AZFdTZcwK2X4kobPo88AxZ7kljpKA/EPXsiM8/6gQhvgYAaXKQ+z6D0G46TFP6CNVVz
	hcZO07SKRHSCGra7AwONbA5ZRIwh6G69pbDaGrmpozQfyjmtdW/1XXF+rfydL3wvhfywkWLs0W7
	KkJpoyUHLpgNfWkXue5Vhos+96BcuFYg8YuR1/5eP55/Hnm5UXMoe1Lz0tHf3TG/w24tRMc6RCX
	D41sCWCEyQ3ncToproC5nGIQR60a+mx9XXCXR+diI1a6sp8UirJbMc+olYqAZrvNkmIIyj49FWo
	/B2eluzsJKmU/3rrxQLkabIycLfFDm/vmlPicn4IO/CK2DujRdkFD3jzWnQQvE1Qv3+ly/2+Ef6
	km8kLYm2uYqwebtcxOABo4oNm5XsZ5iB26dQd5PwxRmdrAK1N5zgeACHJUjR+MH1KWNGkPLpFwY
	QLQoRue46uC1EjevYqreKm7Vl1SJq8hl14UcJFqr8GN7drjJ963x/ZICTkyrKAp0bpTF0YVOk8Y
	A==
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38b27839b8cmr28105896eec.24.1798445395186; Mon, 28 Dec 2026
 00:09:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227212808.836130-1-alan241093@gmail.com> <2026122841-matador-quilt-e98b@gregkh>
In-Reply-To: <2026122841-matador-quilt-e98b@gregkh>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 13:39:42 +0530
X-Gm-Features: Aa3M54qpHcr-jZDhFmJgYGjB_v8Gs3zL3LlApUimUngZVzjlRCqwYeB9Lm60A1I
Message-ID: <CACfKefBt9mY5cHhx+EE0R3BDs9JCsoxy=ndzPb3YSCNbL-mfew@mail.gmail.com>
Subject: Re: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Wrong indentation :(

Sorry, fixed in v2.

> And are you sure this is the proper place in the list for this?

It works there, since it only has to be before the generic ACM entries.
But next to the other SEND_ZERO_PACKET devices (Telit) makes more
sense, so I moved it there in v2.

On Mon, Dec 28, 2026 at 12:56=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 28, 2026 at 02:58:08AM +0530, Alan Almeida wrote:
> > Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 bu=
t
> > is a different part with its own firmware. It uses the VID and PID of t=
he
> > genuine board (2341:0043).
> >
> > Its firmware passes data from the host on only after a short packet or
> > after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> > stuck until a shorter one follows.
> >
> > Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> > packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> > genuine firmware. The entry has to be above the generic ACM entries,
> > because the first match is used.
> >
> > This does not help with another bug of the chip: it stops accepting dat=
a
> > when a single write is longer than 1024 bytes by a full packet or more.
> >
> > Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 b=
yte
> > writes to the Uno bootloader get 32 of 32 replies in three runs, and no=
ne
> > without this change until a shorter write follows.
> >
> > Link: https://github.com/iwtga/uno-r3-fake-16u2
> > Assisted-by: Claude:claude-opus-5-6
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
> > ---
> >  drivers/usb/class/cdc-acm.c | 5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > --- a/drivers/usb/class/cdc-acm.c
> > +++ b/drivers/usb/class/cdc-acm.c
> > @@ -2093,6 +2093,11 @@
> >       { USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
> >         .driver_info =3D VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
> >
> > +     /* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevi=
ce 0.01) */
> > +     { USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
> > +     .driver_info =3D SEND_ZERO_PACKET,
> > +     },
>
> Wrong indentation :(
>
> And are you sure this is the proper place in the list for this?
>
