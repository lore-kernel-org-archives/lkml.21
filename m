Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472238;
	b=sT3o42mZrLbgBCsEhz+yb8QeieYSV2Lwulcl+j8AwAd4uVH320ua9lavyGmfOWo8h2mq
	 nWvwCZ3f9lWjjhXfj2zqJhSb/8vkyNnKDA61xc1k2wi7XHluumKG71krYmNpD6rcYUcQ5
	 MvtWRtPiNA5HTLWSYuZW3aDKhgw99fi6cjzgf5teIdnqo3H216V1n8Q3R0PysCc9mp5K0
	 eGxwO2UQMt2tKezzEe1dkHkGYgqJvZl9mAhFiSyhiANpCd9f4bV9UUWeG8RNEOW3pSU9S
	 kpeJkMPBYty3xJGd1fJxpgB0ni88NLftxkp/szqsTRAdg9ghJQxZL0MbgQl168Xl0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
	b=nuyJlIm9a7uudSgnRwrZQqLdiqIiMQDcWZ6qX8f3xgGyGKdvncHnNobX7IdmeXThaj9U
	 zAC+truMgUObT+faSucX0dP6FgweCqsmA3eHJ8wdIEUoNV/6MF0pKFLtyvPzPHWTM9XHq
	 JFVjCtfuKh1XGMhCTzbChdfvJxV4T/14g+DRvI7ymOvk+Bg62g5LGXdk8fmaOo9Fm4fbv
	 /fqn4EUoh/fiWSi3+GCr8DTo+gKtaNzYPM1YbT2bt51P4b08+CcS/HKt70c2yPGJ/IazR
	 o6AFtZs7EUJBiygzNSucnCcpMfjOs6FAvpaF85cC42RbL9bX7Vilnkx7hAtsjODncQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBtAFGTW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE785606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE785606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBtAFGTW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2dca7d39so298767eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472237; x=1798077037; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=TBtAFGTWntUq0IpkAxrrw8J5+f9jK2Shr/lFfkAB0oiaT0vpWDQ1YoZcEyQTqKrG3S
         jQCZJfzBVn7tpuztf1K+5OhrCgc9lddS5XJ2CZpteyqvYIxd8h4SIP90aUj+AJUYwQRT
         1LKgMleYSPZnFV1Bj4gC70UcTRBEHCdMi2842RkEAD2zYlWkXLgSSV02zl8DyAQtOkJz
         R6cr1MrVE9nrQ6s8g1SzKaHgvtixx3l8t7C5NAnYej7GYp/P2DhiTMfM92aW3m7RTr5J
         PfKOP9DgXSCW2J8Qf/cAALovfrXK3p2MSn24Xn+vqC+d7EgKnRyv2SqzEGd7D7rMsmXd
         VJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472237; x=1798077037;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=L4LEeC8q5USxTjTuJGMq3emPgi3NUvlGonBBBR/JWXvo16lsGsKKWYCRMI28leW4VV
         it+q/1J8X7wZIYKYOO8WQrE4BKiNoXWHrXhR2WRfeP+g1z2LNGQijgObMK1NSyRkl0VJ
         HYymxB7e1LBUny8QnUJM5SxfJ5BXblSzSpXFN5BdFUWEAQF2aaWAFmI1Dhy5kHAvvU8t
         /gCCXGUkVkkclUYRXoEeIRfxXMG+T9WkTOgZqVQTdqyxDigDJOVEE9HDtP487verYRhe
         MiRvW8Fqx0jDcXiZzha140eNU/xwhV88PlibFC+8u8CgPRPKrv2AHqWwMlVlN3fMUreG
         g2gQ==
X-Forwarded-Encrypted: i=1; AL+hErHPDtyrILKyS2nQF7Q1554G7teF4mNV7pTSB8OkNqz/cqzrAyHppRYsllI92Fi0Ys73JUedkhcN40RSy+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ACvUDvO7CAYiRmEiZx1cRf3q7RjstejunQW7RpOhWAeOa1fr
	UHlKa7YgppD0CtPC+a1CGHFYcfbCed1HSsojXChTieWetKHO6WoGKMLy
X-Gm-Gg: AZFdTZdeE24j4VEyWtkJ6JazasIC2a0H4gGEWUXNpXHA4W8Y1opfQ8C/4MjrLHgnUub
	HvVapCFwJ7gCGXRqeB29A1cXeGPgswePUxCwJ03fJA5KxjE1kW3K32Fd/BlcTLRTDn/AFCWbjIH
	1azxiJkv48uDLrnYcVade1xk738rIAI4pCwDkKtPIQBzkFqD+MDUcGfZrnq7DcW2OsJP8r8Qd3l
	UwWmzB5kQUxGk1eCM2P3vgKAepEJzzqCom81kWBjRSRBwfQZJZBcwJ2uEsgb2DrquADZ83A07c3
	EcImBMXzut52rYuJONwk/OlY5ywdGG6w2y6ugaoxjKwvZL8om16ygvabcsVd+sBB812v+3qr+zn
	g0tbCltAiKWO4Br9CKQdAaOsuzDhRpaCSEgQ7E58efnafuphW87Ds55GopMkolu2NuQay38O3EI
	cSJc7KA8q+OaiWjQFRnOhk+N2pmT+1LlmsdbhgLS1hEa9oj0EMWSlGSrwyjC/8JGxI4OCnODThk
	5NlYInuUD20VBqtQdDuy8afTUsPVg4eYdK+k7yR01l5R4MlaHXvhFlLeE1q0Qo8P5PHcCLW63gd
	4ks3Zh9URoSb1HaLH7bMswd5Knl8VpCSaqj4LMvwksZ3Jax2B0kjGpHBWZDe8ykr/JPvnDd1u4l
	ILa7NWe7lINwkuRBJA7dB7jpTm2JFIV4CwSsCD63tdLtzIg==
X-Received: by 2002:a05:7301:9f0a:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38a725efbedmr226491eec.19.1797472236355;
        Wed, 16 Dec 2026 17:50:36 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13976295c88.0.2026.12.16.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:50:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank.Li@kernel.org, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Thu, 17 Dec 2026 09:50:31 +0800
Message-ID: <179747223111.1071602.5972796294387759059@gmail.com>
In-Reply-To: <sashiko-outbox-272125@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <sashiko-outbox-272125@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

On Wed, Dec 16, 2026 at 05:01:05AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can acquiring fep->tmreg_lock in fec_pps_interrupt() introduce lock
> contention and hardirq latency when hardware timestamping is active
> alongside PPS or PEROUT?
>
> fec_pps_interrupt() now holds fep->tmreg_lock across the cross-clock-domain
> FEC_TCSR write/readback polling loop. That same lock is taken on every
> received packet in fec_build_skb() -> fec_enet_hwtstamp() whenever RX
> hardware timestamping is enabled, and held across udelay(1) in
> fec_ptp_read() on FEC_QUIRK_BUG_CAPTURE SoCs.

Thanks for the review.

Some additional contention on tmreg_lock is possible.  The per-packet
timestamp conversion uses timecounter_cyc2time() without reading the
hardware counter, while the TCSR readback loop already exists in
fec_pps_interrupt().

The shared lock is intended to serialize PTP register accesses with
clock gating.  I don't have i.MX hardware to quantify the additional
contention.

Wei, do you think this warrants a separate channel lock, or is the
current locking scheme acceptable?

Thanks,
Yaohan
