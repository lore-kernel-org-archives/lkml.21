Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956352;
	b=aR1Dp/aBxHccMQY/XZsPUvKb1/JvEBN5ZbtFdaeovqOx42X48B9+5estDc5uGxjrUwVA
	 doIm9SiDQ3LIipBrHc1ayqzlm6mii3kT2Dr/PNGnfZEMVjWZERuwYcghBAqGBOuhAgQqg
	 BlQxlfPuW+NeLRCXYCl7uHJjWruJaP4CbXM7pzVnEiNKc4kE0HlSimI68LParw5nY7e1/
	 Uj+1YKpTN2bjidScBQGcuR3o4II3Ux2O4XfySXLcdlDMLsyBep19jE5T8zvT13Oq3S5ib
	 Zqrmf/mw2USFHoe57N0nUuHWQaCKj6tWCfhYg1Coh/fK1enbpDifM7JnGXnfQHMXMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
	b=0NJI3QBGP74cBWJ4BLQ8db1RQx65MC2Y4dk+CkDz+rofqWinG+jyhOoptjb/YQTj3PIf
	 h+yN2h5UrnIXxAKy2jthKf1BELuubVYtoEt+8HivG3BZOzp4SbQoQzTeHCA9pVkQpdS4A
	 61cEzpsGg1KHx913gSiwszq8vXmEdqWnRcm/HweUcMMMFSUXBiB63EfqONV+y4RMLgpFt
	 Ppy/uGv1/dymC7T68yTKN7kiixW9sYJgAZbPyZlpq+Qs2Qk/UJIB6Rd7IAJXbL3BEziaK
	 SHvcP5EgG5ZdCT8AvobQWkUkNiVGMfOTgG/S5ZbxLntPSQB4SaWktjHkc8vN1Jl+iPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJwFUKbc;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40F5606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40F5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJwFUKbc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so7278275e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956350; x=1798561150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=pJwFUKbcxKmgDlDZy1O9RH7JM0jE+PUxBVNtSXsHPDQ66Bn33Ha1I/8MdgyLfB3riZ
         njZlBC9nhzAqpJygXo02ojDB8+gKI2SE0QUizi81tVOIganJOERHVxXAk04IVf4lEoi2
         JhiEWz8m4UM3JRZnBmJo492dQfS9M1/LwaepuKMyd+1kAVX78y3IHgHXXnjUtCfoMl+q
         gdhupV5xoYKiwyfgv9mHajTRhBARNg46aMRy8aIrlFu5/MkuJDRwuypAVdNCEghMChjf
         kA4kguj8KwzwwupVHiwVt2R+wKAj+wY+hgukV0T6rGPy6EsRqecUTtBudD2pClK/0Qwk
         X3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956350; x=1798561150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=Npblz6aBTuW0zrsE3lrWmu39qdGc2sHwmKlTvImxbG+g4RZ1id7FHq4mYpg76el/fX
         y9znU0hOK69Wr+0K1kg0XrzJWjwKoJi0YVNe6jMeeRRFZdP/XWjIl0Bg+diMPtp41N0q
         w3gmEVPWb/f4KNT91vrcjt3ROGy4GZ7ZjVfjo6NZ5FCdGhoRz/97YxMCeV0eKR+4U+pX
         ACZ8tVW7GbAnJMiMaGIS9ZopMgTm4/1N41uGPE3ueBICHhMPtS1fIXI32wLnTFZZOR2A
         bUaeHtQCt40GJ00D9S9DH12tUJIPKAyQV/hLjWEaQYUIQlISazaFvykYjdE4BIOf5ZIS
         RCbA==
X-Forwarded-Encrypted: i=1; AL+hErHg6DoQ97tnNsg6UorN5mEQgEbbJ3A8am9xlEHaDCIYsCAkyiL5gpnzPhxJp8vOU91otcoYfO5QrKT+RKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Ycj06wG8vS83OXtl+yI40KSU/b5F/KgoI8010ftAb+l+Aa4C
	g1M34sO9Cwfe1r5GwbVwboSTCBt0c14ZpJONbaIByhF7WJCGBbEMBhSl
X-Gm-Gg: AZFdTZcOb6h3jOBJuqC58/KVD7fiiSsWyOrz66WtlGD/xlYhA2S91pu2qwUt1F8QE4I
	ormnQA2DQuNKv2jMErAnLH7RUWkI8M9/kAqBu3VrgmXLd/tLgRioOpFuuvEKunIrKrpPretFbnH
	HIJKge51CrH0qPvVvLWNI7fJDnTgMmC93dSRfk8hyMOrWNVX7UxccOMK8BRoKxcvnzEMpxpFmbL
	WdB4TEJlup7bjcBSWPwg7MWWdn0GJBnDAAajlU1jPa+vLFO/hQ4nKc1wRHn66QqQMSrYHb7rymi
	TdEn7Femy8oNHt0PMDmdi87LVni5MFA7/DHTNUvagW2aC511hRMI+uMMiO1riP6iDW8+Q4Tv3Q6
	6kyQTA2GQfbjCkuhtlwWV9K1Ctfbkv5RtnLsKNB6WL1Lrf2BWxlJFQZiopmIvmBCY0IGBuxiTtj
	DQ3OWS7DtAU+1v0ba1m/b4YGNGpDIe7KeDmpy+S7A/+vbzzK+Zbwdx1GgklysZIQae8TH9GDBag
	+cYktxBahncH1TaRxIaiA/zjStrmfixvhGDmJw3DNUz32IsxN0Ia31VI9CT1HNyZDb3F9bYTEZC
	ROG8frtWDwSFqefp+By12r7m0ABzjaTyBuLtEM6YDyQHQ7zl0XcGaEwbziBNTYy+RS92xhhxByx
	lOskbDfLQGhM0tRl74mYfCWHA
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr50849075e9.31.1797956350225;
        Tue, 22 Dec 2026 08:19:10 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:09 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:08 +0100
Subject: [PATCH net-next v27 12/15] net: phylink: add .pcs_link_down PCS OP
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=X+4gR1RVd93yd64aIVxXCir1k0LWLbpydYUTxvCAlfc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCI2YBUWsMOpUdzr6PRbs+BwlyXZ6Z/rNOj
 mIezUlrJs+JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 14igB/wLbtvSsgYqrhbuK9SKTn2UVO1xdSWI8vWmIT3pYXwMVgldDVsOMxqITMJ+3lZKHiKtu+5
 Z9s06wgy+oRajra+XmkK9X33i430DYalq2Xk5gUBT8TcVnh/5+bxnw+lz1ZZljU0mdVtUyuU/vf
 cGqsiXx+vAv0HsHl2aRxqNxFgq3XnuiGQ1AlQeqtisJAWuN0mdNRUQqMGZTLaKweI7XRdpmDEw4
 89n/Ehr1imQc0NBbVhYamn/KxXunaZPDYenGs5v+vtz3hBfc1YqVs6/+vm0e8pIG/6hdB4rqB/d
 wSWnAfXwu2+m0l+7kBu5HabObEvlu2W0hbZY/ciDztin/oRe
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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
index 2e6a43e279a2..c8493cd6f295 100644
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
@@ -2058,6 +2064,9 @@ static void phylink_link_down(struct phylink *pl)
 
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

