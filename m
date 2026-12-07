Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675057;
	b=G7bwDiIftr6bfRCgI/DQ0erqeE+6ou0ZPcGHh85zeZxNEDSVW/6MTkUf/yrez5tmvrKw
	 GSgVhLdgV+1cHmZP7bnVCY+L7A9NRGN8vyXKLjK886n+o7UUb/SpHwFVQFOjDZGaHRs1U
	 dJoqb+8coEWxwisDvwZacbFJkW7i1yGJJBGW6uGM+sqCekDbHA0a+M7u2dhJB7ca4JQDo
	 yfMM7NbaXmxj1KQO3wG+36C6wp4eeKph/D9nFvsWEetwhIrdRbS3HBgglL8nmZdOzdcMb
	 BwCy1FyAocas9TpkCCBALsZg1g0xw1jZ+1O/s23RG/6GulcKBVUGTTnxRIomMmeBpKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=B9ZUZKBr+rbu/uxIQCDY2BqoapWJ9aF8vD4O+vIM+hI=;
	b=i7sG96V3qKNdmrdboeNJAGuNM0sacbIKMQWhgfgCiwlSfwsNBwtmr4pzAfxLAVwQjHm0
	 BXNjK2JZOxwErqxkktP4VlPN/B5wnEo8ovHW4kAB3IwzPdz/a9OW8/TYpoTHFJCBBQjoC
	 8mNNHMRbRoWyKMXIs7zNWyxVA+NH43k6BldM1mFaJ22/wZa2e8cIv50b1Q6T/QDbJK+C8
	 TpI8KZjQfcNf9QniLbOSpRTgTLH8zgZ7TnMYq0dHyj6Q/GR2AI+PIEg2KRJSXijxaVO5P
	 fUFWFLplcP5ZWX2pxFYJJpFMJnE94hELzdFuXHeoLv2xiDYUF2nnd0hf38sK9p+aO8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HR91uCZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07035606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07035606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HR91uCZh
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5336a723adso19062466b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=Gxf1sPxpv77tQk5CLmdiRBLDsiuhCacd8iR7hAMbwKEALJoNF985k7HsYPq8EGXT6M
         MpZIK5tcN8Ys4gV4w2CV85qWpIDW0d/s2LANwoX/tTTcMeSF0aYF21GhENlnv85Y4ik/
         wCWYdvrKOn5nvmXkAHx1Ztenkw5PwAXyxS5dt0T0q1ZB1DrosECOwzLgX2B5X+dircJD
         DhzfItkpmYJ0ydvufnOkYtDATb2yhyiVWKouFM2M5X/X13/l1nq5uJTW50TdlplQv1I7
         uxA5wfn1BKVgtP+lfwSPH/fsri3dCYSuEniQGAeqlw4bcvgNszh1fHswJNOA/Cv0kVf3
         WVKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B9ZUZKBr+rbu/uxIQCDY2BqoapWJ9aF8vD4O+vIM+hI=;
        fh=/yW21TgHLN6xNBSxGI76pJPkSKeR25ZjNiZQ6KP9I2E=;
        b=WI8L7vxkCaPuCeUZzzMYw5SyknhBWw9GfL7g2RxeFaxWhq5uYhdZMFh2MFm0AfYIb3
         qMGDSAVG01/nhPwjlXF+IWE3EFl+G4eAmd0DnArtpPwXsTRs3SgSkozZZJlD4X9CD9QO
         jc+HHTdXs8bjKwFmq+LS52kEobGGjdjIjJeLkjMrD1u0RvWlMKlLHPrRl+0sbgSd3dD1
         dabJPjMHxYTEiV/wF9i3Sf1rsOogMlgL3Jx5S+reDyRnEdXm7keeBFOAcD0vIb1f6NxJ
         M7GJ7qLWwbr9wyxa45aVJkDulm8XPM5KzanDWgfzoOZcdX1iry9ND9xqmWqmlkIuFA8U
         V6XA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675055; x=1797279855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B9ZUZKBr+rbu/uxIQCDY2BqoapWJ9aF8vD4O+vIM+hI=;
        b=HR91uCZhsYWefb2FBI+14hmszM88CHJlaqqzTQ/05o8jfhl0bMzaL4Vacz3G2hhGCh
         ptzDczhiVZjATXdW0q5oOBZyxWrS2oflNdf4a/XIPlgliyD+4vrb846dUBAuCDZlVY+b
         TII7fvtl6SWtqiPFhVY4kcX+OOir81CpZsuruhIRPEGAOl3DmKjg2j4JlOngzOb2MfcM
         LGTkmdWpg1dmxyRkA8UZ9vY9ISdNzA84ZHAwUkFqdXNH+t7lJ0QW6olDMGGVM+QtRjhD
         NffTziVm/ZjBckWYWp7MLDjXM1bbIxyfIhWHPw65Gko8XRdXdcV8ffmur6gJFlRBVAxH
         7FjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9ZUZKBr+rbu/uxIQCDY2BqoapWJ9aF8vD4O+vIM+hI=;
        b=tJPE/0kmP7fFDNfZUK2vLvD7SvN++S/87c88PTBPQjttYtl7R2BjUv5EQPGCfdIjWx
         8qfiA09iziOivAWN+XPkdqM9P+FlisZ8jZt7SRT2egSnlg+nsJurk1W7bdjEM/o1Q06/
         IQABboiqiGWwuKNm3H0JXTuo1MUVdQS6dwgZfudFCGqe9HnWEcm7/ZgULtLfjcSMkOpI
         Z6E3iBsTKIZK65u5u0rDv445GlYbCuDoWD6rfcQdo98JI3wEyWFSGx7zVp8fvVOULRMS
         PNh4ceXr3HRR2lCi6LUpYS0Wws99w1+uei22Le3EtnKujjWgnUrmcf2rsIac/9i5KXLg
         tfDA==
X-Gm-Message-State: APuU4Z9ZsnJkH6NkpL8We4sfJDKbZTU8lzlrLyrP2jH0B6xEvjd8U/n9
	BrFENzmuQEpBo9Zzi92Hqx+bFSd5MJszNSkznRty23KvQMasAxR9O/eqzok+TyHRvqlGBoQrYU8
	0WigN7eo8genJ8hzoKyxvyTMqSQyqNg8QyXh28AR+
X-Gm-Gg: AZFdTZfakH/KEORQLJ1u6lfFJBHkoBH2Zq2/vpH47RcT71exDqoOE+qCdIaV9rUTrU0
	teDPEKyulPu1zUL40Kocka3etY2TT0fP5K0Jh9nmLO5QQUaNzyXXYpRr+tQ+wKaaQiYA0ea4a5y
	zDGoNfllt1VYaUdY6wx2V9CiNTKZtVZPCjwVvzptdKK8o8NzFGbD9jUzJnVDhg8gWKow5dvEzv+
	4bp93uV7ul2J5q9QR/EgLBGcZIiQ2NLxOwh/1oj9C3NZ84Aeu8RY4sGr4MY8K5AMRfBhx19c5Dz
	RfGhaDI22vipTUMrdk/mQelcACx37u+Qt3VWELSIvQtlWeNm07s6Jub91cN18zO3hbGtQqjm39H
	jE8OEGt980At4YtSKWY5PPlMEQYc1pzr0ibkd4yTZrIhpDzV4wwrj7qlPZnHjYYmI/um3KAU=
X-Received: by 2002:a17:907:7b85:b0:c55:5de2:9e47 with SMTP id
 a640c23a62f3a-c555de2a000mr298375166b.22.1796675055025; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <878q22kmqz.ffs@fw13>
In-Reply-To: <878q22kmqz.ffs@fw13>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 7 Dec 2026 12:24:04 -0800
X-Gm-Features: Aa3M54qfTZ70cFkb3j9uu7cHmh5qhooequzvY3ZSho8m9MlsT2YJ1UfxmNot45c
Message-ID: <CAG2Kctqay9JePOsHGtb=OuseH=EZPYLp2FbLUuicLactrti-EQ@mail.gmail.com>
Subject: Re: alarmtimer: Do not build PM code if CONFIG_SUSPEND=n
To: Thomas Gleixner <tglx@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, John Stultz <jstultz@google.com>, 
	Stephen Boyd <sboyd@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Igor Velkov <iav@iav.lv>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:33=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> wr=
ote:
>
> The alarmtimer platform driver/device is only required when CONFIG_SUSPEN=
D
> is enabled. Otherwise it's just useless ballast for no value.

Reviewed-by: Samuel Wu <wusamuel@google.com>
