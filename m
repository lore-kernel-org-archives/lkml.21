Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911503;
	b=vwvVlsxjM7i5Vha2aXQ2SSU9TnEkLHFhYNdTAHWloOFvdYyoAEyMSvoGZjM8K18T3bnv
	 4l6er771uIPWKaVabhLucOvjbVJoQKvnRQa56HkbyViirz9imSMn7FiiGsM+MTuVF+q2S
	 wtnVOOMLeEd37IB9X4O0sCANyWhlg1PuK3NpvxmmxkAGriJdY0OU/tESb7ALerjmRyAce
	 ut/8qNd9tfZHDnk2Xyd4HPGcxEYLTdFxQXbFi+ZW0eQw20UNtTXamm7FEyUEqcBJxV2iQ
	 2cPyT8WFSK3nsXbFAlLISWW+HXuNq3CMmSzjLmWYOu2PBom3/U8ViaVtU2p6Eiz0CVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
	b=3eoHZrZZWlFdPJyrw4KnEtu1nXQcQ4Z2BefeaEW/knDylo2fF0oS6fK6lW37BOarGSYx
	 NNR5H1uZ7YoC8XBi4D5/Nh2XsUKihqje6PYqORz7GKN+T0Oh1xBLlYarlbb/wyzYEr15X
	 itHN2iV8nu1pMs7spZ1dJunz9CtH9S2EhiVIZu7/ujsWMGRkfVS4FBzx1r3WNebAMct4R
	 +Dvh64TvR8ZMvvx8QZvSZBQ1fitdEsUIFKxcFF6F7dnlJ2N6eDsM/HeiumxXc8Bg13HQ3
	 5Bv0/vOrFcndMu9Rv05cgBWmaM0/lIBXqVCmL7GyrnSXml0bXEmrZxXGH2LOV0b6vqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0A5606C294
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0A5606C294
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so15945565e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911501; x=1797516301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=HvRO0+shoOw3V/9Zx7i5TJnC6ZQ917B9M9jEcJLD6H6IDI0iyL6HQ9KYNujvR39S0m
         XbtXrJREeaEc1eR7pYLMMCdk09OKYYd0L9QEiFEWPsEbyxa16qvCq3cik3MKjYyrHMI5
         na9JuEI7Ei13uRAcLorefPp5yfD5WuhEj7TPXCH/HZ32REIKBWhHFiq0Yf+EnsHKzLQd
         8CULKBZ8iL4zSGerPDbEjqyCGI0GdYh59IGAbuy/bisZ0CLQn3dQNcNZO4SSasjByGrc
         DpEju4Rl2Iv124573XUtVL/Y4AhSTcQ9cibBmaUnsnjZrp+lQZAVJiJbflonzbx0LLiv
         CvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911502; x=1797516302;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=Y45f3aZiScQosgiBRGIq6bINKj6PhnHTa6JFWzbDXDf4q8Q+R7P3tOj4WzWWMSHv8W
         Ni/cQJMI5ICjU+eCBR7/soiBI8BfXFqcOi6wkkq9f6jqZGKp9qLU6FQxYcS+0zYdBpUY
         1IZTLwvtUzbtSzBQLY3p1bYdSUBV+91FpKGDQfcKZMGGjgHGGJiamSS/3HWEDdQNquPK
         jHlFYDFu84QAcd62IxMBMs26VclXkdDj7eKO0ZSwlfGYKFesjGD9H2vDwtF3uip33IG1
         kmwVCpHTAp9Bx3uousVGKHdhm/NpTMDfaPURT0FsBcUpe3tOD/n0BQnoSipm7gHxBpoD
         P7Ng==
X-Forwarded-Encrypted: i=1; AL+hErFnW4YvbKvjs9W0lxdCeah6gF2XkUV3o4FIvjKBwRWVhFD2TQEHmwAunFhmcIXVm9t0SRNE1eP9u4RZjZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z94k+uD4Af4m4Y6oZKIt+/riK1/gtgm/5gXYx2bZJ3z0zQz8AXs
	5kuozEawfjaECOeAvPXHg9CGO6E3XL1+W34pnTo+2k8zVbKu6hEs8N57
X-Gm-Gg: AZFdTZcyevtRneF2142RuZGL3mRfhEvn+PBp8CQauGcrKDP2aptHjM3N96HUJBYAUA9
	eyqD+1SAUSk2c4h5VZm9rbueyXVFpa343kJ94zyFecqUOA1g5PRg2L2q3qSpxqk0Iu97jhQcL1d
	JvG9vFpsOtCtKLQ3QG9bHblD8R7NGCy8hXgIQOwLlmShy05g1OP/VUkc1hM9028WNZyLg0m+ynz
	2TwkDgXRw8fznw5Loy9RGzLo8SgqemgvKwXo1dYHAKVHLGAezAsKXlZ0VB+YofDQsTiG2hH4zvR
	K9+0vrpn4F0SmL1gwuw6HUmcQelUKDT9+hSRINuqkiJMfH7dYgA292z0B6TJDJm8u6PtqSor2u/
	SDb54fyJAsehDvhDb1NBCJB7bESE4UVgXZrBTt3UrhSu99CIBk45WT+N3tqXGpQiRXkqujnNj8Z
	qvtzPfGPoJxadN0wvf80xEv7UQh/TEykL1GilS1VNXjuMnqUtmfxP6TRQjfpCiLr44IR77RgKRp
	o+ihbFnRL/3wKLIO7WFJ9JHuToqRXGkTxLdTtwc7/adizujJC1V0Y7odsIA4oCeboEjQZYUpQbs
	3dRQ31i2xqCc+mmMoZxIM6jsxvnNb18glDNYqeFAwaNthEdvsgp1unHlFVKCCy4s/kuVn8Jawi0
	qqTv54gMF0tMk/d+nXq4ucdGGmlHVTHG72A==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr24538095e9.20.1796911501358;
        Thu, 10 Dec 2026 06:05:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:29 +0100
Subject: [PATCH net-next v26 12/15] net: phylink: add .pcs_link_down PCS OP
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
Message-Id: <20261210-phylink-generic-pcs-v26-12-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=aQeZO4TWGLmraFx5Q2cjd99vVZoOzEiMTNsUI0vlsa4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxmefNyzOP3fziI3+oBSoi8LzQz4iLYysSl
 m/IpjuOE8qJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 12d8B/9n0Ik6asbvbO4Q8N6R2Ip8qUwE3aI62v6XrENavgbkBq4lSxMrqMv9LshgWXLcF3sIT/W
 x6X90IhXonM1G2Jz5fVVQxXwmudcqFpzc/b/WweaMqqk6QWtrNM2JdXwWzYrYEzH+0xz/Ex4SDk
 Bn95OlZQqPTIYJUoOrJ6Py/Qgv/vDvYE48xOwf1irD5dLmIOy0pRu8S4gQIfK779+1F9Tw0kYtN
 C9j8Wdegvy6jkuTerFQGffZepjHhITFodT5tLEE9mSWJ1mGjy0zNNZI8l11D7AeWSsPos68tTrl
 JdjSmHb8d/8S5PUxsFMb6pLCVJ+nsl1h4xIeqJxGkBfkceBv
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
index 0991f0f718c7..d17e41b06b78 100644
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

