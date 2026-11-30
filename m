Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058794;
	b=DbXNoWYw4SfSS3rkwOElOyBNjVMN3DEZ6wyma12EQNtxBq9EO8g4H/kf1XrZX5RTSmcp
	 exmuaqzqHebqqOhLMNlMb4kwonQYyO8JqHB993Ach5q/VdIt2gWWBFLorjlB9Z3yrqtW9
	 NBLEvg2qs1JDKLRhTr0DUGKf/BCelMLZJRhadWQew79cOFwG6dmwIeOAE/l6CdY5NxFBS
	 kReQd35yN6boL19z7VWJIWGYBNoWr2WbNtmvxowiOB9P9W7/aasnnakK9o7ftm9LItGLz
	 chN8nV6eWeBhjG7n7yZnhl3iO/LVliOQe0x+r5k8MBkfMRtjk4Z/ZF5F/Ugh++/hsZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
	b=BAzcSJ6hxNzvJPAe2An04KXIUJM9hsiW7h+3Ie8MvjTyCHoWFlahVmDYUrI6/FfRgp8y
	 k9qftonQEc+UnxJErEMnIHCK0QKTjnrsRYllRKOdbkJozNmRsA4muOr2vbqbKNDxMo8a/
	 207thKDPNG5k9eD4nqJGsKsWn51DR8aEmEBo2t01y+5KQ1BQs7+KfPfbgGarZgjEor4BE
	 /w7yg6TE6r17jJRMO8pUvHMZdtw6ICYF7YyguoRGVOqvvpr6O0JKcUoETxL2RmImEByKD
	 URzxlGMHFfS9lVF/WsCyj6ZuRQinhtbuWpb0NC0krDu9G5hSEULD9XDWc1RefBZkp1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQfK4BWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FC2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FC2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQfK4BWV
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so5538315e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058792; cv=none;
        d=google.com; s=arc-20260327;
        b=DrFm6PjupkXayIyI52EcP49rEzICSkiFacxLN+PTljfLOSVy/Mbd3OzhzXMrbbs4TC
         xfF2W+7JNZoKi12xrjrEDVkBK7xsYWEwRG6XYv29eDPqPIl5QTCjplkcwnerheIPQcu3
         4XE7bmCcwKrUhEY2UqWjnl6d0iwMXryUUsjvBmkRtmLyT+XKcj5Rl5mU69r7HILM3pD9
         P7gO7jxCULPHWqcDLWRu5HF1296eEN2p0FZcWHF0LYGX6QNs10Vej8yvW9Vjo/PpcHpv
         FD2FDMcxS10D6FgrspC3/J3Q1ZOWsyrZS1RWunusOy/7/ntOZGgbgV8gZivO1rDOv4SJ
         z2Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        fh=ibeER+YnK91+kKNzDf0Hf9ILp193U/cJmY1wghnXpxg=;
        b=H2T8SGDGqPzElYwAA6uMWBpUUuhS1KzKTuWPih557aTeZWIzkffjRZqx7hDHYOA/ed
         vZjzIZ5nMtYMbjAEOdewDjg12kjlCU6tsCw6dJ+wVbHz4weQQNtkrf0kjC+vcfhG+v5V
         IhOa5iCE3rkfreww5bzfLq+OE4hEw0hAwmyI7RrFXYPQkSJk9rARV6f/9U3l4cVBKrMa
         pyroBet2xgMnFuLbxl9+9BxFsTqH8SxMc/V6Ra7vChiCsbHMZA+5rW285XmAYOgbwwfC
         NOCaqT5X3uTroJrhf1apNfV7U94VjJCo3h31JDSyXtjPyHp8nW0PzlrjCCrdyQpBcsME
         HSVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058792; x=1796663592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        b=AQfK4BWVlFpb7X6u+swW9daxAkXq/PSaZbwZPMZQcEoeM8lUX2y3jEk3zhDn7csIbh
         9rvETmiAN8QAQ6rcVGEqCtOIEgljgX3hUgP8yPxLUi5aKZQyearAzVefwRT5cUXd2o1N
         0GXMQRQCQvYAymqEQyc2cTNGWOLiqe38WGqPd7lSPadPOOFGoSF0LJ8gempzFLbYR7RQ
         pLKRq6UfELW1MMtzWFZHQ0dqjh47cYBnhYsrJmbyUbUWUWCmsMOzz+84LDCM/8U+ni+k
         s2RMbptMgYIIlVs8EIBRu31+XOBscY9ODdP5+wYtw1DTL3pQ7/7TWEpOeBlJ7ajvjNrU
         EazA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058792; x=1796663592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        b=0If/5WrF+D89NLncMoJnZSk5XUHR3Glgatm6+rw/aw0A5InsGOsZzYEcNswVSqJ/xu
         5N7rwwsY10syldqu/beAulS6GqjAD9yUFvihuvrWNj3bb+1BN2ing4U/iTjFcXxRPEgf
         nNrTgqPQXoRRPdAjNTDCCm9eJutdPf71X5JB13JS8LUK8tFoOZogfkTsMTFgxrtFrI7I
         NkcXjQjfGMPQLMaaXwvOUnar1VOhVSAbo+RtFDvaI7I3s6xbGY3NJ/eLfTkNXSIwDYyN
         Zyb8YU4I9EHUhIKJtKfostcJRoBMhnjNB599DJEuNc0566rq5ntZkkeTHsM5SCanfbaH
         TKZg==
X-Forwarded-Encrypted: i=1; AL+hErHX0unc89sZt3t3kKTymnwP3LAypm0I/ayiNghuo+K3A4dsTjoJBK2fQmC6rrUnaUYx8cMIPKibzCY3Lxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AD9NsJozZSgr8r2vNQnBt5Em9QPQRO+4k5fpmTjJGpMXtAVX+
	9s0SERUVeY+btDubXwhtRmKcsSn1ith3hiEP46ByXELsvomxm1R3YMriiswAKcc93GU1YjbVdIl
	7Z/zzTVgGZPWvrnS67tezLmgQy7aotTk=
X-Gm-Gg: AZFdTZczQAFVhXlSEy9O95J165d9cIntZeMqTRwswHVrfYu+cm3QXp0N7H3S44JEeK3
	9C3wa1oKAyig7YrYyfkKCbRboNvZK6JK6gUGMQNGE912EdolGACGQJsFGhGuievSVzlaWzRxLQL
	LPxQgKRzfcGjh6hu0S5r5g03txHSSmI3ASQn9l/nayFpmpi2g2SQJhvjnStUCZXotEe943sMwTC
	da5Y6+1R5K67G1zhLyYx21tlFPudjIrgXd1mbeLcVJMGuwQtruOitNgzCAyHWSvExTHf1pdx38m
	XjCrAAP/iSlAQhncljyUPgcUfsfA+AOrHkWfyesY7FxFIdtMiU1wGd06QpjNB0Ys6TyolYX2XmW
	uYu9WXGDZ1qpWVzEkKcbpuU3YNUEUcn2Gsr1UCaQ3N6FeVQY2fyshhEeX2eyRHqTC2w==
X-Received: by 2002:a05:6512:3d10:b0:5c0:d7c:7a1 with SMTP id
 2adb3069b0e04-5c1bc7d0f5amr10809775e87.25.1796058791935; Mon, 30 Nov 2026
 09:13:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 12:13:09 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chengfeng Lin <lin2530632123@gmail.com>
In-Reply-To: <aw2onPsw6K2r6Yfy@gremlin>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw2fLfCw1k7_SUUV@gremlin> <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
 <aw2onPsw6K2r6Yfy@gremlin>
Date: Mon, 30 Nov 2026 12:13:09 -0500
X-Gm-Features: Aa3M54rHa0HtplTjLP3N6XUV8g5NeY9mi-rIWlUTk9rGrr3QM0U68cT4RgAm31s
Message-ID: <CANGjgdnuD=f7M=pDL-0maX5jPdiJ_v+_OFoxB3hwPTTLxR=KHA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

No worries at all, and thanks for the note. The [DISCUSSION] prefix is
a good suggestion and would have made my intent clearer. I'll use it
for similar threads in the future.

I appreciate the feedback and the discussion.

Best,
Chengfeng


On Mon, 30 Nov 2026 16:48:33 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
> On Mon, Nov 30, 2026 at 08:44:45AM -0800, Chengfeng Lin wrote:
> > Hi Lorenzo,
> >
> > Thanks for taking a look. I meant to share a microbenchmark result,
> > not submit an RFC or patch. Sorry I didn=E2=80=99t make that clear.
> >
> > I don=E2=80=99t have evidence that this matters in an application workl=
oad,
> > and the follow-up test actually showed a slowdown when most offsets
> > were nonzero. I agree that these results don=E2=80=99t justify adding t=
he
> > branch, so I won=E2=80=99t pursue the change.
>
> Ack OK well I don't want to scare away reasonable discussion either :P
>
> Probably the easiest way to clarify is to prefix [DISCUSSION] to the thre=
ad
> but I don't think we really have a great convention for this.
>
> Always with this stuff it's a bit of a 'why are we doing X' vs. benefit
> trade-off.
>
> But do welcome feedback + discussion, sorry didn't mean to dissuade that =
:)
>
> --
> Cheers, Lorenzo
