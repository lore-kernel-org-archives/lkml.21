Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663723;
	b=CdhhkOlSF+10E1LOWe1ia+sjjBouApCMndKN/ExdSA2mXOfOGSWPYwNyMrw4H94pa+Uq
	 p7fRbdyneOKm0lva9FNChRZdAZSVr4PxhX7a74+2HIvDYOmtDxkb1Ad/MbzlXrKWrGe83
	 s+lEL/lg6xereMnAtIzLIDE24/OQ2NNarIhJsxEO31et0N6lp2FLJw77JNTzWNX43b3JV
	 lMLv237htWiB9POfOLq/K6g47pXqtbfsCarb4PxuI7oBb/QauFNMrujKjgKvnBfrS48vg
	 BquCWlY2sTwV7+9tyJWh70qy5RZfp8LMM9Xh36970yRK+Pu+NzlRIRIQ7erug9izrrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
	b=4axaArFK5BO5k3Hl1HehTZ8o790s79ifdHUFNPy693vBfht4+6Q7VZ8QsYDZQX7md7Qs
	 l7yhoqMFcgAtpsL603Nq+UkMvxL+crDh3ViQPHtnIuryt8OpOQB89VIK3CN9zBS6K2AYJ
	 sZFoEJ5XiouB6oLkGM2KUK1skMe5zcjNNIiugeloVBDZKgFr4tw8QtF0o8szQt6OzZi3F
	 J/6yodNlW0xI5I4+HknUzZ63rJt5xWWTcsmpWzYGyHUcBnZzZNl1Stlrg+m2OuSjlRIpO
	 QcOTTtfaSz2hEHrNZ/Cp0MTUJR39oMYJe+Un2l1WutFNGw3ju6Mc61F2fwGb8y8fAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CSZASPPF;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202DD60A6F45
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202DD60A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CSZASPPF
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f52b18e6d0so13157735ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663722; x=1798268522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=CSZASPPFxGCdngf+0vOu5vy90vUO8rLnlPWiKXlToHuMwho0jhgHqmsNaMvGuwjmdj
         d2/IJvgbttEaFN/ggZsFN9GPQLT2C3b2V/LozgNJwPZdqaaqFlDKZY15G0HV+944yhKc
         NJTqgSN68Ny395xTzlsC7ha+zDdNjv7p8ROCss76LRGQhKbmYXp9IhxScueEAbI+a5jt
         fVYmYxN84JzvEEBu/HqzGFSHzfixJ9KGlGm0qNOzcYQ20fg2J5GINPIVVWrl6HOXv1ZE
         9UJ7IqVIUNKAIM4b0MkqwLHTROCh5nXwA6ZtaM4P8IEBF49NxaPX1VvQ0/9VKc4g7fHO
         gViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663722; x=1798268522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=SFsPRcIgD0MIunHRV4lFwy8X8b18ggZL6bv6NyWtJ2Gy+DQEwGuod3uhQBMFd74OtG
         VU2qwzN07gvh04EIp2ArfhfdWdSZWN1FkmSGWWbuwPsVMj3usx6BYkkmqsFHzuJcWs0Q
         C6quj/36AWI7J5gGqSJ2neNTwjeqn1WsjEzq3FRVPKOrt41+ri4wWNXaopawYI5UiHhv
         SbiMZhEfH04MCXQXznqaip1VyKu/SBaWeoRZ/CsZH6rOen+qDLrIpDcvlCXigao5mx+c
         5uI2ly1QQXB4O7nszdzyUmKkioigYw7I5Az8ArS4IG/kbnIrGwo9Y6vIO0U1LrhXmBnO
         h9vQ==
X-Forwarded-Encrypted: i=1; AL+hErG35BjEzvydl0hqZn2JnetvfRCPegdhlcs1njAYDHf5FYBb509hYEvsaoKhNbCi0X9lAMNK+NxkDSX49To=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIg+sGvkCWxC6t7wO5De6Kjk+DDsgjpc64QS+vCOansVMVzni7
	L4+N3VY1El45623OwDETRoaxHyX+g4Noc7wSOHXChAr1MsNjkguwR1Tp/ML+/vsVpzw=
X-Gm-Gg: AZFdTZcdygmWCeaWAzWrnh0rdnrScdX560GCNwgrM6GSAo0KMWzdHXDXdRcIiFhxNRz
	hygNju/Msei2XD9AYlGXeEnsXUDWpp8ILmq9kDg9EZKbehNBgl5wEdoRfhwtfxoHS5kqKbXIC3Y
	3+KFsdQcGR+ruWsRLR/v29EF73c2G2AJw2do70D6GHJGnGWY6Fpfucfy9XjyZpBLxLymA5Qswem
	1S4oJE7+8i1RyowF0ezf39GRkFseqhtOPGng+fC4JA/t+nBMMOiaCZ83Jg9adZYgwW/9j5VLzJt
	xjBa8PnxeYz2kAeng+gFwQ9XtI7eWBG7QWlpyhW1CtXvbA2Yes+ZOvpBuzstGo61huQUynJUlm7
	4Odqmo7Q6ElZrgHY3kv6PXFz+ZOmsP5xbkgYmUzkVXotryEH61FCQymDLmrYhRHFYpb7FaDzUUB
	AtkCX+xy/iOF6vYsqBiKR6A/nO4JqGyYXGColwsAvbtUibXmwTKjgfV68kqAWqs9Mu9CfDn9so8
	AeNz2pokpoDo4LU8psZHrChAD15SDtJOieA0LOmUbBTbRW3pB6chHE8sMP9cALeex1Ubl/VRXoa
	zkbDXRMdWGg+laqJ3md/pbOKRrgx48lNwj9ckdByoqgARHU0Md1/r1xqT58PYgJ0YcKN3e6Xgqr
	A5HtirUQraPHURhZPa5Qjwo2WhpQ7p9zhdEw=
X-Received: by 2002:a17:903:3bcf:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f58cca1b65mr6779575ad.21.1797663722471;
        Fri, 18 Dec 2026 23:02:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:01 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sat, 19 Dec 2026 07:01:47 +0000
Message-ID: <20261219070147.2228631-14-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index eea399d79048b..2fbe909ab2e1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -2002,6 +2002,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled SCU reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog

