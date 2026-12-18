Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584227;
	b=GA5iNCSHwPdBNYWzMItDdQ11if33C2PXU3dRWxu37E2yTxZDV0auJFdNObh0xfotvFXI
	 s1c3GG1f0LO9QaiwuMBC0lpp/bO+/yHJW9L4SfP6FbFUDqpxrlgD6I8MlnLqzWvVqOc7I
	 uI/ZH8QK4BDcJyPY4cX6Xhe00m8MmF1iUTKHsQDcZvRf9PF340PM1cLQqc11n0lEJq4E2
	 FSRV/3BUG/KNVqe55ji3IkKrGMqkxaOtWSLjJ+5wg+FLVcCJv31KkxOtrOBbUHZ70FlV6
	 kugkfYUpi1RiuEM2qjBjr7X6p7YB5JseHDySujluBgoNKUqkiV9zf8beIW5q7OYNQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
	b=Lyi/TKONb4oGS3WOvWttEJ4YHmxNLwSBdqxIfpjQoqkGN6wWHaM6HyqbYery73qPX+bC
	 CoZ3kikiLX3+Kji16iUpBjcKggVpasqVCT7yJFblzx9hvraLqBRgPDgyGQzEvZKbazTLW
	 y5UeZIrPLkdlKrPZ6AZdKBKUcd/rPdxEPo/g0k43Yee0R5PwwgceUSdNZ6YaQJV3s3+rj
	 kzozHuuYqBIDgvr7sHCwATctH8aHHzvgwCvMANGbz70X/evku2g1QLeEfHY714BKNQwgV
	 lJ7V65Mwc/44KTTutdDkDEAdZ3O2av6fI74XVYhRD+Ob7KmXFrizQjz5Vt9ShOwAEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nSSlu6hn;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3126460A2629
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3126460A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nSSlu6hn
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so833949a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584227; x=1798189027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=nSSlu6hnjOiQ4vNL4s4xMM7j+3945/TjYn/+HrdSLGgHdNclmZe3uM7XTPK4Oto7Un
         pwyebISncqqykRqI0oy82lwfThLQIyDapDEXtzqvrGqciNppEDeRXsbvTIY7CiIJv9ef
         iZpEImPqI7EnjCDIWqPrrktiuCpv8sHm0Kgj3cUfEYNNj1cg8flnbYH0zk/zJpD/gh/O
         gMsCMaqksglqalMvVxdHUugekZXVlbmbXoUftrjaZuAvu4L8cRIq86Gne4ucVcdMbSKu
         ai7v5hn1CPQuA3Y4k+0UKW6KZDpSTvCqJfawEgh+E798P2ujTqk49lrkmjyBJ3Cc6gqO
         GG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584227; x=1798189027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=xotR5dZw4SEFKIzfSwy60D38RwKfdO8MlDetQfQ1tKsS78x/UrJZ4tVNjjp4PR7sMc
         u41Qs1CFoCrEIYZZOTf4xybHJpbOqS2IifYb6BVUwUcAnhogLosfhtzSGaB576MOAO3i
         e0rjB+979fYGIjZ3hu/NbOVo4qWJyZ58O3rIqiCBDR8TPsKeOu/ymyIbdwQQ3QTDCdHg
         I3FFuO4ciP2a5IoSlgDPL3x4glnPP35fyGxVWc08Txb4rhQkS+v/iOCaET6+eYrbG0jO
         n0VTA9Z/IhMbvGst6Tl4D0DiU+6o5J1qBWR0JulsehDjqa3jyqiQ7pIMIcrpLhUx9Dee
         NB9w==
X-Forwarded-Encrypted: i=1; AL+hErE/mC1y3iTHstBJTl2Ol+ZIf5/86LhSqqiUvFgkfEQU99relwdUZhKf1K41WxR2U0i788PxhigdECtW+yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uExdtDCDU2I9CCAuaeil+I39C4qvhxIxxGX976p7aETBZY1sA4M
	J3aeHdA+FpeyBzf9qdeZlge71PD5uR5wDLrJ2EXzwNNTLrJEXaNps+5qQLwqdQs/u+k=
X-Gm-Gg: AZFdTZcUSOzyY3zRrr7aDOEUjH4wqObyQSljDWS2CwpxJ0B0C7/n5+kgdzZYfei+k0k
	9VKfriRdNh2FKExf5HLka28gFSvHVlkaIH11jvQgkblIS8zWvmV8R4JGNXs1zRS7wb2xvwK3qYy
	L2aS7m6A6M21QZX2kUsdvJSI26RkixYoYye8ppfXWi9ks1x8lwVqbIhgYGSfibonVL1SgMvTfZB
	8TRwJ3nCs/303YOfaNnoq83q9mWMyhQ1TXCyJ6o03s/0IAOb1tBjQ3kzg86z+gZMIwmOgZ5M9x1
	gcZM0XXB8k1sQ80C7BkMALTHRIeYsRy+zW1SwfyMw05TJK1F6ZgtM18dCEQAGjwsll/WA6TgImW
	Bov8joNwY+yqMXADl+ykwU2MZsaTqb7htpRs2vtsqQvam5pg6plGFEIKWM71i+iholQkHeHGqBl
	iZ5vZpoP/1q9+cqdzrrDr/KW/Th93cr+V5wYTjri1/Bd4HKxD5UngYHOgvasBZHq6FBnQB0TwYh
	LeP7jYlac0/kHqE5kDGUdXh2Hv5fxVVjqWuTLMDLoqqp7xiFXlIY0eSvj8DGWEr1VloB2MGnZdm
	PtG4cygXLFBXk0Ye33oHoCRqe2VLcfcRP7vSVySNJ73WWB7DSwhp50l2T+Z918psTqdHF+1/4P3
	/G+WxXP9HxMElSfuxOkPRY7XPzTz6iCiZOWaF/agTjaTQJ2ZUul1jtRec
X-Received: by 2002:a05:6a21:8b04:b0:424:e38e:b872 with SMTP id adf61e73a8af0-42b41ffab6emr1479070637.12.1797584226766;
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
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
Subject: [PATCH net 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Fri, 18 Dec 2026 08:56:56 +0000
Message-ID: <20261218085656.3904602-14-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
index d2a631808dc4c..3a484baaac4a7 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1966,6 +1966,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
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
2.98.0.rc1.299.g237ac43ce3-goog

