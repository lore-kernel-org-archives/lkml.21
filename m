Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227271;
	b=1GMdsnDmqEv8i7sOREcfRmkdMNlfhE/IJnczhmPBU0EjmrIWKcAC9TqN6RTOcNfNFB0v
	 QyE1Vh2CVxCR3PRmkZU9+kQ2uCqyeVXsOx3UT9gHsC5CUsknYbxC19vaXR+LbRKhJq954
	 Y7JfAo4lxm3Ppq/LwgGSASH4XZYS4dG7snKkXknAHf7EjqzAlVTsyXWGG03YBZfPRaFPq
	 1+eytBQKGNzXZLJvmek6Tw8F1cC5JWGQ53sA+N6eAtzchFgo+K3yfiMfKHBkIyzCClb1c
	 hyqWDqkZxLB5+Tz7u6zW3AnfLPPJigvqrSER84q+uSJx1HEXbytF9pkWoQVMtVa+j5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
	b=TX2F5sSTqzbJR5jNn5OiUY+3ZzDNnFiOp7TPiaamaL7b8fu0+cmHnxw+hdXwNQEQ9YmP
	 kuuLcgkFt4wJALTOMDi+IZUhek6JdUzMQIGJyCgvMNKYVXb3xfAK0fsNf3MWipkAee1Em
	 BCQRS0sodR6l3peJpc0DbCO+3UAXxo0Fm+mH6tHK7mCgdzeucxaIxykCRbJv1EUWHNPrS
	 Lzpf3iHeXSoyPDeQ1haArCFcQQ0XANjhdQY7DMxF/awsj0qnqe2jrPxiva5ydSbKpTJMA
	 QekjAJQN4rpJQax34rEna88rDOmNCDJY8txv94HV9tNqd2Rxn7yIndEOQe7DJHYD8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22BB606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1167882b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797227270; x=1797832070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=X8DM9faK+2JfR9M7IwYr0I9zkHnsvXedjp9ZyAUHUop6AjxqkphD9H6072i6/GBraQ
         KWTtXPFga6XNh01gSaZ5dSmff5p6zQ8opvp/bxa+DCnzMoQj/1ehMrk0hoZtlVuAa63E
         TMJO25/z65wd6nV0DfpxFeTw9b1S756g4LMgtf/HAOFknEwVM384tJFvWksu7pBjaYY3
         DCT1HFRCA3oZQPlnmde9o0NivK/OrbzeKZWNQxlVX7unmRTfxBshNYGWgQhuwT3kzM2l
         fUd/L+W3cPzEo/zZviN2NyDKqbG9l2MK3PGavbKjbJktlPhVsjqCPt+OAxgVBiMJSLBB
         Jk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227270; x=1797832070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=uxPyzDA9ceZTlNDRyOOJwZkMV4BF7gtvfv4fM/L8F0/k2epVzo/JMlBDU93GyjK175
         vwa5gYN7aoZ/NOvQU0SqgWZsBtZljX0vHWb7fgxgrLTiLTBQszx6HBuoAYq7AOT8BmF6
         xToP9yoCDnifA6JhH86JzCQ8PVMigk8WTG1HdN0Oo1UQhqSmco31EpI0DYUDHem04JjX
         v/pD5FQ5eOUAwG9V8RexBsgHEGfYid3vscDaist9zI0bWqR5tM84EKDcNiSxUEalGodN
         c8CCJmUBamBlovoFdkLLPtjQGJtbxMJ61wClT01Jmn2YLqvatFpbpDy9u+nU7rAaSh9o
         PJWA==
X-Forwarded-Encrypted: i=1; AL+hErFAYjHZC6pDs3jKU5hR98pjod3sN2Sf+Hhhn9iJ1H37bezosdjNkuBL4XzziBKxPIlHhC3e7p8BAzOcK3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+tado6dsEazrE+K1fGVHWHxl5WtAppTLd4ucjGFa6lR1vfGid
	voMy5qHGg+cSRcTyWymIVRtI7zhy1+yNrOlkq06rSRYnkoWxR6pem18f1/qtH/3JhAMyo3mILnt
	9od6i
X-Gm-Gg: AZFdTZdDpEK4JdE7Vew2fKWilu26eRDNUhpTTqkQ7ozkg9pHTuwVhZWOI174bkyKnoR
	JofBwBgNLY7J4voWxD0tGN7FPDjEdh8pwwlKbqhbIgjsKxJ6G5UFd/Xxht9vZ8azZ0TEoAAbogy
	TZPpOZo2ZFhP5DIobR+L6owNt5bnMyGxzpGV3B4vXU8OMyCBiAdMICJ+f5zAbjx58A0dbLN/CVB
	cEJFqes5fXJm+XkOWDEsfP2aUINmArn/1Ac2VnnaOr4Yc5a8LKcCarWjZxmHbUYxS5wmDZ7QUxP
	0TFHfiJvuBU0x9aXix02DNQSlgR6NE2Xh4VCri3K9lTXVdl6DNvtK4yG1Hf/GIZDvXe0F76OfQc
	1WceqtfWNg3kHPQ8FBN4SWQFPEIY8XpYtcFdOfebBggQQWtmmsrBTEaK6obVD/MnKESLEGeeJee
	Ad6Ila6eCOTbm3mS7hq+bP+Gi7zlfd3zU0qvao9hVMOZQ/Bw4pKDEQJ8YC/cYn/3fybqZfthOeZ
	0UP+bOHh5uu+ZErIStXcTwUBUy0VVK1qb8dtRSp4dxG8PsLaidG6WVSbQ9duN2vOKnHAFhfWZdR
	VT3hCeXYDACYRZbk0OB12i0Sq5Y5BE16knuv7c3OEwoFGPyrA4o=
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr4493359a91.31.1797227270237;
        Sun, 13 Dec 2026 21:47:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11321152a91.11.2026.12.13.21.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:17:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Message-ID: <ax-DA-jZkpQHTfIw@vireshk-B250M-D3H>
References: <20261212105501.82997-1-junlin_0118@163.com>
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
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>

On 12-12-26, 18:55, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied. Thanks.

-- 
viresh
