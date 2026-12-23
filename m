Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996199;
	b=4cIUMyXzWw6lSWvHwyR9bj1o77z249zSqOW/08iCwXuJF4pR12MpQXcHTXKyK26nEl7X
	 Aes5jkkPoAncu172k28vEUL1+GU7kslsO+XI9yQiTE1G8nTflas4x0ioNXIYfxrvO0w5P
	 wUB6WqV78cw5os5jS2WVH1/mK6OVU8YhFrpPVT8euXrf8a1eWs24Q+UtSQ+rL5QOl2+lb
	 HwsFx2PiITOlScXiF3M6fzQ1WlrUW6mYvJRNC47gJ8JAqsfIkKCRVqGX2sZNLWv1I6hOq
	 8qy18TbYdsJGUyhYvP7Dgm7aoHOtpclLc3PNSPbGk+Qf/pbNWW3Q8oCz8VGNvOf64Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
	b=ejKJAWg3LEIQIJXMXl2PdNys9wSlD6TYOSCTTVCwUaUARc64Td46hzBlHsUz9oQPMvBH
	 mNUIXvmjV90udNgloRTtVulCrX24qGUvIB4FvzC1tI2St0olmK+SNjFy7srIVb6Nm1g+7
	 FnO/A9kdnzobSltXJqeq7HrQC95sB4DlgQzikllwJeIkmY4Icj3ZEikp1gd6xH+ZiWCGO
	 YYHYar0CoQ9dH9/FlL5lZV87ZrGJVek4yEA8SyiBMk0HxT/QSgA+Gwcxa3+y1GE3AUtzR
	 tq87vKMnfBiCeZlN8a7ghU895jWCWPQ1hGoyS8zxoBlTo/pVrA3eY7HLJrVjsFqg2+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36B2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b91030a189so12996747b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996198; cv=none;
        d=google.com; s=arc-20260327;
        b=RjYSsGtzXXWVt0NjWSK0JBwU3/GW4RyzV3Bc1mHMsy872SwpjEaJGA6mJcyW6NdTdg
         IukWy11y9s3oSoFnLwKxo3aVA0KIhjr7Kn9rrz54JbhanhwJcNZdM8Q8YSg77pUrfw7L
         5UKyDmhtKyQ+IfKnqmpOtLoj4+qWOyaYNsXXtbO7579kT09wzwgfj5dkeHhrLRovxxXH
         Wo/+LjBb8ph3wcw/9+FbyChNy/t61/LeVbpmv+cqo35+xTMoGNSKQktC+dKVQRdkoyL4
         KD5i+ZhmDvFTA03vVSRxcCS7olw+bReX7KGSiwUX+gAqdOjXfCzM7BFzTiALfGhVxV5w
         EK/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        fh=oK/6MkgBsmYyuHvTiRn5HIQURXVPxF/23vMB78h/iqo=;
        b=rw68HNqzr3DPRc3CZGieSXNAu6Mpt4waWdniABt/q1UvU1gN+LWdHdZFHfeVQ2+jDa
         4zO6D6Cp5gAFKyDfsoWbXbwQI8Nmu/OqoHb5JKCe7Lxk4Mhr1zeZC0azcGcYCQBTH+5b
         AvdnEPteK2OoxXAcLn3fjBkzBpL2RIsv7INgBdf37O+QCE6MwOpxNLMExHrsuJlMFRu0
         9EGL8WSX8niCgUrME8DPBbpczBG8cCFFXE1o7SkHesj45A9sXs4anVzMo78EXTM6WQ+C
         VQSDbkvhad4aixhqPfM888FujYOQiEL0ME6uuoXiWm7oc3I6v0Me3XINR/R6P8vprLLk
         J8sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996198; x=1798600998; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=XIWldwYaJBxO5V1zBMTOPx97t18UgvAK8iC3PRx0OP9W5rBsy07idgonl808M+ha9p
         Km+gm4KR+5gMhjbl+hE9SRx3Leqjgv2KZFVSbrFDOukq76cJodUUvNNMP9CxafXFrShT
         gUcSfNV219fw+WXmFbsO9LIqhnZXVbd2bRNoYDsXePyNevqkiXk77fEtajQ6bkZ1dUwg
         X2/gtWQfHHXa6N+ZODRwCl4EpNrO6hx6ZnVFqwYsthvBUFRLOw7zfTVEiWmuXwnED2Qv
         ZU2Y8yYwWJi5PwwiiyYKrsEi3tbAZD1nrEEwCbfOBIRRkG5MbjaYJwbGFPH0sE7XNNtN
         55eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996198; x=1798600998;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=jssiTUmTrjw4tBMsJIC6o0hDleSqLhtMBnMU9ONvNtNt9jigJUIOgj+20PmSRIDhfw
         aUmSQaDvidKgblIqQAQ7+N8MdkgGmv6wOfg7dpxAuQGzmqo7/3a8K73xfR9pEgPqeA/G
         rpXpmm06JlBqM0xfBuDXksWvzCQOTjVJRH7/MdGbKWoAShYfLOt5nL8K+M7Xvum66/XP
         w3PwkTJC5sIenZm/c6B/VlQtCVKNbK2tPqmdki/2Ohym0XN0L5hllPSR6TNNmCAbyp2M
         8sihvXei+hpDDqq5DxsmdqIgZETblE3B1Z82wJTeuq7JPoIZaonBRic9ciRcsPHot3Yp
         Kfng==
X-Forwarded-Encrypted: i=1; AL+hErFxiMKKYKg5RWP2BOmCdFBpGSDpFXgjS98Gp+bVvxbM5422e0FCfZbAtAVaLFvduRkkXiukopg3R0/Ynr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRG9aH/WHkMwW8AATDh8uvAiaGwkWm9VR1PrRnZH97LTuo4Q2a
	U+FSsV2/W0aWBeUxCt9T+7UfX7N11vXrNJZXOZacc03FvXhP6oIY0v+US0dtQaHK360m/NfGYdx
	t3aUsKNuST8cC3WUfLLLzxnVXQpTRAF4=
X-Gm-Gg: AZFdTZfWs2Xrt2eAByj2ln77xqCUwDYaRXeTfVVmtYOokSJ49lBdhYVxvaDfhmUywjS
	zqKSlh5m+3T5RWOO5mQFQVVfSITS5+Qs/ps8Qil4sA5IhXhlxkPa/ovJ4lMOOHHwUbOMpYbYRij
	OcWUbw9jIU3g1bq1LOAE8gXU0zzYmWfsEXqGkn35One38NSvxt9B/CwJgEanfgt/mPst3PA1P0J
	Pc+YLEFHx/Rl3XSBU2iuDfboQnWrcL5fZvs7VholwYHggWvck+1Weqv5Y55N/NLQ5NR3Z3Lkd+u
	o1YetX2Yj5si1RvbYEfj6boY0hcUmBXa5vaBORn2Mro0cRxCmY5GfaBqRiJ3MDwsE8EJhuBCn3e
	t2x3m9eF6OSxfhROMSHvgrZ2zXdVf+EHqRuTglAoX4U63Wv+laroXTP88QhRZgaiAlutTv40ilp
	ixmBr1bFcSJlnPNIIMUUd4BnN2WT6HV/x0jXqa1aGce0ba2lT2Kobz+21hp9Wqt1Y8ci5wXntyN
	E3H75Pfomoz41dshg9SlY63UwWE+G8fkWElnaZVUKU=
X-Received: by 2002:a05:690e:47ce:20b0:680:c374:8ea3 with SMTP id
 956f58d0204a3-6820e997cd6mr1107453d50.4.1797996197761; Tue, 22 Dec 2026
 19:23:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 21:23:16 -0600
In-Reply-To: <ayqae2076puN6E8q@ashevche-desk.local>
References: <20261222111101.389-1-luob87709@gmail.com> <ayqae2076puN6E8q@ashevche-desk.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Tue, 22 Dec 2026 21:23:16 -0600
X-Gm-Features: Aa3M54rR_ZUbJI5aM2-O53xQLtaJAEHMPgCWw1NT7lJzpd19-Mzm44Slw-POj1Q
Message-ID: <CALa7h7EH85YCS8jvWZGapHv2Dap0OouE7OY82sMvMnvsj2W-xg@mail.gmail.com>
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with info_exist_lock
To: Andy Shevchenko <andriy.shevchenko@intel.com>, luob87709@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 05:42:51PM +0200, Andy Shevchenko wrote:
> Write message yourself, use AI only for the translations and may be fixing
> style mistakes.

Fair point, sorry about the wording. I'll rewrite the commit message
myself and keep it short if a v2 is needed.

> Also have you checked if any similar fixes have been already sent to
> the mailing list earlier?

Yes, I searched lore.kernel.org/linux-iio before sending. The recent
info_exist_lock fixes I found were for iio_disable_all_buffers() and
inkern.c (fwnode_xlate and iio_read_channel_label), and none touched
iio_buffer_flush_hwfifo(). The bug is still present on fixes-togreg
and testing as well.

Thanks,
Bin
