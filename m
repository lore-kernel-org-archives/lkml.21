Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056359;
	b=wmhCo0yDoDtruP/WJQqYZY9HXGo5dg2eaSXTpg1iUoJgy9wq4Y4hhgeOc4OGWGeHA70b
	 YkKIZpA9AonIaCqkNGdqLvl51kaZtuN/+vCnSYfHGSBaeaCYjsFhVilM3DrHu733EdnHa
	 ylc1BNPC9KBMFuf0yO4Gt/ZMlXkjcZ9nh3LQSfklf/kQjCeo3NF4n8duW3vizWDLsPfYk
	 WVWmSaeqIg2bVU1NjZfH8RpmeDEga0cQklcjvD4BHV0asMTGTawdDud2PxQ0piLcebxUS
	 OdVbCc4QxZA/s1Oxths2361jpEsQcwe29oYFJtD1I46D90x5jW9/NQKX8+acErD137A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
	b=WlzscRSXte6QIt7yv8eeI5DjQFGv5tSGISycxql8DClBnFMHu9VBZe6vRYivD3jmyEEm
	 Hl1lFeGfhpzOIC7WV/tafIj9IcO501b46jHRjbjfZULKLu+U+VKGzGuLUUkex0Z8QHCZq
	 in7T11RRTMHIh17K/MRJ4uC94SZOjZwbLTtnTwsXr/VBws1R+s+Pg7VqqY75PvaKM0J1Q
	 jwSUE6WiAN3Xjihq+1aAeAWPaB/+qVYPS4gpuCsi1xDfA6x05NNPrx6D+z9+vZBsSt4uR
	 2hEGHPJeXX3nw4bVOgam78O3MZVlhYPt4U5rxFfbkzuy58DoSMHxO5n2+kel3z8JIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KyaneZF;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B3F606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B3F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KyaneZF
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1760545a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056358; x=1797661158; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=0KyaneZFKV0INdWmAsnTYvqi0QEvoEKKe2/EVBrfcBhWjXZYA0hnUWJNVpN+5pFCvI
         qGq4KH9uwVkWboN38kAJOZt86w0SFZo3gvsrCPfyw0jGfUXghR9IeGJ8qhywZ6Pq84fH
         cRmYMyZwy+MFZYswDDN9Fa9BlUjHaVWbDxYdEphjrtmxqRpV4yvMNJXZP2dBa3RCw2gh
         OzduVwgKtFqq6pr/XA0ORYdJ1+MGLF80iAInYHo0Wgc3yvE2i27ng7srWq5M11lDsguN
         4J4uQbsqmMscRO/Bluw6k9WKZtOyB8j2wrdjdzMs8dBNSCbHQhSxiJRUBnq7QSAaNKZ8
         yEBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056358; x=1797661158;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=wcy5X+L2KhgwT8DQQ2L2waH6TN1/enAdu5YBWphyGhDcNZtsmo68brO5dUj67JRoWL
         dVhAjKuQTJlEF6Vh/O2l85gE6gNpU54Qkx5ljMuOFSZTqgDMmUJuj73z6Cf2geyUw612
         diqmdzgkzeYIElF/Hyd4PvQgyM6/fXSIMoItjh7mYWcfnVUqhpFO1SFVq0ChCwf+Bfi5
         lO3dl/U3E4UI5BSpmIvsQ/9VGUfR0xNurhTn5yAddADhiZhP2BClGG2a7fCTHn8vQ0il
         HBzjc8QsDGW+Uiu+hTS8cWgvNj3Wc2MTpbIDMcKjylg/O1a7gcFNInCFU37yyYrvfU/e
         AEZg==
X-Forwarded-Encrypted: i=1; AL+hErHDtlx4L16IfZQg3pbHl1s+ShBSd7Hsv2ngp9BEj6mM/hcRIKrjoNE33V8UfsfpUob7fZa6bknDj825OeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpB1aqSidThMsFTTLbBtTOfq+1SKwALURSTGgGX97/EAS4Vuo0
	nj596OQiSW+hRekTeIHMnK2pPo6agwFIqJClwkd8xnnqsCbPHyasYTVt
X-Gm-Gg: AZFdTZdF1qS+LNN9fTPsTTaWULrElhi+Y/U1mmnNdpXHpro5r83lTaWwrvr8tvq4yep
	AJHfMtO/vWnl+zxk4676/cwZdpk5egPrp3fZL9IV9S7QKo5QPnw/cwV4xtmUJ4gairw8eqBu2f9
	UOx6gYj5WsWcCS8spHwKYNhrCRQjnJ1Fsu8mlp8ioPWrHVpbyKS7xI2ztwX2y70/+Dyj9nlR0y/
	XcUIsAjzztoQEMewM7SKLPWjKx7Q8W3LVKGTCxk8TGR8vvaQdtIJPje1HIqmThm9/GUxpBKBMXX
	hdXXDH4ylqEGgxCrx/aU7hjCOFXlxgpt1HdkDQCEt/SiFQae4k8S2pJ19v/bSyPGdeSUiRHozYs
	wLzg0Do4oOxNZy2pw7skqOaNNBXSpwhowONGfFT8ebkePVy/mx/1nLXlUF8k3acyicLL/niHkQZ
	vfpWh/DVDpSFALfvzwegsWpz8ZaKyjeK2rChtiwXHI5pTckmEbUVkDH/Tx0aJC8qwlRowjeZDrB
	v1Z4mVdpwD8KRJfoq0CF5iwr8vcKr3RK2mbP6d51e1/5WWk2hcdV53zvwttzR0SxUnkI32i9aLL
	spzkXUflp1X0S8Ocx5pwJjXcnEOYkrDb3TL2CnJ6I2gyCkMRqnVL5DNkSlcyXo0v0OdJNqGN7l9
	0iWdiYadljVOWQcFY+ZXAbI6kM3irFhsMGXs4OSnhN0sILw==
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr608656a91.9.1797056358109;
        Fri, 11 Dec 2026 22:19:18 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:17 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635064.412186.6531354615323492317@gmail.com>
In-Reply-To: <sashiko-outbox-262634@kernel.org>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org>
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

Thanks for the review.  Adding Wei Fang and netdev since the automated
review was only copied to imx@lists.linux.dev.

All three points look valid in v3 and warrant a v4 revision:

1. [High] fec_drv_remove() with active PEROUT:
   fec_ptp_stop() runs before unregister_netdev(), does not disarm PEROUT,
   and clears fep->ptp_clock, causing fec_ptp_clock_off() in the subsequent
   fec_enet_close() to skip disarming FEC_TCSR.  Conflating fep->ptp_clock
   with hardware/clock accessibility was a mistake in v3.  I plan to
   decouple hardware disarming from fec_enet_clk_enable() (calling
   fec_ptp_clock_off() only where clk_ipg is active, not in fec_probe()'s
   failed_clk_ipg unwind) and ensure PEROUT is also disarmed during
   fec_ptp_stop() without relying on unmerged teardown changes (I checked
   Shengzhuo Wei's September series on Patchwork #14799962/#14799963,
   which is still in changes-requested, and want to keep the broader
   PHC/IRQ teardown reordering separate).

2. [Medium] WoL suspend ordering:
   In fec_suspend(), fec_enet_stop_mode(fep, true) runs before
   fec_enet_clk_enable(ndev, false), so doing FEC_TCSR MMIO inside
   fec_enet_clk_enable() touches registers after IPG_STOP is asserted.
   Wei, could you confirm whether calling fec_ptp_clock_off() after
   fec_stop() and before fec_enet_stop_mode(fep, true) is safe on i.MX
   SoCs when FEC_ECR_SLEEP is set (noting fec_stop() already touches
   FEC_ATIME/FEC_TCSR after fec_ctrl_reset()), or whether PPS restore
   should also be skipped during WoL suspend?

3. [Medium] FEC_TCSR cross-clock-domain sync:
   A single writel(FEC_T_TF_MASK) + readl() may not guarantee TF/TIE/TMODE
   have cleared across the IPG/1588 clock domains.  Wei, is a bounded
   read_poll_timeout_atomic() loop (re-writing FEC_T_TF_MASK until
   TF|TIE|TMODE|TDRE read back 0) the right approach here, and what
   timeout bound and failure handling would you recommend for i.MX6/7/8
   if polling ever times out?

I will also address the stable dependency metadata raised on v2 (marking
patch 1/3 for stable and documenting the dependency above "---" in patch
2/3) in v4 once these details are confirmed.

Thanks,
Yaohan

pw-bot: cr
