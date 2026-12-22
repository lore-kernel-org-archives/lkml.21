Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956341;
	b=seiOiZGsDw2gk+edrs5p5XuJkioCod6i9/BaM209ilGO+nyCIwhioD3QblpVZHOYhOE8
	 UvrnVmskAUmwVOnzQCNsJu599Fe42O5sbP1wWEaUUyvHmQNz8pu+ZFINRtYYKTy0ywfsc
	 j4ViGKiRNgUOt/h/MetMTirswDDeC0awTMI99epXyoAVcnyYR8M2/RhFTJTgVlsae+JAh
	 NSI7YhcgMEdNttUK2nyIBqbwnEfrpA8uFRJTzsnhHKLTjPpTnM+hTtcEYuk22Pb9APjUv
	 ROcrADYhTQwmo+0t4vAY478MtXSrqvhvEK/iS4UiS+bUXjB+m06h1cnURdFaGKXN0ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=;
	b=hcgojMmi34REECS/iU/v/upQ8VchM96LJenwikBr6Fo2JegrhQjXmBaSddDMO59CSj7H
	 yGrbo5PxTb3Ee15PlqlUiFsHzZ0HNTWKQh/z9aOYegmnw/g/kj6jTL8LKjyYPiJIu5bBj
	 GbclJldW8hMZGig3tCUygZSXqBbg2+EIW8R/zmDADq5JMAeOclE4qNYRVWuH2nnNMy/Lj
	 Fofem9HLQqt6o8/zyoXGSa6iIikU5oucX5nHDHXevD4Dnj24lAGi/mGYhixiZjDJ0Iu0N
	 WIqgG5WBKm0dFtcCPsDKG+Ams8ddVgaT3tBNfyvb+FOgCRFg6CqCArKCpXBevGemRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+ebfkug;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221C1606A693
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221C1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+ebfkug
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso509339f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956339; x=1798561139; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=;
        b=H+ebfkugUB06ZGMBtwnPcChjp29waKStVZHjlmGXTKTQgtp/fMRJMSCfG1PQutDoQo
         0mg7xx0OBBjU+3tExHInA4/YWTgvX+lGa/qKlHA5xH3E74OjPLo2d1sayIoWCHmv8Gxx
         bxebwUqyT6d1cuPgtjTPOth0rluNDyiTrxmEgS11HtinsYaqOogv/2P3TjeCbcKKVE4Z
         AdGtFg+2vzBrB0JHQQGY2duov6JnFcvH/RhDAlprzhgRI7ERac2eqmA3wBkI5Qe/rsVt
         UV69G0qSd1rjBL7FH6qEG9NOvSLrxaD5rNr+JydxhFcKfg9QFC9ZRBp/4f19PQ0XfKUN
         2vnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956339; x=1798561139;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=309sgk6pPv6Hx2QMwiPr5yP7AsIFJb0KiSXq/9SMJTk=;
        b=Y5WndpuBiPOxYN+4kZ+HpCbYXo0SVaVbuh80OcQnHa//l2MsKER4e3FatFxWIrsFoG
         +gQgazRA17531y6QGUojCI2nS/o2tGiiTaAeHmLb49CrbGApTv0UTH9wIXLIo1YL3Tf8
         pzrEzrFaIfzippZQUysHSg9/EAtC9qSTW0NNgnT64M6W5p1iToZ0h8DJn4tLl5YyHOKS
         VfKdJSGlfwvNbfj/prBsiHgqOCCMAJowwiXzHRXN3Mi1nGnqEvE8b8NMWv54Ps5izE6R
         QyYdRqsa/llxmdf0g5vOsEc11bZZjtn72Fv1AGh89tVNNKAXCmaaB31DXEdll+fJr8xO
         k2hQ==
X-Forwarded-Encrypted: i=1; AL+hErFKO2g17hq9GoR6vTHFwz4aNz6rnT7U3zVL6G+Nl9+u+EMpGdFPzbaXKkT7f24qI8zm3dLKM70nQ4jisnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8zsbBBFL/0OgoPYAq8qw9iXnQPYUBJUTWw3yV50cLSverQs9c
	W6fPnErrtBwNanR7mdhddz3ODOY5NuEGUKEJW3rLxtR4IIz153nLSLBH
X-Gm-Gg: AZFdTZdlkYvj7Of3hP6sTwjvZ7nupeFP7+hCHL6REJ+LkxG548xGF41j1JG16NrgT7p
	jqXj8lZoMhaCLBVNcL3wZtv7tkmv02VgDfAgYmOXIHDCJFWfwR8Pe2KDnAV2yByIg2Q+wIm5eN4
	etZUh6UPUW9uMi/rGd6XdnCJ+xrd3S56vJhSAE1eSxU4k8+MsJ+Exd7NOsg8l3WnSDXx6VfT3d9
	icu5IjxWBTORGjPOOA1KjGgCb2wXI5I4qJJr7W2kWQMhINAE19MxAii/tEaECSPI3oilPEb8Wbi
	FjIHJwQ2jVxMIkhK5/5gz5cOn1FfXn5hGi78Eeg9T5E721EvO9cqQtd+FtcRcyW7NYyM2eZvGGi
	uwMuYIZM7mGpSzszAIAKX57tZU9+tAH5SGDnXEElioIPWSk9JwqcQk5THbQJ3k3TsnIqqLkjmLl
	IfwhVJ2/UvUgvLmEg/3cLCEd8srgGvJU5D2lNbv3U+MrMDJXgGxTZllhunVQvhgDjSPV8AvHrn5
	lUpcSOWz1+cT1xtMaNaeRiODnkSnl9Obtk7fvW5jlUeoVKF07CMExS0MtOgKaMdwzxahRzYq9tP
	Inay27gpBb97JLEl2tTMzpdSlmYXG8Jlg0fwfZ+ws/T2cx7fBGq/8pD9ioCoDj1u/c8fdUBa26k
	jfC4iNm9vncu7JZqABLAXmI/+
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr4147327f8f.15.1797956339476;
        Tue, 22 Dec 2026 08:18:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:05 +0100
Subject: [PATCH net-next v27 09/15] net: phylink: support late PCS provider
 attach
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
Message-Id: <20261222-phylink-generic-pcs-v27-9-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8188; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=9Wa1QFPKpIxqUcAGVA2gnsnVIyCWv6dFhYuy4ONK2AM=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBpAhL6bYE8QO8Ox1hcc2gcvYBzZWq13j74
 DVMIdlk85OJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 11vAB/9Z2fDsHFWlUAEdln3yTrfCIfYh4L1smwcOl+wZnPfE7lCTOEY5pAWW9c/E7E4G1HgvQtd
 fIvp+fYVBclEH7DnoDwQ+LvIaXbwExBef8OvuDPQtherxO/MMzAK+7tzcUNhoQrkk0H9T6xy5WQ
 UBA81UtDacUbzLqjYgacNmGLzBILHMIaUxk2oomkDil3ZFmS2cPvxAJTfua7ylpNg9rrAWoCfN1
 jC38vX+gL9onSGpNH7J/WcAl8CLHGpcX5ZC6OiHSt+t6CZwft+aslfHos2VDIRnwMEwpwGEkLXs
 8atjUowxkta/1t8VHaR+0uQUslInH75Mg3F4pc8YvlPGlUEB
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Add support for late PCS provider attachment to a phylink instance. Add
FWNODE_PCS_PROVIDER_ADD to handle the case where a PCS provider becomes
available after a phylink instance has been created.

The PCS notifier emits FWNODE_PCS_PROVIDER_ADD after registering a provider
and releasing the provider mutex. Call fwnode_pcs_add_provider() and its
devm variant with RTNL unlocked since the notifier can take RTNL.

On the add event, refresh the phylink PCS list through
fill_available_pcs(). Attach newly available PCS to the phylink instance
and refresh supported_interfaces and link capabilities when the list
changes. If the PCS list changes during creation, finish any pending
capability updates and SFP retries at the end of phylink_create().

Defer optical SFP insertion with -EAGAIN when none of the module's
interfaces is currently usable and at least one requires a PCS. Retry
deferred insertion when a PCS is added to the phylink instance.

If major_config_failed is set on a running instance, the next phylink
resolve retries interface configuration and reevaluates the autonegotiation
mode for the selected PCS. A follow-up resolve checks the link state with
the new configuration, allowing a link torn down by PCS removal to come
back up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  4 +++
 drivers/net/phy/phylink.c        | 64 +++++++++++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 +++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index bddb08adcbac..b18ced144c22 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_ADD,
+				     pp);
+
 	pr_debug("Added pcs provider from %pfwf\n", fwnode);
 
 	return pp;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index f98ef1e4e4b1..2e6a43e279a2 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2728,6 +2728,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
 	return true;
 }
 
+static void phylink_sfp_retry_module(struct phylink *pl)
+{
+	struct sfp_bus *bus;
+
+	ASSERT_RTNL();
+
+	if (!pl->netdev)
+		return;
+
+	/* The SFP callbacks publish the attached bus under RTNL */
+	bus = pl->netdev->sfp_bus;
+	if (bus && bus == pl->sfp_bus)
+		sfp_upstream_retry_module(bus);
+}
+
 static int phylink_update_pcs(struct phylink *pl, bool rescan)
 {
 	struct phylink_config *config = pl->config;
@@ -2737,6 +2752,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2752,7 +2768,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2796,10 +2814,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	}
 
 	mutex_unlock(&pl->state_mutex);
-	if (rescan) {
+	if (resolve) {
 		if (phydev)
 			mutex_unlock(&phydev->lock);
 		mutex_unlock(&pl->phydev_mutex);
+		if (rescan && added && ret > 0)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
 	}
 
@@ -2869,13 +2889,15 @@ static int pcs_provider_notify(struct notifier_block *self,
 	bool skip;
 	int ret;
 
-	if (val != FWNODE_PCS_PROVIDER_DEL)
+	if (val != FWNODE_PCS_PROVIDER_ADD &&
+	    val != FWNODE_PCS_PROVIDER_DEL)
 		return NOTIFY_DONE;
 
 	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 	skip = pl->pcs_state == PCS_STATE_DETACHING ||
-		 !phylink_has_provider_pcs(pl, provider);
+	       (val == FWNODE_PCS_PROVIDER_DEL &&
+		!phylink_has_provider_pcs(pl, provider));
 	mutex_unlock(&pl->state_mutex);
 
 	if (skip) {
@@ -2893,7 +2915,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2906,6 +2929,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2916,7 +2940,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2924,8 +2949,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 	if (phy)
 		mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
-	if (pl->sfp_bus)
+	if (pl->sfp_bus) {
+		if (pending)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
+	}
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
@@ -4978,6 +5006,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4987,11 +5016,30 @@ static int phylink_sfp_module_insert(void *upstream,
 	phylink_sfp_clear_capabilities(pl);
 	/* Start each module with a fresh advertisement. */
 	linkmode_zero(pl->user_disabled_advertising);
+
+	if (!bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
+
 	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (!defer && caps->may_have_phy)
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+
 	mutex_unlock(&pl->state_mutex);
 
+	if (defer)
+		return -EAGAIN;
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 368c8bb1fd1a..78849209b1d1 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -35,6 +35,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -76,6 +78,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index 67664b747842..ab327fbece07 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -6,6 +6,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 

-- 
2.55.0

