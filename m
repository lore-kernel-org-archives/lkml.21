Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238988;
	b=a265JAEHBatPlBlZkggJ+f1yqW8KboiOXGQk4XMeSFY/NyeMoo2O0WGtX0wZFgOw3FS9
	 MkI1k8Slcg8o/Vl/ueviyQkxTby4DP4RDA+S96HJhRm6spVbo0XYv6/k2hsBE2rNTENH/
	 2ysIDPcBkogoCd/ICGXFv62KVUX0lV62qvlImCXLAuqI1pWZAsLjkUHwN/QVnXbeamnD/
	 41nukzw529xiv82TADJU08wOX7byO8U2oTQhRzTpGxPmr2rmdLReHL/sDN04wcLxqCvwY
	 Tgw1Vsmu/VAzHmr81Q8S/mDmCXUWWsfAN7BzPi5u2bXxWM8T2gsR+e0rZGarS4D9zDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
	b=ShxylFt3kyvNcjJXqUsHZbAOVVZJYkOxEkZpV/amvm4iMv1UoawnxQikUocmAHwh5ugA
	 3X/UE35ksdbdHiYrAAPky0qtKirnOtjkfzLtg0PFeVmR1FJtIV+jF9/bCzV6v9poklGGN
	 xAknoEaFYPINrqEU+JTpPcbgfcjRwFRf9msXV7G4ZRr9koyQm4MFfCffWC7/Dz8KWQvB8
	 uR757sVOs2FPwXMPnaCDkuOBKWMm2GOivSqjiu+gpZNJxOQfVMUNpeHWSSi+yJ5pdbB9Q
	 NMMsspZHa7L02/bn5A9NUuEIaRos9B/sXgAdWQAciS9tbQxACOK74gcds31xVy0XeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db+izL9L;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0979D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0979D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db+izL9L
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2324041b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238987; x=1797843787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
        b=db+izL9L9E9fT1xYj7ZujR1jQ4XYa8GwSXXZyU8sB5zOeCTTYRcsU8a2Urn9s98qj4
         IeRxi5dnJ7cR2zABXXKH0OtntuRUUl09kXMVdhzQC6aROud0UnmkeiiB+2c82S0BvEz8
         h+paKoXwAgHv3+nys7SEKRROmIp0U/hBvQvGmzXKxvCuE10vXZe1VqMzLLRowYaZlGu5
         eSJVFnz8jrU93if/yob+T7873UkttA4nbRX4fcqRfRNjd+7GxbxaaO/OMB6FcO1kUPpe
         43r06wuHb0USLxpZIwMJc/v18s3CORu9r+Dzw/zSbTl7HypxiqM9RXc1qpjTGy4Drmam
         juDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238987; x=1797843787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
        b=p8Wk6Pokq/gsK7OHh18IOu+MH9w+hfiva9VdKevoiUxnuhyepEdC708TloUPAjUXe3
         soyFhVGGPVjQK8W44N777j0Y1iNuvLcdhsNK6ikDLtAWXwtKg0BjCQF2UNRRZK3i3Nda
         /WpAmUUaezpDSB1q2u1NeS6hC7CelOY+y5VcY+ybjfD0o9hN8GMqYVAWhSs6fOuBkD9A
         2AAKnssnb3pnE+bXRtREzxYU89Lj+8vNlhje3VbGK7QARja8v7pLh3+yPbMW9wFTbDnw
         XnNvNIpcNSdx2E51qEHr3AfZ+QuHHv34H7btpIOmV2mAY9Cde91mw5kryzyrtabtyPPr
         NROw==
X-Forwarded-Encrypted: i=1; AL+hErEQALoEM0dwFw5Lg/VVDtM1Z1D5ym5dNvBFYJyG52BHfjV3rMD5SaCufABJRBWZowha4ur4nkHyS418/U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuTV5fxogWTtxwK+PigqCv2GKmu2ukLbb5uweuolB1eDbMnU/g
	AgvmFT+5Znfwam/g8A6BW6BqffmgvLF5QpH+8j9dygyucb78orsysgPh
X-Gm-Gg: AZFdTZdcskNUGCBjmqyDuZIo0RskQN6VKaAEVHA0CPSTubEkyG2eidrPUyZl176POYG
	VB1Jd4xJ32c2r9UvjcE43cKIVcSi4XNdtvYXdIezCr/01UOCVUR+Ey9Fde3luMNcFFDqSNCOzCT
	0FxgeD+Bz9XbT4PVptozPG/WdV7RyHSXotM3QReH72KctSfphilBPJ9pLZ4nByFtVLXaHFGsINq
	2bW8/Cz8aNRIGVifhupnjNCnsl4jw1aQSu47csprN6lDEbpY4WA2arNsiYvIrgYxn1aTzmUNVDg
	2uuMmHRwuLMVd01PciLZ8+45d6IszcvJn91TpKWpn4y43l/fyMukkIBXZsF+apNmK5cWJIUJS2D
	mIpatSyGaKp4sKt8IPWCJclayqZ4UrCOobjgQIG+gsUnKz7bAD+LZIrWhP9ERQSVPM8xCFmFhae
	E2ezZAjjK4IXeiXSXu+aNGBDJrGUfGCZVnU/+Mlt8QOY313qfRQ8v2B4ksTV2oqjnLoVh4B0yj8
	lR62RjuGLaycLs75Br9U1im8I3ys6H6SjUsJ2MkiXRvuNLldUs19LpPQz8HWwXS2MMQn5WlIyl8
	vpCi7t42V1L+zTmW5MckfyFMNt0EItltPRIe10+u5FuLoi8vmhOKKCipaHWCJb4ZZdI2hd0PvbE
	r/BJwy3/LF6MMVF52LA35D8ot5GDBT/LBT/G3sJbjl5fRg5gHe+Z8u2zVaSmVutO2Kd/yK3N1EL
	GJvNpa
X-Received: by 2002:a05:6a00:2389:b0:8e1:af82:d3c6 with SMTP id d2e1a72fcca58-8e9e9eeb747mr3963852b3a.23.1797238987147;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad725sm2991981b3a.20.2026.12.14.01.03.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:03:06 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: bot+bpf-ci@kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	martin.lau@kernel.org,
	mason@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next] bpf: Account the map owner allocation to its caller
Date: Mon, 14 Dec 2026 14:32:57 +0530
Message-ID: <20261214090257.30514-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org>
References: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 05:01:42AM +0000, bot+bpf-ci@kernel.org wrote:
> This isn't a bug, but could the paragraph about compiling bpf.h on its own
> be clarified or dropped, since the allocinfo output already shows the
> mis-attribution?

It is there because Documentation/process/maintainer-netdev.rst asks bug
fixes to say how the issue was found and how it was confirmed. If a v2 is
needed I can shorten it to one sentence or drop it, whichever the
maintainers prefer.

> Also, the Fixes: and other tags directly follow the body without a blank
> line separating them.

The patch as posted has a blank line before Fixes: (after "The BPF
selftests were not run."), so I think this one is a misread.
