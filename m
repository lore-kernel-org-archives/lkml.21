Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956339;
	b=yb+ZL/lFyjPvPULHmKj3wdRCp1pcfVHbCWAP1xlA+/D6NF0caiMh+SPB93b4BxsmhuYJ
	 IUc4ue2EYIe/3ixxPniFxEzJQfmelW86Yux2fCGgwrQAYJbvjjclGZopQXaQfprYaqHCM
	 7StoSeCM9K5ALN5dNSUj1tn5b/nNnwtTuBeVkmN93Frlo/giG+wk1ThYHrn0pu8aKbAe/
	 YFPvfRsfSiy7OiZC86b8lULGmkvL45KAiJ1fzgXl5k9qAydhPkL0sDGVB+lRh9XuFIPb0
	 nTU8Nj/RBzIS6vzzm56omVI8DF8B6+aOjfJXAvEksVRH7kgMGF60bs6qMMHbDMNAHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UoZNy+bgtCXvxQuT0jCkVVbBik5Qc5X/URweWq2Jqi4=;
	b=ZZOSir4YCDnp9x/r18je3tvKeMGO4eP0JXsKJy1J54+xktRteh6CAPOAXu74fNWAU1Gi
	 qz3MKeM+6yti5XEXzd4HkO3sVssMOLLKZo288LU6lIGDWEFkkE/X3Zn+LomsehG57rPIr
	 Pkt0B+5CerK1Ap/pw1/Cw7pVWsi34JW4aDt+0sBu9SVo2nHKpp8jcZL8jY3p1HraunMEN
	 +7/6Od7cYtzjTrS7RyqTRgRQm7HKkuxrawKN+1Xb4ZkHAtUxMcFg9RxCMw0du4Xx3TonZ
	 nsm79yi8uXXaz9fCwml7+qPq9b5mJ8zr3xkFaPB55rarfnnEYIIxbaL+/IcLBlTeAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtxs1rUX;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04155606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04155606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtxs1rUX
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8167995e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956336; x=1798561136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoZNy+bgtCXvxQuT0jCkVVbBik5Qc5X/URweWq2Jqi4=;
        b=jtxs1rUXXLBCUmFSKltHrYkJ6pJN6vswU86Ner19beu/pMjLuitZqNTc60Xj5Gr9uL
         VNFWeW2UM8/7sBWr+fVY1Ey5/mhC2LMd7nVGoFG+fPDVz5zF0SSlh+Y/eevX5KypgQHY
         WgUlSn9/IA1Cdq+3ZEmY+o7dnbJpRiECqEFeX9/KFm5VtPSAiImkh9fws91U/tEmhjmv
         94cpahkemLh3vq4krrfGlLCQ/IssfM9mmmF/5OJxIvm/WX6tzM6UiCeRve8NtLOII9qU
         Y6a2AcsFz/EQn9bqlCd4pauxu75k1dSJ0Up2/xewDwM7PeCzMYyLYIwPby+opK4+W3YC
         kCyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956336; x=1798561136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoZNy+bgtCXvxQuT0jCkVVbBik5Qc5X/URweWq2Jqi4=;
        b=Hcn0dmCzxKfJaKZLOCPcgpBiVJhyDJVHmpz8Xqzr1NB96pFzlJ5JTwKIXLe2zTdeH1
         nhFJVRftYDn470J4rj3EnXCnK5DwOv20Z4I05w04XD58JAQna7+HStIuwBGT2OVXH6kI
         nvnAxr42CRa090/4MWNcm3JwuZmylAMq78cfYX6rvW4pIbD936LZKeIxb9kNAXeVcySv
         HLtH2cB0pkGbD0WyZXpZBSiaTcI52fpXz2vlkb2xEJKD2C6LYt9TdUxd8tvrVvb+NviP
         4R1G7Gn/vV4WwK6RJkaNn5lwE+/sWFFDOk8i5HQsFsCCruCxz043XSrTtm4P1D5e/2Ab
         PDEg==
X-Forwarded-Encrypted: i=1; AL+hErE+1ygPan+vKzCpOecfWtH1AadLTmyMU8hjdNVQRn41roY1QZBf4BMcK/X5KCEkkDF5DS76Pul0aj+ec2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvhDwm50IuHgMazyYZdgWAYTnbzQUL+48TYdd25tSGhpakwflZ
	iAS2Le9+94tlvt9TFXd8k4Ivm6SnQi97gQf4phFlSON1PRXwb92sVbI3
X-Gm-Gg: AZFdTZcafWyjYAsgc6fmt3Ao5p5mv53xrhIMbz0dQ8o8Z9rtcjTxB2jDig27u+wIMXb
	BM/PwF/qetgUseM7M0DNYdX2KZdao1yFrRajwoSj1OT2LHqR6C3qq37q9vdgjKW5bPtSUvZOnwo
	R9Z2KogCzzkhsbvqTwR/zAYaWRc7m8IYv6iWsh9phsh1B7IsWbQ9BJRVQZpbrXbtjKN1Ra/Aqm9
	dZHp/awHUnokqx57cbv5Eayh/AcXgEp691BvISPKo7htr9onNRwPzW84XF0a0qg0D8GSFJ5WmdG
	sRmfSbp+fQIWdXkBUQ/SvehAnxY8GNMShpNCEPR8AMDRzX759gYfxAfIml5k1wNfoSHKkpslaHN
	pgkSfgDa/oNo0E59vdYkzIzywVXboBqbgPmmOGYPBpWvcYyzRca1Ak0gxsv8bAtFgI/VvsJTu1E
	T3KdMScSNUO14qYPKBn1Fl0dMprHxzcvmHtKO2f4hpiUMJPPu1whAKwosSRUiYWe8KO5SrZw9rJ
	ER3i5+HWDJlOl1jmXYKg5SmK5gYKaJpLCNv1YlJWDGCYjbhBD4LYAgdF0MogLwIyMfkPz0C29zl
	huqlSfsnGo6gak2cAidzJyfWe9ON5AiKu9L4bLQI7UTy/dttT8chThk/NwWNmVfCqmBjP+n6jPc
	qxKiRIR6UKi558J9pIdXxqKGV
X-Received: by 2002:a05:600c:800e:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bdcf8955b4mr42286235e9.9.1797956335951;
        Tue, 22 Dec 2026 08:18:55 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:55 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:04 +0100
Subject: [PATCH net-next v27 08/15] net: phylink: support PCS provider
 release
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
Message-Id: <20261222-phylink-generic-pcs-v27-8-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=40378; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=lan4jK5oeCZH7L5dQ4dQoeFgkkUkEJWzvf3G+70IKxg=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBGwd3FqX5o+fnN+euVqTVjhTq2hhA7jaGa
 LstXcPVMliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 1038B/9o5V7WY2CgEXq1o6uo60jLJwATC6i5ES2BVVxSmeFGUN+rHb2ZekGhbrDpjeOOMC4EouK
 2QlShLD5kwC0ALH3xnt0G42fglMAuwIs5fvfjkFnliGdTBzUytbo6HHr3MLU40ypwZJitgFriXk
 o8VX9MCw+7K94TVniMihn1uztBIG5Si7g2gI78cCWpYSRXePBZnHPoAyCQNfIA2S91PsB6GZ9zi
 WUs6gd5iWKDkqbAOuEvtwTXoN+x+DG8s4SSxf92mMlWbGG9ZQv02aKH96yinuyMCpWaie/zmdhY
 Ka4ir8swVX+X7QhTix1sx8+g1LzhrhDanCdFltrpLOCRq7Xb
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Add support for release of fwnode PCS from a PCS provider. Use a global
blocking notifier chain and subscribe each phylink instance that uses
internal PCS handling before populating its PCS list.

The PCS notifier emits FWNODE_PCS_PROVIDER_DEL after the provider is
removed from the global provider list. Phylink detaches the provider's PCS
synchronously and may call their operations during detach. Call
fwnode_pcs_del_provider() with RTNL unlocked and keep the PCS and its
hardware resources available until it returns.

Phylink uses fwnode_pcs_matches_provider() to check whether any PCS in its
list belongs to the provider being released. If so, refresh the PCS list
through fill_available_pcs() and detach PCS that are no longer available.
If the refresh fails, remove the provider's PCS directly. Track additions
and removals separately and wait for an RCU grace period after clearing
the removed PCS pointers to phylink.

When the list changes, rebuild supported_interfaces and recalculate the
link capabilities. Defer these updates until initialization finishes if the
notification arrives during phylink_create().

For optical SFPs, rebuild the usable interfaces from the module's
original interface mask and retain its EEPROM limits when recalculating
in-band capabilities. Clear stale supported modes and advertising if no
modes remain usable. If the current interface becomes unavailable,
retain supported modes for alternate interfaces. During major
configuration, check that the selected interface is usable and that
the selected PCS supports the requested in-band autonegotiation mode.

If the active PCS is removed, bring the link down if needed, stop in-band
polling, disable the PCS as needed and clear the active PCS pointer. Set
force_major_config when phylink is enabled so resolve can reconfigure the
link even if the interface mode is unchanged or the PHY link is down in
in-band mode. If an SFP link lost its PCS while the signal was down, force
reconfiguration when the signal returns.

Finally, trigger phylink resolve for an enabled instance after updating the
PCS list and capabilities.

Serialize PCS list updates and teardown with provider notifications
using pcs_list_mutex. Reuse the existing PCS ownership and state locking.

Unregister the notifier during phylink teardown and on creation failure.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  31 ++
 drivers/net/phy/phylink.c        | 644 ++++++++++++++++++++++++++++++++-------
 include/linux/pcs/pcs-provider.h |  12 +
 include/linux/pcs/pcs.h          |  69 ++++-
 include/linux/phylink.h          |   2 +-
 5 files changed, 642 insertions(+), 116 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index 9300f482f650..bddb08adcbac 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -23,6 +23,19 @@ struct fwnode_pcs_provider {
 
 static LIST_HEAD(fwnode_pcs_providers);
 static DEFINE_MUTEX(fwnode_pcs_mutex);
+static BLOCKING_NOTIFIER_HEAD(fwnode_pcs_notify_list);
+
+int register_fwnode_pcs_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_register(&fwnode_pcs_notify_list, nb);
+}
+EXPORT_SYMBOL_GPL(register_fwnode_pcs_notifier);
+
+int unregister_fwnode_pcs_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_unregister(&fwnode_pcs_notify_list, nb);
+}
+EXPORT_SYMBOL_GPL(unregister_fwnode_pcs_notifier);
 
 struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspec,
 					    void *data)
@@ -91,6 +104,11 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp)
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	/* Signal phylink to release any PCS from this provider */
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_DEL,
+				     pp);
+
 	fwnode_pcs_free_provider(pp);
 }
 EXPORT_SYMBOL_GPL(fwnode_pcs_del_provider);
@@ -220,6 +238,19 @@ struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode, unsigned
 }
 EXPORT_SYMBOL_GPL(fwnode_pcs_get);
 
+bool fwnode_pcs_matches_provider(struct fwnode_pcs_provider *provider,
+				 const struct phylink_pcs *pcs)
+{
+	bool matches;
+
+	mutex_lock(&fwnode_pcs_mutex);
+	matches = pcs->provider == provider;
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	return matches;
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_matches_provider);
+
 int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
 {
 	struct fwnode_reference_args out_args;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 679f77ad73dc..f98ef1e4e4b1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -11,8 +11,10 @@
 #include <linux/gpio/consumer.h>
 #include <linux/lockdep.h>
 #include <linux/netdevice.h>
+#include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
+#include <linux/pcs/pcs.h>
 #include <linux/phy.h>
 #include <linux/phy_fixed.h>
 #include <linux/phy_link_topology.h>
@@ -41,6 +43,9 @@ enum {
 	PCS_STATE_DOWN = 0,
 	PCS_STATE_STARTING,
 	PCS_STATE_STARTED,
+	PCS_STATE_DETACHING,
+	PCS_STATE_INITIALIZING,
+	PCS_STATE_INIT_PENDING,
 };
 
 /**
@@ -75,6 +80,7 @@ struct phylink {
 
 	/* List of available PCS */
 	struct list_head pcs_list;
+	struct notifier_block fwnode_pcs_nb;
 
 	/*
 	 * What interface are supported by the current link.
@@ -90,13 +96,15 @@ struct phylink {
 	struct timer_list link_poll;
 
 	struct mutex state_mutex;
+	/* Serialize PCS list updates with provider notifications */
+	struct mutex pcs_list_mutex;
 	/* Serialize updates to pl->phydev with phylink_resolve() */
 	struct mutex phydev_mutex;
 	struct phylink_link_state phy_state;
 	unsigned int phy_ib_mode;
 	struct work_struct resolve;
 	unsigned int pcs_neg_mode;
-	unsigned int pcs_state;
+	unsigned int pcs_state; /* Protected by state_mutex after publication */
 
 	bool link_failed;
 	bool suspend_link_up;
@@ -1071,12 +1079,14 @@ static int phylink_update_capabilities(struct phylink *pl,
 	}
 
 	/*
-	 * Revalidate SFP modes before generic in-band capabilities, so module
-	 * EEPROM limits are retained for in-band SFP configurations.
+	 * Revalidate SFP modes against the current MAC and PCS interfaces
+	 * before generic in-band capabilities to preserve the module's
+	 * EEPROM limits. Keep the module's original interface mask so a
+	 * later PCS addition can make an interface usable again.
 	 */
-	if (pl->sfp_bus && state.interface != PHY_INTERFACE_MODE_NA &&
-	    !phy_interface_empty(pl->sfp_module_interfaces)) {
+	if (pl->sfp_bus && !phy_interface_empty(pl->sfp_module_interfaces)) {
 		__ETHTOOL_DECLARE_LINK_MODE_MASK(active_supported);
+		phy_interface_t interface;
 
 		phy_interface_and(pl->sfp_interfaces, pl->sfp_module_interfaces,
 				  pl->supported_interfaces);
@@ -1084,18 +1094,41 @@ static int phylink_update_capabilities(struct phylink *pl,
 		linkmode_copy(state.advertising, pl->sfp_support);
 		ret = __phylink_validate_mask(pl, NULL, supported, &state,
 					      pl->sfp_interfaces);
-		if (ret)
+		if (ret) {
+			/* No SFP modes remain usable with the current interfaces */
+			phy_interface_zero(pl->sfp_interfaces);
 			goto clear;
-
-		phylink_sfp_update_capabilities(pl->sfp_interfaces, supported,
-						&state, state.interface);
+		}
 
 		/*
 		 * Keep alternate modes available for interface selection, but
 		 * only advertise modes that the current interface can use.
 		 */
-		linkmode_copy(active_supported, pl->sfp_support);
-		ret = __phylink_validate(pl, active_supported, &state);
+		if (test_bit(state.interface, pl->sfp_interfaces)) {
+			linkmode_copy(active_supported, pl->sfp_support);
+			ret = __phylink_validate(pl, active_supported, &state);
+			if (ret)
+				__clear_bit(state.interface, pl->sfp_interfaces);
+		} else {
+			ret = -ENODEV;
+		}
+
+		interface = state.interface;
+		if (ret) {
+			/* A sole remaining interface determines Autoneg support. */
+			interface = find_first_bit(pl->sfp_interfaces,
+						   PHY_INTERFACE_MODE_MAX);
+			if (interface == PHY_INTERFACE_MODE_MAX)
+				goto clear;
+		}
+
+		phylink_sfp_update_capabilities(pl->sfp_interfaces, supported,
+						&state, interface);
+		if (ret) {
+			linkmode_copy(pl->supported, supported);
+			goto clear_advertising;
+		}
+
 		goto apply;
 	}
 
@@ -1122,8 +1155,9 @@ static int phylink_update_capabilities(struct phylink *pl,
 	return 0;
 
 clear:
-	/* Keep user restrictions so they can be reapplied on recovery. */
 	linkmode_zero(pl->supported);
+clear_advertising:
+	/* Keep user restrictions so they can be reapplied on recovery. */
 	linkmode_zero(pl->advertising);
 	linkmode_zero(config->advertising);
 	return ret;
@@ -1291,6 +1325,24 @@ static unsigned int phylink_pcs_inband_caps(struct phylink_pcs *pcs,
 	return 0;
 }
 
+static bool phylink_inband_autoneg_valid(unsigned int caps,
+					 const unsigned long *adv)
+{
+	unsigned int mode;
+
+	/* If the PCS doesn't implement inband support, be permissive */
+	if (!caps)
+		return true;
+
+	if (linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, adv))
+		mode = LINK_INBAND_ENABLE;
+	else
+		mode = LINK_INBAND_DISABLE;
+
+	/* Check whether the PCS implements the required mode */
+	return caps & mode;
+}
+
 static void phylink_pcs_pre_config(struct phylink_pcs *pcs,
 				   phy_interface_t interface)
 {
@@ -1648,6 +1700,19 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		return;
 	}
 
+	/* A replacement PCS may require a different autonegotiation mode */
+	if (!pl->phydev && !phy_interface_empty(pl->sfp_module_interfaces)) {
+		unsigned int caps = phylink_pcs_inband_caps(pcs, state->interface);
+
+		if (!test_bit(state->interface, pl->sfp_interfaces) ||
+		    !phylink_inband_autoneg_valid(caps, state->advertising)) {
+			phylink_err(pl, "incompatible SFP configuration for %s\n",
+				    phy_modes(state->interface));
+			pl->major_config_failed = true;
+			return;
+		}
+	}
+
 	pcs_changed = pl->pcs != pcs;
 
 	phylink_pcs_neg_mode(pl, pcs, state->interface, state->advertising);
@@ -1676,13 +1741,8 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
-<<<<<<< HEAD
-		phylink_pcs_clear_phylink(pl, pl->pcs);
-=======
 		if (pl->mac_ops->mac_select_pcs) {
-			if (pl->pcs)
-				phylink_pcs_clear_phylink(pl, pl->pcs);
->>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handling)
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 			if (pcs)
 				rcu_assign_pointer(pcs->phylink, pl);
@@ -2050,6 +2110,12 @@ static void phylink_resolve(struct work_struct *w)
 		link_state.link = false;
 	} else if (pl->link_failed) {
 		link_state = pl->link_config;
+		/* A forced reconfiguration must use the current PHY interface
+		 * even while the PHY link is down.
+		 */
+		if (pl->force_major_config && phy &&
+		    pl->act_link_an_mode == MLO_AN_PHY)
+			link_state.interface = pl->phy_state.interface;
 		link_state.link = false;
 		retrigger = true;
 	} else if (pl->act_link_an_mode == MLO_AN_FIXED) {
@@ -2112,8 +2178,12 @@ static void phylink_resolve(struct work_struct *w)
 	if (pl->act_link_an_mode != MLO_AN_FIXED)
 		phylink_apply_manual_flow(pl, &link_state);
 
-	if ((mac_config && link_state.interface != pl->link_config.interface) ||
-	    (!disabled && pl->force_major_config)) {
+	if (phy && test_bit(link_state.interface, pl->config->pcs_interfaces) &&
+	    !test_bit(link_state.interface, pl->supported_interfaces)) {
+		/* Wait for the PHY to switch away from the missing PCS. */
+		link_state.link = false;
+	} else if ((mac_config && link_state.interface != pl->link_config.interface) ||
+		   (!disabled && pl->force_major_config)) {
 		/* The interface has changed or a forced major configuration
 		 * was requested, so force the link down and then reconfigure.
 		 */
@@ -2183,6 +2253,36 @@ static void phylink_fixed_poll(struct timer_list *t)
 
 static const struct sfp_upstream_ops sfp_phylink_ops;
 
+static void phylink_update_sfp_mod_port(struct phylink *pl,
+					struct phy_port *port)
+{
+	DECLARE_PHY_INTERFACE_MASK(interfaces);
+	const struct sfp_module_caps *caps;
+
+	ASSERT_RTNL();
+
+	caps = sfp_get_module_caps(pl->sfp_bus);
+	phy_interface_and(interfaces, port->upstream_port->interfaces,
+			  caps->interfaces);
+	phy_caps_linkmode_filter_ifaces(port->supported, caps->link_modes,
+					interfaces);
+}
+
+static void phylink_update_sfp_cage_port(struct phylink *pl,
+					 struct phy_port *port)
+{
+	ASSERT_RTNL();
+	lockdep_assert_held(&pl->state_mutex);
+
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
+			  phylink_sfp_interfaces);
+	linkmode_zero(port->supported);
+	phy_port_update_supported(port);
+
+	if (pl->mod_port)
+		phylink_update_sfp_mod_port(pl, pl->mod_port);
+}
+
 static int phylink_create_sfp_cage_port(struct phylink *pl)
 {
 	struct phy_port *port;
@@ -2199,39 +2299,36 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->supported_interfaces,
-			  phylink_sfp_interfaces);
-	phy_port_update_supported(port);
-
 	rtnl_lock();
+	mutex_lock(&pl->state_mutex);
+	phylink_update_sfp_cage_port(pl, port);
+	mutex_unlock(&pl->state_mutex);
 	ret = phy_link_topo_add_port(pl->netdev, port);
+	pl->sfp_cage_port = !ret ? port : NULL;
 	rtnl_unlock();
 	if (ret)
 		goto out_destroy_port;
 
-	pl->sfp_cage_port = port;
-
 	return 0;
 
 out_destroy_port:
 	phy_port_destroy(port);
-	pl->sfp_cage_port = NULL;
 	return ret;
 }
 
 static void phylink_destroy_sfp_cage_port(struct phylink *pl)
 {
-	if (pl->netdev && pl->sfp_cage_port) {
-		/* The port may still be accessed under RTNL */
-		rtnl_lock();
-		phy_link_topo_del_port(pl->netdev, pl->sfp_cage_port);
-		rtnl_unlock();
-	}
+	struct phy_port *port = pl->sfp_cage_port;
 
-	if (pl->sfp_cage_port)
-		phy_port_destroy(pl->sfp_cage_port);
+	if (!port)
+		return;
 
+	rtnl_lock();
+	phy_link_topo_del_port(pl->netdev, port);
 	pl->sfp_cage_port = NULL;
+	rtnl_unlock();
+
+	phy_port_destroy(port);
 }
 
 static int phylink_register_sfp(struct phylink *pl,
@@ -2334,32 +2431,6 @@ static bool phylink_add_pcs(struct phylink *pl, struct phylink_pcs *pcs)
 	return added;
 }
 
-static int phylink_fill_available_pcs(struct phylink *pl,
-				      struct phylink_config *config)
-{
-	struct phylink_pcs **pcss;
-	int i, ret;
-
-	if (!config->num_possible_pcs)
-		return 0;
-
-	pcss = kzalloc_objs(*pcss, config->num_possible_pcs);
-	if (!pcss)
-		return -ENOMEM;
-
-	ret = config->fill_available_pcs(config, pcss, config->num_possible_pcs);
-	if (ret < 0)
-		goto out;
-
-	for (i = 0; i < config->num_possible_pcs; i++)
-		phylink_add_pcs(pl, pcss[i]);
-
-out:
-	kfree(pcss);
-
-	return ret;
-}
-
 /**
  * phylink_update_pause_state() - Update the phylink pause frame configuration
  * @pl: a pointer to a &struct phylink instance
@@ -2394,7 +2465,7 @@ static void phylink_update_pause_state(struct phylink *pl, int pause_state,
 	linkmode_set_pause(config->advertising, tx_pause,
 			   rx_pause);
 
-	if (user_config && !pl->phydev) {
+	if (user_config) {
 		unsigned long *disabled = pl->user_disabled_advertising;
 
 		linkmode_mod_bit(ETHTOOL_LINK_MODE_Pause_BIT, disabled,
@@ -2438,15 +2509,16 @@ static void phylink_update_pause_state(struct phylink *pl, int pause_state,
 }
 
 static void phylink_update_user_disabled_advertising(struct phylink *pl,
+						     const unsigned long *available,
 						     const unsigned long *advertising)
 {
 	lockdep_assert_held(&pl->state_mutex);
 
-	/* Track omissions from the current interface's full advertisement and
-	 * keep restrictions for other interfaces until explicitly re-enabled.
+	/* Track omissions from the currently available modes and keep
+	 * restrictions for unavailable modes until explicitly re-enabled.
 	 */
 	linkmode_or(pl->user_disabled_advertising,
-		    pl->user_disabled_advertising, pl->advertising);
+		    pl->user_disabled_advertising, available);
 	linkmode_andnot(pl->user_disabled_advertising,
 			pl->user_disabled_advertising, advertising);
 }
@@ -2509,6 +2581,44 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 }
 EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
 
+static void phylink_del_pcs(struct phylink *pl, struct phylink_pcs *pcs)
+{
+	ASSERT_RTNL();
+
+	lockdep_assert_held(&pl->state_mutex);
+
+	/*
+	 * Check if we are removing the PCS currently
+	 * in use by this phylink instance. If this is the case,
+	 * tear down the link, force phylink resolve to reconfigure the
+	 * interface mode, disable the current PCS and set the
+	 * phylink PCS to NULL.
+	 */
+	if (pl->pcs == pcs) {
+		/* MAC WoL suspend leaves the link up with carrier off. */
+		if (pl->old_link_state || pl->suspend_link_up) {
+			phylink_link_down(pl);
+			pl->old_link_state = false;
+			pl->suspend_link_up = false;
+		}
+		if (pl->cfg_link_an_mode == MLO_AN_INBAND)
+			timer_delete_sync(&pl->link_poll);
+
+		if (pl->pcs_state != PCS_STATE_DOWN)
+			phylink_pcs_disable(pl->pcs);
+
+		if (!pl->phylink_disable_state)
+			pl->force_major_config = true;
+
+		WRITE_ONCE(pl->pcs, NULL);
+	}
+
+	mutex_lock(&phylink_pcs_ownership_mutex);
+	rcu_assign_pointer(pcs->phylink, NULL);
+	list_del(&pcs->list);
+	mutex_unlock(&phylink_pcs_ownership_mutex);
+}
+
 static void phylink_parse_supported_interfaces(struct phylink *pl)
 {
 	struct phylink_pcs *pcs;
@@ -2540,14 +2650,293 @@ static void phylink_parse_supported_interfaces(struct phylink *pl)
 				 pl->supported_interfaces,
 				 pcs_interfaces);
 	}
+
+	if (pl->sfp_cage_port)
+		phylink_update_sfp_cage_port(pl, pl->sfp_cage_port);
+}
+
+static void phylink_pcs_update_phy_capabilities(struct phylink *pl,
+						struct phy_device *phy)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(advertising);
+	unsigned long *requested = phy->advertising;
+	bool changed;
+
+	lockdep_assert_held(&phy->lock);
+	lockdep_assert_held(&pl->state_mutex);
+
+	/* Record restrictions against the capabilities before this PCS change. */
+	if (!linkmode_empty(phy->adv_old))
+		requested = phy->adv_old;
+	phylink_update_user_disabled_advertising(pl, pl->supported, requested);
+
+	if (phy_on_sfp(phy))
+		phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
+				  pl->supported_interfaces);
+
+	phylink_update_capabilities(pl, &pl->link_config);
+	linkmode_andnot(advertising, pl->supported, pl->user_disabled_advertising);
+
+	/* Keep any temporary speed restriction in place until speed-up. */
+	if (requested == phy->adv_old) {
+		linkmode_copy(phy->adv_old, advertising);
+		linkmode_and(advertising, advertising, phy->advertising);
+	}
+
+	changed = !linkmode_equal(phy->advertising, advertising);
+	linkmode_copy(phy->advertising, advertising);
+	linkmode_copy(pl->link_config.advertising, advertising);
+	linkmode_copy(pl->advertising, advertising);
+
+	if (phy->autoneg == AUTONEG_ENABLE && phy_is_started(phy) &&
+	    phy->state != PHY_CABLETEST &&
+	    (changed || !test_bit(phy->interface, pl->supported_interfaces))) {
+		phy->state = PHY_UP;
+		if (!phy->suspended && !phy->irq_suspended)
+			phy_trigger_machine(phy);
+	}
+}
+
+static bool phylink_pcs_changed(struct phylink *pl)
+{
+	struct phy_device *phy = pl->phydev;
+
+	ASSERT_RTNL();
+	lockdep_assert_held(&pl->state_mutex);
+
+	phylink_parse_supported_interfaces(pl);
+
+	/* Defer link mode updates until creation finishes */
+	if (pl->pcs_state == PCS_STATE_INITIALIZING ||
+	    pl->pcs_state == PCS_STATE_INIT_PENDING) {
+		pl->pcs_state = PCS_STATE_INIT_PENDING;
+		return false;
+	}
+
+	if (phy)
+		phylink_pcs_update_phy_capabilities(pl, phy);
+	else
+		phylink_update_capabilities(pl, &pl->link_config);
+
+	/* Skip forcing a major config if we are disabled */
+	if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state) &&
+	    (pl->force_major_config || pl->major_config_failed)) {
+		pl->force_major_config = true;
+		pl->link_failed = true;
+	}
+
+	return true;
+}
+
+static int phylink_update_pcs(struct phylink *pl, bool rescan)
+{
+	struct phylink_config *config = pl->config;
+	struct phy_device *phydev = NULL;
+	struct phylink_pcs *pcs, *tmp;
+	struct phylink_pcs **pcss;
+	unsigned int num_pcs, i;
+	bool removed = false;
+	bool added = false;
+	int ret;
+
+	lockdep_assert_held(&pl->pcs_list_mutex);
+
+	num_pcs = config->num_possible_pcs;
+	pcss = kzalloc_objs(*pcss, num_pcs);
+	if (!pcss)
+		return -ENOMEM;
+
+	ret = config->fill_available_pcs(config, pcss, num_pcs);
+	if (ret < 0) {
+		kfree(pcss);
+		return ret;
+	}
+
+	if (rescan) {
+		rtnl_lock();
+		mutex_lock(&pl->phydev_mutex);
+		phydev = pl->phydev;
+		if (phydev)
+			mutex_lock(&phydev->lock);
+	}
+	mutex_lock(&pl->state_mutex);
+
+	/* Detach unavailable PCS and clear retained PCS from the array */
+	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
+		bool keep = false;
+
+		for (i = 0; i < num_pcs; i++) {
+			if (pcss[i] != pcs)
+				continue;
+
+			pcss[i] = NULL;
+			keep = true;
+		}
+		if (keep)
+			continue;
+
+		phylink_del_pcs(pl, pcs);
+		removed = true;
+	}
+
+	/* Wait for readers that obtained phylink through a removed PCS */
+	if (removed)
+		phylink_pcs_rcu_wait(pl);
+
+	/* Attach the remaining PCS to this instance */
+	for (i = 0; i < num_pcs; i++)
+		if (phylink_add_pcs(pl, pcss[i]))
+			added = true;
+
+	if (rescan) {
+		ret = (added || removed) && phylink_pcs_changed(pl);
+	} else {
+		phylink_parse_supported_interfaces(pl);
+		phylink_update_capabilities(pl, &pl->link_config);
+	}
+
+	mutex_unlock(&pl->state_mutex);
+	if (rescan) {
+		if (phydev)
+			mutex_unlock(&phydev->lock);
+		mutex_unlock(&pl->phydev_mutex);
+		rtnl_unlock();
+	}
+
+	kfree(pcss);
+
+	return ret;
+}
+
+static bool phylink_has_provider_pcs(struct phylink *pl,
+				     struct fwnode_pcs_provider *provider)
+{
+	struct phylink_pcs *pcs;
+
+	lockdep_assert_held(&pl->state_mutex);
+
+	list_for_each_entry(pcs, &pl->pcs_list, list)
+		if (fwnode_pcs_matches_provider(provider, pcs))
+			return true;
+
+	return false;
+}
+
+/* Only used when refreshing the PCS list fails during provider removal */
+static bool phylink_remove_provider_pcs(struct phylink *pl,
+					struct fwnode_pcs_provider *provider)
+{
+	struct phylink_pcs *pcs, *tmp;
+	struct phy_device *phydev;
+	bool removed = false;
+	bool resolve = false;
+
+	lockdep_assert_held(&pl->pcs_list_mutex);
+
+	rtnl_lock();
+	mutex_lock(&pl->phydev_mutex);
+	phydev = pl->phydev;
+	if (phydev)
+		mutex_lock(&phydev->lock);
+	mutex_lock(&pl->state_mutex);
+
+	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
+		if (!fwnode_pcs_matches_provider(provider, pcs))
+			continue;
+
+		phylink_del_pcs(pl, pcs);
+		removed = true;
+	}
+	if (removed) {
+		phylink_pcs_rcu_wait(pl);
+		resolve = phylink_pcs_changed(pl);
+	}
+	mutex_unlock(&pl->state_mutex);
+	if (phydev)
+		mutex_unlock(&phydev->lock);
+	mutex_unlock(&pl->phydev_mutex);
+	rtnl_unlock();
+
+	return resolve;
+}
+
+static int pcs_provider_notify(struct notifier_block *self,
+			       unsigned long val, void *data)
+{
+	struct phylink *pl = container_of(self, struct phylink, fwnode_pcs_nb);
+	struct fwnode_pcs_provider *provider = data;
+	bool resolve;
+	bool skip;
+	int ret;
+
+	if (val != FWNODE_PCS_PROVIDER_DEL)
+		return NOTIFY_DONE;
+
+	mutex_lock(&pl->pcs_list_mutex);
+	mutex_lock(&pl->state_mutex);
+	skip = pl->pcs_state == PCS_STATE_DETACHING ||
+		 !phylink_has_provider_pcs(pl, provider);
+	mutex_unlock(&pl->state_mutex);
+
+	if (skip) {
+		mutex_unlock(&pl->pcs_list_mutex);
+		return NOTIFY_DONE;
+	}
+
+	ret = phylink_update_pcs(pl, true);
+	resolve = ret > 0;
+	if (ret < 0) {
+		phylink_warn(pl, "failed to refresh available PCS: %pe\n",
+			     ERR_PTR(ret));
+		/*
+		 * Handle case where a PCS refresh failed and we still have to make
+		 * sure to remove any PCS provided by the provider that is getting
+		 * removed. Signal to user and forcefully remove them.
+		 */
+		resolve = phylink_remove_provider_pcs(pl, provider);
+	}
+	mutex_unlock(&pl->pcs_list_mutex);
+
+	if (resolve)
+		phylink_run_resolve(pl);
+
+	return ret > 0 ? NOTIFY_OK : NOTIFY_DONE;
+}
+
+static void phylink_pcs_finish_init(struct phylink *pl)
+{
+	struct phy_device *phy;
+
+	/* SFP module callbacks can run once the upstream is registered */
+	if (pl->sfp_bus)
+		rtnl_lock();
+	mutex_lock(&pl->phydev_mutex);
+	phy = pl->phydev;
+	if (phy)
+		mutex_lock(&phy->lock);
+	mutex_lock(&pl->state_mutex);
+
+	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+		phylink_update_capabilities(pl, &pl->link_config);
+	pl->pcs_state = PCS_STATE_DOWN;
+
+	mutex_unlock(&pl->state_mutex);
+	if (phy)
+		mutex_unlock(&phy->lock);
+	mutex_unlock(&pl->phydev_mutex);
+	if (pl->sfp_bus)
+		rtnl_unlock();
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
 {
 	struct phylink_pcs *pcs, *tmp;
 
+	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 
+	pl->pcs_state = PCS_STATE_DETACHING;
+
 	mutex_lock(&phylink_pcs_ownership_mutex);
 	/* Remove every PCS from phylink PCS list */
 	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
@@ -2567,6 +2956,11 @@ static void phylink_detach_pcss(struct phylink *pl)
 	phylink_pcs_rcu_wait(pl);
 
 	mutex_unlock(&pl->state_mutex);
+	mutex_unlock(&pl->pcs_list_mutex);
+
+	/* Unregister notifier for late PCS attach */
+	if (pl->fwnode_pcs_nb.notifier_call)
+		unregister_fwnode_pcs_notifier(&pl->fwnode_pcs_nb);
 }
 
 /**
@@ -2622,6 +3016,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 
 	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
+	mutex_init(&pl->pcs_list_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
 	INIT_LIST_HEAD(&pl->pcs_list);
@@ -2662,19 +3057,30 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
-	/* Fill the PCS list with available PCS from phylink config */
-	ret = phylink_fill_available_pcs(pl, config);
-	if (ret < 0)
-		goto free_pl;
-
-	mutex_lock(&pl->state_mutex);
-	phylink_parse_supported_interfaces(pl);
-	phylink_update_capabilities(pl, &pl->link_config);
-	mutex_unlock(&pl->state_mutex);
+	if (has_pcs_interfaces) {
+		/* Register the notifier before filling the PCS list */
+		pl->pcs_state = PCS_STATE_INITIALIZING;
+		pl->fwnode_pcs_nb.notifier_call = pcs_provider_notify;
+		register_fwnode_pcs_notifier(&pl->fwnode_pcs_nb);
+
+		mutex_lock(&pl->pcs_list_mutex);
+		ret = phylink_update_pcs(pl, false);
+		mutex_unlock(&pl->pcs_list_mutex);
+		if (ret < 0) {
+			phylink_err(pl, "failed to populate initial PCS list: %pe\n",
+				    ERR_PTR(ret));
+			goto unregister_pcs_notify;
+		}
+	} else {
+		mutex_lock(&pl->state_mutex);
+		phylink_parse_supported_interfaces(pl);
+		phylink_update_capabilities(pl, &pl->link_config);
+		mutex_unlock(&pl->state_mutex);
+	}
 
 	ret = phylink_parse_mode(pl, fwnode);
 	if (ret < 0)
-		goto unlink_pcs_list;
+		goto unregister_pcs_notify;
 
 	if (pl->cfg_link_an_mode == MLO_AN_FIXED) {
 		ret = phylink_parse_fixedlink(pl, fwnode);
@@ -2688,13 +3094,18 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (ret < 0)
 		goto release_link_gpio;
 
+	if (pl->fwnode_pcs_nb.notifier_call)
+		phylink_pcs_finish_init(pl);
+
 	return pl;
 
 release_link_gpio:
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
-unlink_pcs_list:
+unregister_pcs_notify:
 	phylink_detach_pcss(pl);
+	/* previous PCS notifier might have queued a resolve, cancel it */
+	cancel_work_sync(&pl->resolve);
 free_pl:
 	kfree(pl);
 	return ERR_PTR(ret);
@@ -2819,6 +3230,8 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 
 	/* Restrict the initial PHY advertisement to the validated modes */
 	linkmode_copy(phy->advertising, pl->link_config.advertising);
+	linkmode_andnot(pl->user_disabled_advertising, phy->supported,
+			phy->advertising);
 
 	phy->phylink = pl;
 	phy->phy_link_change = phylink_phy_change;
@@ -3037,6 +3450,7 @@ void phylink_disconnect_phy(struct phylink *pl)
 		mutex_lock(&phy->lock);
 		mutex_lock(&pl->state_mutex);
 		pl->phydev = NULL;
+		linkmode_zero(pl->user_disabled_advertising);
 		pl->phy_enable_tx_lpi = false;
 		pl->mac_tx_clk_stop = false;
 		mutex_unlock(&pl->state_mutex);
@@ -3129,7 +3543,9 @@ void phylink_start(struct phylink *pl)
 	if (pl->netdev)
 		netif_carrier_off(pl->netdev);
 
+	mutex_lock(&pl->state_mutex);
 	pl->pcs_state = PCS_STATE_STARTING;
+	mutex_unlock(&pl->state_mutex);
 
 	if (pl->pcs)
 		rcu_assign_pointer(pl->pcs->phylink, pl);
@@ -3144,7 +3560,9 @@ void phylink_start(struct phylink *pl)
 	 */
 	phylink_mac_initial_config(pl, true);
 
+	mutex_lock(&pl->state_mutex);
 	pl->pcs_state = PCS_STATE_STARTED;
+	mutex_unlock(&pl->state_mutex);
 
 	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_STOPPED);
 
@@ -3210,11 +3628,11 @@ void phylink_stop(struct phylink *pl)
 	timer_delete_sync(&pl->link_poll);
 	flush_work(&pl->resolve);
 
+	mutex_lock(&pl->state_mutex);
 	pl->pcs_state = PCS_STATE_DOWN;
-
 	phylink_pcs_disable(pl->pcs);
-
 	phylink_pcs_clear_phylink(pl, pl->pcs);
+	mutex_unlock(&pl->state_mutex);
 }
 EXPORT_SYMBOL_GPL(phylink_stop);
 
@@ -3403,6 +3821,7 @@ void phylink_resume(struct phylink *pl)
 			 */
 			mutex_lock(&pl->state_mutex);
 			phylink_link_down(pl);
+			pl->suspend_link_up = false;
 			mutex_unlock(&pl->state_mutex);
 		}
 
@@ -3669,20 +4088,8 @@ static bool phylink_validate_pcs_inband_autoneg(struct phylink *pl,
 						phy_interface_t interface,
 						unsigned long *adv)
 {
-	unsigned int inband = phylink_inband_caps(pl, interface);
-	unsigned int mask;
-
-	/* If the PCS doesn't implement inband support, be permissive. */
-	if (!inband)
-		return true;
-
-	if (linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, adv))
-		mask = LINK_INBAND_ENABLE;
-	else
-		mask = LINK_INBAND_DISABLE;
-
-	/* Check whether the PCS implements the required mode */
-	return !!(inband & mask);
+	return phylink_inband_autoneg_valid(phylink_inband_caps(pl, interface),
+					   adv);
 }
 
 /**
@@ -3695,6 +4102,7 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 {
 	const unsigned long *advertising = kset->link_modes.advertising;
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(support);
+	bool interface_changed, resolve = false;
 	const struct link_capabilities *c;
 	struct phylink_link_state config;
 
@@ -3829,7 +4237,8 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 		return -EINVAL;
 
 	mutex_lock(&pl->state_mutex);
-	if (pl->sfp_bus && pl->link_config.interface != config.interface) {
+	interface_changed = pl->link_config.interface != config.interface;
+	if (pl->sfp_bus && interface_changed) {
 		struct phylink_link_state state = config;
 
 		/* Cache the full advertisement of the new interface. */
@@ -3841,7 +4250,8 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 
 	/* An unchanged mask can be inherited from the old interface. */
 	if (!linkmode_equal(advertising, pl->link_config.advertising))
-		phylink_update_user_disabled_advertising(pl, advertising);
+		phylink_update_user_disabled_advertising(pl, pl->advertising,
+							 advertising);
 
 	/* Preserve the autoneg setting across interface changes. */
 	linkmode_mod_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
@@ -3851,19 +4261,20 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 	pl->link_config.speed = config.speed;
 	pl->link_config.duplex = config.duplex;
 
-	if (pl->link_config.interface != config.interface) {
-		/* The interface changed, e.g. 1000base-X <-> 2500base-X */
-		/* We need to force the link down, then change the interface */
+	if (interface_changed)
+		pl->link_config.interface = config.interface;
+
+	if (interface_changed || pl->major_config_failed || pl->force_major_config) {
 		if (pl->old_link_state) {
 			phylink_link_down(pl);
 			pl->old_link_state = false;
 		}
-		if (!test_bit(PHYLINK_DISABLE_STOPPED,
-			      &pl->phylink_disable_state))
-			phylink_major_config(pl, false, &config);
-
-		pl->link_config.interface = config.interface;
 		linkmode_copy(pl->link_config.advertising, config.advertising);
+		if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state)) {
+			pl->force_major_config = true;
+			pl->link_failed = true;
+			resolve = true;
+		}
 	} else if (!linkmode_equal(pl->link_config.advertising,
 				   config.advertising)) {
 		linkmode_copy(pl->link_config.advertising, config.advertising);
@@ -3871,6 +4282,9 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 	}
 	mutex_unlock(&pl->state_mutex);
 
+	if (resolve)
+		phylink_resolve(&pl->resolve);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(phylink_ethtool_ksettings_set);
@@ -4601,8 +5015,6 @@ static void phylink_sfp_module_remove(void *upstream)
 
 static int phylink_add_sfp_mod_port(struct phylink *pl)
 {
-	DECLARE_PHY_INTERFACE_MASK(interfaces);
-	const struct sfp_module_caps *caps;
 	struct phy_port *port;
 	int ret = 0;
 
@@ -4615,13 +5027,8 @@ static int phylink_add_sfp_mod_port(struct phylink *pl)
 		return -ENOMEM;
 
 	port->active = true;
-
-	caps = sfp_get_module_caps(pl->sfp_bus);
-
-	phy_interface_and(interfaces, pl->sfp_cage_port->interfaces,
-			  caps->interfaces);
-	phy_caps_linkmode_filter_ifaces(port->supported, caps->link_modes,
-					interfaces);
+	port->upstream_port = pl->sfp_cage_port;
+	phylink_update_sfp_mod_port(pl, port);
 
 	if (pl->netdev) {
 		ret = phy_link_topo_add_port(pl->netdev, port);
@@ -4631,8 +5038,6 @@ static int phylink_add_sfp_mod_port(struct phylink *pl)
 		}
 	}
 
-	port->upstream_port = pl->sfp_cage_port;
-
 	pl->mod_port = port;
 
 	return 0;
@@ -4708,7 +5113,18 @@ static void phylink_sfp_link_up(void *upstream)
 
 	ASSERT_RTNL();
 
-	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_LINK);
+	mutex_lock(&pl->state_mutex);
+	/* The PCS may have been removed while the signal was lost */
+	if (pl->phylink_disable_state == BIT(PHYLINK_DISABLE_LINK) &&
+	    !pl->pcs && test_bit(pl->link_config.interface,
+				 pl->config->pcs_interfaces)) {
+		pl->force_major_config = true;
+		pl->link_failed = true;
+	}
+	clear_bit(PHYLINK_DISABLE_LINK, &pl->phylink_disable_state);
+	mutex_unlock(&pl->state_mutex);
+
+	phylink_run_resolve(pl);
 }
 
 static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 0cd587209260..368c8bb1fd1a 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -47,6 +47,12 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 /**
  * fwnode_pcs_del_provider - Removes a PCS provider
  * @pp: PCS provider returned by fwnode_pcs_add_provider()
+ *
+ * Phylink detaches the provider's PCS instances synchronously and may call
+ * their operations during detach. Keep the PCS instances and the resources
+ * needed to access their hardware available until this function returns.
+ *
+ * Call without holding RTNL.
  */
 void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
 
@@ -64,6 +70,12 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * On driver detach, release function is invoked on the devres data,
  * then, devres data is freed.
  *
+ * Register the provider after acquiring all resources its PCS operations
+ * need, so devres unregisters it before releasing those resources. Devres
+ * cleanup runs after the driver's remove callback. If remove needs to make
+ * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
+ * fwnode_pcs_del_provider() before shutting down the hardware.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index 2c21472247ea..67664b747842 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -2,10 +2,45 @@
 #ifndef __LINUX_PCS_H
 #define __LINUX_PCS_H
 
-#include <cerrno>
+#include <linux/err.h>
 #include <linux/phylink.h>
 
+enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_DEL,
+};
+
+struct fwnode_pcs_provider;
+
 #if IS_ENABLED(CONFIG_FWNODE_PCS)
+/**
+ * register_fwnode_pcs_notifier - Register a notifier block for fwnode
+ *				  PCS events
+ * @nb: pointer to the notifier block
+ *
+ * Registers a notifier block to the fwnode_pcs_notify_list blocking
+ * notifier chain. This allows phylink instance to subscribe for
+ * PCS provider events.
+ *
+ * Call without holding RTNL.
+ *
+ * Returns: 0 or a negative error.
+ */
+int register_fwnode_pcs_notifier(struct notifier_block *nb);
+
+/**
+ * unregister_fwnode_pcs_notifier - Unregister a notifier block for fwnode
+ *				    PCS events
+ * @nb: pointer to the notifier block
+ *
+ * Unregisters a notifier block to the fwnode_pcs_notify_list blocking
+ * notifier chain.
+ *
+ * Call without holding RTNL.
+ *
+ * Returns: 0 or a negative error.
+ */
+int unregister_fwnode_pcs_notifier(struct notifier_block *nb);
+
 /**
  * fwnode_pcs_get - Retrieves a PCS from a firmware node
  * @fwnode: firmware node
@@ -21,6 +56,22 @@
 struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
 				   unsigned int index);
 
+/**
+ * fwnode_pcs_matches_provider() - Check whether a PCS belongs to a provider
+ * @provider: PCS provider to check
+ * @pcs: PCS to check
+ *
+ * Check the provider recorded when the PCS was first looked up.
+ *
+ * This function is intended to be used when handling provider removal
+ * notifications, where the provider is already known and its PCS need to be
+ * identified among the PCS associated with a phylink instance.
+ *
+ * Returns: true if pcs belongs to provider, false otherwise.
+ */
+bool fwnode_pcs_matches_provider(struct fwnode_pcs_provider *provider,
+				 const struct phylink_pcs *pcs);
+
 /**
  * fwnode_phylink_pcs_count - Count PCS entries described in firmware node
  * @fwnode: firmware node
@@ -54,12 +105,28 @@ int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
 			     struct phylink_pcs **available_pcs,
 			     unsigned int num_pcs);
 #else
+static inline int register_fwnode_pcs_notifier(struct notifier_block *nb)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int unregister_fwnode_pcs_notifier(struct notifier_block *nb)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
 						 unsigned int index)
 {
 	return ERR_PTR(-ENOENT);
 }
 
+static inline bool fwnode_pcs_matches_provider(struct fwnode_pcs_provider *provider,
+					       const struct phylink_pcs *pcs)
+{
+	return false;
+}
+
 static inline int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
 {
 	return -ENOENT;
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 76edc05ed743..adc2ad06f6a6 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -171,7 +171,7 @@ enum phylink_op_type {
  *			Returns a negative errno on failure or a non-negative
  *			value on success (not an entry count).
  *			Called in a sleepable context with no guarantee
- *			that RTNL is held.
+ *			that RTNL or state_mutex is held.
  */
 struct phylink_config {
 	struct device *dev;

-- 
2.55.0

