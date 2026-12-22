Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955690;
	b=uIPM52bnzlU2AMXzouopo7rSUFoFaFWY2qeERHKaXZKu/5HQ+MKSay+siS4Bhg5kr8Ag
	 28NYhhR5PcxDB/2u4kn0R2R4/4MnvPPI6eM+ZZR6aMdnLVn8Bl0Lzjuhk1U+DBvRZzld7
	 1ffr5HYBvzWde9cvoW7UBNwSiLbFUZ79pCMbsoPRhDIN7bPvAY1JS509qJelaat44v8+d
	 ekxzbaR/25qPyEFJuzp0TBxwQqFjjx9WCvbXGwOqtww/CBUPj41bFugAdaVGdHhr5Cs0E
	 uUKu1z1CjZTOkBj3JlRlRaZ1amGD/hscxR0Yj/8ajClJekefKF6gHA+c/ukQrs38tuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
	b=XLXkgF2DbHbnRvKZF3crha2eN+vaaqn7uwbt148KEqSFgydamMbAiJdSOY6ICB96u8z2
	 VbM1c/s2CJh4QB5wojrOwerBJPomFGdSNfbO0ZWCN4QRNFcITLC7y8LbM4xRzKng+lJVo
	 VM03vA7f5X1bVk0GudVaW0ilasujT7eMcLSuJV/3DXAOhLwfrxYhnXHqC128TIXEf2DBG
	 04xXEAk7/zkVnKdIJHbDPsrT7Fvx/rZNEvMuRlqptkDqmuLhTN1dW8htcq+Nonls6WavQ
	 kKlwuYdD+n0d+jC36yEJPKTuzU2peG9PZRuD8I89M6+i+Me+5vY1TQDy7J58jfnjT0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EDB606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EDB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-51972b23235so463004fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955689; cv=none;
        d=google.com; s=arc-20260327;
        b=kFbQ/ihGfFhCk+v5oBIMwiz7BQeJntogz2jOEzSmYSlWPQdNpsGx6Iu9/5S1aG2uZJ
         r6U3eXhzV3bap+24urvNNSrIg5CacMpJwcYujX9YVjX0e10+cEXWK+lvSiF0/yRR8wPi
         U+N/ahVCq2xcSVZYbTpNLmKI8OaMxAjMFQSb95epvjMwJEIhnbr+w1l15u1iTrMwoRqa
         whxVIpSZfDWWcb4c7d2qPN/h7UFuoax5JUmCjvzp3Ex542p5J+0AQ90+5VKHTpSyQSCV
         qP2wocUyZWJZZJ8nQmcW9IRCGlU+2QHgnL0e7zXUW5nGP2QLMwrGeVM4K4p1P7bz4BQ7
         YQXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        fh=SyUKL7fA+mp3RQjipxkkIgf8maAI4Q85UozIcNrMt78=;
        b=Cx3AoLHRsHU0eRnnMCXFas2OY6HyTSViZ07pmjDlhj9D2rkISATdYveNwfD42Hx6ah
         wMC9ercyr01ToCF/AoLjTI71sgywjqXBZB2Z4JOQ7/b4f1pb87HCqvfcmC/pKRapLsMZ
         vrZWX9D+s1szuFBzGvv5HfopvgLggYM9J1veVG/SzvZvW78nI8LLAhrI6dCEcXPQmam2
         ODisXyJ3X3qtAz5cPOopHIws6CY/eAqXav3XAutcrVnELXhbf8d4VltQgKDP/nxQNC7f
         CPGxWjt1cRVx7uxcVYDeYuAfC0lx1riB9MBB5YLmqXTb5KcCRcZxDIF4aD1+SnXBU+I5
         YJlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955689; x=1798560489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=pmzP4daGsKfBcUawc5flEmoEvonuM3/aNx10AP1jMtDQEOodHfP06S6mPgVJ9o/LyK
         vDgUi7SDbXN+ieW8xcVtgaVRS4DTveKdhZW3zYWW1KWuVbsdLeB62lP8eReOl95SbFwX
         dDYMeEF6hxoDZMUHqUoLf6tdVHTpTGidzWbrip/UFw/O5W6mTeWJno+kvUv1BeONHCz7
         j/ttgOUARmmFeXUbebPGrOE1j1uyGe8UW1o9ybcoAVu8dmi9WDUCy+tKNXVsuVnzipQq
         75qQFVI9wCICJc8dSaLGFd2ex8TtkF4Z3lvl1qaFjiq6InniU/5tpl2GvCm74bDk27R0
         lAxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955689; x=1798560489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=CPuYjbFk1xEuzSIzSbhILsqWgd8F4QI5Aimqxsj9qnKSm3pA532Y4yiNWcSwSv6sYv
         njDJnHjv8KirnHY+r6amdyFdnu1DbuAj3kxempyQ4/KYn4hbxgjK+z+Ucej9L3w1E7dP
         T0Sp1gnyDjJFwUCbdo0lfMglFd6iOl1mjmVwyQtwo4mpDdryMorsYEafHaydczmmlsJ5
         w8BPguCy/kA31NnDFNxEssy/jrKyAftds5Mv5I0bYuVCa9n2nNCAhtFJKo4TBjHNbLO3
         iqha/MGD3QPzUkFbwh0bKW9frxxPbyYjLqPiwRQUXcmglMKsJjxlcv9k5uN+3Fjnsupi
         5YDQ==
X-Forwarded-Encrypted: i=1; AL+hErEQdIW/wqVWz98JwQXD0z9xf8EpCwTniRhjyNBiV0cohc2JLRh8Xz9uVTEp8dUvZ589QLdqtEhSpYfMF+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnc9f3lJdBErvYhmaTuhj+vvN797BOcFsDkWwraUN4JprSmvLF
	h5eoGLkb1/HE85fCQEMOge/p/rOLKyI35ecCJHQekd8TMOneRQKmUxUqt0SxlnIjNTPR6xt1gVj
	/qvxs7ZPDN8Azhm7RDhNxl3ba64Wx0/g=
X-Gm-Gg: AZFdTZdTunMZZT//m8g/ATM63n9NZAWpPjZvI1hVJ8uLFxrmJ3jKvD7cn7249bPj5Ti
	DK53MKiS4cf6m11uKgp+3eXUXsooOh+DhSOPwYhN5aVbREWkOiXH+JMHp+O122KX7WR8PGm974o
	E+rdv6xj4aBhqCZiLn4FqIWto0vq1wZhYfmqV0yeZaAng5GqBGjH2Tv/3xsR3Y7hX2oFYuS1UBY
	LYZt35eDQcoY2/2o4LQE04ugnf3WGhQtGHJBiiLqCAqEqbJ9TjsMVZyg7Ed6An8aAbWMiVCdAsj
	yeHySuTzNG6ZzpmyIhCGx1/CVMdC+YV3EyvXBwpE467IuprL+vbqFTx/DyQQVwSpuo20yjjpTGx
	s0ox3Q5i4yK10BhjZWd79S8cUuKwZuuGwJwi62rA6AF0yTrOb9BxbXR02
X-Received: by 2002:a05:6870:5cc7:b0:519:8e28:1dee with SMTP id
 586e51a60fabf-51a71ae233dmr2222272fac.3.1797955689512; Tue, 22 Dec 2026
 08:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:08:08 -0800
In-Reply-To: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com> <20261221-debonair-voracious-guppy-3f323f@quoll>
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
Date: Tue, 22 Dec 2026 08:08:08 -0800
X-Gm-Features: Aa3M54oodZfcg-Bymlj7d9qYsrfYF2vNRkCkj38gfzrLZQGhm_KzvNIR6vj70OY
Message-ID: <CANiBRxf_CsJNT5==gTqA3hzzvgBR=RkFC_=iLC1UXVnu_y1n=w@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> This does not look like right commit. It did not touch the seq-irq file,
> no?

You're right that bf231e5febcf added the S2DOS05 device support
without changing sec-irq.c. I also got the no-IRQ path wrong in the
v4 commit message.

At that revision sec_irq_init() returned 0 when no IRQ was supplied.
The PM callbacks could then call disable_irq(0) and enable_irq(0).
With an IRQ supplied, S2DOS05 hit the default case and returned
-EINVAL. Only in that second case did ignoring the error matter.

> Honestly, also 360d15d6ef6f is not buggy I think because each device had
> an IRQ that time.

I went back to the tree at 360d15d6ef6f. The I2C buses were enabled
on Origen and SMDK5420, but neither the S5M8767 nor the S2MPS11 node
specified an interrupt [1][2]. irq_of_parse_and_map() returned 0 in
that case. sec_irq_init() accepted it, and the DT parser left wakeup
clear [3][4].

Before 360d15d6ef6f both calls were inside device_may_wakeup().
Moving them outside the check exposed IRQ 0 on these non-wakeup DT
paths. That's why I'd keep 360d15d6ef6f for this case and drop
bf231e5febcf. The hardware having an interrupt doesn't by itself
give the driver a mapped IRQ. This is from reading the code and
DTs. I haven't reproduced the suspend issue on a board.

In my held local v5 draft I kept Fixes: 360d15d6ef6f, dropped
bf231e5febcf, omitted child regmap IRQ resources when no IRQ domain
exists, tracked enable_irq_wake() success before calling
disable_irq_wake() on resume, and removed the three stale kernel-doc
entries in struct sec_pmic_dev.

[1] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos4412-origen.dts#L193-L206
[2] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos5420-smdk5420.dts#L161-L172
[3] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-irq.c#L350-L361
[4] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-core.c#L208-L225

Best regards,
Jiang Tianyou
