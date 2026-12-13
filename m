Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188804;
	b=0ia4GyWDQhPRK9nszQe5h06Fa2gjs93blPqG2twlijuFYFFjvIXR4iHCy67jkKdUkV6m
	 zrmQpV7tCTZT5RlUeRwfG9k0KIxwCUAtlA+XQSKzSNAakcyGkTUH5DysdhRpPM2vb6sgH
	 7vnIgnh8TGEeq71PqLhvIFz2eN56J707pQUpHHHFNeWOxgXvhxegDjaWJ7ROTokIoBdVf
	 ZMMgBy6w87JfDkbC5flEUo69z4I5miM7ax3Xm7aczEvGUajpX5N81aAj4VOl3NuFFIwHm
	 HQ2y1oo7HtfdELytkaFS9v5ak8sy5kCOz+2FeCr3oVusVJmFH6hJBqDdMjalRsaGWBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=AnMPkB4Jk96XL5r8JN+hweqGLzc8nPt6fP2vj5ifpjEdIIZnukkq83YLFn8SuYWuAriE
	 kMOzutK8RdJNvAdlgteTnc0xoi4RobEpuxgJfmiveSFtsUKZcRpNn90YTf/XWQcfb88op
	 1iJX4Lqf8HsnX4mEJoH+5kEizBOIu7qu0arUctNrN8/OJoALMT5HcuHAuYXG0KONJTGf9
	 41xqG2/eBUsOyHqlF4o+UBubdg3JRU4yd11Uog3kglivt1nzcApmDFK4lNSjg1yWLTHaw
	 oolmVIE/cnES+1OzJYs0FjmyPJeUN48wR6ZJCPSx5u/0mP5NuLWDAJF2/kbnhyDrOnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1cSuWuG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2521606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1cSuWuG
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso2272147a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188802; cv=none;
        d=google.com; s=arc-20260327;
        b=bZMVioSv0rQ+1Zc1Uf8mSKGnxkZMtyh84lX5FzA+Yg+l8U9hCjgIpC4JigPCrzQ1Ly
         hZkhWxGN4H4bPYlF7A0kOdPl/ukYwMnZLRBCEu7jkQ4NgpGgUQmK9wNZPCj1/3ai/IRJ
         ltWDVu2V7+cBtD2Yh+ar+gOOoxzLIbUlnXbrmCg/GIVj0jn/B6bl7/iQJZlUqBiraOe3
         9vJxJrD90FDFJ4yV7V1JL3mbQcrG2NzRh9gXeeER0+GkgBcnIcQrzHFkYCJhRABjtwRV
         5OJBkqpFuSu2Ilmp/iMfiE6yTO37Pq2IUHvXYC9WlUNYRsw6AbdXCdb6DC/+Jsgkbkwq
         cJ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=dEz/ssGfM1uKntxhs1ZREUJOvkyXXB4NGKzxRnUkdG8=;
        b=bTwGemx2U1l0zVMBGzp2sSqIAtXZXtCl8xXrjKUZI8Tvv3c/8g98EyYqY7wBg6/rMK
         gWoxoHEmvKzELGjPJeo7FM18JTpPmAyjyh1++WEVCIDJE0NrdvBPGREU6o5S55OXjj7Z
         Q60RrU97fXD/iA7c6QY7YL1upTb7YPvEgdB1v3HHz8SrpdcU2did0j+6G0wuE3h3Kgwp
         wvqqGiFd9H1RVeq79aayhtesiB14K+KcmZapugrgwPnOtFgbQgFvgWMGM6jQv78xCzC/
         q3XJ1Nn2ZkZxdedgspuekfPGZFUVcjrW4ZOWMtrme3ZAWZAwfaHBJARvFB1kIehS8ox7
         MQLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188802; x=1797793602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=z1cSuWuGw+ymt75MeB3RPS1FFHGtTW6nmyZqB44ow+EaOCgsJESaTMLLL3W4GLR5gW
         hRZXTNJ0t+Qbv3pXHD3ZpFJjEqbTgXOZqcERpRSSBaFLHyJjqd1N8L4EggERzq0G3KQf
         MZh2sHMyFRKRXc6QjSegpPzG189PUCvoXmkSfFDll8/bxPh43vJhSStpEgWZJjtez9/L
         IM2ZmTbl5tsPm0lQZida9Z/rR8rPRDe1SF7d+nX4OhxyItmw6suCehq6n+o+n/Kx5rLp
         Fg6kH7p4nPOX3JVdQ54if/GXKJIB5t537HDBtErfRUnLLFzpCwpekIaCZNVRFPoGBUbp
         aEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188802; x=1797793602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=pONqZZt66Dr7JIztuwW8Q9mY2TG3b6o/NlDnihYOM0+heNbTatmWwzpj1Nr1mPr6V/
         EF92grsa8pjHkhAsoiDQOMOkUUk7eK+fSkYRr7/2bc0qbBNd6vOX0ODCy8oGZVqDYGuo
         9izMAq378KQZ+C+nZVDa4flcqCMRFLi7nu89LNctuwyyfDtHaCzKUiAO+tPOhkw3kKdJ
         lhvmH5o0/EB+tUEat1Pk8O6tUK5/OfaVm4zpu3qUvtuJKZiX+8AZkiPIWd3bV+DdUzgE
         EgHo2WzYDDHp0L5X/H70Tg/PQNlVupZGbKUmQs1Iq0jcln5/jvNOpI8Lf3R52zBEyDl6
         FDbA==
X-Forwarded-Encrypted: i=1; AL+hErHduT17TjplQ3OUDgezUb8z+5eNNMLawXX0m3FE5PjRA4H1Z6SXdPzPIWWVSoL9OkS5aUcSCaklPvCkL7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPJTS3HNDXwmbl68Tw8jCteISE0mSywYrlrTwP6138FYcdTroJ
	Jiy4fRUICyUuwKrrk0bSpwbny9x8SdmDYrwItLU4WvicdB2r5oPcrMT3eF8IIycmJrCt28PxjoP
	vQhaQePh385pnVXLAzlpKdcV0nFHQVYs=
X-Gm-Gg: AZFdTZcpSPMBpfnooxwVIndPQHzLakxi5nr45f9sOpir+dz4Cm4nH82+1ZPL0jPWeh7
	71N8KV2WvjEUZSIzCN8+tIGpRSgvvvWxYkTcom7WwbyLExThIFpbtSawyVOQW8/neR/zaxLoOdB
	Y1yKqGEqxCk1ELEOechj806WWiqmbByRFt60oroWs729XPQk3mGUuvUZJopwDaYfKLYk2+uUJ2m
	hohpu8k2ERlwaBhX8kNVV1ZrMl9REtg/CArwiavqvjem699MAThJX7RN4ovky4xn3F440FCBkwx
	xwXcXiH3mtcb1sooaCxRgN3pCSk8ASNV1CfdZBAbLo9LYozP2ARDvRAjcTUrhYN6nnVOVe5497a
	ZpoXvqvHAgS5Yu2jRN8DG9TwoxrFKuvwJ9eKaHasGeQAZURIDbalXfzj43Xwr06lmInlPALZLJK
	aJTRYVWGd8JFg+gL+LSkGZ
X-Received: by 2002:a05:6402:c217:b0:6bd:73e8:e040 with SMTP id
 4fb4d7f45d1cf-6c30825636bmr1968481a12.20.1797188802401; Sun, 13 Dec 2026
 11:06:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
In-Reply-To: <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 14 Dec 2026 00:06:29 +0500
X-Gm-Features: Aa3M54qfSop9USjLG3yZebsCiXQzx46LXmiQJuSUWSvuQmcfEolx-ZcMYwtAbTE
Message-ID: <CADqcGBmLJFj-Gd_icgHbE8oUNtO2gvN3iBGaGKJNRLEL4afGNw@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
To: Rong Zhang <i@rong.moe>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
	Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Mario Limonciello <mario.limonciello@amd.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, platform-driver-x86@vger.kernel.org, 
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
