Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765900;
	b=kp48zMIy+pbaGVZ23GLI3LYHL2c0FHrM0Qi9C6TA3dHDt0DHVHglbOY+OLgYBeeO+rFl
	 sgRElbGKisUpjSuZMKH/zV85p1J9rONObX386EBeILxIdSYDMV2NsGTD0M7hhl/DeJw3I
	 mkhARr5aLBfuTkR36kCQPb1X1AtGuYGp3CeeqhKmLd5LDo/hmqSHsW/xzBWjZs9MgXNYt
	 EGJxdnkZzAgOsKBYihcNSK5Ur8x/IFfXOlGIoWGZ0ZLtJ/Kbo+U3jd0sA19CwsJ7WrXOc
	 r0DV9hAX0RkjjspYHXGG+Jt8kM0sAH6fY1D2XD9ZNVW3Pqr3jJ3Kd+oJ0/9Y4o17H0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
	b=PY3fkGO03Jjbgcpnok7DpfHTJYEsW6iffn8mVE+X6GQB5Cu8qgmRZbsaBf/CpKtAdAFF
	 dfrlxPQsG6ZCw2ywC6201ZxF2JgFWvAl7oH3ucirJ0BDDqkO3hfInxuPLF7YlwaTWzJk6
	 stpj2BHq5stv0GKc+P6HMwdvmm3f0wqzUkFWwR/N1awMZvOVCO2Yj/QvNNhU1BOZrK01/
	 6+4jrgRuFqq5NtrZxE6QR9Tdlsi2BWnaUpuKoaxg/p3x6JwUrhz7Re1BLpHf9thv7FL0o
	 CSwF56bhhNGjoVfdKJ6X8ZznhLntnsV9jJvlKe0o5fDDKCfYGfVXbXWTnLyug1EH43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OTeNS6da;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3865A60A261F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3865A60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OTeNS6da
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5981c4834so777637b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765899; x=1797370699; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=OTeNS6da9mPFkEz7/+qDpaAY6z+tUjTqDRV4+u7j7TJ4gQRKBZBUcaF1QBQgaJxtpv
         ZASi9zhIjbqk5myRaI4qwHtHEUoD1U3abef9McAvw6tKYs9uyVS+9LwVcDWWqGvNED5m
         kzyXm9dQeUu93/3xV7KjA9iab1h4xhRhYuueY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765899; x=1797370699;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=HH6XDLu/6mUkbGe4BQObakWNIa3CMJ5pa9JB2G7efobSM/zLVEk6ubI+Vm1DDiEejs
         M9jnRoPH0oweyMlx8E4SoUwSXHMT9AD7G0b2qK+9TOn65a+OJGZ3WHMGt0v79YizZ+DW
         GBgtY5IBSh3yBO4NvJFbFlWHmtjfUeaVbkKYa8j3tKRWJSv9X8DMgPGhxfgp9vrI5Wcm
         4scD+L0i6DbxlsJVTTHggeoGaOTXXRCWpPMr9YwCljp91q3C0+lvqDh5tzZiisYlkcQd
         6bEgwnJheIioWkX3M6r8uaXwnIe6QrNoB2nBW7qHdGvDZ92AOfboawGqIGw2wLk7Xm7w
         Olrw==
X-Forwarded-Encrypted: i=1; AL+hErF0mq0MQtZnkUHjpGd3OnAylSN3zotxaSeeUnxCUhDmpKgknau8bVRcA12MCYBRv+QIM+aPGlERCM2YExI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJK3UkeRk3CvmYkNodAVTdOpljd7nP8MhPSVrpnrTjk140vHz6
	KKzD203tLLU9znBa3Mz4B8j6gxPzsE7SjNO93Pc5pyRTh2CKZdAUSukEbq4fpxHkMd4=
X-Gm-Gg: AZFdTZeFIKRVHzaF/kug7590jpUl707rQRaJ4A2VQoqYBA1i+xlZ7CV5EB9QiL2rOIi
	u8v7Tp/KcT7EIOr9HGpqi80+5jEWrple5j3FlIUzPDvdaDNOonnRPTysBoKwWXutTzus62bza4/
	dBibciLR2FBbP+wN0e5Q8QTQYuWfkvZ6Khj79QQAwqYR9QIuVnjwH/EnWkL1lOJUov5uiAAG7tA
	t8oLmhwAHGgtbFAgcyrFkjfHkonAjBRoBsgdrOWp7UWgSnRwawjWIa5Vl4dCWynx3k+mm+MSK4I
	qdTa+V6VIl2T1+RXrY+Gk9s0tAOLhusu629NGgNRLZNK07FfvrElvlHhQencTuRe450TOho6cht
	iRh7JkCEQZartr5n8y+zjCrib/7C6pbcR2U7JQrO+FUMEPfODqUGJ2rcG3eL+chFJ7OKWwqTKs3
	IBR8mCL4sywLKxD0xwMjTM+APU55msZgIflo6P5Ch4re8M1m/pXitA4aoifRkTSuQimJiTRprRg
	JMLbDpx986vQT1HYsN7zE11sGXaPNyqMZpBTnpspt9ieV5tWzidffOvBCtqqh/etkrhrLdE2PI2
	m9y0n5cnFWewBrrzbBtrWtT9aYqWXWTC6Cd6rZKZ7iZFBUqZuIVyowTGYuuqBmJYoTDLso2+XOV
	0AOuRHISqgMl9+DgHX6qWuzIk2L4Kc6iuDePZ0os/ANN75HYdGE5r3z1ZTO8eIN9RWdzAX/7jSZ
	cRG8V1ocfDJvhJTP5zLIU14cXx+26dACaJ3841NAtJdASRFsFw65XM2YQYJnoDs+c+QlzB7IwQM
	mbuY1wBT66T5CrWJbs=
X-Received: by 2002:a05:690c:6d84:b0:8b3:500a:99e4 with SMTP id 00721157ae682-8b735a43981mr3527747b3.16.1796765899193;
        Tue, 08 Dec 2026 13:38:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm1573417b3.16.2026.12.08.13.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:17 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
In-Reply-To: <axddnIkRAqLNROH-@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
 <axddnIkRAqLNROH-@fedora>
Message-ID: <axh4x0v09kkbZT4C@chrisdown.name>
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

Hi Baoquan,

Baoquan He writes:
>Wondering if above paragraph should be put into cover letter or
>somewhere else.

Sure, I'll move it to the cover letter in v3.

>The patch is good though, it adds back a corner case of the fixed base
>behaviour. I am also thinking if only patch 2 is good enough to unify
>the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
>I don't oppose patch 1, and will see if there's convincing reason added
>to make it necessary.

The main reason is that it's a regression for x86 users. Up to v6.6,
x86's reserve_crashkernel() asked memblock for 1M alignment when given an
offset, and only used CRASH_ALIGN when it searched for a region itself.
So a command line like crashkernel=256M@1000M that worked for years stops
reserving anything once the machine moves past v6.6. With only patch 2
they would at least be told why, but they'd still have to go and change
their config.

arm64, riscv and loongarch already used their CRASH_ALIGN for an explicit
offset before they moved to the generic code, so x86 is the only one
where the conversion changed which offsets are accepted. In that sense
patch 1 keeps each architecture where it was, rather than giving x86
something special. As far as I can see the 16M for an explicit offset
wasn't discussed when x86 was converted, but please do tell me if there's
context I'm missing here.

I'll put this in the commit message for v3.

Thanks!

Chris
