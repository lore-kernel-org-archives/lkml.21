Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956333;
	b=J1LbuEY+VeRG78c7ixO5hxSDVFMtXGb42Z34Ug7Pk3bccjDs9rzkPCj9db2xGKV7i/2D
	 W5f183bU1aBC/+isrBZAdIQdGK0MYy13RtYYf53XkR4mNtXp2zVnp8TYnZR5mFitdQnOq
	 aSejTiqhw2R9tNSCoxPzL10DwI/yAxD4uuZ9WFb0rOaFw+9WOF80DeO7AWIRTjLPvcqHm
	 AhvFnZOk8/eF8n0GHv4hC1FQdXm4hPfduUVGys60hWbWjtIzmr7K4A9wfSSi8Das7vb7K
	 S9cAmgYAJowie+xADg1H+02bN1O5x/atjxs+2n5CVMA+N1ytvFl+oOQRbBYdwQfvJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
	b=IwVoVzDgcmHR0kHUARXJ/Az9olj/GkaDXeYxr8ssVu1QXcuG3MwHUi11evIpe3Piy94i
	 jdA6Bz3Pm9EM8z4fl+J5kEHwmiFJq2lUaR+owKoLj3rZCn1XX8nSDvC4e/VkEVzyohrGj
	 4lXqOpZTHXA1T2xwMyWGsJHid5+yQQGGjxTChz5vRj5SLKV25uE7IVJExurZqQDAyefdP
	 JB7gAn9HRDagMxn+0H7WiaLitW+VuqF65R8VzarBMLVZuZJrwAkc99FANyBPQmFWOO0DU
	 9VmP7wO7fv0uuotntb5TgNzp5WWdV0IaKjDkvbds5jFLQ4mrFhfXUuIiTsw1wiQ19ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oalv+zWb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23281606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23281606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oalv+zWb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso509258f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956330; x=1798561130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=Oalv+zWbNudgYUoz1Qr5lRXWp5uJgENUArdrAqHoMBUAgXxhQ2X1HgUDCxLmkHuwMD
         N+9PmPt9URA1VM31FMvFtyNxSn0bI1YkLEtIfcjzbEjcrnQRMxHnF0uKLgmuQ7XmbqYh
         6xqb+M4JUOFM9lnlJaBdHzTuZoEvq5CICNBCZuNEq0fHk6AzdNrg3cJ+1jEofmICO4DZ
         DR8e0uXcTCaKdnGN+Jnoxut3LJir2jStjMbYOM92ZBKzl1vtl3Ij044CWDo7yTCiDh7f
         xyL8wH/cwcsVa754jgns7AGiccLkRVVYNHai1KCqgnDBf2yDx6tzbhU/TIzF4Hs9GuvJ
         OplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956330; x=1798561130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=xNKWLKFtVqisTMCctvPZUm0ZRY9vm6dfq7qXEkRb/J2ntmtq1hi56kH0iQff7vGD7b
         S/rRmUdKYZgV/O9fc5essiAVl0Ak2l/Gse1dOIXHM5JMRQVBbZLI1bbTZcIGbEVfsCv6
         IevLrp0Gyw+0Z+1NcHIMpEjuTk5ZnqXrK3FDg7b9d2D0H7fKEAaoOO0KdsH3Qd8g65LH
         QDO9FaTHAkuXUzPbzsfQ86MpEYnn8ffwMcipntCqk/x2OthyxLdfTcnnL1pDxoaQt6B9
         g1HzxGNmZujLpqm3/zldUU5VWU1I0DnXTQgEQnd6VBQAIxQQ0vBQ+8uLsnmU4aiToyFU
         suOw==
X-Forwarded-Encrypted: i=1; AL+hErHh+d+OmjMY0BngQ2Kb1JgJzRiHDUZFM/+x3SlZ8ZuNH6YulHTxlSWpjDa5+FH9Ualcy+lcrpvaGzxea0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJhkKSbkRtRomjXzr8aSZMJUcxDouqb3JtMtPX1Pxp04wEsqTq
	p/NaLKUgawWpfPvLHgw7/QWqI1CUiw/A3gbJl3R7ZESYslOOTXFOMiHs
X-Gm-Gg: AZFdTZdjpsEeCCWT+i9O473T+7t4S/7Z3WhK2dJsmHIbRM3MPcuNivJjInSPhAdfqaU
	8+xAanfU9Za+XzKEgF9dHsAryey+zLlfa5rGTmpIqWFHK8+zRWzHFsDSoXNVEEbPPYcp0EBUjWL
	MV6s2Z6wEFUlec7HJwAdDg2jfvjq34E7n99sGJeTr7d7wgTT5SQXIrtXkZ0+/ELXgF/EHo8gHsZ
	06/f1o3ddkRCgGcuOtmk4Hutx0xSuJ7VNlEp7up+K1uRpV8u7Egj/G1MbTb5sFywm22Me6sGLSl
	ulOYiuBa5d7pWwUcDSd83h2/gVS2h9JgtaUdVNEw3qN+oBxlx9JiT4QESQT0xN4OvVoQsaID/zi
	BakjrP5WhhWOZvysYkfENvQjIySDQxdtQJ1Ze1rWTx/NcLIyuv1r8A0ZdqvgwROt68NHtRcXYtg
	pqxHo5BC/7c54Ap3foS7nzxDtNJcT9lkCWGY0nxDyf3BkjMZP+DZyvg0wfBx8U9Tp6NFPg3EiD6
	/ZsurdYYUSj8oDhigWcRlxf+cFnySH/E33saPII/FSabSnJg4gfEaCgVkc8gReh/UIlG22qZQq/
	Pnj4RQDl61FhyBdEz/4V+usP5bcaKvHbniTvn24xFsnWuS5KJwKxIWz4ZpqPbszpTcbMlpHeg8h
	WbofqrHKwZe1nYReCQNj51DXn
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr4776356f8f.11.1797956330445;
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:03 +0100
Subject: [PATCH net-next v27 07/15] net: sfp: support deferred module
 insertion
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
Message-Id: <20261222-phylink-generic-pcs-v27-7-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6105; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=IpRI5xtKm6z8dPfIUrucczUi0e8d4S4CS00V3PrOkPk=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBQis1Maam5v1+7E1B/0Rhxe/c4xUZ8paD8
 yiWUpRK+GeJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 16BTB/4tuu8yuWbjDYTRxr4JpiR4DfQvh3i/NTSaTvB2WJ9PUsvxIwF3kMV55w68SxPWgyv0TP2
 LrHG8qVADBIv47LrYMoETf1Xsadphfbw1kNU7a3UJAr9CiTI3KriB/ow+D5j4mf8XDLDGk+8D0d
 FSBHZQ2ES1yJEFjqqu7gBOCNS5K2bnOJKX++PnwyAwJ3o+9+ZHzBmN82J/Oldpykmkoj6AJd6bd
 GC8sRGS+FD3BvUHDuy4roS0+64JQxq4FR5MVr7Wn6PqXSAknTH+nxTj6Mu8rZ5bqDK3pPJRRb7s
 S2DvWoqfnCzJn74HI5fh3CZ23fUq+AJpqhzjIy9tcjTnm3co
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Add support for deferring SFP module insertion when the upstream
device needs a dependency that is not yet available. If module_insert()
returns -EAGAIN, keep the module in SFP_MOD_WAITDEV with its transmitter
disabled. Other insertion errors still move the module to SFP_MOD_ERROR.

Add sfp_upstream_retry_module() to let the upstream retry insertion
once the dependency becomes available. A successful retry continues
through the normal module power and link startup sequence.

This is needed by phylink when an optical SFP is inserted before the
PCS provider for its host interface registers.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/sfp-bus.c | 16 ++++++++++++++++
 drivers/net/phy/sfp.c     | 17 +++++++++++++++++
 drivers/net/phy/sfp.h     |  1 +
 include/linux/sfp.h       | 10 ++++++++--
 4 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/sfp-bus.c b/drivers/net/phy/sfp-bus.c
index 8679d27bf1ba..66ac02f91bc0 100644
--- a/drivers/net/phy/sfp-bus.c
+++ b/drivers/net/phy/sfp-bus.c
@@ -563,6 +563,22 @@ void sfp_upstream_stop(struct sfp_bus *bus)
 }
 EXPORT_SYMBOL_GPL(sfp_upstream_stop);
 
+/**
+ * sfp_upstream_retry_module() - Retry deferred module insertion
+ * @bus: a pointer to the &struct sfp_bus for the module
+ *
+ * Ask the socket to retry insertion of a module whose upstream
+ * module_insert() callback returned -EAGAIN. Call with RTNL held.
+ */
+void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+	ASSERT_RTNL();
+
+	if (bus->registered && bus->socket_ops->retry_module)
+		bus->socket_ops->retry_module(bus->sfp);
+}
+EXPORT_SYMBOL_GPL(sfp_upstream_retry_module);
+
 static void sfp_upstream_clear(struct sfp_bus *bus)
 {
 	bus->upstream_ops = NULL;
diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index b667cf4db1b3..1a5504ba86e9 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -43,6 +43,7 @@ enum {
 	SFP_E_DEV_DETACH,
 	SFP_E_DEV_DOWN,
 	SFP_E_DEV_UP,
+	SFP_E_UPSTREAM_RETRY,
 	SFP_E_TX_FAULT,
 	SFP_E_TX_CLEAR,
 	SFP_E_LOS_HIGH,
@@ -111,6 +112,7 @@ static const char * const event_strings[] = {
 	[SFP_E_DEV_DETACH] = "dev_detach",
 	[SFP_E_DEV_DOWN] = "dev_down",
 	[SFP_E_DEV_UP] = "dev_up",
+	[SFP_E_UPSTREAM_RETRY] = "upstream_retry",
 	[SFP_E_TX_FAULT] = "tx_fault",
 	[SFP_E_TX_CLEAR] = "tx_clear",
 	[SFP_E_LOS_HIGH] = "los_high",
@@ -2841,6 +2843,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		sfp_sm_mod_next(sfp, SFP_MOD_WAITDEV, 0);
 		fallthrough;
 	case SFP_MOD_WAITDEV:
+		if (event != SFP_E_TIMEOUT && event != SFP_E_DEV_ATTACH &&
+		    event != SFP_E_UPSTREAM_RETRY)
+			break;
+
 		/* Ensure that the device is attached before proceeding */
 		if (sfp->sm_dev_state < SFP_DEV_DOWN)
 			break;
@@ -2848,6 +2854,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3109,6 +3117,14 @@ static void sfp_stop(struct sfp *sfp)
 	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
 }
 
+static void sfp_retry_module(struct sfp *sfp)
+{
+	mutex_lock(&sfp->sm_mutex);
+	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
+		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
+	mutex_unlock(&sfp->sm_mutex);
+}
+
 static void sfp_set_signal_rate(struct sfp *sfp, unsigned int rate_kbd)
 {
 	unsigned int set;
@@ -3207,6 +3223,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
 	.detach = sfp_detach,
 	.start = sfp_start,
 	.stop = sfp_stop,
+	.retry_module = sfp_retry_module,
 	.set_signal_rate = sfp_set_signal_rate,
 	.module_info = sfp_module_info,
 	.module_eeprom = sfp_module_eeprom,
diff --git a/drivers/net/phy/sfp.h b/drivers/net/phy/sfp.h
index 19fe29d844a1..de0b89f6fbca 100644
--- a/drivers/net/phy/sfp.h
+++ b/drivers/net/phy/sfp.h
@@ -20,6 +20,7 @@ struct sfp_socket_ops {
 	void (*detach)(struct sfp *sfp);
 	void (*start)(struct sfp *sfp);
 	void (*stop)(struct sfp *sfp);
+	void (*retry_module)(struct sfp *sfp);
 	void (*set_signal_rate)(struct sfp *sfp, unsigned int rate_kbd);
 	int (*module_info)(struct sfp *sfp, struct ethtool_modinfo *modinfo);
 	int (*module_eeprom)(struct sfp *sfp, struct ethtool_eeprom *ee,
diff --git a/include/linux/sfp.h b/include/linux/sfp.h
index 5c71945a5e4d..7fd4ebf1c74f 100644
--- a/include/linux/sfp.h
+++ b/include/linux/sfp.h
@@ -550,8 +550,9 @@ struct sfp_module_caps {
  * @detach: called when the sfp socket driver is unbound from the upstream
  *   (mandatory).
  * @module_insert: called after a module has been detected to determine
- *   whether the module is supported for the upstream device.
- * @module_remove: called after the module has been removed.
+ *   whether the module is supported for the upstream device. Return
+ *   -EAGAIN to defer insertion until sfp_upstream_retry_module() is called.
+ * @module_remove: called after a successfully inserted module is removed.
  * @module_start: called after the PHY probe step
  * @module_stop: called before the PHY is removed
  * @link_down: called when the link is non-operational for whatever
@@ -588,6 +589,7 @@ int sfp_get_module_eeprom_by_page(struct sfp_bus *bus,
 				  struct netlink_ext_ack *extack);
 void sfp_upstream_start(struct sfp_bus *bus);
 void sfp_upstream_stop(struct sfp_bus *bus);
+void sfp_upstream_retry_module(struct sfp_bus *bus);
 void sfp_upstream_set_signal_rate(struct sfp_bus *bus, unsigned int rate_kbd);
 void sfp_bus_put(struct sfp_bus *bus);
 struct sfp_bus *sfp_bus_find_fwnode(const struct fwnode_handle *fwnode);
@@ -635,6 +637,10 @@ static inline void sfp_upstream_stop(struct sfp_bus *bus)
 {
 }
 
+static inline void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+}
+
 static inline void sfp_upstream_set_signal_rate(struct sfp_bus *bus,
 						unsigned int rate_kbd)
 {

-- 
2.55.0

