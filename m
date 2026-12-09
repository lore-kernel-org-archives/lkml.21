Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844438;
	b=VNdvRs7byQkHKeqBTe7l60MlEsUNc3OH36mUbLDSM3NgP4LpY2efydGoK+SDArLf4Ml0
	 lA6m3SlCCQbTWW8JSc/zeh9nPZlkjz94gArHQ2Fx26GDPumGJ6IewrdYIQybszrzHdwsD
	 Bh0v/o1wl6OLJphL6wOdLNQpi+SRnRrvBj33tWV/9+t6pNNy95VG7FEry3fMEBrs4ZnI3
	 wBtsprcyfdZJjEVtb7kFN8ukopnfbP6xtmlTggsNHt/bwIzTXICPQoCpFvODbLJUITeTZ
	 3AW0TIppzB9k4/8W506gUsUfacwwG1Tgx5T90J0VTGreIXM9gz1qXw9ztpHtPgdFvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=4OxlGd4Qq7HPm2WGH5IFpAExrZ6r4mGRgaK6RfIsw/BRP0e4YjRxHlWzP5JQ3WmqCRYy
	 pZK7KUxHFGyUpUsuJi7diZNApM17FzdTnj52hid1Nx25tPtYejQezabQLtGRM/Cr8gGQu
	 EdJpw3lD78qOoa4+knk6rQ7CPGRqOkwP38zBKNAmZk2mzJ0FtwvedGXqSJUzAMLxDcxZQ
	 jOGk+X6NC6/RwVOcTwjedfGs8K0nnZDR/hnqG/evCi43bz87qTZpbY4KynGslRcXpiPwe
	 h0Bd4vM6CZU1TjdwtG+NJFSYxQK1LrWW2VYsGcE3BFlTLrRMHQqUgHS9D8rOcPDjIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5637F60A6F55
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5637F60A6F55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so11500905e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844437; x=1797449237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=He7nh3iGMO1c7o+htKYOrtTCcUn3jg6nnArp5QY4LNgyx8ZdhPQbuX32kCowIOX6Gt
         DzFFADXM8WGsvTv3hRR3kIm8k1HfsMRElYk0+IYz/lFsZy+7Y1BY5Mz4cwuIcFpACgTG
         0yHdjvqJiiQ5jXJLPFgV0njDfkTOEZJ4sgauUXI72/eQ6zgJaxKUgP7zOUu9H7rQa1HB
         w6Q7aYHdCEFAmookhPHkDnGhARVKiSFxOlhzeO80nr2trsnx7rc0nW/r6gUKCzVXoJwb
         4A/Q979zVve6YPtXhofIgaCxFM9V+8dbH+xXoHeFs8Af2p/bBpeHVJesCERbPOHzcgzT
         kR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844437; x=1797449237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=GP51Tx3zd3isC/BgbRRTLDfl8aX1DczmKCwMmNLgf+F3y4XPcgzrX83ogIAnLdXgCn
         hRuCBg0oKq8Ardtm5xdmYWzZOdwKimmxj+mz8OfKjatV6lixx4OsHOlL7bY5yTKyutkk
         BxiKpQNjcQVekN/40bHbZwiOiaS0wYEvFA8CzPvnWN0zTOTzKA2SL1bLHAvaHpNac1XF
         EAj4amyRA4097a68iI82cUfm4+UWZp6sBMNWfnNhywdSgVOTMSzStUkLClpV600wWxj/
         yI/jBmfNzMVK86Rrzi8WsEqyQry8vcbKQTkDgrg7jNoTkgBtoMTZUEr8MABPHO+bRlt2
         2GFw==
X-Forwarded-Encrypted: i=1; AL+hErHYWEa7LZt5nTiOEnklCCaYZVYGvM8iRug7zWG5NOe4NViyKOFIVP/Voa4yPcofAoueaYYXqyBFSwNj3hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J2NVyAsXtgFr4hxK47uy5hrToH0TdqJd/u/N+z7XS+xSqw57B
	rB49f2Z6eNkJcOBW7NViyYM8zPehSPG2m1DidaHR3JwcJhNmytjMr4vr
X-Gm-Gg: AZFdTZeH4FJOh1UJcAGbunBaoxquhqyFOdyS9NlTo9wN6jFhbOlqBg9AXLKJoUXqDqo
	z01iZ3gFZOb1772ShqmYq53knfX2hN34QusEb66euYZhxOTOEQy6E4IIKCEsNRxk+O8lWZUZbwO
	+wGcQoDkSX4ucVUcLR27ATEHwPvamw+iPuuDhGSnqDrJYd4vrtdQ+loH4/G4C0QrbcY2xbSrEg/
	bNRdZKociPOBASvcRX1HJsZcXWua2PmtXP/jJRDdGpdR8pWEmBZd1lZwRSyb4SSKvrJSfLYf7hH
	w+4YXPAwyaR4Op0bLCTBi2CPlmVFucRorZnYWK7CvCT7obLJq1iEbQRb0ccSSfX3rvfd31slpl4
	ElkoBBIlbCp+dquCo+L4oA0S19EoAiajSxXVN8EpSaaqJXGCUKd+xbZBBZwrONsSrGFbvNJugox
	JCafVH+LbLMWbaXZXZ3yGFtaRkBKAVcLPDmqL02SUtGV/Hbb+VRVmHmoCGbiXwFuTwXLunLkFVC
	3zEocdQY1z5ak2gF6cjsneKcgrtYLD9kJydDVPZ2yNgFX2imiXzf2W+dymc4X7OPN2wMTmCG3Fe
	AYFKO84eQAKPKysBxlJnrHmlg+jgZnNjtuwvhZg5sPXEfFil9Z+5FngfBO7S7zvlHc0p+I+zUYs
	8zwQRmRRNBBMht+ZtGGbHMuFukojcFJnvpxq3d91yo5yH09nuxoTi1nw=
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

