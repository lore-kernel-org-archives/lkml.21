Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906119;
	b=0nC7tsPrC7Db54FO76Qp9Ct9Y4/GsXZAlNECqRLX+1DTFDtc02V20GciuUqugD63CZWh
	 RjMmsYkZtIQu5Far54Q4YfZ7RDEvU1zYHBnoFtfelBxJuB6Go0YyiPuJQw4iCvgyLDgPN
	 crpmaXg0TGEPF/TBYFW229qhe7jEHSySTGWrzwUKFXoe5DI5YReBc9BxU9+iHhwc3yHez
	 gaCpFVSgwTxk7iF+14p3x9eBaiDXBiTWJaDWdIJSO7iUT+1kO0HMK4aLU2AvzvfAQ5cP/
	 Pgd6zu1D6cmQHxrpw21Oik7ciCEWN/O2kFiHzCs7nrHZOyLG/VAJ67KWt0/9g3SB29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=Tw0gu3iJ9IsM/PuGrqQmouiefS0ob41jCvSYxDqSmmUSC1LUeTVkq3bxA1EnnEZuLuPT
	 XIm4EPCYSUjb6y241YLTkq9diDSCTmnYiDpqKHPgl6p1O7gtIgZV/lzgWdlXCjYyJ/wUw
	 0yduHWdRswCURfLJKjNSMEOM6T4/GcDcBto7WnP0XEyTz2uv8cYs7749qTLoYdtIV9jfl
	 SRckmNrqNHU65gWztR0BBSDLP/FyA2qjjUPnjLHOhtQ/Glcz6ZjHc0lAZ1HeM8pcONE2O
	 mGoXmQQO8ujmAH+bWO/rXEDhGYtPglmTnTfZ4+cQUQpJ7K2OB7Heph/wfIV7zTqkcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2E960A2616
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2E960A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so15390565e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=mprLPGNz9wo5ZV21x9VFUUPdCrIA99VFmtUc5b4xqFUKlSfRmNAQhGmJGeHosa5LdE
         887jluXnEw5JHy6fouP/7pB35v9UPHxMc50tQv+ENYd1kyMui8HYPbkZ6MyUh4rI1gPT
         F0BQc0Z7tkIqfblGnTcfzbwt6RWSS0wzghM4cfCb76L6EXQStzyjTa8ugJP8BdllRIp6
         TyBD7Kv2aIytEEIjoNQtrnMwqbkK8YbodDgbTgrDJOYoVA1Crn3b9q10wlTcUNUmIB3f
         DImn1l7J5pSZH4bx4oRd6Uo6/WDJr7RoVVncBtqa9pwUlRjer3E7H9zUAGhawPFMXKJh
         Q5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=GIVUywqkPxJ8eMtw4R/Q6I5kbqgW0YynzusnA/p2a1AtjJn6qheUZM/jnDCtmpz88r
         q6dDvFIvo9dPRYma0OT5DmN9kMHwI7Ik0wZJ1K85wE/eCk7lBmJ2LaD2Wuq/vjhIx8do
         D6OZAX43IL0AdSJeO8HEDw2dLE88KRZWIp3zQDSIunxsYXzxhqF1DrSnfxDmHTkgEtSe
         /sN51rdiv9LKSWJPwaM5IPRrNdl4fXAucQg8RRWYC/do0Kj3cXitYIi5fXHssumyz6Du
         U5am6ZKbwSKkSCm7kM1xmxlx+UiBrtkz4U8ZG5o7leoWPIwLOrfrHzT4vW7vjvm8Y/8j
         m52A==
X-Forwarded-Encrypted: i=1; AL+hErGB78tg3DlZHX7+9ca/ONM6N2zlFkBXAoPGC2AM4ZgzZtwZZnm39F9PHVJ7fhtfIZ0TwRKu1eW6nANk284=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jJXkEwFP4h8F1w1rTSmA0x8UOg1FfMdQ48k6f/1eQFlZjRVVs
	h1F4khSAmsPR3jOXfr4pLOuekt6XZ+oN91am8srs5av+nd3p93mKMEzX
X-Gm-Gg: AZFdTZdiT2JTKlwWuJF8gB7ze/3eT6izd2MLdorF5DL4ooLv7DeXO9vDL3oj4bSE1oS
	aySsH5qu+s2nRXTbTS0xZSASphIDH3NRtqA9+uH+zRZYm6UPSmMRp1ngXc9B26o5MYqYVeoYqPJ
	4CaJ0p29F88lNXqJs7suxVpwOjUnQ1oFU5Nac2bO5zPGN0deIWjOdvHx/KZonT8e6VfUFc6QlR9
	Ab1eHDf3yjdS5My7OhnokB/vfO1Iv2+2R9t3jzB65lKL9ccBtQBJ9yNqUAeEv0EikKGzB3odgm5
	jcovTvkBAscYLXn8Cmxbk8i78AQ3sLWlt2K/K4n/cyd3bD5CDGFv38S+M9dcPrsuQ0FMl5EzJAJ
	OpZPR2DVWpSqcwNYgK+fAZ4uKqCxj2HxvLdMIIEFPzjyoXD9EdyfzCjLls7X7qxCuLHNhhCUNnY
	DCr15jJVEiRyr4SKCt/LzZg0fp+HpkPsQ4rr9GLjX357IVIexVfGCvrjJQlILtK1Nee68GZ3PLH
	ixv3j0dscwaBkEuKrMwDO6e14dkh9KG6cl6mEI7+Z5vX+lDu0kzztbhz+A0S36pjPBBiSPSm+lv
	CHHjczJKhTxv992ujYsg8YzXGlRsF811xjRyNiYP8C8d8mSOymjZhRebND84ZNFjlTGqfUwqK1m
	/UHCand2TghXbAILHwf4tlcmASr1hqMCA+A==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

