Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058018;
	b=qjWgoLJb7DzH/x0ueb0hjYyR+xd0yIfxwSwJFPpk20NX/shy9v1q5KhFk9EQxHHULbwM
	 Mcrq7srE8QVF7S7wbDe62hQ2oefbZATTcsFsIlYapBq2GDTJJJ7pYT+kNwoA8QXZXyqAD
	 8AUJzVvvWLCL2wkK4W7fJTsj+Ofw2R2Ideko6MjhxHvArGqsHbueRFY4EvJ+8PCOc42tO
	 2UKO6Whu85+K2mo1mMn6h8sW1XPwkLErfyUDv7hoF71V3qdwH6ngDJ83tuzYePf4Niy0v
	 OJN3c9Ai7g5CI07rUaUVhQEYI0rkNmJCrJd9gCNWqxsGioZmJqn1t8eZ1fxXKgnYfyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
	b=JoCngqMv+IElDpf76UhifHNf00S+sq46AdbEALo3DOIN8z/1mHBZ76T55HgsG59cU9Iv
	 053e8ssrBldH+vYYOUSsSEhjh6ui/eTIkHiGORuBnUJHge1QdEGTfZlPsb1x5eg8Ok389
	 fktLtCH3DkKRxkdr1WgYB4JHqtGXOZGc3BGj874C39wNFodsOgyfEoLRcvdR50fPcGK0h
	 RKwSICVWOe5g4MAyvNFLVmwKFv8EDngV31cCHaI4nR8DfUjkre6JvT4jP9hMMwfxwKuQY
	 pKgdpo09LeFajJX0JiecH+8vHaJAHJso/iaPFhg9SUro/mpyH5x0rxVhiK46QkMUbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k95V5G8H;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5559606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k95V5G8H
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso16165565e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798058016; x=1798662816; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=k95V5G8HA4CNL+6YvFBPtO66AEk5vbGY3GqzpYnWiplF8UD7SVI6ACAQV71PwJe8vn
         SbIbDy81OpOMFaZaIeMgFvj2fSjNr9SUqAUoddrS3U3fV0Bi8UgSz8na6vf2fJSZbq+a
         p0uGKoo5ag0iNaLMkcvUv5zgwOZP9fAVTY5NM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058016; x=1798662816;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=dJCuLLQIhFORsZCrfyu7iDsWNFQJU/0z9estmzBXDyY3gfAX0HfJdMSfbUpW8PpuR4
         TCGDqjyOa0CYnNE14C93Vn6NOp5WoBsNRRDRLtV7lx01UHY+RsexpsekLaLCZ1dX75t+
         OX5jDStcfL5p23EAedOJaFbmO8EkzWhtJpBx2bkOSKA4wX9MjA0g2F1AVSiyY2VvEsFi
         t45AjBRZgw+e3RI4hpptnTY1yIP0iJaTBwTBgEMUfYiekAFoJ/G5o5JTlzlNhiYyCxDz
         fnker2ciDJjfca3kPPYn55/A61zsqh1YseP43DwRwZAiCddgslny90pEtFyfutt3eMxI
         4jNw==
X-Forwarded-Encrypted: i=1; AL+hErFRHBlNfkFvJnamotFSiOXdBPrJxp+neEB/LF5vlsAQeIqbhrVD3Skcu64nH9lJXzLYWAatg1W92NFmfEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6mWj2Cb/NXtv1m5zwfvstrL/gH6YdgNfJiGxq1xvOGkfCsGx3
	b6SO4CQ6xnUIO4B2Vxiy2azlC62Bj7dMsBZX9VEKeykLtfn1Q7dHUbJe/+bLnHjN7nw=
X-Gm-Gg: AZFdTZdLN711UKDsF3CKHJ64+QI0kgFK6ZjNGFcA3cmQgcmeY1p0BbiITsbXf9hIOoi
	y8ddBiooR3RePDHgWP+wzOMr9PEwYgRBg6fhmZfiOgacD6wvKgrpQc1T0tp0x/ZrwQvYGhf7x/c
	V8+niV4fgkwaIPUCdc6KjaBvzwLyQb1Hlw3c6aJqTn/sZvFjuiLyInb5tUZAqw6Bq2vbeAG29lk
	yHWZJFFEp1eQQ8z0svOZKaLj5YeiYXQIlXXG5LhGDciLl13h9FFyA6lr3tnNuR4pJiAe0pDdJ/T
	UWRLa4xb2CX6Cdt2JZhLwngpiSGm/SaiJvAQTxHrW0p/Cp/AvnnljX0199X+k46hWevMc4oHP/E
	85wvZfGqel3E86xES/sUE1URMA1KDEFFXWC9f3bjfHZyHmuCusgChHRc6eGl4xYkKy3tnYsLZVU
	oz+i1ZVwVQGk0LzYM9kC3tLuku/pe71pOqcm8T4v/K6+lQfYTjWev6AAyLYwVXFkkrZ8kEvWFyV
	u2p8Begvdkaytal5Q2aSfseESM4YKUOAJ8MEmsq1XiHlKAE9rzKTa4YWGN3y5t2m4MJ3xfwdZAZ
	MIUCG4OztqkLZ2LSRe9cr9NdC8HH5cf2o8JF35E+mNdb83C1uHPzLtW52MDgA8SBOgOiSeBqL3h
	ChVrwQIFZtRPPvcXk6l0DSGEq68JEDuy714GoLZ+YEsj4FWE4kdzDh4Lz605jVmI2dTYzDkBjtr
	FgIcanIQ6jS+Y5gw2aUSE7WRNhqQMZsgU6JEX1h3crrOQhk8t4EySIcqNdjj5j7taeUXyJH6ZD+
	x0AOhOz
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr123524945e9.27.1798058015954;
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm412610025e9.3.2026.12.23.12.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:33:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <aywwHKQjFVR8qOtN@chrisdown.name>
References: <20261222045005.1049317-1-longwei27@huawei.com>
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
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Long Wei,

Thanks, I've reproduced seals added after preserve going missing in the
next kernel, and have verified that this series fixes it.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
