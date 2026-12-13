Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188368;
	b=tMM26BJTm+hwymU7k5kNs8Bv302CsRHOsCgJjKrnE25/HYXMC59TUqjMLxWvXu0di4wS
	 aD3KS8QMbqdRGYQq8EH+0Qtv7h6Y2luXf+EejchWDHJXrAfvxtEUD4FSDk6tHGQAUVcJK
	 2h2Nd2EcU2WlWBxFFDjI/yf1lnOkQMuMOoK7+z9+H/GNnwfq5q5doo1au7sOPrS3N6e+l
	 C8p7oTaYGJwcf5y+K7jC2VLZ4tZkWZdznt/M7LDBs7bwQa4eAdIdczO+mCJY24kjLWXks
	 9T1t4iFH10ULi3mKjyyEAtmH37zDCC2HQHLAIo56vcvsIMtmRY6Mg7VNxi3VSzvanaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
	b=PxKGiSajHhhqpipR7Tipb02qUhUaIZZyyqTSLGf4ydpxckpIMzw/GzllnD4bAM39t+Bk
	 /EiIw9VQjg+BBUVJVSNYh4LnKOclMSWqdlcGrT3JUJNizXRVsiNUzpl8mO5tGmiLf6kvL
	 DcGxGhj8UjirMZEyVEken71XQ3rfwaTBlgC631wsl5i5twHDAkyTLwrBQrKlQhQlkVPdE
	 jB+D9NwMIKVtKi3hGnEj5wubguppr9ZTWTgIy5CgiLTdWynR2pA4bWQ+Qyk1YkmCmhBFc
	 9cbMfPX1A5Yq+xmFLHSIn/rQSEaDRmXDaeDb46VvI/dxWu4IggyzhEVNZNwQBxhttXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLZ3MWc;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03894606A331
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03894606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLZ3MWc
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1546964f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188366; x=1797793166; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
        b=DdLZ3MWcdrmw0lOmfF5yCvsm4E3pAsAlu4OCbBVk92hgB2kPApqAvyQqCpAd09IdSC
         1LXlDb0gI7hAQLejpLYrBw9OqDkXWS3iFa7FshM1hbdeTTwe+nlvntg6AnJuyqBiOxM9
         ltls9y/hOZT6MxDoC+wz+WnMql/yALT01us1VBebChkgST7ndFCdH5bV3GXtaC9cbMDj
         sbOcrxbaNsvKRo4ZrrEizAKiUQEGh4TW5JN7YYB3elIA/SZjS6IwJDQAK0D3+4vyDHc5
         UQrSiEgHBRFU7vRqEJ7u6VWRsWb02/BiygpraqyDl17QDhs9S2YYk2cN2qIVayAWEPP7
         940w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188366; x=1797793166;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
        b=htu9NZ88dYM6AppGk159dZ1NEL3GvS0izt7Nrn15m3TOlet3fZQUSlrauWCqJdGcAz
         5T9n+vwFmH4kJMaeHpMtBjlqZYktKeG9GQOEVvZFKQW4RxZ9nLzf8lDp6rfImFtJqtVu
         aleRDYNZbU/y24dlfc+28Y/BEFvvWzKcej3OXUq/mDQ38Ad5BV3do1PEROi8xGul0n2G
         N64Uz3ZZFyGH1NBnsibNjsSbTWqFSDsrjvql0RiZFPhEzXhGd+p3meODlag7Bub6Y++o
         /gqh8yBUmwPs1n5uLZ8XbuRQLdj0xZEGZEGBqa7l33rhkhJ+F2m3WzvzJuD7flFperGp
         gq4w==
X-Forwarded-Encrypted: i=1; AL+hErFdykGBdG6gwInyzl9MQWlw7g7tVyjDvD7nwpAcRTLuA5Fa4ECnCIMiWe+TgAKdg/z6AUIhPZDWVtn/fqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M27yrPR6cVXDokV/GXmAC1rf/vHenCirlf+6OhcJ2cPfJEg+S
	kFqMGyAD1o4qDm0mIKB4yAdvnAtmH2IX7XGOmarBe074MXAFWZOdEXlZ
X-Gm-Gg: AZFdTZeJDPfFEOEmgZJiE4hUynnDg6mFue9zg71xRRAw0A25xTqhDPNvpeJu7PuNLAL
	RZUjVEeJgkVkGEIydOCcArntkHiwo3tGHoeG17JXp6PnYR+X2nK+q5Tyv4u2Qii0R31z3JiXSF1
	kytHAsmBPJLBOQIFUvFv+Xx6RtcVYt1kJookcv54k0lHIxG6wOddQuMc5I6T1nkgzrL8G+3/M0A
	nb7JIzkfGmpBx+NCeGKyb0SxXoVyqnXhy2qMUX8Gq7GP2xxbQiT/lMTu7hSK0Y/TgpI4ZJzR8Pd
	w+IEJKMjYWzodv8BEXp1RiCnX6rIcR424yLnD98WvOXt0reXVJUriMuPZ83+C3L/eN9/b2QeDKT
	bCKyj1GSdFwaWCmmsHMyHfelPUDrHeSZtguRnN4F34eP62bFkC/UYLPgxVW0wA6W3M7ff5GENtg
	e+uV68xdTO56QYOg5zkAlUUe93RnbL7OX0wBJ3oTxVqD1OKNtnAYOv/UdqUs2LvVqjfkf2l5Ci4
	PmeDfYJZUDAzgdpG+JWhhQq+bYShLMi49a3y2y4Na3KS1wJnV21Sbw/nOLh2Of8AoLRArsa++Iw
	0L5K+Br4386+KlhJx35nuAbM2DfE6F+6UD92zaLjcwIZX/Y=
X-Received: by 2002:a05:600c:3c89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc34d7db05mr87243315e9.24.1797188366288;
        Sun, 13 Dec 2026 10:59:26 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm205143825e9.2.2026.12.13.10.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:59:25 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>, Yangbo Lu <yangbo.lu@nxp.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
Date: Sun, 13 Dec 2026 21:59:25 +0300
Message-ID: <179718836516.57444.7265330551565884359@gmail.com>
In-Reply-To: <179717477469.3294.14679036407955328105@kernel.org>
References: <20261213150739.916-1-kerem300yt@gmail.com>
 <179717477469.3294.14679036407955328105@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 13 Dec 2026 15:12:54 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

- Discovery: Found via LLM-assisted code inspection of
  drivers/ptp/ptp_sysfs.c while auditing n_vclocks / max_vclocks locking.

- Runtime status: Theoretical (the unlocked read / TOCTOU race was not
  triggered with KCSAN at runtime). The fix was tested in QEMU/KVM on
  linux-next (CONFIG_PROVE_LOCKING=y, CONFIG_PTP_1588_CLOCK_KVM=y) under
  a 4-thread concurrent max_vclocks sysfs read/write stress test (1200
  operations) with zero errors and zero lockdep warnings.

If a v2 is needed for other reasons, I will include this information in
the commit message.
