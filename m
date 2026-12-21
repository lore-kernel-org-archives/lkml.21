Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845770;
	b=WpA3gX6gCCK+nq8ua13FRo+1mTqWoasYFkZte4zAbgQwCCqVV7gAywL3fbq4pLTlhp/6
	 zYoNtt/B1+bgGFTGzPeen+slu3PO1Kag8rqMgRBOs643j2Tvko5LclSH2fsb3yzVpL5e8
	 aFjpu8+cnejlVxmwVdXLw2jh3wspZZpgxL939Tg0N+LVg/pE5Ys7hCjIGtbao93KnmH4w
	 EhRuyzMzCwnF2qJZhh0gxmeTDD9bpK8Xpd2JALn/5RtKLFqgr7XILTld+Pa+sYrajBURJ
	 2x9mp51n2FSKrdRqAwvIRIScLrqRzOTfYJyM7avpyH+XVsM3DbmWAK1m1NSCfaqCeQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
	b=Jq/GSIAInRIroYXwyIDzCSuYRJKXnThDWQnJXT94yWgAhVPiTKFXLV1P5TSTkYFJ/8oE
	 VruPzm904mkM0ALPq37w6O+2EeRNYU7x9OIocflWg2iFXQgZMvtBZFT6ItnbWp228D7b3
	 U8mvc7OWo3CFbNA8kS/F1Nkw4gc2w8jb3XmPk6B/kzrcKNiXxnD7lwwvoSg/zB9VFxiau
	 YcIJtHz3JFXTubehoQFvkqkjPey17CfgfCoi3KFBdQ7OwVCZlLmrNlsvlbyf9TdPAIrfN
	 uNF4khqkS9Zo723F3lOXwuVhrJO0KQQfyhNW/vKsTaT6MAGiQW9IZsHsfbiZc7H4Dzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUnGz9LO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923AF606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923AF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUnGz9LO
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952e66f8555so144872385a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845769; cv=none;
        d=google.com; s=arc-20260327;
        b=krSrtU6nfCgrGD7IZ2vJhRSRia6VibWOWQeU+O4qmd8n/g+DOZ9hK0o5lEAs46JN72
         P2s/SyehNoRbRqLwfZRjQU/pwcH3ATZhqbZP/wOHl80uLqdn2K+KR9DAAkNbIDElUATC
         wjnsahweWIwzvy6IcVWqVfHknDcvAIiI6VF2q7TbHdNZW/iug+S3VbWoZoujtK0vgUUX
         B9q7mp5VdNzN5rsuDhrOD0na0z7V9ZsJWqpuh/Vb0uH7LR/9uh56RaAhd95GT3xup/G2
         /UHPwa+KJM4beDMMgI77VUxDACqH7Z16RJE/RMZvwk4umcP9kxroPP5ScUPp/T5MH9xC
         ht3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        fh=BJLDNlrjQO9HvI7uxEIsnoblLWe/Je+x3Eh4qwlPpbg=;
        b=fE8WmA6RPs/06fmkTHy2Zi3cV8LPE3QiBw0900PlYrsD3jXZQ/Y80uEwIqWc+UBnI1
         WbTgaCOGJYJJWfAKHWSkmj85nElSSJGHjhS5EAATi2k3YaHJDu9ni72iKcBkVDpTW0lT
         4OUHksdLxPONg9k8w0MqC79rL7qilT/HiyoryT/+hzk83T15ucyGxAbi+Pp0zsafwDZs
         z8GKnq7hU9Ot0nZlsQcijicm0+Z5sxAJJBZfyUo6fe34AZ7oHOqc/iu/9Pm0Oz5OJDBx
         aR3aIwljbQ/cvwvGw1zvK/PCuqE2Qwugn06ifysfACY3OpVm2vFd32buYcGzal0DIMwZ
         ZE5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845769; x=1798450569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=FUnGz9LOJ2wRi1j8pIIb8JjQYpgxPmhwKr89QKWZ8sM93eZDnaQ/ZEulV5aGZv/ugc
         YB3v1jr6LNGSayDq055AvZrdlvx3s6eAjapkxNLgkfmsGad2U4q5aQY/w8YVAiWEbxaP
         FEimeUXUNFte8Aswr47VO/szioGtDbjofKr3kvWE/oTyjeNPf5n+18BRk/O3w468BCIe
         hOBvDqoHURPsne0RWjK27Rn6vKroW72rpSLgx+GR9hjBI35okRoLX/afYuCLDBwefVx3
         D14FMef2/zD9jxh038tIjDtnl+QJ6ULTAOKZEdUZABCeJLsvK8+q1PSo9mFp70WmXNLn
         tq5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845769; x=1798450569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=1WDyewq2/29zA5aec93UDPntQLn1DCZFpIHEgZuTz2vtc4fua7shiN/DavPQc6GZ02
         g1h4q/Gf1nxFs0ENI7MG1LjwnyCP7nvB6EXi3dhZDP7BvaSMMlSJwpjAkpbr/MF+SR7F
         8dg459d2z6tsdm5LwSQD1z7N5YXLaX5Qi05Xc6i89Cpw9mnUP7ByCSXJ6u8iMXhjNekv
         hyo5YHuTtPZDOSkoGYC9451Eazwch62ZW/JLzS1ONUeXnPF4jmpUnC/mXxyR9XJwsXgF
         /z5TT78EfoJBsZSSrD7zZzyqqJrlxz2Ltnd4oJB3lxQQxJmCohU1VkbZUsumAuEmFrW6
         yhqw==
X-Forwarded-Encrypted: i=1; AL+hErFYzI6viXyBk5+5Q2ncyqqA/jKqEgtV6stzB+clgqSZzRgwztOSdBr6UTAfUmcwXWEBWZhsb8bOt5ySPUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt/0x3vD9Fqet2IKudfhJD2SbXV8q8ER0lOeoXXkImPt/04lP+
	zxob/M9OzrXwvWgvn7Ak/pJ2CAwLrUtzmQvt3CgaD/CbGkmyYEF4MDDl7cc8QkrNVf8yuTDT9xM
	OUnHarzdVw2rjDZii4g5WALchPA5LghE=
X-Gm-Gg: AZFdTZfEOdCDwwV0QGjiAnPbTbuSc0xNhu9jyfQV8h//Qpyl5B7Wlgj9CtJAakzkC5z
	Bjzunz76IGsN3Vn7yrJFfpjUPN8Orn2SQeqU8jsout5ERETXnMmYHOGAEBqOMYIlruLmb75rae1
	INmZCHo4bBgxDqRmYVCvb5k3yKhIO2iYMgdb87wMlYtwxfL/XIKT6PhCDz/cLznl6mW6/dCro3Y
	ZXcJsgVq7vtoJTw3WKAFuRLFRV+gGDYy6uS7sd6ZwLLNCajLdRLteway7MKfcBdcbLr/XcGPSfj
	JPizI4xixYVY4+/3oRMhxnRbZESoQYbdNXn33LDi+PYaIjPmAg8YOnHTW7om9ikA5TvIWbrMEGd
	UQfPM0RQTHZqKBA6rznf64quCW1ttzM70NpgDSXC2NmP94jteNo+P3tX0QtadEIMoMTFVNKMk5r
	2baSnDQPZSShAx
X-Received: by 2002:a05:620a:390a:b0:94e:22b9:10d8 with SMTP id
 af79cd13be357-951dfbf0296mr1223151885a.38.1797845769531; Mon, 21 Dec 2026
 01:36:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh> <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
In-Reply-To: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:35:57 +0100
X-Gm-Features: Aa3M54qHp9CRTS1OQF01dSUm15rm9k_9mdjv6fN_02rLOhMXNAJIZQr7GjUOyzI
Message-ID: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Sorry, I checked sh_css_frac.h again after replying:
there is a signed counterpart sDIGIT_FITTING() right above it, so the
"u_" prefix actually distinguishes the unsigned version.

For better readability, I'd actually prefer to rename them to
unsigned_digit_fitting() and signed_digit_fitting() (or just keep
u_digit_fitting() if you prefer a shorter name)
.
What do you think?

On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wrote:
>
> On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > Why is "u_" still needed?
>
> Good point! I'll rename it to digit_fitting() in v2. Thanks!
