Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404306;
	b=lvWcMioVXUJxuZvIzCBQJgPy+nxeCbCSq6ddagvhyXj0YuVVTNK30timNqLMCb5CHCvo
	 CIOI/cvPh60BGLL052Ef30VZKVIW5HaS8fAcIUj6kBKrSFHTQdUxz/lPhg6gEVz0VrJha
	 zrEzCoC4QItTmqHZJoApgJhvsPaco+4xQR5Ts+VAOeoyGJWmVkXOsEPgUVzm8GbcqFbCB
	 vzrXGvcbLKj8WVDbkeUn7CY2PBRQKf1ckDwn2AJQKBoAtRZgkdwhNScRy02aGd3CLmcos
	 SeCJdG/92FrRaYYrc8nhoKl0RfPYIhEGbpSM1d0gGPkT6wnuKoDN1LJ//YWeVi1X8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
	b=ZMG8Yry7L25xHiueveD0+5ifhc0/OnwFHGGduN574lpz0eSoxQWZq+w92glY7HxEM9XB
	 uZWZxUjU1vBZkxEHMAXTYwbL/AzUKZtt+uj4s1+KZ9vO3yN2IUOVwvfLdeVh7COOvzbYl
	 YNfvsa9y1W2vO1fyoKRjeS3oyAEAHPPKTJmw9FqU2PZpAJ4HqQHMLda5tlp23ITgzSC2y
	 n70Id9DhImSVTkjyEBuGFDgNkjMPWEGnHDbMo7zmcC4eP0kTjGmjD/gNZkGMxpMU7amhi
	 JbpMhKW79GknPPcXurNz9tWMVs/0lZ044sVt5xKfNC+UnEB3kszFO4irsggqaPvjS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z95eeQek;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22A8606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22A8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z95eeQek
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso9334945e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404304; x=1798009104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=z95eeQekCBJ+x+aJgmvJiYMiE26M0ee5SZTw7r4bcYxXbgKnc/LD8027E3PFKii6OI
         8EDqqScwr1t41GFWW4xb2+UveppTiHp/tKVceI6SHRefsVRuxDukdh0JgS5Mwn0v26c3
         GylfxfQj5jo5+iGHfWNKiG5Q4LlQ2VlL7+ePmKgjNphi/abQj2lRZd3mN6MVq8dtZkRY
         d2piZB9+mLfCKSBhqaaO+ivVRHE3Ffn0v3jkkNv7vSiUQ1kHPjlzs6H31sWl7ZabNc2D
         xP/jeoI1xpFv1RxHPuzD1/XI3R3Fw6JACJx9QrDTqEMAV5L+MZuieWyZ8CG0+woWPigO
         vnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404304; x=1798009104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=X1MG/ZATKdQTaNeqeBlbEBx5/bQrPMpLSI5js1joAhGUtej9T80HKKM7lYfjWht3z5
         hz2gfiQwjZLcix7XUA0Jk0nIlJqiAOWhROXC9X6xICD0bpKb/Qhu6On2W4myRxiy7W2K
         1liQV5pqv+SV0ECVhCE2aeICiHE3pfI9RGyim2bPXTKspAXc0tqcA5qrmBbbUuyzYNHv
         YqTCnoJ5vHk6HYugHDuaCAitPbGtIgP9CMUWyccbJNVRykpwInAtWzMlZr6KDn3148Qg
         uxfftJ2oVo2gLq1YSbnVcW7kediBqJgQ0dSI/dXRrprnQlkLFKTqgaJbNOT4KfhpkcpH
         fRcA==
X-Forwarded-Encrypted: i=1; AL+hErEGNfjm2TUD8Ni/gH1e+DoxGBorOJjctbyxLAIIFAajYm/Neip/WX03QJLXHndg1of1QZrCN7AS8PF/rM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu5aW9gRmNAkIbXAz3ojRQjJuFBtZlgo/1lzpXchfEhpPXx2gp
	wiCEqD2NbaHSG+PS5IlS8aXtX6YkjsXXcd3RupLAuPMihPWIx35zdKc3
X-Gm-Gg: AZFdTZe/5TuiUHOgpYKhCJ1otS6hr3t+ClkI6hVHqIButsdWe7J9Z1MfvqpmI9R/Q8v
	NXJm+WW/zs+0TCdyL8bsf2sUN4V0Hqi7kbhK0pVIoaeSk0bFcrRJQH1M9LAaw9+gaAKKFPHdM7p
	8o7NPG9oHuvAuEo9dINcQeg2/Q85VH6tQ0XwCS/WKJJd7oXAYfeVMKFvlfGVXdQg8JhzXVmd0kj
	EgFdIQKJWV5iMd2RUNBRt579edh4y1FO7ejNmgZ1WEwBLEPsWgiPUfxcS0lL4s6d9XoJKjhRcV8
	I8r2pkIfyvROScrR5TkYI5omDNOaQHPunol9fzezX8uzsq/1gmCtcK4jJCyO/JjkD1FLoyjPL75
	UXkBS17yn2W8nDH9+YKd4zqd1Entl6qrmU5haEpF0Sabj68hBTbUL8iWByD8CVXU/8K6R9YyhDM
	c9AOG9ixWd8GneeGX9LtxHVl8ABxMe4aRTNr3eWLDD3rNe5nzfELy/iaHSdgjd/g2FMhrVFW4wp
	17L4rIinmkJwyYd/E84pw2a6d+69hEEAeZekeUHpA8VHyh4f2raguvDjooYoIoWwiGukB26d896
	a/TZPgMUNJa67q1usej/XKn/AlY58dhiZkZ12u6ooxSU4pW/ilfR/yTqNUcjz/Y/BlA0RBz7/Uw
	m1aazMUQQhPBuAL8+UYHKmNddhKBSLCToW/GPrTv3A6jI0sy9ThrWHow=
X-Received: by 2002:a05:600c:198f:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd92d0a3camr30061735e9.15.1797404304088;
        Tue, 15 Dec 2026 22:58:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Wed, 16 Dec 2026 07:58:05 +0100
Message-ID: <20261216065812.1788737-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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

Export __mtk_tr_write to directly write to debug register.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/mediatek/mtk-phy-lib.c | 5 +++--
 drivers/net/phy/mediatek/mtk.h         | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-phy-lib.c b/drivers/net/phy/mediatek/mtk-phy-lib.c
index 4c4eca870bde..3e4fb899a85b 100644
--- a/drivers/net/phy/mediatek/mtk-phy-lib.c
+++ b/drivers/net/phy/mediatek/mtk-phy-lib.c
@@ -36,8 +36,8 @@ static void __mtk_tr_read(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		*tr_high, *tr_low);
 }
 
-static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-			   u8 data_addr, u32 tr_data)
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data)
 {
 	__phy_write(phydev, 0x11, tr_data & 0xffff);
 	__phy_write(phydev, 0x12, tr_data >> 16);
@@ -45,6 +45,7 @@ static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		tr_data >> 16, tr_data & 0xffff);
 	__mtk_tr_access(phydev, false, ch_addr, node_addr, data_addr);
 }
+EXPORT_SYMBOL_GPL(__mtk_tr_write);
 
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set)
diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
index 79e09727b81b..3565e39b96a8 100644
--- a/drivers/net/phy/mediatek/mtk.h
+++ b/drivers/net/phy/mediatek/mtk.h
@@ -72,6 +72,8 @@ struct mtk_socphy_priv {
 	unsigned long		led_state;
 };
 
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data);
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set);
 void mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-- 
2.55.0

