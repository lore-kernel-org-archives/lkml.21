Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032822;
	b=O08EZcWfOiorlQx3r5qNIwe3qX7P6VUhn18t54V/Q+rednzfOQgV0gJuRHWETYMGz65e
	 sEu2T+Rzs9QUdIyG5h8TAZ6bdGwyespGF6PHyRTGCQDnobtm0aX9DSUQe9t4S4CReG49R
	 Zv0xOb/34UzErrnmdERxTkPZV8zWDBkDtkx56ECWrpm/9oQ/h6t7A4fgghLjhecS4nFbi
	 OX3msp34W9T1NQlJnXUBCA+Nmloy2+8NZ1S3qufJM8Mu+jiN4HuK54HtSJ7zJF+13e5ov
	 1HYs1iSjQxgHD55mj8yNDcSJQCS+PSApAGWen5e36z2yK09jJNYWQSxemYNmLga791Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032822;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=jZkmOb5b7uCobSb/QrIDnmcsaiVmF1pM0KXVgFPXw38=;
	b=TNKq1WINvS/HxXAlP40oUy1TjzGlmRwQ1/LzXg2oLfPFeZJpGqV5LBjV5LIj9wUQtLlH
	 lZsHpbISPg27BWDOZDNplyYvAEfYyFmn/k88twyVbv5ZKZbpeSfDcOSIPekA7VtA6dDC3
	 PJkT5PxjPCcawXmARaq+ZVEw0jwKN+bc4X/LC+XPVoEE7ET8/ZX4F6qy5Cmjn1iaP9A6i
	 RnCZNMAwaVPUbepYsFE4XTIQZF4tN9ZceQNMlcm84sKzyKJbeF+ps6goAUQX7gQUojJbp
	 /Zz4DzhRW1H4aAYopdBJPnzT8iHWGEC6l3Rm2LrvwoNSnhbUj41NM7VyVnPbS9L4sZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D310606A325;
	Mon, 30 Nov 2026 10:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D310606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.. (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56806b044;
	Mon, 30 Nov 2026 18:00:12 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: Frank <Frank.Sae@motor-comm.com>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH net-next v3 2/2] net: phy: motorcomm: add missing trigger link for YT8521
Date: Mon, 30 Nov 2026 18:00:01 +0800
Message-Id: <20261130100001.3346131-2-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
References: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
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
X-HM-Tid: 0aa22be5d4da03a2kunm2291d12143cca8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSU4aVkIYHUNJSB9JS0IZSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+

TRIGGER_NETDEV_LINK is available in led_hw_control_set,
but missing in led_hw_control_get. Add it.

Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
Changes in v2:
  Collect Reviewed-by
---
 drivers/net/phy/motorcomm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index e0c6477a53e4..27aee44a420f 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -1919,6 +1919,11 @@ static int yt8521_led_hw_control_get(struct phy_device *phydev, u8 index,
 	if (val & YT8521_LED_10_ON_EN)
 		__set_bit(TRIGGER_NETDEV_LINK_10, rules);
 
+	if ((val & YT8521_LED_10_ON_EN) &&
+	    (val & YT8521_LED_100_ON_EN) &&
+	    (val & YT8521_LED_1000_ON_EN))
+		__set_bit(TRIGGER_NETDEV_LINK, rules);
+
 	return 0;
 }
 
-- 
2.34.1

