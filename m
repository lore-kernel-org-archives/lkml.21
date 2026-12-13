Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139025;
	b=pfgVTs28EgmcILns7003ZWj3sNB+NB3dPAGhEbJy1DybxfZEwI9qH0jJnGQMGBYyNbJC
	 DBRr5OA00y0YNZqIsmfWotYssAAPb8lb3y4bOQUQtEPAuY4u0FckXKdc4/9ZcJ3VLCK7o
	 xiv1EHVBn93PukXS+X08G8Sxvx0Gr/LI2BDYmM9ek2YAwDa/3ZpelRO1z1lMIHnO4RNKy
	 Gpe/+xgFoMg8HxOtdhngTNY/tQQr7clWVJ7+TInzZkesX0hg3cT5pU0bfAa5y8ZAnklkK
	 UHvfrrajtw86kOwuYq2htWDTKcEmK1vrQ5KqctwU+DiAb1b3wSyCe9FxiTKuDkcPBBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
	b=jy+j5DhMArtUsoqh6ZwGNyxzYogQ4KoaHia8pQRclH1auLteWSnpYDjVorcntp9BxT5X
	 JYAqp1HvQqjHDwIQkHTpdPrmZDizyVyxgp9yGlEMVMeaXpO8qIVJM+uAtVFt8GlaoeoEp
	 wwkVyKABBBtv5Lkn518VVXjd2ET/RH/43hZBmy+abL7ZwX6J+sAUMCCHLsm75lSj7UN9F
	 HZwHjm8P/9bpR1CwEOA2ve2CJ9CZtI7OIGzh8i0tnMx2aEY37NZUBc6QISGy/1kp2MKsl
	 z2/ROVw7WDLk90nYZxKAEf9Md02tbcu/mlO3oiV6Uu2kSyNJW/QMzrr7u4faF723WNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A013606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A013606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso1630042a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797139023; cv=none;
        d=google.com; s=arc-20260327;
        b=TXAtmSxv84OejEzbTY0LqDoBSkaL5qzyANXypvqAqD5i+JxuiOP4REFVNk8kw/IxZy
         FlHHLjmTkrqHcak2bPcIP6MxWOvx+82BNdnDlvwBYhjz3TtSovh3aU2LdOIjn24UAOUz
         +Cg35roeDpubKtLkCI6r6USVQIPAdIN0PihmV/36wvVcj6eBg61otkpPlzquOqe1vn4S
         YTQ0E3u6nt/crw6PjmOExm2pRvOtxhTShIYQcQaXnVReAJtPpUmXCz1Hw2aWQCNfHDa5
         7UIotq3q8BrazlA3/P+CrTmEMe3cJTPh1mnoEtP1jLzjvGLbARDL1XasoIVAi0+a09kA
         SoRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        fh=P3CMTEMk8tvhWORMcQuvYKDtfpuUF0X30dYy4eBMO7c=;
        b=mV51jyVAghTOQDV2bMLZkwbhodrqwzhlpW904PQc2E32+0HDjYMne+h40SjsN6csh+
         3PltS7eqqDjjZKoH6FWjWBuLJSSDznd8w45LSBlqUWRuUtVio2Sjc+Oq4gXurfzpiKlX
         kHTDcd2HpEzfqKfjUaWxlc9APOf2HGoSKeUsR/M5/lEfmIEhKVPPg8jN9WHlN+tf63Wq
         Mr1ivcP7+/2J1quiT6ZuJuh27XYH+0gZqOHEtqf7wJCF0330IoCe7rURfQ4Iw4V2jsBW
         k6ww1AhahOFUE8dFVmYmtd1QjRWXfsGewfMIeWrTrl5b2FN/uVHVxJzhHJ8dmedkghmV
         +/3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139023; x=1797743823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=jaqqia+InYHFzdzkokkbGvPA9lv360f0KzCKOZ1XW8BbC7hYZUI83JdVimrKxsyBth
         5F+ZGQrzwseY6EUtBQY32l13luItpJwRkSB1cfUacXfV+98HvpqOLkFcTNPhQNryoJnZ
         fsloaoKCNNvdCGXR8ChY0z7qKxRiiDzViNg5EtUqKsApEFZ/rm69RpAbxHwsh2kJR2TW
         m8LmGmkSUPwRPXkET7ubxa0gmh6VhlTrhZ6IPTbjpXEjX9KzAVa1uKu7sArDEf29a1hs
         fTCLvVCFzkWeQCReBwjgK/RLtTdXJbPSN7gbyJ6n/P4iqJQNEvbySbhHgoPviTm0RtkJ
         4ptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139023; x=1797743823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=LjxdG9Krj0wKCovP3C3x2YTx8/CRxwb6Ovjsb+3Y8NHv/P8TTdoXhZdUaTkZeFz9of
         Zcm7egQvW3a3GhddRaF80IEzFnatah8M068EZmwO8H2El6QoO1VxvUY5she1PTNMmRwU
         aGxXV7TaXjUrCH5/MF+ky7YR4eWlKcuUe29EKMsPaF67ZWtnpj9I9FjOm4lzsYpQCvbZ
         G3vSYd+9XSWbsDeQ719An4UMrzhVfuJGcglVjHwKBvNkT0gK1xnDBqHy8GTLPuqtg2dc
         dmAs/fOLlakZpY2zMWA+gD/9YdD3s0H7n45QMr6HKnek1VjG3o4tUJ+KJCe/BvRoKHxK
         auWQ==
X-Forwarded-Encrypted: i=1; AL+hErESsXX0oib/Sz7UU1Xjm1JOSvBR7pcBLmLaD2DdG0qEQxsYbEHAZnDxnT8gUJ5PqshBI2ztIjQz4ta4r8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqG8fKquwVDOjZtPDVWT694PA6Jjw5x3ya/5PIQ24F60AQJsjt
	G89CIYmNOged3uhcDt/+eqhgL1U2xPNI08yot2PxJMnbSgob9Uc33/wapgY7+/4KVLqxZX9QHse
	uMRqRuIVBqdnPm8VKkB2Cht749uWxjKA=
X-Gm-Gg: AZFdTZd+bLyxIYxV38PwOsc7hFXt2d6akB77MEPv8bAbtaSAP15Q3xMLjXMT5bY7vt2
	g4E9EqasD/uRjcC7WYfeKN5oi2nzzlqs6rp+JV3TlxuoYiMzszk4IvwLO1slsqcXuCLWjFdSwke
	9bjbMK7f6DgcYsWUCQMgQO3AxYXluXTGvbzGmCTg2BrDCxYGFWXFOAaLbJ98RQO4DFGsaGt4VIk
	MU6X9ZtUOPcEq1gU9yPse2FC4fNAsRdxkgdsme4XwtdkH/KgCKa+GSrT2dkZBRFQpBwgzsz7qat
	vIx61nhNQsWYHe0Q6SnLj0CN6o7GeT386lv46/gWJodelzl6ojv83oPl7SQGcTzg9YHqWIpT39i
	9WMxO7Wtb8xFxgrwUzHLgu1pCHpQnzVBtQBEqrgVdkKul0GXFEGSZuaXHYbj2BkEQUqkBWjlmiw
	==
X-Received: by 2002:a05:6402:13d2:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6c368877c91mr1582414a12.5.1797139023251; Sat, 12 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
 <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com>
In-Reply-To: <20261210163450.1573095-1-weihong.guan@gmail.com>
From: yjun <jerrysteve1101@gmail.com>
Date: Sun, 13 Dec 2026 13:16:51 +0800
X-Gm-Features: Aa3M54q-fiuK5cTbRnxoqKpN66o0cQzjZ8rdhR0z4aXN3s69QJzwC3cJkwK_4RI
Message-ID: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=
=E6=97=A5=E5=91=A8=E4=BA=94 00:35=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi Jun,
>
> On Thursday, 10 December 2026, Jun Yan wrote:
> > +     if (manufact_id !=3D SC8886S_MANUFACT_ID)
> > +             return dev_err_probe(dev, -ENODEV,
> > +                                  "Unexpected manufacturer ID 0x%02x (=
expected 0x%02x)\n",
> > +                                  manufact_id, SC8886S_MANUFACT_ID);
>
> A data point from a related part: the YourLand CodeBook, an RK3588
> laptop, has a charger at 0x6b that its vendor kernel describes as a
> Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
> 0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
> 0x01, not 0x03.
>

I've uploaded the datasheets for sc8886 and sc8886s [1].
Also, there are a few inconsistencies in them. Some sections
in the sc8886s document appear to be leftover text carried over
from sc8886 and need careful cross-checking.

According to the sc8886 datasheet, register 0x2E (Manufacturer ID) is liste=
d
as 0x00 (POR default). I think we should rely on the hardware-read value
of 0x01 instead. The Device ID is 0x66, which matches your observation.

> With your series on 7.4-rc6 (this patch's id-table lines added by hand,
> as our base still has the older table style) and the node switched to
> "southchip,sc8886s", the probe stops here:
>
>   bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expecte=
d 0x03)
>
> We have been driving it as "ti,bq25703a": it charges, and its charge
> voltage register reads 0x21f0 (8688 mV), which decodes the same at
> 16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
> tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
> range. Do you know whether the two differ beyond the ID? If they don't,
> a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
> fallback) would cover this laptop; I can test it.
>

The charge voltage registers (0x04 / 0x05) for bq25703a, sc8886 and
sc8886s are almost identical. The difference is the voltage resolution:
bq25703a uses an 11-bit layout (`0x05[6:0] + 0x04[7:4]`), while the
SC parts use a 12-bit layout (`0x05[6:0] + 0x04[7:3]`). Therefore,
the existing bq25703a logic works fine for sc8886 / sc8886s.

The main mismatch is OTG voltage configuration: the register bitfields are
entirely incompatible between bq25703a and the SC chips, and their supporte=
d
voltage ranges also differ. sc8886 and sc8886s share the same bitfields for
these registers, but have different upper OTG limits: BQ is 4.48=E2=80=9320=
.8 V,
sc8886 is 3.0=E2=80=9320.8 V, and sc8886s is 3.0=E2=80=9324 V.

I'm happy to add support for sc8886. Based on the datasheet,
this should only require adding the chip definition and
updating the dt-bindings on top of the existing sc8886s code.

> Thanks,
> Weihong

[1]: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en

Regards,
Jun
