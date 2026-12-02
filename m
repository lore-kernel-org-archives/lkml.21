Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251706;
	b=LivthZiSNXzirx5dUInUQ6U0XJNO5I+Wie5opIMOreeMcfiL6WsCAQp4PF69enzObGkh
	 I+NO8jcEqDHN9Ec1MhJ/famL5Dv/BsheR5dAEfsGftqPV2oiMvskNCni9Gf+aLZMOQ9tT
	 5t7Zq46QG37/w3gBRD/LnDlJzhN/MlUqNMmyTTZFCWbEVuiGjBbh/sYlBw1JmnGIxIfWy
	 JwMUa8UMzCCtPEXHu6qd2UUpWoRBo3SI0rJDtV4OY2PX5glugiFiWbvHDlpaFP3rqw1Nj
	 bJ+jiNITZ5aYSD89la+RDw2RmWWY2GKH/o3CkJmFMUfTTA2idDqivdAitoFGQfBpPfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
	b=nns0JeSRKdAuiHbnNn2DRGIAZAZ2F7AMoF1fiP9fA4DStIU8F0eoewqzLTLlr94YuwsR
	 UdmLRy3Nh7ti2Ye7Emv9bpUeQ8Pu+o79YU/cmZ9fBDGEGhc6AsX08St37mOVw3DUpaGfU
	 CvR45p94tFTVETccPXlsFY0MJe01rZ/D08I8Z7XRBSbHZSJoFHMoab/H7Jw9no1QtBJtP
	 6xtG5P6raiejP8i4xeUOA/62hKvNM59/nSxbrh/zTYPAdUfXW2S8a7d1QVvEg2ePLuHpn
	 xjtGNDWk6ftwUbQ11S1vFguejtSfJggp6zd65m+6LyVY0zmL90v8vD9FGO3/hNVr8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I7PNzECo;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68A4606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68A4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I7PNzECo
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5e346b658so13041797b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251705; x=1796856505; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=I7PNzECoBLZmiOcJJhWc6RAwSU19ix6Enp1fTY38mbwNXMVcsrEAGhtuG+eYSwq5XM
         kn6T+JzEVcqPJkrNs47nK5nSfXWPfpEyFNIMsLeBeLY3UpMi2p1pS8I2RfcOHH+PgISh
         SnFZ9qrqm4s+FU+AW94Yc8C4GMFJAahJaFDas=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251705; x=1796856505;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=VGafffAfxxR5ZnAZ11CZemCG1GHgGDmVfMJMQ651T6GeSTFMyns6WIDYnQHu11Jjn+
         xfGpsU/SCqdBnaYrdxYD+r0TPLfx/akDsEEMIub0aBlLyI+PO2fm5zJt/kAhJYj19I1o
         K0trR7yQoqKCmlj301HmLVk0IoH2I1R3sV/teYXEj7RZ1O+9PckdRer5Jc4xSwI5zpKr
         u47Ke2HC9WxDcOxOkyAIiwdIriLkr8FpeCdZCk/Hnmi4bcyo9bOXJtVjiZVh6GSLNsCN
         7IG0GDFGBvnGTV0hDNUlpm3Y5nd2/azCe4enNEUA0f4q8fNzMsRed8hi/sjrRen+wqEb
         p95w==
X-Forwarded-Encrypted: i=1; AL+hErF2pxETLn03ven6rh1DqdzRqm9Zv5BJe+EartCj5jeKwLiXUMFfTSxFCt1JEwUA6Mo7no3fgs+FPZ12PK8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fkd8qhOZYLsD1Qz6wrFQQl7Xda29t52t4m1zLEgb/L0Pbmcqd
	O88FBej+LZc5E/rjj4jX30NQFd0DBDezNd3czsYuJ1FgY174766Hj+wZP5ej0Ewlc80=
X-Gm-Gg: AZFdTZfcDXfB2irFmofapQblyI+G5b59W0+8c+E3vVKbALk9PMWwl9pMDwPP7SCfxpu
	lZUS4ON0PhOe3/wnVRcTTFUp/dS2cI0e9Hi/9uRbM6eQq0abdAOMEVAb69+st+2UnenTSXKHbLN
	KyE2HRltushy+eqw4zbhLlO+VZVrCH8n4pG++qfvsGfhA+VaSnaa+WKe7FKdCvWqDwNqjTev499
	p+HY1K3ri0vBNvHyiojrKU5VrwT5n0ZE7mpVG03dE0cGAQTup5Db1kiPEo3p0+O4198bievNzZT
	o5JDt1Ix2CA5mzFOWwA2N010vE9RYGdqfPgCIn6k5n3tCLYRgwOFzh1xWcEwVojqgNXFkYAAX9+
	I5Mtbjxj9P292PcGfoFKCitp/WTKIahHzPAkhQrGJqu2JGcNv1xTposV0ZFZMKBEeFjzULv5WLo
	Vcrh4vRIenAC/buf/KFDz7+f+I5DnOu5ny+h729M3kF92CvyYJuSP92umrm0hAOHnH5e0t5kZVp
	+YxCiyRr0sBQGv1JvHJlTiO2AFuoaWxsEqj2ND9os4fKQfmx7bp6qCtjHuUXrGO28GlhEARWtZ0
	g+w57adjp1L8Zbl7QiBvhgZkfXrGhO6tDRv0hsQgMdhEem6Yqc9eGK3nrZcE0/BYljO5EknwA3p
	mquj2ZgSgnbQYYxcqpKQ8DNpxigqUPxHtTQwHInGmRjAbILz4BUWsQ0oAPbLgqTCWcDJKc0zo2H
	C5bQPSpsQTHyvrV548+f2i+cEYBZGNmKaBti+HgtmWryd2i1mRimh0H4q1OILnkjdviwEGp9kVa
	gKAA81jzaSBK5oZDeky8RM=
X-Received: by 2002:a05:690c:6806:b0:8b0:e479:6872 with SMTP id 00721157ae682-8b52043a564mr203332587b3.17.1796251704944;
        Wed, 02 Dec 2026 14:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm165550707b3.37.2026.12.02.14.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:48:23 -0800 (PST)
Date: Wed, 02 Dec 2026 14:48:21 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com,
	the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
In-Reply-To: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
	<CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Message-ID: <axCgNQE5y6jFX8JT@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Marco,

Marco Elver writes:
>Having pondered this a bit longer, I'm quite split on what to do. One
>option is to leave as-is, but does knowing it's constrained by EXPERT
>cover the case you were worried about?

Hmm, let me think a bit more about this. I agree with you and Peter that
losing x86 build and test coverage of those paths is a real cost for the
architectures that keep the option.

Thanks for reviewing all the versions. Let me get back on this once I
understand a bit more about under what conditions this was set, and why
some tiers are using this. But for now feel free to consider this not
needed to worry about :-)

Thanks!

Chris
