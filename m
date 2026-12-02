Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240878;
	b=lDDOgw/6bO4TDvu9oLGK65AOGv7/ip/bYOg/CCalLdnfuyxdcddN8yCiJerD4MXVP3/F
	 +9eFkMer6RX9QnH5MNbId1Rbkn2+tJkyhZkXRjcDGSMJt4lhTH0MXHfbYnhvuvqCl5kC1
	 AW16j6Unmwrqug9e61Y5BCJYZx8xLPYe8nuMPRx+UsoBVag2Ca8hc+MIh0KcIxN4ZUeO5
	 6DvGM2mnQQCGEaNH3WKyMC9Ifr9luaJITmDlSD+VFdhKH3etRWjstDUmXA2Nu/WS4Twf6
	 opYvWWKLKb7wUTqSQqWGWQb+Tzhn58t3k1JFs6C7P3sH08LVi1QbL9dC3hyxfZrHK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240878;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=3n8XSsmvAt2cGZRiexyGeyLW8aTS9asGEJ3vzeJ9+oc=;
	b=K2dfzxD6/nRCGibft4o50SjDvd14wKPnTLnySEfKkZAsDJUNLjAD3IM8eV5wnvdGzzFx
	 TAyPMsEaSfmx+8Q7xCM2O6Wobf9vC714PMFC1jETZvg8jVXDTxRlH1tKOjVzNM+8q1GYg
	 4Jz8bN00FvbfoxfxGqs7e6aUQFFy+69hADRm9abPanJ3+othp6KdpVPBTwSxOx66NaGFq
	 lEMp58Uy9uUluoZyVS+kP0jBGHF+FGW9QsQfR3BR1+wYz6Byy7PsGu3Gbc6zh23b7XQCS
	 kFmV593RxFQE0+Eqx8/BKqdD1mAUJGAGv5gJyTFFuMzF9W/xgHoYG2z47ZDbLqwMzXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b="BKwC0/2h";
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608C1606A322;
	Wed,  2 Dec 2026 19:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=BKwC0/2h
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 7214E40904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796240877; bh=3n8XSsmvAt2cGZRiexyGeyLW8aTS9asGEJ3vzeJ9+oc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=BKwC0/2hxzSqxAtAbJsmubLletcS5Qg3AliKamsDIzvwW3v3YfD5WbnMuGy/DLits
	 CZGSvYr7ZBZ+lMbjbBNMps2U7MvXEE8pul50QMN/lNa8jveZ+lw/28wZmkDnKwK6tX
	 FdHLvgJjfk3vkfw9q5YVBXLyM0HeQCl141MLsGfY+IGsHRe5A7bhd/pgQI/ixf/qR6
	 D9WtKVxj9L1mqxddmTomjohmgsh0LXkJe5rXMh4flvg3OtD4+jN3BX2GKA71wkGArk
	 LFiU82MqL21P0kjUYx8O0CB3Ph51wo0aak616BEA7L3gthq3hHKWY6aEdP7YzV0uzc
	 zVrGRBJt5Ky3A==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 7214E40904;
	Wed,  2 Dec 2026 19:47:57 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com, Omokefe
 Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: Re: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing
 regression
In-Reply-To: <20261129114700.12614-1-emmaonana18@gmail.com>
References: <20261129114700.12614-1-emmaonana18@gmail.com>
Date: Wed, 02 Dec 2026 12:47:56 -0700
Message-ID: <87cxrjbh1v.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com> writes:

> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops their
> member names.
>
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.
>
> Add a regression test based on struct page_pool_params.
>
> Reported-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
> Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
> Assisted-by: LLM

That tag is no longer needed.

> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

This patch is not even close to applying to docs-next; you appear to
have built it against 7.4-rc4, which is not helpful.  Please resubmit
based on docs-next.

Thanks,

jon
