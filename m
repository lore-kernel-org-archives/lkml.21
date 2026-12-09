Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818793;
	b=pTWWIJAaBo7MiDQDbyQrEIrKjGc14W+fqK8JdnV7oaBrz3ptN88PcgEEFX8VwNp3/e7x
	 ApB/aFwCnwSbfbsn2VbWzyt6z59v7ETqdBeolHpAFNLeIh8J81HEfpaKel3RiwsCkdYJA
	 eEMIazOPmLzQL8F/wbbF7IofVFfOKRf5uIUXwVrAn+NMIUDgvV6pByrdHybAAt+PXh7iN
	 WaA4o5m7UmQ3jCgD7KDCSHqv+F4c3Ii0QpqRn2IlUsAmP3qCGqgb9Av0hdb1ule67uDK5
	 v6eOgb/AroQGYtK7dERMXYIkj7GyKTodtsnlmwiOoGnpyziqscylSgypThY7nbiGHbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=;
	b=eAh9+oCl12lo3OTOnkDR1qZT4LIabiCIhUPHIE88Kj5FSXWiJdiJJ+wmnpi+x5L7jHHh
	 tRUtuu+9C53vUVIHEdiWVT1lvlIve8JdOH9hCcQgZm0x5JZOhyauQuVMwelg+0PsXmeYi
	 uk7Yw+Y1g+928lpkvZfWUs67i3z3xxJLTz1g7Ipk49lbgHGj3eVPaXiLKHjKGMCmEHRQs
	 lTtwj2ixoO9uZVP5IB+y6DLcFKDttJEg8EL2jKTWgWYEhtzlIPNS6Q5bXwRcz6KKmoBi3
	 3Hndg97UTRC46yRg/Na6qPSaChJMX/WTJEzhsdj0akOZE11U1ukhnUYPGbZCbKREHLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kawE7Y6C;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF560A2610
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DF560A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kawE7Y6C
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so444256f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818791; x=1797423591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=;
        b=kawE7Y6CghJAU7HAMFSsK72I57noEh51LPBIz6/8IapXe3xQ449DdmOf0nC7F4nwNi
         fHAL5TfPHWu/wkB7y+34NmQbS69qwfx6CcHsYGnluVZlZLTgaZQW8sLDnD04FN7M/W0h
         pBZNKFJSgKcCpWRGfMi0ADZ0UORuF0yKqAwd2ML5nHHL9E79uS7TxBgzZXAM9MGi7FGi
         X3RIMvt5BCVwD/WcScEuqS5SwGlqNZMcjOg5wkcr0YaktcYXi6/PxJOBrrwPojjygQSg
         uGCDMIGhjebtITUSUtCnDoyuwZT0wgGFigU5nCPuL41g7G+iuf6yYZZ2Tg+b58JWWMkB
         OBlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818791; x=1797423591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=;
        b=wBRk3xwWf7Yk+Ghr9PA+Gqk/ZYO211nseICbbmvw3q3v66ADiQqPF7MpBYtQ1MdMsk
         6Ro1V4+MSC1l93wQrFwUGhTphQPqaH0K3QFWJcNbADe6FV789exchMV0qvki8lMg4cTJ
         GYZuHpaRRBsszZIT/HR+jvl2aPA177z+KJcRYsSK3/WmP3Vk1j+38EdjntQ8IP1Tzl4M
         SzqlqQQX37Yl0Vl1SAxsrshGY5HRG1c0OGume+hqr9IIkQAQyBDIE02gQx154MTdz4nd
         3FC7h2rEp7WuA1wzk8VHz3Tgtj2zHzvyzL8UXmWZ1bDKg48vVsl3uxBGEVrIL3JnT0n9
         KyUg==
X-Forwarded-Encrypted: i=1; AL+hErGdLJweGu/YcjcmYHKu8lsVsLVaer5fTdKV03CJsqGcgQaASi4uzYmZdvhBBtQj6/QKGzH+nAZ7mM1aQSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0IE6RFjHWSUNh5wbZLHiJOpvbjU4aLSDV6j2PXcwmC67jAsrg
	R1zbf/WG7sCz8+ThlJyGl16SivSPdBgLlgEW6zJHi+6Ouk1Zqpahu8RQpOB5mSR31dU=
X-Gm-Gg: AZFdTZe38ujsSH1RAwyxvY6oU049+riVdwY7fcsVO+s7y1K/eM9AKbMqYb5ymo4mzz1
	rkJYAOjSWOBttYYsK/i9lmvwXh+W3ujEfPB92d3MPXsz5uskoGbLW4wpuL/es5j7TY5Wq9zko4f
	/iPlKLJTjN4bZjKfzVpvcXapQePvFdHY2xAxlsCREHXhv62qMCnj6Ld9sdQflwNeoxx4DNm9CtH
	wabcoU91woJhB2DMNZNYldGvbXQaJy6cHgR6FHTVh4zawjnCkjlhYit7rFe5jfnOgqgmUoAINez
	e50YVoobhmpieOrAIC0Bhv4KBjp65ND21Y/ywnjZaEkKDjteIhkAzOXLdfQHNGsWyM03B1jTZEZ
	LTD0AdFNnQaTjgt7e+ixhVAnRVXNL5MJ9Tqd6fZqfR3oVDdCvZuLRZlMVzdi9BH+qkGT2zSoZ3i
	6v6rQiqk7ITl5MkEP4ghoA8VytgXF0NLZfW+8apBLkz6sHt4gMDv4alXaEQpjd3Q508h47zhf91
	GzJLvStCjGIPDYGrwzldu8iPNV0iNqnSoun51eQJLd0laXBUGA57mMAqnXR0AqQEBy+W7mgXVzh
	653SHFFi2gRj+NriladqJdI6D4wGTmgCLDyzY9obpudCJP7AJzzi8qbGo1c2jnZZ6AKA531r8Ei
	WNVPCriagLowdspn64+YD8mUHBreSUHlLwzPZyB0LzWWH+uKTRFZlVxonUidcetQfGE7D2uNzN2
	5XaiFPZy926B7SsQ==
X-Received: by 2002:a05:6000:1887:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e0484b875dmr5133762f8f.35.1796818790932;
        Wed, 09 Dec 2026 04:19:50 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:50 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:09 +0000
Subject: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl
 support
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=16739; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=Rc332QhWz9a7QGlDsLquUjaD8g+s9OJuQf8n2uWq5yI=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcrBU2PtL8+fUwVBc2loY8Uqenr9woeECitO
 UR/3+EhgsCJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHKwAKCRB84yVdOfeI
 oWXBD/4lHxWhi6NEB8VQZ7yZs0Xy0ZwiU66iO8IXDgaYeWTgwwdj6wZeFYx+8NPcN6HLB78aT2B
 FIENJlcJpbSp0nLrua24Vm1c8emHpxHCKLp+v6HOV89uuwip1Irs1puA9dSvGlAKoxaebtVJsQ+
 lYtICjqX7ZXdARL9RRl5E+/NBa2bLwqC2YPcEfvgMcJdQ84Zn0ew0g80dJ+Lqn9QgRuGfvfA45m
 hYrjVfR5H7X2NVI4z5DbIJvT6KO2ahO5Bh647TqRHXsr/pSEza2DOxRZ2juW6wdoUaGPMWXxObl
 iqhfb7TEv+kBdVoKHjhnBStP2lInfQR3rUcxnVg6DWiMkX3/4ubkrxGj59Z/SCkoYi5a3DEwzmY
 vhlbdhqdzipf5fIJhceZhkwPs6XM7wbZDsIpeNVQamR4S7m5QwTsgq+WiDf5goPGdxljzkAF/xf
 uffhvDd47vKstC9ZLC2NdjCSfBkJT0tt/nnwXCJh2mMItDthR0ucGBOZEuC9sbsQ/DE0VL/yCsY
 qSFMT3OQZGHtZzewfzKCs2t42LAtIT4i9nHO0yclYL5Zy2461dXBBYUF5R+U48DJviX8jN0AvaP
 KB0JcErW+CpWrY4tkL3sb7qcj6/ekWbksT5QFQUsUEvVbEpGUtobQBFbdiV2Tm8I84YFqb9ADM+
 L828ggADetDI/ng==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Provide an initial implementation of dcbnl ops.

Since there are now three sources of configuration (platform data,
dcbnl and qdiscs) we need to take care in allowing these to coexist.

This is largely taken care of by copying the ieee_ets structure into
priv->dcbnl_settings and introducing stmmac_dcb_ets_configured() to
check whether the structure is valid.

Then "all we have to do" is find the places where settings are taken
from the platform data and modify them to check dcbnl_settings as well.
Where possible this has been done by adding helper functions so we can
avoid repeating ourselves when setting things up.

The other thing we have to do is make sure the new code can coexist
with offloaded qdiscs. In particular whilst qdiscs can be added and
removed by userspace, the dcbnl::ieee_setets() is a directive to move
to a new state without any natural way to undo things.

The primary way to avoid problems is to forbid calls ieee_setets() when
there are offloaded qdiscs. That's because it would be unclear who should
"win" when settings conflict. However we do allow the opposite: we allow
qdisc offloads to be applied whilst dnbnl_settings are configured. In
other words we define the removable qdisc to always win. The checks to
forbid ieee_setets() when there is a qdisc offloaded ensures the world
cannot change underneath it.

The only other significant detail was how to handle changes to the
number of queues (c.f. stmmac_reinit_queues()). This also could lead
to confusion, especially when reducing the queue count. We adopt
a simple strategy of treating changes to the number of channels as a
revert to platform data defaults, avoiding any conflict with the
dcbnl settings.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/Makefile      |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  19 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c  | 201 ++++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  88 ++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   |  22 +--
 5 files changed, 298 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
index b16a456b730ec1f4cbd7aba59e5209b2a0b2b5c1..5f0577b7c19090cf90ded4b4144a981812b2ce8c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Makefile
+++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
@@ -9,6 +9,8 @@ stmmac-objs:= stmmac_main.o stmmac_ethtool.o stmmac_mdio.o ring_mode.o	\
 	      stmmac_xdp.o stmmac_est.o stmmac_fpe.o stmmac_vlan.o \
 	      stmmac_pcs.o $(stmmac-y)
 
+stmmac-$(CONFIG_DCB) += stmmac_dcb.o
+
 stmmac-$(CONFIG_STMMAC_SELFTESTS) += stmmac_selftests.o
 
 # Ordering matters. Generic driver must be last.
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index 74949f34c2ab51ef005699cb4ada733071341353..c04076930270905dd1408f5a1f96453a842d8075 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -12,6 +12,7 @@
 #define STMMAC_RESOURCE_NAME   "stmmaceth"
 
 #include <linux/clk.h>
+#include <linux/dcbnl.h>
 #include <linux/hrtimer.h>
 #include <linux/if_vlan.h>
 #include <linux/list.h>
@@ -312,6 +313,7 @@ struct stmmac_priv {
 		u32 num_tx_queues;
 		u8 algo;
 	} xmit_qdisc;
+	struct ieee_ets dcbnl_settings;
 
 	struct dma_features dma_cap;
 	struct stmmac_counters mmc;
@@ -448,6 +450,23 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 
 void stmmac_configure_cbs(struct stmmac_priv *priv);
 void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
+void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv);
+#ifdef CONFIG_DCB
+void stmmac_dcb_register(struct stmmac_priv *priv);
+void stmmac_dcb_update_netdev(struct stmmac_priv *priv);
+u8 stmmac_dcb_num_tc(const u8 *prio_tc);
+void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
+bool stmmac_dcb_ets_configured(const u8 *prio_tc);
+int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+#else
+static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
+static inline void stmmac_dcb_update_netdev(struct stmmac_priv *priv) { }
+static inline u8 stmmac_dcb_num_tc(const u8 *prio_tc) { return 0; }
+static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
+static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
+static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
+					    unsigned int queue) { return -1; }
+#endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_disable_tx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
new file mode 100644
index 0000000000000000000000000000000000000000..24d6d7e8cb544a21b522f662b0d0fcd561d6a1f5
--- /dev/null
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * stmmac DCB Handling - the 802.1Qaz ETS default settings
+ */
+
+#include <linux/dcbnl.h>
+#include <net/dcbnl.h>
+
+#include "stmmac.h"
+
+u8 stmmac_dcb_num_tc(const u8 *prio_tc)
+{
+	u8 max_prio = 0;
+	int i;
+
+	if (!stmmac_dcb_ets_configured(prio_tc))
+		return 0;
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		max_prio = max(max_prio, prio_tc[i]);
+
+	return 1 + max_prio;
+}
+
+/* An unconfigured ETS layout marks every priority as unmapped */
+void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc)
+{
+	memset(prio_tc, 0xff, IEEE_8021QAZ_MAX_TCS);
+}
+
+/* The ETS layout is only usable once every priority maps to a TC */
+bool stmmac_dcb_ets_configured(const u8 *prio_tc)
+{
+	int i;
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		if (prio_tc[i] >= IEEE_8021QAZ_MAX_TCS)
+			return false;
+
+	return true;
+}
+
+/* Look up the priority mask for a TX queue; returns a negative value
+ * when the ETS layout is not in use
+ */
+int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
+{
+	const u8 *prio_tc = priv->dcbnl_settings.prio_tc;
+	int prio = 0;
+	int p;
+
+	if (!stmmac_dcb_ets_configured(prio_tc))
+		return -1;
+
+	if (stmmac_dcb_num_tc(prio_tc) == 1) {
+		/* single TC can span all queues */
+		return 0xff;
+	}
+
+	for (p = 0; p < IEEE_8021QAZ_MAX_TCS; p++)
+		if (prio_tc[p] == queue)
+			prio |= BIT(p);
+
+	return prio;
+}
+
+void stmmac_dcb_update_netdev(struct stmmac_priv *priv)
+{
+	struct net_device *ndev = priv->dev;
+	u8 num_tc;
+	int i;
+
+	if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		return;
+
+	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+
+	netdev_set_num_tc(ndev, num_tc);
+
+	if (num_tc == 1) {
+		/* the trivial default settings: the single TC spans all queues */
+		netdev_set_tc_queue(ndev, 0, priv->plat->tx_queues_to_use, 0);
+	} else {
+		for (i = 0; i < num_tc; i++)
+			netdev_set_tc_queue(ndev, i, 1, i);
+	}
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		netdev_set_prio_tc_map(ndev, i,
+				       priv->dcbnl_settings.prio_tc[i]);
+}
+
+static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+	unsigned int old_real_num_tx_queues;
+	struct ieee_ets old_settings;
+	int old_num_tc;
+	int num_tc;
+	int err;
+	int i;
+
+	/* Refuse setets if there is an active qdisc */
+	if (priv->xmit_qdisc.enabled || (priv->est && priv->est->enable))
+		return -EBUSY;
+
+	/* Refuse setets if the platform data included AVB queues (there is
+	 * no logic in this function to support peaceful co-existence)
+	 */
+	for (i = 0; i < priv->plat->tx_queues_to_use; i++)
+		if (priv->plat->tx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
+			return -EOPNOTSUPP;
+	for (i = 0; i < priv->plat->rx_queues_to_use; i++)
+		if (priv->plat->rx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
+			return -EOPNOTSUPP;
+
+	/* Every priority must map to a traffic class */
+	if (!stmmac_dcb_ets_configured(ets->prio_tc))
+		return -EINVAL;
+
+	num_tc = stmmac_dcb_num_tc(ets->prio_tc);
+
+	if (num_tc > min(priv->plat->tx_queues_to_use,
+			 priv->plat->rx_queues_to_use))
+		return -EINVAL;
+
+	/* For now, only strict prioritization is supported */
+	for (i = 0; i < num_tc; i++)
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
+			return -EOPNOTSUPP;
+
+	/* Save the previous configuration for the unwind */
+	old_settings = priv->dcbnl_settings;
+	old_num_tc = netdev_get_num_tc(ndev);
+	old_real_num_tx_queues = ndev->real_num_tx_queues;
+
+	priv->dcbnl_settings = *ets;
+
+	err = netdev_set_num_tc(ndev, num_tc);
+	if (err)
+		goto err_unwind;
+
+	stmmac_dcb_update_netdev(priv);
+
+	err = netif_set_real_num_tx_queues(ndev,
+					   priv->plat->tx_queues_to_use);
+	if (err)
+		goto err_unwind;
+
+	stmmac_mac_reinit_tx_queues_prio(priv);
+	stmmac_mac_config_rx_queues_prio(priv, -1);
+	stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
+
+	return 0;
+
+err_unwind:
+	priv->dcbnl_settings = old_settings;
+	netdev_set_num_tc(ndev, old_num_tc);
+	stmmac_dcb_update_netdev(priv);
+
+	return err;
+}
+
+static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+	u8 num_tc;
+	int i;
+
+	/* The capacity is the constant TC capacity, not state */
+	ets->ets_cap = min_t(u8, priv->plat->tx_queues_to_use,
+			     priv->plat->rx_queues_to_use);
+
+	memset(ets->tc_tsa, 0, sizeof(ets->tc_tsa));
+	memset(ets->tc_tx_bw, 0, sizeof(ets->tc_tx_bw));
+	memset(ets->prio_tc, 0, sizeof(ets->prio_tc));
+
+	if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		return 0;
+
+	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
+		if (i < num_tc)
+			ets->tc_tsa[i] = priv->dcbnl_settings.tc_tsa[i];
+		ets->prio_tc[i] = priv->dcbnl_settings.prio_tc[i];
+	}
+
+	return 0;
+}
+
+static const struct dcbnl_rtnl_ops stmmac_dcbnl_ops = {
+	.ieee_setets = stmmac_ieee_setets,
+	.ieee_getets = stmmac_ieee_getets,
+};
+
+void stmmac_dcb_register(struct stmmac_priv *priv)
+{
+	if (priv->dma_cap.dcben)
+		priv->dev->dcbnl_ops = &stmmac_dcbnl_ops;
+}
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7b5f393c0e7948f9c803fe35a74d8f0e39ce65d2..7e92283a87e78029c9a6d92bee2abb47c5a118e9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3599,14 +3599,23 @@ void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio_mask)
 	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	unsigned int queue, i;
 
-	/* Restore platform assignments with the same precedence as setup. */
+	/* Restore platform assignments to either platform data defaults or
+	 * to the dcbnl_settings.
+	 */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
-		if (!priv->plat->rx_queues_cfg[queue].use_prio)
-			continue;
+		if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+			if (!priv->plat->rx_queues_cfg[queue].use_prio)
+				continue;
+
+			prios[queue] = priv->dcbnl_settings.prio_tc[queue];
+			for (i = 0; i < queue; i++)
+				prios[i] &= ~prios[queue];
+		} else {
+			for (i = 0; i < IEEE_8021Q_MAX_PRIORITIES; i++)
+				if (priv->dcbnl_settings.prio_tc[i] == queue)
+					prios[queue] |= BIT(i);
+		}
 
-		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
-		for (i = 0; i < queue; i++)
-			prios[i] &= ~prios[queue];
 	}
 
 	/* Apply any vlan flow priorities */
@@ -3638,6 +3647,52 @@ static void stmmac_mac_config_tx_queues_prio(struct stmmac_priv *priv)
 				     priv->xmit_qdisc.prio[i], i);
 }
 
+/**
+ *  stmmac_mac_init_tx_queues_prio - Select the TX default settings
+ *  @priv: driver private structure
+ *  Description: Select the TX queue priority masks and the MTL TX
+ *  scheduling algorithm from the platform and dcbnl settings.
+ */
+static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
+{
+	u32 tx_sched_algorithm;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
+		int prio = stmmac_dcb_lookup_tx_prio(priv, i);
+
+		if (prio < 0)
+			prio = priv->plat->tx_queues_cfg[i].use_prio ?
+				       priv->plat->tx_queues_cfg[i].prio : 0;
+
+		priv->xmit_qdisc.prio[i] = prio;
+	}
+
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		tx_sched_algorithm = MTL_TX_ALGORITHM_SP;
+	else
+		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
+
+	priv->xmit_qdisc.algo = tx_sched_algorithm;
+}
+
+/**
+ *  stmmac_mac_reinit_tx_queues_prio - Program the TX default settings
+ *  @priv: driver private structure
+ *  Description: As stmmac_mac_init_tx_queues_prio() but update the
+ *  hardware immediately.
+ */
+void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
+{
+	stmmac_mac_init_tx_queues_prio(priv);
+
+	stmmac_mac_config_tx_queues_prio(priv);
+	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
+
+	/* Re-configure AVB queues if necessary */
+	stmmac_configure_cbs(priv);
+}
+
 /**
  *  stmmac_mac_config_rx_queues_routing - Configure RX Queue Routing
  *  @priv: driver private structure
@@ -7927,6 +7982,15 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 
 	stmmac_napi_del(dev);
 
+	/* Changing the number of queues may invalidate any configuration
+	 * establishing using the dcbnl interface. Let's treat a change in
+	 * queue count as an implicit return to the platform data defaults.
+	 */
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+		stmmac_dcb_invalidate_prio_tc(priv->dcbnl_settings.prio_tc);
+		stmmac_mac_init_tx_queues_prio(priv);
+	}
+
 	priv->plat->rx_queues_to_use = rx_cnt;
 	priv->plat->tx_queues_to_use = tx_cnt;
 	if (!priv->xmit_qdisc.enabled)
@@ -8168,14 +8232,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	priv->wol_irq = res->wol_irq;
 	priv->sfty_irq = res->sfty_irq;
 
-	/* Default xmit qdisc configuration */
-	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
-		if (!priv->plat->tx_queues_cfg[i].use_prio)
-			continue;
-
-		priv->xmit_qdisc.prio[i] = priv->plat->tx_queues_cfg[i].prio;
-	}
-	priv->xmit_qdisc.algo = priv->plat->tx_sched_algorithm;
+	stmmac_dcb_invalidate_prio_tc(priv->dcbnl_settings.prio_tc);
+	stmmac_mac_init_tx_queues_prio(priv);
 
 	if (priv->plat->flags & STMMAC_FLAG_MULTI_MSI_EN) {
 		ret = stmmac_msi_init(priv, res);
@@ -8236,6 +8294,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	if (ret)
 		goto error_hw_init;
 
+	stmmac_dcb_register(priv);
+
 	/* Only DWMAC core version 5.20 onwards supports HW descriptor prefetch.
 	 */
 	if (priv->synopsys_id < DWMAC_CORE_5_20)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index d498488bc87989e33c82ced329a1958daef6c468..a9f525b209be41273d988f7e683453131fa52a86 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -1316,26 +1316,7 @@ static int stmmac_reset_tc_mqprio(struct net_device *ndev,
 	struct stmmac_priv *priv = netdev_priv(ndev);
 
 	if (priv->xmit_qdisc.prio_offload) {
-		int i;
-
-		for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
-			u32 prio;
-
-			if (priv->plat->tx_queues_cfg[i].use_prio)
-				prio = priv->plat->tx_queues_cfg[i].prio;
-			else
-				prio = 0;
-
-			priv->xmit_qdisc.prio[i] = prio;
-			if (i < priv->plat->tx_queues_to_use)
-				stmmac_tx_queue_prio(priv, priv->hw, prio, i);
-		}
-
-		stmmac_prog_mtl_tx_algorithms(priv, priv->hw,
-					      priv->plat->tx_sched_algorithm);
-		/* Re-configure AVB queues if necessary */
-		stmmac_configure_cbs(priv);
-		priv->xmit_qdisc.algo = priv->plat->tx_sched_algorithm;
+		stmmac_mac_reinit_tx_queues_prio(priv);
 		priv->xmit_qdisc.prio_offload = false;
 	}
 
@@ -1344,6 +1325,7 @@ static int stmmac_reset_tc_mqprio(struct net_device *ndev,
 
 	netdev_reset_tc(ndev);
 	netif_set_real_num_tx_queues(ndev, priv->plat->tx_queues_to_use);
+	stmmac_dcb_update_netdev(priv);
 
 	return stmmac_fpe_map_preemption_class(priv, ndev, extack, 0);
 }

-- 
2.47.3

