Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248364;
	b=WGCrJG3gIch/ZtXTn8DaqX1Ua0vple3O0nWs0qdfsL1SAl64jFPyI5M9x3qb6chDRiNd
	 T+3AW/7V4ZIDjuf1gXU2GZoT1aQrtZb1+CGidO8gr5kIZmqtluK+9t0M6jl6nrd45nhrH
	 F8FxuwB+Wfoyo2VzMTVa/X5Pg7W6LjCCOZhFNjwuAlFA8u59rACJ91s2IcEGGrIhI5gdR
	 rAaspqcnbhidM7InIbveGcLeRiyzriTrhRefURT2kmvlIQ/hz5cpqk2uNI9IVE1kYzwHa
	 6TslOt6LWtIBNY/aI3P+nsDdBhBaBO+8WcsRxqPIFxlLa/+JnFd/USKd7/8dHbB3nlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248364;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=UOU7rbUgl7lUeSjU81RbRtTVhputHUsMpGk2ow9DIeQ=;
	b=yzp9cWhpJ5qSG67mWyK/AveKq8+ixQs1MtO/AILRwuufCO59HPmvBEySTwqOjYtqgynl
	 7dSR6WgF+n/t/hK9wo3VlluCskTg99zaeXOjJqJn9LCJ9nRCzBJQSneHqUrPIi1DIt8yA
	 /iTNoGfrLcbj21GaoZCibVImyarNJN/s/uIchLPwHxOiCfSUEZglc1EVTZeoS9uVjAmna
	 A0QBsZFFH2kfIuMiGqA2UiKTwMGGUd89mlnh0OeVh1qAvhWr2ljyKb4KzYUPub0vQB71P
	 ZkWhUXegPYIqmJY9inyKBFLeSf9xX5Lg7ue1O7Nhu63TzReSSKiBIsknTruXijlQ3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rp1ZWKVk;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1024606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1024606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rp1ZWKVk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 18CC8C01339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:52:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E315D6075F;
	Wed,  2 Dec 2026 21:52:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57D6F11EA1DEC;
	Wed, 02 Dec 2026 22:52:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248357; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UOU7rbUgl7lUeSjU81RbRtTVhputHUsMpGk2ow9DIeQ=;
	b=Rp1ZWKVkMevl2bSx/Z3W4SSdV0TKO5CfEp8PQkW0AgbSZoihRA12mw+tpGvVKcOmJJMal9
	gxsPyeJVrELLIohYb7B6GVOtJFsf7H2XqluMJuca7SlLCFZ+CgE1nF+SqvYQEavg5RviJ8
	j8iSVt7ARdFNoC/NvDc9z2xIGB0qIV1J7ok10pH6h6tbEX4h6Vy2x9xR3g0roVEqwIh1bl
	qWfRpuUIJEHE8CJ0a676WeIqpkeEZApgDL5N8Wjo0qgIDm+ULE0S7GpT3VaV/7A4uiOnZk
	5dCgHy2lZeLOr9mF/H6L5rfrg4B17vudRFhALMg+Xj5zq0hYRW3YzL8aFwNmMQ==
Date: Wed, 2 Dec 2026 22:52:35 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>,
	Joshua Crofts <crofts@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/2] i3c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
Message-ID: <179624834707.683576.6582110326645879662.b4-ty@b4>
References: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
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
In-Reply-To: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 07 Nov 2026 12:06:22 +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> 
> [...]

Applied, thanks!

[1/2] i3c: dw: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/148ad8c7d3d3
[2/2] i3c: master: svc: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/d14ad3ac87c0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
