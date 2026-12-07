Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607368;
	b=tFuEim79lD6opIUxQsFCrTIOiy3hbr829+31CGsUV0kaVS9c5qMQK1bYaWfI1dGIqFXr
	 +VPZelzhRk8Y1sSKzuuSaXp/odS3qXhR6WT+URqf0u7sNc4HF8vDkQZ5VJXX5CSoay56o
	 C5J1rJbYGjUGMl5CNMEVZ3jBjUHeyitH1mQ64HvIf86at5zW5DOfINvgoMAunZiwK1sau
	 vZAnKBwcPO0Si95PPZpQQF/Oldw0UhaDOITE9Qwo+w7hEhzTNKrAG7cmjcisMPaEzTbbo
	 NnZZ2BYZ8CAgrII92qI3/oylMJu0wtOHVM0+ndAD4yfaRztOffd6uQs0rIVYygbzxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
	b=YEUwXYRV7c8b+s7udsu62ukHSAOcgMBjDbf9gz6GdZuSY2XjtjE9a3wFO2PJGMQQecyF
	 6pfrcPy91keXAh6cEIMzJnONSnpZ2t7qSnU3j+qvyDG1xRtT6w4Bsuyd+YC2SVaRLSJlU
	 B93r3fU2U3FwekuN64GrE9UuLdXpYZKXrT6IZBSM9UpQz/Zp+gF038itnqyTAGuEJhNuP
	 YUWrkBxZdYW8Z4yYyYlIlXwskQPpcCWvj19iwZxn4C6sx/q44ZNmgmppmEfsLGPgZPRU8
	 XZlnzDnnKp6mY7WT6iRP2UxFnJaMVTtsC1frSql5vmqp2qCl+k5bpJdoz8WbTePbVZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IDd1iIH/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BDC606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BDC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDd1iIH/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso27014125e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607366; x=1797212166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=IDd1iIH/kvDBocYAtwIslNgekimzy4vzXFZmSsFINanIcaGzpqw382TyuxcbdsAm49
         QBuTLp4uf+JGRcl0YTa5GZRU7FIsrn9ETKdrU61MRkNNkw9a+ZnvDL1cIyUoWUXft9YF
         mYkztvTOpz8KwE5ZgyGhI/aFYLyDH/Lmfnd4RZccjZqj0KAlVGfEf4ZZ48JoNaAVsd0K
         CnZX/pwW0c6GH765ofntv53Jp34EuQQ6klI5abubJL+dTZaHkp0HGFo4dACoJVcCiYlc
         7qSRrIIzCFi/gkISWsGi0jcpcfPJAHS4NAse6r5O6Slo4hxoOpq6g32tzYyL/Fq6vn2h
         L8Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607366; x=1797212166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=dsUp8KfF/kThc/aLx7cXd7vKIB4k6W1cxXqR+ZcUXhu/kOfvYxMcYMIf0vHaWnURB9
         9A4SNsbXRZE36Qd1hGOByXS7F7Hmh+mECyXKmU9lbrbruX4nM7Wn73fcp6+p58GyxcAs
         jf27U0w2fEejVyqUJ7iUm4pb47u+tQA1UOOgoUC0NHXYSFRCjHrJ+D/4qPwB6zyPbHXh
         AbBP/Bt+dvROBvdQT/jViVh25HYCIOqyCqripSOc+9Nps+goND2kjkDIZW6K3DBWqSip
         KwTTfiHNwBxv44ySoGMT6uSHUrRbUM67LLMt1x61Cv8DW+JIlNQg6Zboxox8F04WeZZL
         iCJQ==
X-Forwarded-Encrypted: i=1; AL+hErFGJKpl4qtXncS2eHf5RK6xMJhEiTGZkQ0pbCcigIIXPdpu5Bqdj3oLR0/DxFpfy48qrsVEMbkNe/y8b8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WghlgxroMfFR99IdX+3GPjcsemGTeNtWxwHMgIpxlHC/Hx00Z
	joN7rAqWbij+3jKAN2XEXxMalEd14cpehoF9ZSmqbue14BJqgbms1x/G
X-Gm-Gg: AZFdTZfrMrbVOaWXvt6sckE+JIHOTfUZ5PWfij9R8FV9W3MV+iT3/ZD7L/ge4JwZ/7K
	B1eNcH9p36Xf+WYGws4yHRboKLb3G1hO16A1Bk234knmd96cNmlfY1onIGL1aVHCFtoEeCiYd7y
	sLzNc0kwOyLjxvU0sGJ9dKdipQM/KzsOPnL2UhH03LOQhfnLClzizI/Rk5BT0xUtqlhNHp9aNvd
	c54OQ7P8MoJUQ+GEAU9FXCUd45oP9JLBkr/x2Haqnk6ysYLgZ1X0nvpv6tHgmOfxHlcGrlfwmTR
	kWuKpQQGuX3EfP3Xi9SIG1AntkbX+zPngnn77pEQRj7OiFafrO7Q4KBxOq+wjxBf9MebwnVeXEZ
	v0sWboPYmKGatnTi3sDurb5nqv3oZUfYTTDzKunyTjs0Um091KhwSt9lIbtbBvDG9TWWPhRZd6v
	kf+tl6zsv2IqeiFT4GOI9DANJFK7+kiajtVYg0Ef9Gtdvtp/YY6tKD9UQXM0aIQXysctSKx/dWu
	5oQagTH1DnWqfeWuceEfLJRglm5ZM0TSdLE/Eu2aeARatkkaRs0jipNWEcStBJ+FCySR+DPp3iK
	PhE/GWvqKQ1Zgnk0Quy6S7gh0Msq5oKT5Cds5nGm1mhuamzDsIlVMFBEn9sWSsHpNJK7CymNr9Q
	aefwWrnKStgg/3Zo6HA==
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr204398435e9.31.1796607366016;
        Sun, 06 Dec 2026 17:36:06 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:05 -0800 (PST)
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
Subject: [PATCH net-next v7 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Mon,  7 Dec 2026 02:35:29 +0100
Message-ID: <20261207013537.329845-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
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

