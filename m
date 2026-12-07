Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649893;
	b=yladFOWk/jWLyEUwS7TyRNpyRbBZQNEuOX+ZswRVFffMvdY0riTMTgKCQ3R7LTSudP5J
	 Obi0CtWcARn0PB1Njf8xCgn6zatTrjgjON2dM2XWbFU9DZB8hrPbVKD4/ed5MInLGuP1x
	 j+ipxf7GvxBFlRvDVvyCx5yLrbykoo1j6gQW3yw/48Y9uOdywFZ/s8JpLj/B6L1H1H97p
	 ogA7TIH1xbOje9D9Lo6gl+21XW02UjcZLsqwHWTR+xpvIl6QINVzArB7eU4xiYgU8oJwx
	 KVDUN5HeKkupxUn7lXfAiTsbDDjUD97HTmVRdnw1DriZ3Yp7vZEeiCjMNbVA2/75Irw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
	b=fsUItpOSlWS4YJv7SdDkLLH73ENw0B4pjckSFs6EzdktT1fvaqi2614pG3FdbKmXOOcK
	 Am/9i8yzruB54R5obeWMcJzfZUTH0wPkeP1brT3sGD9plWaHWub23J4OB2aij5WcL/CA2
	 VetKOq5TfazxGlYI1XqS5G9Tp6lXFGsOx/Y78Ws9f6MqmNFNePIlMv64yUKnbgwo7a1z6
	 NBd6pKqOriojph0EBJIuXFwvNl+fagMSTLHDu40ttKNQLIcxHT2fDDgzuVflKeNU69GPV
	 H3bYWUEB8MF3c4xL0I2MG8+/YrAQroqrYplGvu/rXmd1VkqkLlqwhdf0JwwtGpN3+Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxF3IPiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D0606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxF3IPiH
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so2338396a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:24:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649892; cv=none;
        d=google.com; s=arc-20260327;
        b=de5hZSk+5VIZRV2itIU6TBXqgb/CF+Rkfe1qvAbQCfuiqyoS98M+STDTOoIynT3MFG
         kSmkGrvMbt4o6qQvtQ90NHC5oBBQ6xvalFEV1K532Eib6VTcvJDl8M/uFk681bx879tz
         OqATAVXDmEYkSukRi0x2kl9tkG1D2ima2b4C6YtEqfbdzhQLkXbizKSJfcmFmZ1B4v5k
         GdKAy0Bc1bBPHmIq1FFjDNc/ef50W0H9BEEKQYZLZrLVmLZqNddaGlIfNYJsvY6qdgR9
         Xiffs1TBxkRr8B1SNQGhqIxGKlu5KZneHzAIsT4oSA9vqcKChnFBtQkqN4gqe88GzRPk
         cPxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        fh=Z+Ko1IHM7pDPwbnTwyTBEVuJDv/pgRJWB4MHThGiHhw=;
        b=pi/Ogl6kY3AC+LCdLfqR2OPMOwGhxnvkvMNftq0r9H5cKtNphHKRU/W4qLF7o4ky2e
         VFMOxVdpj8Yte6N8/NtcbRCu984UY0YlRrpgEuWzjGQ/dlNCUat5dIwnEoNI+5T7L0vv
         rnLxP99wzVoP9jEg1Nbac4rYfSF0aLnjLL1eHWG31nbvm28p6Azqy1QYwV1vcmr7zfgc
         II7bUsDFypBTRZqYt8t6hOuazHorIiCKM1JDEqoLt3DujFK1HLUGPqRSlUFVmYfUBT7m
         bAdEPM9sIoR26+XIVZZRKJXA95I6LRNFdlrUQ5xhQAQl80y9ZoXN/P/OaHHTclZrBOaF
         VBlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649892; x=1797254692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=QxF3IPiH/4YWFSG9t/95Be8W86LIxexMpUdvL579WyaGDRIz40SSYDkIFHGFlhOQ4K
         t+zhoXqKrofNvaIbX/IunjhxV5Yc9cKdGGsryDp6592Z73Wfw0HXruCzf0erpAUZaEpG
         yfSd4+EHWUIyl5P9SyfDQwBYZl4BcD+qK+NzFgK3+LmYrCGwsVU7Ystqjtg4wJW/PAqY
         kgkv+M4PxCbisZrP77mXFthaoODf0bIbXlH4BJGFqdZbmPNpkEcMc4Lamvd7R6b+C4vD
         6V0wTbpE3ZrGi3GRwzOEJJiZcAzlQOtiE6qbWhW5n+SocIRDy+NucHTCEor5/rYhGgJC
         H4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649892; x=1797254692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=C40rInA3TbM76dYBiEJeJq46JuK1batIuHMy6GAJNWgHJN6CL8N3McqGkn1NPmqHeP
         SHeMPSXesYhrz8zud50eC1eXW5A0f4wmk/93cFm0liC6RopsGihixa5K5+5qeQLDjYSN
         0Xa1RHR3WnynnM+DVA0YvdJjN49RIvw5vCeuhVKTTSybSUAVa+HylUWWslC4biSXgyOr
         yTyqiIDlMo26tWn4OEdCVeCAvblPtQz6I75H4yrJGDX7srW05noGr8wK6UwtVj6LcFj/
         LkC9u5jSOl0itmjAK+L5RzK6Ybpp6eWnzuZGxvM8JPnT+NjaB1pqDn8tuozI2j41NeUA
         6guA==
X-Forwarded-Encrypted: i=1; AL+hErG0p7nbFKj9dp5CmfHIR2y6DdRjqX0Q0uh/2CN9ku4/AU1Fjiwg93fa5w1IrDuhiZBTK/S2o1+t8hB7ws8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIdYXLSh+nbS8/5VXv6hvTx2WLo/cRCCJxhmzZ037X2rVzXBTP
	U27Em8Vv5bXS8OCy0d/s1nb9/55qOWnqStlJl2G4mvbGFQ73P3xxV1Zz/VvibkfakLo/tyXAHQE
	i3nhdlvDzgEo/egnBrYZ40bprYGCWLPs=
X-Gm-Gg: AZFdTZfATDrPDEcnlezc31kHTJ1x/i4mU+JImV+4R9tMYBDM8HbLmArVyPFdm/wfSxF
	WRqTbZq6h8FVMh8ZSYVMTvZuP6VNVuZefiHoBnat39CU9Lm1mmd7da00jcoQ9P4loxYqL+tDBnT
	1JDv3zZPEeKk9mHKe6bntxAJEjPFsmcYOz4e9F7TGjynv7UgIfnEhnphMBkH5XDr9PxLIy0dLnf
	tRr2r403MwHUAwwLC9U6QHIFR0D/+ZOeJBeqDxPsGJwtauwvgbtJ4PwFrFiNvjdA9us3wRCRuka
	Ytg56Bt9bbOsubtTQ8W7mCFUxcoX8hNA4n8AMMyPzdb0Rk6Vp6I4WH5D2PdzCDYku1A4JwUMb1I
	va2iDekERQ4TRH9iSaYgkWUyGQTKIcGHBKIp7MTXOLo8GWkWyQXJtR/s2InOq0uV32tljsGtr5K
	qWDGhNldRHyGKf
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id
 98e67ed59e1d1-3b5e06a6562mr8938959a91.64.1796649891879; Mon, 07 Dec 2026
 05:24:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
In-Reply-To: <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 13:23:43 +0000
X-Gm-Features: Aa3M54oKFdTCQMExO7xMg1GVR3F5vLyBd9fs6hf6C_OrSji4U9Xp5hGQHFUnTBU
Message-ID: <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> defconfig updates generally go through the SoC tree.

Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
1/2?

Thanks,
Pablo

On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
>
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> defconfig updates generally go through the SoC tree.
