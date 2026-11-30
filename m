Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079861;
	b=vB7mLym3rSWqZFE7drP+jqHeeuAiI1Gzzw8xjsTu2P6dr7mNvxR56yO3QGWV0nlZdDJs
	 G7AMC4lqj6pS78aWDt1zyLQXOX5MdfSO6tsVFZVEc7Qj9TgCbO3KcR6ci8nEeT0nPucre
	 DN9TkcU/y7KchZRFgAs9S9T0E2A68semQi6N/XyFRwwMFVUJWpJBaK6tFgJTevXQ6qTLt
	 GEtW9YfL0w4LLFFIudvP7z8W7lX8lNWXRFJiCblQImPIoIV1YiGELQiSxkmJnJR+h9kYE
	 +HYpRViHeMYCAozzZZFCdkr7L2vQ4sHgEn3Oe54Oc5iKNL8ZU2K2F2P9Oi/nB82PyeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
	b=BHHY3Srs/R6ugymQfv9ldA/eVMsybVYq+/eIrc/n+DuWKGbWYWI3eWcCco2sN+NymgaH
	 VxYnTvl/JrRAekRCClk/l3kfEgfvX7ZHW3tvieT70g+TNLvuvjOcF2rtPqfHUfX4LTMAt
	 30NV3w2PyAdtnX0vbZARlQJ/EKTpydOVAxetNlzXkpN00kuK2MUbHEFBRb1ggpaiFoV5Q
	 AJMH6vSqIpSTyD/YJQPru1IetTWzdGEZUHvn/MtXECtGvXUn0M4CDERqnFwTZcfTmNGBY
	 BWDvnC0Cp00J73HAfsp1uiANepwXiwqIiMZr+n/jCzc9hrKyXdLcQdmsxql5T06SwAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L3/6+iGi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D8B606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D8B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3/6+iGi
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso1038221fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079858; cv=none;
        d=google.com; s=arc-20260327;
        b=Lzc7IRWV2ABZHkKCC+WJ/5azvic0ziT763ovVbSKbr1AQRI2MEy0ZF0ts3A7DjkNg8
         hl6yulrjNSZPsEfA8r0K+PS3djXtHW+gTP2Hzv4F1Pba4QS/bFXfRNSD2m4LKVqfQuLp
         EkjbK8XV51bFHZY6og+B/czN48RW0Zf4aJiMBXDDLZ012j6nuUNLAPHNKC+uG0mA/FGx
         yw6a7I3e1710uegJGFhgmWYqGc2SiSZsOZgRyNHE4/8WKa7UDqBMy9AX9Uo1sphbYQq9
         qbpoF6mdTep55tC1TnmidOkXQnecLQsGmAHiOr2rmueISD18FV7di5iz0QV2XaFOtqTP
         Yqyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        fh=eeXaH/gz/+vyy7BAAdq7WYWJLyC4VFptcR1TwbwrjeU=;
        b=KKqV+QlBwPPUvd+ViuM3yWBd0Cb+vJBSkhvVm1oZ+Ee0R+v8TC3HfEt/bELQozq4Bu
         Ec2cgzejAcNW2YAQgjrHMTQQ9Nu7qa0n/Gr1o+kD0uQvlaIzv+s+JC18UTVE6gxjfjSI
         TLVQbRHrQrEJ+tguJtAbxm8TnYsxErana1B9h/4ghBpwO7wJEwCBN1eFgl8JVHEWAYJl
         DPnOglnV04x9PkXeBwFXOMypgiLdjCOYl8wQIfl0WcuoV8C2fSXp+glcOyTPH6zhVFu8
         GQXaycAGAYu9O7fJ1ALOmtURW8e59nEM2nKIPec83RE+hYMXxBiQB19CiQligWQVFD0G
         H5Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079858; x=1796684658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        b=L3/6+iGiF1h7UwBy0xWuNGjdil9B48kGyqbhjZwgugAUw0PtE3by3fXR+LS9Yw4S51
         9iusA2gyOUNN4kN9p2UrgR+nUNLoXJ7uq2y9nvZqAG1jnbwm8/aPkOm8p2jD/RV1PrBR
         kOJKkNQz97ZZ8It7eX3uv0RxbmkCR0lQ+XvniqfaG0Uui89a967PViluLdxe6c3AgOxW
         eLEyzLwKABGuoGPJX3SPEBRTOiDuhHLA/KWYpiqeMKkFomIdw6vhpJgWYvGYUCtQ4Yw2
         w9tc8Mf7V32OZAaehbzH88nQuhkDGLAxTExtYRLzC8fRepdgG8yE+Duqa2tui7Gb4VWO
         7DLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079858; x=1796684658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        b=z+wEXrmixGoipKl39ezVhb2u5e7iEOIpPMdbomGmBLcVMUenF473a6XNNXzJ6uiZ32
         jRv47gNQPdImhab5YaIpZajG3oulCozeYuxKcR8Uw3q7qr1DaDvzZJlGBTp4xPblFbze
         p4MRbyRKcAiM83Kh+NRnyHA/vjt/kJCW8yMqC+PAyqzruJct3E5sknhmxDshR0CdZquY
         AIpTJUC9cFMMZabY3NhQDQHkq9FKAzlUkolLMHadYg7tEMLZ8WfuC6RHE1SCu/mOXmsk
         Hw9ARzmQ4yZok0qOvs+5tCG70s10qSbgM+UMBWnBgvEd5L8ExQ1dQ7IJ7kO2cTRCdQBl
         rCXA==
X-Forwarded-Encrypted: i=1; AL+hErHhEUAQMgHMRVw0kUk381atB1FMkqikD/inGUFKHxfhbL7361PWxvTRTjK3Osladf272n8S2z1ViZagmbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dRwHqwN5MogZF4leE12WoK0XmIlAFrx9T0ftt/lhMKOVcLw0a
	j1G/ihWwo9t7juT6kPEBGSe0Y96gYtAT5cDnPUIWs/7fLrsD5DKnUAsXvQHYzILoSe8w8CVBSRl
	gqRZzFUNxsM2KLeu3qYo5LJRRu2xU5Z8=
X-Gm-Gg: AZFdTZfVV9Dl9hZQQHekXHFkaYBmg/ZM9bwjtHcAFFLeXQIvaWXHWOuhIrpLshkiAay
	7zGxzuKt7P9YkZZCOqsNieBFNwFtb6WioxLUcM+TH9oYTRsSFug6XVMP4WEKPdd5lZAvjGr2uPn
	/JCKlq2q0oXtdNW8zkzra3Z+h56meJXAA/qSQw5mlVDm+nRIhtCdLkiXVDDa0APHxPUg9GOeoN0
	wt6KCVTgaw8anHvpeYC18VzcfYBWBvqT28P1KZf92Khq+MW8WFu5Mt3CV3vpg4QvwIPRBf6ijLl
	MwcXaQXKBVR4IhSoIy60KB8SBEI6kdC/2LuuBB/sPh4frmZkYXNcPbfCNJ3JagYZQUSVR2Dwgdb
	P+fQ3DThGXq/PXlKzDJK2ryiYDODiTD3m5HnUSlMNAMWJFhVylO0ofjMiWxDFrg2NmtbPFRH/eL
	bUdg/VuQTqLh4MV7Qy6+8TLWGTlNMvJlio0b/KdkpAdMZWqOXo1dgj/VVL4i+A
X-Received: by 2002:a05:651c:144c:b0:3ae:5c75:89e0 with SMTP id
 38308e7fff4ca-3ae7fa0812cmr95704291fa.15.1796079858131; Mon, 30 Nov 2026
 15:04:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126085937.53711-1-vishnuocv@gmail.com> <20261127070150.3655628-1-huangwei@kylinos.cn>
In-Reply-To: <20261127070150.3655628-1-huangwei@kylinos.cn>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 1 Dec 2026 08:03:41 +0900
X-Gm-Features: Aa3M54oT0-m4HlyhLlI6D6o15d-DApp9S-pNoTmhLcPcYhFrlJhCP9mhJdzNad0
Message-ID: <CABxCQKtECpcti+Hos+o5GUNQv2AqAZE1Pyf_DrR7aMzX=3WF=g@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad acpi: Fix fan speed reporting on
 X9 Gen 1
To: Huang Wei <huangwei@kylinos.cn>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J . Clark" <derekjohn.clark@gmail.com>, 
	Rong Zhang <i@rong.moe>, Henrique de Moraes Holschuch <hmh@hmh.eng.br>, platform-driver-x86@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	klorico2@lenovo.com, vsankar@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Huang Wei,

Thanks for the review.

On Fri, Nov 27, 2026 at 4:02=E2=80=AFPM Huang Wei <huangwei@kylinos.cn> wro=
te:
>
> On Thu, Nov 26, 2026 at 08:59:37AM +0000, Vishnu Sankar wrote:
> > On the ThinkPad X9-14 Gen 1 and X9-15 Gen 1, the EC reports fan1 RPM
> > in registers 0x84/0x85 and fan2 RPM in 0x82/0x83, and does not use
> > bit 0 of 0x31 as a fan select. As a result fan2 reports fan1's speed,
> > and every fan read overwrites an EC-owned bit.
>
> For context from the other side of this history: we ran into the X9-14
> Gen 1 EC layout back in August from the thermal side (bug 221228),
> tried to reuse the non-standard quirk-table offsets at the time, and
> reverted after the EC data showed the X9 has its own register layout -
> so it's good to see the fan side done right this time, based on what
> the EC actually implements.
>
> Verified against the current source:
>
> - The new quirk bits (TPACPI_FAN_2REG 0x0100, TPACPI_FAN_UNLATCH 0x0200)
>   don't collide with the existing fan quirk flags (0x0002/0x0004).
> - With 2REG, fan_select_fan1()/fan_select_fan2() become no-ops, which
>   removes both problems in one go: fan2 no longer aliases fan1's
>   registers, and the 0x31 writes that clobbered an EC-owned bit are
>   gone.
> - The UNLATCH re-read (MSB, LSB, MSB again until stable) is the right
>   guard for a non-latching register pair.
>
> One thing worth a line in the commit message, maybe: the unlatched
> path reads the MSB first, while the latched path keeps the "read 0x84
> before 0x85" ordering that older EC firmware requires. Your testing
> shows the X9 EC doesn't have that old quirk, but a note that the read
> order is intentionally different would save the next person some
> archaeology.
>
Thanks for the review, and for the background from the thermal side.

Yes. The X9 EC does not latch, so the LSB-first rule doesn't
apply there, but that isn't obvious from the code.

Hans, Ilpo, I can either send a v2 adding a short comment in
fan_read_rpm(), or a small
follow-up patch on top if you'd rather take this one as is. Whichever
is easier for you.
> Either way, that's a nit, not an objection:
>
> Reviewed-by: Huang Wei <huangwei@kylinos.cn>



--=20

Regards,

      Vishnu Sankar
