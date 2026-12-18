Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606158;
	b=XTeerE9Im1qBpmFiZBOAeTgFI7/ppaN0JrkaCQoX5bXnxi+rrSmrk7bo3Zc5mP5OWFpZ
	 H+JrFOdYr8FOXP+VP27pCA53zQApuZC8Z++m3ElxSZ4cO4wiY6t0ainrPKY1m9VnoneBM
	 tId6t8GAXFWMfy23WtgoJQJ8BTQmzJxwfu7ak7NrO7AOXkW+cGDm7ey/0oHp5hRfqKQPe
	 Yof1CJwXqDzbuPCTUniSHep3uumFQTZpY/57/zUUoPTUTY+c+u4FWDdIThn7wiba3H/SI
	 w5GDe4dXZm7g6zdQmaec6f0b5VAH4iM4WseAFTrd/pkKOvMoK0KttiNqYnvmPKNLC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
	b=UYizyDgxrch8/seMom5f04QJvYlTyXNWiYWPl4S+xfMP/fesXQ1SP52P8nWLcAvc943s
	 bqVjYQzZwLuAsKFDhnHcE1NOLC9hq9AFQTGtqBRAXFRWocNC1HlAzjqpsFyj8R+aZRVaN
	 vLCSb2I5y12RTUTWrFgdG6JdXEV8KIJHn1kiAJ8p/XoOAFprSKU3Fm9X3xsgpSF/VFnAv
	 yd6Be7VrVai1F3qjOODPyASnSIcVIPQ6Pu72OsbF6dPvXiO+e0yGnHvrHByMSyu808L61
	 0rCNlgIefJXEz0iHFHi9QDa7qTt+iYhjgbprgte/PeZ9rJ1Y1wDJ9G0g19raZ0BymMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsgK8AX+;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E577606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E577606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsgK8AX+
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so931564b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606157; x=1798210957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
        b=BsgK8AX+UzpBCzYX0EZhI8+wWLZhjBwh2C6VWqFr43pPo1OcLyFRHOpQiUjNNEcKf+
         hsinXd9/Ap/LbtSmkUijuojrue2+zIrxmbD5AojPll7ApxAmv884U/tAj1qh1qm4M1ll
         fWDj7uiHw5XAh7gBFMDiaqKbpzx7aPDUyEBn4wK1oKOhU9lk6qtFA3TYUQ9/fAdryYA0
         LMSFB5mSkhOAGrGZyeJZGfq0+kLDr9JFzJ/lgMvQ3bxDAwNsUzJ3lceFV8FQ/0T3h7gq
         xsuFgHZiJBscB4d1G/aBpySnyDN0T1YTSJhRsF+VYpdgqv7gKt17VFMyArqmlzRksQBi
         IUWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606157; x=1798210957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
        b=sqKrNQrZXO4MWTWwWXVNe0hns2PbCJndvqOnoeDAhTj69/A9WL5k+PY52wSoin3zGv
         GhrbRgABJo0eEjQy5jZhWRTCeVgKG/7FPQP4BCgz+gFQjSfzsQ89k6N1BP+0YvLX4nAb
         hS6sRj4B5b7HI53pLt5sDsL4EBibb3fVZh46goSqdgXuKbY2V5fGacKKZsJ4KLrqCONY
         lcEXtXw7KmL3oIKZjfR9QfZYklWY1UtM9zqmuwQLSPaHmFlSLbTjKqwBOvVHmaFSE+c3
         wC87bIaetIiJAYYHn2RAZzhdYqQR0aieLIMQ8RUmolXrrrGctUz2VunGJzKgYWBmAgSn
         I3Dw==
X-Forwarded-Encrypted: i=1; AL+hErFxotauybk4rEXESMQAVMDa7p1VhB2Z0PpihvmULTD9ac5Bqcn9sdK66UlDfUXKUuLF9G5V4XPw75xpF4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtoOHfQqxuiqPCb+euzdqhJUHF/yqkMLGDzKhKd6Ff9o7D8tWv
	Jzgcd9zi2wnmd1z1S/Vv8tokRT2bG3I1PLk3ZOw8CgbTfCpFRtXKrTp5
X-Gm-Gg: AZFdTZfHYKyyD0hnHL7dujY7Y6D/Zbj/g+SKKEOoTFMQDXPny4+AvknH7f4H1X7LwEr
	NXA759AA+KKoMg9FB1uYoaLEQ/pzWXMBbpvGxOU3pKlfxdASuoR9mVFyPA8H4eezrOPt1RTbFID
	5Lj2VX28vteh8OBVRrMmZmX9UKNLmcxZKRxnu69OoMSOJIKFguI6kuQf+OmfbWS641Ffr46ixET
	b9YZ1qcOI7fZ3y97d/RB+anZaXTCFOTSjzygovZ9fXUY81PAYGbFEvTr+yFxTS8bZLMVfXJ5G77
	mdlDWwIMBEKqCwjPHPUBUDU7lg9PMAUXfsoZB0k+pfr7NuDVDa+gfyabnkpWnGEN6yU33szJOyL
	Zv6EOm/ipYMbHEANXTvk8aDDKsvJjzwRaa7U8OGhhSrTRZ/vcptx4jTi3BUCxmi6iRHfYoyM8Hz
	BFv6tURmFDdANQmkWPw+kZQNFEQC/bHubJbpkiKrzXfJUJLf8biveitz67TOGxw9LKiC5/eYmjj
	x800kCn5rPotuS6dkiEtutFKEiblP9Wu+Qz8g2U2gVEFiBdfmoByUxJs/1fxEyBl1yZOHzSsM2Y
	F6nd8nOsLjd3F9JMtLd4PqeA9/tZcraVTGavKCA0uRpbywWb0X8jo1ObaoG77Q7HH0x982zKadO
	QEmuxiw==
X-Received: by 2002:a17:90b:394b:b0:3b9:4813:a6ef with SMTP id 98e67ed59e1d1-3b96fad0f30mr4602192a91.6.1797606156425;
        Fri, 18 Dec 2026 07:02:36 -0800 (PST)
Received: from fedora ([2409:40f0:5436:ff65:eb5b:10a6:6adf:d827])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm10936696b3a.4.2026.12.18.07.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:02:36 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: Junlin Li <junlin_0118@163.com>
Cc: Prabhakar Reddy K <k.prabhakarr84@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Divya Koppera <divya.koppera@microchip.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: remove matched rx_ts entry under rx_ts_lock
Date: Fri, 18 Dec 2026 20:30:31 +0530
Message-ID: <20261218150032.179957-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212105433.82915-1-junlin_0118@163.com>
References: <20261212105433.82915-1-junlin_0118@163.com>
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

From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>

Hi Junlin,

I reviewed and compile-tested this patch on linux-next (next-20261211)
with CONFIG_MICROCHIP_T1_PHY=y and CONFIG_MICROCHIP_PHY_RDS_PTP=y
(no Microchip PHY hardware available for runtime testing).

Verified:
- list_del(&rx_ts->list) runs under clock->rx_ts_lock and netif_rx(skb)
  / kfree(rx_ts_var) run after spin_unlock_irqrestore()
- Remaining rx_ts_list, rx_ts_lock, and netif_rx() sites in
  drivers/net/phy/microchip_rds_ptp.c (mchp_rds_ptp_match_skb(),
  mchp_rds_ptp_match_rx_ts(), mchp_rds_ptp_hwtstamp_set(),
  mchp_rds_ptp_probe()) have no other unlocked list_del() or locked
  netif_rx() calls
- Fixes: fa51199c5f34 hash and subject match upstream
- W=1 builds pass for drivers/net/phy/microchip_rds_ptp.o and
  drivers/net/phy/microchip_t1.o

Added Divya Koppera and Vadim Fedorenko to Cc.

Reviewed-by: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
