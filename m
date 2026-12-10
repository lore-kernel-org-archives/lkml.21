Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938489;
	b=kIuVA9GrkoVCsI+cASL7yqsThcjCkFa3ooToGGoJM6DwYlAu5EAHQk3yzsyMNN3Pd9Ym
	 6KGoEPbA4CClVj5UxMBeiGnj5eXt8i0mI+DIPCFn++X2QoL+hMxeZKauO8FNL3jh+6wpJ
	 Voo5tFJsTexjCckKyjL4rXpMdeRj6KxvglXS1g2LH8n1oNYHXQGFz4XvzQQ6O9oer+0/q
	 FiY0gD2l3dzQNQmJWA7mhiHI66ZEiPG70L7JWr/4DFiCLAcIRSmxRLw1bQMD/WuOPy2NV
	 72QH6gLU7jPgPP//G5rfryiOocAuK7KdlNYV2qQqA18m05oGhNl9lzsPMB+b1bbqySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
	b=o4ZLyR6XKZv6C7FKAbci2bhQaLgizidYz1Ke7CfcdsA4vf3bDZnyaaERl0tCp4Y89cRE
	 lexxiQV8zEBqhlWhc24dRedG+Pl2mv73zntJH6zyIICujE7kwgfKVXBCliBg/tWPuSsoP
	 G3Y5LHFmfqIdJJhVFTBVz/x7ozeeDRTu/nXfathgHNX/B8P7kK9Ufg2olWaU1q3tmiMT8
	 IsJ9YDYgL6j+1PRFgDzdeHAZqC8vCukQ0eb8Kd4TlrefH6GzCtzvvxD/PzteO2PrKRKcZ
	 0DcWaHL6aq+SmSW7DSHe1X6drQxFJuJRuQFNG2ZM6rOKrZNLl9w5WHVnDOJufHR0BqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C13606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f146d5607aso18045ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938488; x=1797543288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=BD4yMBYQ+8XlzeVoFHAY3odRdNyhS5SRZV87DlvccafZ6Y5WNBh5JKhbhfR3MYoon4
         bK2H6irXZ+uYmKDmd3vFR/bUi5b2CIu+sBqM5/G6UbwUc9UctY0BJvCK1/TC/Cz71b3m
         eiGpQZK6LWKQVyAF4HG14GaDVu+67/tRzRCeC9oub95m8ZFBIqSktJj4sL753LOmpt9r
         itxZRyu/MAPn4sUs/G7XGnD1tzV/+GiCStRyIQUSfrlUeCJupvoRZKT9S0FJJjUnuhXc
         I5I1pfSawP7EsqdAYa6++pLZWL1MIrsM18c4Q/UfVmM1VqPtCbuh8ZEhgqgzraxwCpbk
         ULrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938488; x=1797543288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=F0CUHdV0gRuwAxUCYA4m7DTrR05XHS7kGtUG9Gx1BhJcEYSkeB5RC4Q6fmHWyUVpeR
         2QOkgSg31OKqcYj+JXqIklszNb+jiM9g1YxQUnY3gcJYFdkjgw4J1YBugLzDp8NXGTWo
         1O1yUXwrF1Zkk6fckGumCbomMPx0JyJstSW9OEITnQZPWnj2rHJCJVXYwVr7zjaPh+qy
         e9gRPng8iBbwnYhmyjhkJi0b9Btk7/UfSMf5fwT0CJNONcV0Tw6NA0My5g0REvHxU1+l
         5AnxuL8TsbbceT9DvqrZ74A4lvZcr1wHR/qNbTA7vUHcHiLs664MlzTJi7mRkfo50k19
         iwmg==
X-Forwarded-Encrypted: i=1; AL+hErFGow4IadyMEiah1/BQ8fAt9adny8D333EWuFrb75D49CEPgE6lpGlGPy6a6suQo5UtcK0oWd8zcwma1FY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPWEB85ckTcyPIhzyaySuI9bWIRkCjhwxvZvRo1jk50IvOTbOe
	/1QDcKrcEFynvfZqHgDWDDRxnzIXUahgayJWhwaNW5hZKWVTbDadaD4k5vx6WHdQCg==
X-Gm-Gg: AZFdTZcghAUPiCytXhj0933dZt9ObzNiOHN99xu/yBpjICm0E3TXsOP0JREbXXCkmOw
	ekJv69HUeoKSMI21aYyqMsAnoXDDFQV/I0X80j1gpHyl0Pb4N1e3XQt3a9XVbhE2R02LeYJM8kV
	o4XuIPMa6U69StShBCL37EyUiZKylBlueYu27+4QGtkpjsb+8tNSVb6DX/tlXjtmb4qA+W+qRjV
	hyBbhU62Iyom1N3n2xzPYWSjZ/bDttoDnV07LJBDuB93e1fzTdTbF8fs7BAGnSEoXjt1ZeblpUX
	D8Z61U7BKEuc69SxvLIT4+tRM4VOUs7JCdvGUt1iUks9SB70E3wwNvVbVAk0djPyFzDztQuBZJH
	+G8vGDlQ2mlnWetibrVgtMete0XKsP6RZd/sik0cLnlBQioPWh9+iIeF4R6l4eoQV7cb/Swed+C
	8MQmuGHDb74k2++3SPKW42p+I6Xq/yGeV6Ky4hFsEyQ3Y6fyi/IpQgc1QbIDjXgbOAcAcwg8HhY
	0+A3rVmG6kufLhqB3V74MJTP7pxPX96NUgoOg+3mFetBpXB8ndRxzMopM/iORDt0iXPSCerNc7M
	8cL+VMqZt/DkGq2c7GROa0ktWaZQkgRlNYVX3i5Jfudf1LUlwackB0sDEuE7WYiYGmZ9ZZ4deVL
	g3yH6UA6rFdkluc8piI6ft7QES01WoFINMdEGmFYrGsjGe9CT1tn/mG3j8zG/RAwYOSTlMibDR5
	835DFCx11eoCQ8QmrMUrr2ZztwPEH4W596X6EWtNZ/CJRtGEUGAFV068AUk38woI8omasLZp8EQ
	+ob3gW9zP8r3ONwlCs+OvSJpE34pNHr/iCUbLk=
X-Received: by 2002:a17:903:2443:b0:2f2:1120:ffbf with SMTP id d9443c01a7336-2f47ce3deefmr854915ad.2.1796938487822;
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc207f8asm323043a91.11.2026.12.10.13.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Date: Thu, 10 Dec 2026 21:34:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	FUJITA Tomonori <tomo@flapping.org>,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling
 zap_vma_range()
Message-ID: <axsa8zKq1Ic_uGUm@google.com>
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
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
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>

On Tue, Dec 01, 2026 at 10:19:27AM +0000, Alice Ryhl wrote:
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
> 
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
> 
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
> 
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tomo@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
