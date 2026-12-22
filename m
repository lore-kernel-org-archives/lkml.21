Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955784;
	b=p0RS9waSkvB/srTuJG2wTyaqzdncfCY6ACeuFA3LJRwJj+yJ4nGXx24vtcS0YrWv4nyd
	 GvBKgfj0puvdysexUCv6R2aGNJg34WoXJWPAZyaI21ZozgNJ6QPHSOpZtdOy9xYHT3X79
	 Pmd/+qu8zDFoPTboisf8ZtqdZuOwsWnnjK3VGwS/MKRhSQqSLz5SgCXcAjVcNArCFUAPU
	 D+XIPv9ZkNgm68law25S9coP+onzdqj2toB2hduybhtKg3Wg9/YOT/StgteBgivLEDN9O
	 O6wY9GyxipNXaDPI5gp9szuktr3zddZJlMvuOt3rflw5YyPH5tSwHaXOpn7/EhH4n8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
	b=Eis9Z4R4crfD/QSwOS4AkNWWyAt/ClzLf2DYa+YjxUTHeE4KO3gd7OWVJYQ/IpdFEarY
	 ECAVdLN0GKao1z/kOGO9MJgpeXleq4sqEyiyGKMA87yCGEMdVWGMIEnu+ZaTS6W7BEtAX
	 YuxaZitFxYRppiIwF+4MsYu5L5bRKzyXvmjI6Y4rwRSiBW99Z/mP4YQuHuEYymdl8uZg/
	 F9Hi/DSV1ujDvf8zn7vbiPtoeRuB2JG8MXlZCH6dY5iO38gnsvttuH2DXbRnG0k8Xmg3Y
	 z2HUfBHJxyskB548LxcnAfBrHohoW7Xw7Vy4QLQI6uyRyqBChB0wOA8/YowMbKjC4yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE37606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so326431eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955783; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3xv7ZH8S9VZbj0/HbtGuZT2MsihHeOlfZkEArMVcssVHYl3j8qHcTDup+tQvT6e5D
         C9pElGfFIwIu2j4VBvAHhyvYo5PM455FQ7D61BXVGhfSRlyybBvw6EImIddcnEU2gnO0
         n+gDc73ppun15sgT7+Gj99oPsVRquLc4e7KGf+QOCWiE8lO8IZZZIf5+prUpaBAoRZWK
         fkP/IUWV1eS4bsE8y3kXjijzmgTg7s/Ai1/GYKDu6B06tl5FD/4wO5qfzlK8ucuI9lAT
         bzT5vVcGLb1MtJn5KJaCgXhoOrLtgZZ8laCFeBky5aIsTDfQ4RvChB63xDDGJpNt/Jla
         5vFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        fh=7z66XDpIkOF/aZ6IFswMZJubKnTwc0fUQBq8ptT2LsI=;
        b=riZmTH24bFfxEpgsqANqZQrXAdbwtA2QX4q2WwueGfwnzQILN+8DAiK1TAzZpe3+ZS
         uzIS/sHmN1EjaQd8DSMD4dNyn8adCIEDAYK5VlDlBli/Ia1pMwtXY8kO0fIzgzq7pyhw
         /Ak96a9IPKhPmwqqTCQmCmA9gKjonrzVjyery1JZ2ZXwLbQzsuadeuHbu3y/r/CnZ7/q
         4pWFm6QS2QaYecit2HC/Oxl+peCGOEGJlv+JHXWkDiwHumJ6la4wJZI3Uw2vr+HJD3sp
         yBGF6g0Scic2Ln8duXOhuUsLns+c0pkxrn8TOgwUOjBd9zPSRl27KVEW1wz1JjQzq/Yz
         PK6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955783; x=1798560583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=cEYxgO3yvEH5YTA8qDNGPM/k6zf2v+LMYItQXnlNDvin52Bk1pQhyg01HJ/gLb2LMd
         ERFcYsG3upRdhzdugt7snRsX7KDT/qYdOViYkcvxfuWmt4sgQXNhxRBXeBhsyu/3aTg+
         tv1va1L5wxOdvTgEZxL+s+WPYlLSw8aNxXSm4ORieVYTFzW/DD0CHgZ3DecFJXFjKw0i
         Ya5O3OuRwBo8BCjzVAzV+14MqnuCaFOVONM+WpaSIa2QGYxmo/okWDMEWSPLbZeU+lvL
         sK0uOfgnzf2fVYe+tCqstTtiRtoWb/ncfgp5XPnA0K1Bg4neOiUzAtfQlwGht9LOBXkr
         XZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955783; x=1798560583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=uvocOoz9waiR8gkbOWzkzx4UGghfnz5r5a0kJ7VYbuSpYTOReemOuvoQobCXTQIS9I
         IR0e3PCPRXB/oHbv0pJzxYvYiBVOMwghjxekQdCxMH/Epsb4o9fcHQg6UCIsD5VjMCMH
         08HDVEaTnmCc2HaaOrlNkahksUoN6ZeRZWkjqx38vnkRWYmmOczl+9FQvE5qnxJ5Lpbt
         8bCjaa9s5s2z1DLJu3sVWSU07iSLpUfL+T0FDxJNu14qd7DQ/AKqEpIPsxMo1VZNdw3U
         MiYy86aIiiMi2eQXJAHbtGdmNCqf04ar9JuCRct7VPdmJn4SDVTtPdQ5P9OgkhKO/PtX
         epxA==
X-Forwarded-Encrypted: i=1; AL+hErEl42M1bNRBIuio34awXIHKdOFpW2HaC8G76eW2dzjjg5X0yyyQJBU5zb2J5zMinLF5jQWf3EJQY1SgRz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPnOIs7EqQeeACImciq9s85ZU1+hojUH/8/EaC7DXdVteQ/4RE
	f2tziutu/yRh5lA4/wye7ur8NCoGAWQlyH+rsmhRIll+9cpa+ntTTDOMHMDKZij9aUCqLOVLprS
	UGyCM9srk7pzOFr04QqZSXPB61sZFWk4=
X-Gm-Gg: AZFdTZfoSq0CE+KQ8tToyPVOfDta9XWfGivFtkMMSGAfPwAyhA58CUvF7fWgIwY4hr8
	raNvfsdUJRP7c+Xqzv4CSqgONDSWJ4DkgwgYtzcBlnu7sXz1WojwBxgrsphPhKjTzwzjOYcoWbA
	kIuHhosE6O/RqY1j66yRl4pDeh4xYm5zXQVHdZLZxUcmvgt+WaWYUKJZcsLL4urQ9laoZ+sYNu8
	V7ciX3AU2l6h4+uNEhWRiQhEGbp5l6YSaOte6bcIu0xKBc/S+J+74NMPjwGqkYJuC98xjnvRGNl
	wgglIGs+C7D+vnYm8P/onSrFQATBOZzu8uoqxq8/2VHVVecAwrqIdFNtJpm9csbcuZ4VcBs9ZrJ
	//dfeQnEW8367VE0F6+6Iw+b8RDRNq08RfrAHq+q3/yuVJKfRw5YQ31GoDQ==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id
 006d021491bc7-73ac505d851mr1859792eaf.40.1797955783090; Tue, 22 Dec 2026
 08:09:43 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:42 -0800
In-Reply-To: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:42 -0800
X-Gm-Features: Aa3M54qkL5kwtALx36kuS4hY1UOr1W_4jV9ofooh2WW6nFXJoYMffSPTf8INfsU
Message-ID: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

> are you sure you don't want interrupts?

The chip does have an interrupt. The Samsung driver maps one source,
IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
event. The binding describes the interrupt line, but the only child
I register in this series is the regulator.

I'd leave the line unrequested until there's a consumer for the LED
event. In particular, the parent shouldn't disable the line during
suspend when it hasn't registered an IRQ chip.

In my held local v5 draft INT1 (0x01) is marked precious in
s2mpb02_regmap_config so incidental reads don't clear pending status.
I haven't written INT1M (0x02) yet because its reset default and
interaction with the flash LED block haven't been tested on hardware;
would you prefer masking INT1M at probe until an LED child is added?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob=
/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/mfd/s2mpb02-irq.c#L41-L43

Best regards,
Jiang Tianyou
