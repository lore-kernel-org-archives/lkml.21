Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352530;
	b=e2qPnVttPOEpvQqVByhENm1r+wfuaFSxoEv2G+UFTv25ApG/aiMe2cBuwpfIQsdW+2gT
	 W0NGhSqu8kCkEEjw5bW4pBjCqXjEnRZITmKNF+lLXEflYcoxeSKJJ6WJ0MMoC4Swn5ten
	 53Sq54waHONvqPkN01Lw7u66kUqXrM6MN9w/5KXJ+sk74bn+coQJJ0lQgLkjqTHKf29kM
	 Im246LjReUUxzws8DSlP66XZG5bChGeYn7gFugZ7Db4GI1TsTHP3BrZ/DQtQvwWxZQBh3
	 R0ZSzBw525yaaYxJhfP8+hG9hryG5hmTVVUSWkEHSeRNJjHqTTAudBsKBqMWNE2J88w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
	b=y9VyueFEhjIJgqYDH3L20b9Hw4jFMeo7r9cpOcxwHlApvz3f9PkAtNF7oeFQUK3cHO4J
	 ZHkiHor4Gw/JBDxxz0rchPdgxasecEfcC3NwJpdxBGXqDxs3b+oDcAOi1cEisf2GLZHPf
	 FVkhn/NFYIa4P5/8nCRPGlh9kajWm/hzOoSOrHBnyIlKEL2gwYWgRt3Ss3GLxX1d3s7jX
	 N+a2kBQjMXsxCuBVYmMdfOeaEGn4afxaSLcdDOBr4qkrdmRDhSEYWRm1iCSW988Vo8nGT
	 DOggT0lH9tEMrUbfi9/NeUDqP5ZpQEgSDJHOqSBsnX3gQkcGkA7ANO1Gt/0geItc4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtFwU2Lx;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C80606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtFwU2Lx
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a9f9473029so129554b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352530; x=1796957330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=vtFwU2LxgiWROybJFCvE8yWitiq0NzTw9CZqJP+TY4vDbpDwLarGvriM5pJWLqko9t
         jUDO1naquQHZ6WOPRmBfNQlAtUuD3XJ7Q6HBmk+O0t19AqRbutqVnwGG/rcl01PL9Fs+
         yXuPsBnjpxEnZfpuYebqEAxrvClb/RSrGlBt9c1WWjxWx+kjYf+QktQ4KAod0/kbrX5d
         HpVSB8rYG6LXZhEa8osk4LG9lFKdytuoj66JEZMf3oHK85BWvT/uYZ/+xdM93cVZ8xhl
         m3/Mmj9oSMRiVw6X27ndrCW2ktjeqnRiahgKLXhI/DhTdcKLHumrsxSKVUKYgYb/HHnA
         MKBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352530; x=1796957330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=1QShIGSpk+wGXEy3pcivYizP9IbnShO/WCCZCVntGfjSYgO6BEnHAfTws47juBCzkj
         dhLq5FOOXMudfbM/+aZszAvie1aIPoebwv1ztoFs99RRCgpCbHYczzUNmBVdEb7rS+sr
         xHtr9uXVGrAstDbx9kEnNfHObK2QY/YO+jMv04y608SQZvYnsX5huHfofpJWZCcVALMn
         POBHUi0ZePL0kUqkRQBXqGPOsw1UVpygHhNcR6r2A/RPck4EMD+VPHcOAh/j8rYE+TMN
         P76N2QuOImRkSHbz6AwGRZrS+EC9DtYFglkZIBznP3FA4gwt0icytas0ahRSRy+f/b2M
         nl2w==
X-Forwarded-Encrypted: i=1; AL+hErGOodmb44qzQZPUEs563mUi1cxG8NOr7narDJsLsNGziOvN1iY4Ynu34ldXOXO2WIsHkILBUPx9tVoD6zU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f+fwydZtTMQidS0PEz+LazOZIsqF229kzuLEjDXzMpG7xCndB
	1WNAhFXFk4K9oHJQMMBKS69re7vYW6EQXz85DBBo7UkJhhLQr1m1cpw=
X-Gm-Gg: AZFdTZdU/i+8MfXeGwi8g+1GDeIepxR3Hy0Xh3pvNPdDZdQju/L8p0tczoWLHZz3vIy
	IlLuTzZFlaLqpOOk9e5MUKLMZRfABAlHS/ChRPanu4MHoBNcr+jGAcnA7UDvwIqO0Bi/gi9EFwv
	yVHO/LvETCSpyZaFGqxRYIxRGt0C9z07alDhNJionL+xEOvFdp3n3UmNFkbzu4TCD/4jz0tnh7X
	eRSceExXOR8wNrSdiapLdsV4i41rWZCLYTguTvCTdG5ze6is4ZVkW3RBADq+ALTrO+YO2PtIt61
	pckCiDEfrAlgKQphWJyXla45TQDKXtKZM25/F6MWkJSE5a4Lm8YsVGTMw52wRUXCAYSzNeKkxIt
	tBJ1tsNlVgqp9tpE7oX9Il0Px9JTR5nLw0dE24H6d47c6mkvbhGiuPv3Epo19cvRoeF8Zr+Eras
	gOqMQ4ZD3RcwQ7WpCecDB+bXVFf0nATrK5IQ+Jq20GkPYxqhI0xsyQVL3wSuR6PVl9EEJnFJQKx
	lBy+Abm3pPBKePfGhF6DqbzmCG0tYM32eFjrwX2ldmTGZcvuh0O3iufKfg+Zizs+wPrxBnGZC1V
	cwRWNmqZ53MMntP+t1U9suYh8PmPxeIe2+HlxxylAg==
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr465206a91.7.1796352529792;
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm533659b3a.13.2026.12.03.18.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: mfd@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Peter Geis <pgwipeout@gmail.com>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next handler
Date: Fri,  4 Dec 2026 09:48:39 +0700
Message-ID: <20261204024840.159492-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-248402@kernel.org>
References: <sashiko-outbox-248402@kernel.org>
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

On Thu, 03 Dec 2026 18:35:35 +0000, sashiko-bot@kernel.org wrote:
> Does skipping DEV_RST leave RK817_SLPPIN_FUNC_MSK armed with
> SLPPIN_DN_FUN across a normal warm reboot?

Yes, I think it does. kernel_restart() runs device_shutdown() before
the restart handlers, rk8xx_shutdown() sets SLPPIN_DN_FUN in
RK817_SYS_CFG(3) on RK809/RK817 whatever system_state is, and with
DEV_RST skipped nothing clears it: rk817_pre_init_reg[] does not touch
it, and only rk8xx_resume() writes SLPPIN_NULL_FUN.

My tests did not cover this. The warm restarts I ran were all
reboot=panic_warm after a panic, which goes through emergency_restart()
and does not call device_shutdown(). A plain reboot with reboot=warm,
which does run rk8xx_shutdown(), was not tested.

For v2 I would add a patch before this one, so that rk8xx_shutdown()
sets the power-down function only when system_state is
SYSTEM_POWER_OFF and a restart leaves the sleep pin function as it
was. Lee, Peter, would you rather have that, or the sleep pin function
cleared at probe in rk817_pre_init_reg[], or both? Before v2 I will
also run plain warm reboots on the board and read RK817_SYS_CFG(3)
after them.

> Should it include:
>
>   Fixes: 56f216d8efbc ("mfd: rk808: Add reboot support to rk808.c")

I left it out on purpose: the handler has restarted the PMIC in every
mode since that commit, so this is a change of behaviour rather than
a fix of a regression. I can add the tag if Lee prefers.

Thanks,
Nguyen Cong Thanh
