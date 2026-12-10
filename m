Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906109;
	b=GKEeMC9LeQqdko49IPzInoZwF4bAB/dSy/U1mP6ZHue5idYBALIOMFM1DXGdi/om6dXA
	 qWuQQat6rPcaDwkl7SeQDqjReYMEB2OKfh5dGuFM9SdtUUtRdUQ49jWeEB3FPOoXU5rdk
	 Z/1AyEnkcLCSo2HzWvnoqKbHizOxv5RMn0s5QTwk0C7mmbJWJ3amV6QTVuN+3CdAB+6/s
	 lKgtXMpUDT72AIFUXu9kA72+jlgeyo1m5HMPQuq3PVwkEHLtq7takSy2o3TyxDgv09cLc
	 6JiyTV2fJhh82g+e/7TYyuxXQXH49YQZyA1nF1f3+fXFaRWD+XwABSDQDy0BiCtaFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
	b=lSskdaSgwNAqscjZA3i1mhMkpovountUX04rNyngBMI9YebASHvJ6mSpuSi5BmPJ2nPx
	 NoyXgWYPyqhWAU6BpdSxAFNptskQZ791/ulBhbyXjE8q5Otl0SJhbODHELlkQc0DvuNrq
	 NMGAgH0OO+aVL91MRVU0boPqiOzr6DxbGX/Uy4PZlhxmtkd3srse+S43EVEDlnfS/eB0J
	 +1pFiOUoN2ixffj3ZoaoafgFZHmw3XegonOfrgopjhyzeTnTUvfFhSizZRt7ibQL+kup/
	 GV11QiJnhQ5Xx6fPhbNt2L/q/peWBZhxJV5tOmtj0bOLgkSG9+IoXbu9DuOFx9pv/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnP4f1P;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF78C606A69F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF78C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnP4f1P
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4046755e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906107; x=1797510907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=uJnP4f1PyFi2Izi766KU4em484Qz8Ls+/p4UjRBAcVqNqUa7WeUN0TrGNWqSTU/GFA
         szE4eoxwNdzu7onLbL6fl9adDXoKrtvKNZulWkOmglxplLW9VxeNCajhZf4zO4L4Vf9S
         iE0Fi9+ufXtQ5KnSW4FQP68XICz0gWNiEh7GaCJ071VpFrSQml3HkFRDcE8pN1yOi0ET
         yTu/fuKXoJbPX/tkbnaIkWD68uWowgOdkYX5q3vX5/IjfZ/r8HNioM8nd/+Ij+dOPpog
         dlpEt2pOI5lVM6HwVDKlVRbjqgsOU8RJrOKAz/+1dmKXzdg1jry9CejRu4MM0ekieLO0
         DpiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906107; x=1797510907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=rpkoY1+n/sPqsReEjc8Gm7BWnJb4eRyFdsltSp4+xn+JcZOD4+kxm4MI96fjTrCU/H
         bQ5fhFp86c2WhwiqoghvEUYlPibfI0a7h77OOWToIvj0OlkHQ2S8C1QD4kddRNvXHiMr
         FQmo+PSiqJJLf6LNlyKNhgycHzJYax5lBRNt9SCHehdKd0YJnaJKksv1UK6v5hoRbe50
         +qIv3m8Ukt7yNu9CHkb5U46tD2/U6XpT7K+8RdVvgss5q/aaPq56VB8PuSHfSjJTtahX
         zR8pcl4EdhH9SpRC9sLCUrNG+VhEThwr71C9tfo5tabnYrI4ufhGoJVDhz0b0GXflcaI
         2guA==
X-Forwarded-Encrypted: i=1; AL+hErFx8g/AdYy6OKsWTI+nFBn8vTJSdtazXKcG0+CObnGFDz0XMOh93yOKYSs2cQ4CkRccvxYvTjfcZV9PZvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lCvztcLf+Tp47j7VNpR9Og+SEx9vJfhS20MXxHHTqm2Os5fHz
	B0Kh2C7U7AquC8s+dg7kJrH8GWVblW9/iD3ssMjpsBCd+jOtLqxXtr78
X-Gm-Gg: AZFdTZcY/zAgE5O4arS1DZRVYr+UkgGFpCpyYBtPds2bKD7IvPhr1PtdW3k9FJLwQ4l
	kmASSuVhtIWJk2kVZOWqyA498p4y8fXS6gJjX93Egoj5/q+0qycgO5MaVM/i1n4bLTp3FcEEsaF
	mq3Yw6Qj1iU7FL+EW7fW/aXZVbLY5LA6qIgL9MIVjkE+ub8/nLp6bXlz2n4TkgfPCqyrxcCAZMt
	hGvvIxqIJgoJ8/xCm8LYTBbk32LYmdpDVMbtTlGBxuoz8eioogkqdxW7E7elYFyq6UNd6ibLI74
	pnGq7L03p/bCo1sed8GZRUjdVEsn0Ya8yWCuFhhRpWTZ/ZbiMLepj0Xofu+fxYWbGxb/fFBUCjQ
	QdUum35yRprDGp+fZVnM8tcDDK9T7qTzzp1XSOeYndSs4LCN0J7dNdlU5OFppZ7WQhpMk5PG97K
	VMMu6yN8DKJTSgHPuIoH4yRkXhrvvi/mLI5jkCBEGRE4wd/ntbG7BuFxkN8+CDskJNLzXG+tMah
	8Lb/zeEL2m1bK7gAg0ak7/IhFpUJrDLZyfMJfXWeLT6a8rx2Z+vg3plO86VRP2f4WrY67NMI1pN
	IvHxZgOaNZPZOKGn+KGU09I0L+2xAxJE5xloS3YFru2bOUPMc0xQ4hVK9bHp5jA90HnClAUjH9B
	oZpe09PwEhTMzqV/UL93m4iA8RodBwdtv0A==
X-Received: by 2002:a05:600c:8581:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc0ed11516mr93604375e9.16.1796906107269;
        Thu, 10 Dec 2026 04:35:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:06 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 07/15] net: sfp: support deferred module insertion
Date: Thu, 10 Dec 2026 13:34:34 +0100
Message-ID: <20261210123444.1105789-8-ansuelsmth@gmail.com>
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
index 915156743701..e5ddd62318bf 100644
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
@@ -2823,6 +2825,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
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
@@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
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
@@ -3189,6 +3205,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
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

