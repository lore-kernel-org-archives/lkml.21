Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790590;
	b=uc+yrko3XO+XcpYWzJ9G5PrSEKUSJ7ICjVGcK5nC/8LdInJ4Kss0DqgD73JmSGk7A2Z8
	 qg6L7BKl0wtzFcxbBWiCR3Dk8JPtMLNuUfXBsOD9xp1ncZE4E5xzYPrDI9Gp8mbk/wXD5
	 G06EB57QJF9yNsfurEe+b43jchSRKi5KGcX8jVSqCfLDDgk1d5bDGFKnF20LX364Ypx8g
	 m2Ygvio8qZHVxXHJwqxbMzUqKYygJFytIEw7N9+uANXWXSivfE+NNTznFrYTI5aFXEQYX
	 AHM+TG/KswDpGdZ5H7H/55RWDBssIiZOcT026ZCvbGrCQRyt78xaHpfZIi0pym+ym1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
	b=RixnOyiCDnFqWpz/sPgMF51pChj3S+Tnc7LEr8q5z3eikYm3OT88xhAUiqoGm3KHz7eM
	 mhyfAnQBHPwLLloWtYR0ScyKosRCS3Uu4vpBP3by1t6gTNF1JAiXVtccCVz+p2CREEL1c
	 ++Gwe5hrxQ3JjDDIUAnhuwK6p+anUYauoBmsnFuqzGMIrQw9yqG4NXbDcK/+TgUridPJh
	 OYzjRcvj3ccVDYIrlozNh7xF//2WWrwI/TXJBVfNDxbJaG49X98DAgxXg1/uENITpl59M
	 jWT0aXg/INFI5olcJy7WndBiUBJ6qVspvzWOZJKqSpaERmpt6KI9TybmHmlDaqMGRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1eOLbRT;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5DF606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1eOLbRT
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-722d0f567c5so1868551eaf.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790589; x=1798395389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=N1eOLbRTjpexFRjZQOERY/aXOKRayCj0BvUKq/mCeLCAT5BNnauwsE1Of3X6anum2y
         1xbByxskV6ndIZM7mb0PeusTiu++yM92rRUYJU0IMZGkFqDkS62MVRZ55OvpcwEf74Gg
         iqNV425YhKBZL0Kark1PiGwQUFQCw4fBCYCxcm2blnl8Z8vAhOJP7lWitDEftr+NoEaB
         MStWKHCX2SPA9YerWaekZymY0zsjVMzdVD9PR9Ejm67TEr6tmvQKNck5wVN7whDOU1Sk
         I/Zt88Z/kDRiNM8SoDBB36/EBge+8aPusgYm18BEJGLt/qI746mA2smGwvtoTTCI5y/9
         825A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790589; x=1798395389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jpTj3oJawDA2Ual0L0SrtGGSRKFrRj6IInVLS/q/Js=;
        b=OZq+3AbPr8DBiEoFSOeGMJEvClxMHhwMeQk9SPZaB4P0DonKhEwJw0FFztPpHvGSOv
         2tYIksnk/Vvzsa2yYqCIVbWnK+tUDMTfWodVu60HrbbsDkL/vLqQdxHXS2B1VX3NSMz9
         jQyC3OB7MVRWqSO4FInbld8yDs+ME6wtUof3MR9LmLMsLAtKezLya/nDYUAJXZQIs767
         pA7xc0lvd64bywoyROLOFzxf6rNYgkGHQRZUxO6sSSo0SteYJJf0qZMu9/XPZsE4M0Ws
         yf0GYLiEGWjU8FBvcDOJIdUpr1DSWf31/80X69MKPpKmTBWmgUin0nmCJRScHymT6VTy
         b64Q==
X-Forwarded-Encrypted: i=1; AL+hErEau9ROQvm/9XCFAYYZecb1AFVWqXLIZi7Yr8qn2uHij+zbw7gRdKShdLazovqIMaBeJwasWfJIa4rUMVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKWfyoeI4pxptvQFht7274wV9UvAKSze8kU8XmTbXBy3vYbB5r
	gd1hGEVUq1/K71JWIvrAhWPFBPuIzsY7pBwh7J7Am7Wkrkko0YtWoVwG
X-Gm-Gg: AZFdTZfiuI1gqMa0+bJbbsEq1DjUb2p9b2fnIl4Fi9LNrrcnm3f7d7M2HDOqTQdg/mJ
	4XFF0pS4z7yoKvo1PUe5MYBlOpkzl8j/an7vi7/q/aFPrzeQ5GIvdu+U8AIcMG1AKhGN1FZ/yZP
	pPXA4gxs4VkMGVN8sUK3kvb4wk/lZ/cRdcgCjrt1ry9LU7gtu5CFE8Ozos+KZYFc9BIb3Uw08qS
	qwSiDafXN8NfaMqN+jb0KuIymtxeEJXwAtITa9CPST5oCuglxeZjC2iKPNL2fc8zHMFix5z/s5O
	RdnlEzg7e31gF0giqRcZKh6wLIC9CiZmXiCe1xuuAVct2U4Z0ygu3aD/uNjW8gEo4Fw7nTwaHfA
	FjPd+hIEv9CudRxTe8AnYCCx3sOeJzoXc25xotLaBgOMdbU5I1QJ0ubX31qwJrv2NxzUA/H7sX8
	WtPV3a+MGtMpZ8IN/HZY6WB09I76gxvH3KPgHJ2E2FcT7zk6RYAzijW58R/leNIMmzGqs78W80W
	TUjXkaCbfZseXEfkSlSlNrK+seG2m4p7KfMBA/Rj2LNxIfdaIWz0UE9JzTTFfFBH6zr5G00WZF+
	45z8bnGer30rgxmRNYGNAFPXEja76Gaq8F5QtbIUljW867ajWnHH09hbeVAPSmpa+eeB9SfB2sk
	9l1MpcHAM3z8fy+Db99x7GcE=
X-Received: by 2002:a05:6820:f027:b0:70e:1dd8:6695 with SMTP id 006d021491bc7-72ec79b0ce3mr3698560eaf.37.1797790588946;
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm2761934a34.9.2026.12.20.10.16.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:16:28 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: David Laight <david.laight.linux@gmail.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Sun, 20 Dec 2026 19:16:21 +0100
Message-ID: <20261220181623.52440-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
References: <20261214203940.36943-1-od.bjerke@gmail.com> <undine-1797557814202219666-659d5b0ac99d2e2f@undined.local>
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

Hi Masami,

On Fri, 18 Dec 2026 10:36:54 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Thanks for reporting! However, I think there is a limitation to check this
> LDXR/STXR in the kernel. I'd rather like just documenting this limitation
> and improving the user space tool.

I see, thanks for looking into it. Without function boundaries, a check
in the kernel could only guess where a sequence starts and ends, so
documenting the limitation makes sense.

Odin
