Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993583;
	b=OEaoFl+G8YxfqHWwWE3w39A/mnDgu47Ioy9mCDmlB/TRh0aOnuP0EZaoa4I1KGky34Uh
	 bzxrYqi9bEuaPIXSDLHw4dwaD2KZNXE/7Qa045kJfZrsqp2GeiBTmUYxUrES374txybU+
	 LvjputhgeZbuT/cUdEz+k1XzQF2B2Ma5iUWC+tVyCqtuFeMB5PiRVOBUKhfm8kCbvVwgK
	 owOuyAXbVnPHWmAIGbP504gLGX13T4bDIo2vTdmcc/pvQQlcsyGEeIjn4aDfrIVeA173W
	 AO/gb8WL5p3tuu5QbcpwsXpj2aQ86MhboD8DxmJBGSG0iG3K73AirngNO1yWqQ9MWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
	b=eJtIQmI8pcVnx8fBRlGkZWXci54yac1edK3p3a4wv9H3sYdu7RKiZIR8811KhwlpXBYL
	 l1m0UjnE5su3kjnQekqZcZo7xTrFTeTFRU2RjCq7oBZtPAP8Ssl8FnaCOMy1hreulsaFD
	 qOE2sdt66dSRPCLE4MYNJmM7XgDoWemqYZ0P6QgNoMfo9gq4SHku6le/xsaJ5MdpGL7Dx
	 Nehy8dkBvQorfAPpnmAi8kjjzyW4NKEW6kDWPQ6iupZsC5S24KuT1X2ayouo2iSwErCTX
	 8u+erZ5332uWg1bkDz0FjZLDYneM3dW1CNWjUU0rmuaY4qSXrXbOOjgFxl34M65s7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVGA9f10;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54FC606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVGA9f10
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5640489f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993581; x=1796598381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=NVGA9f10AqpygOcVHD0X8nDtxyIRBCwf3DAF1mgT92fzPxgm13x4WxA8LdI+6NGENP
         GCEgJ0cPq83wjsDYOLQ4blHNLT9gN8aPqU9JaEqnk6MNlvdwq5mVfFUZkxcV2hyngfLS
         Y5k9oNxuBO8iIrHVd4OrCviEOx6MWTeXUEPSpuZ6L0khE2niWUQK+7XYOiN3gjogw7dz
         ZqGulrirhGzxBz0CQlqJxmZwkByQA6cXkrLk0XIeDaHagETSlIr1pdnnB+NVqFvsSzEM
         eT0Ys/j+GhRNg+BhXgP98vSFg4YRW9vngwoIH0TUu3XsOQOud4X+T4DWbEdgxp7iCSaZ
         HoUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993581; x=1796598381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=o1uv1wZbaqBK6Ij+PB5236pyCoJDtoPkBr5nfsj9kUf+YzxCyVqsSQCXFRADCjxIB8
         3kE7myONzOcqZnNzZBWGWmiuW5bSFvQgXZJv20RuwVp4vJjQgjZUBitbWr+iiLga0lo1
         HoaGskxvrCaJQ+VqpaKbwhkXCpSmbX5EvzAnuGYWydkLavyYnKVPsIiVd79vodrfStL5
         64KOxRVLe35KoByqMBBdoIcrh7SLs8irOPn2bCb9L0Ws3ZjzyPlyT3G62CvRqJ/NDvmJ
         3JiR+9lS2h1rs3VvRAOgf29Ym7YCPPo/14qBI/YFHJwyvJd286YlcCapPly9JP8ktWvo
         7woA==
X-Forwarded-Encrypted: i=1; AL+hErFGEwNiPephGg/8u0feqqZFoPcY59cWl2tqhJB0l+fYfURPfO3Gy8HkR7hJEagysRWRGu3cm0jpPp/gKuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rFEiSkUQqWwAehZ9YinLgJjpWHMeGctrvFjsu3752VSEdMYub
	01D3hGri3Gkl3jT2mF62lX0JEsJ79VfQ2EVPaX5NLCJP/dJnPx7TRFHn
X-Gm-Gg: AZFdTZfS8RmT/EB8zqp3U12uf+aRVEDFQ1oK3S8VYAZZ/QkEY1KsV5rxB+DVYdMUPH6
	X1fKGnvn6RmstYrkjc3ZfofdfakoqCPCDbpEOgCmEmiDAS+4Pq1MfdYLsifK3tz/hxAvH0r2haN
	RbruudrvHbQYuH2W+yUsi0CujxgjW6ZCyiOuA7fHcaC2BmP6kaK8SiRoWgV2/e8UKOVvRFhm8/e
	50fuSprRBx5hcP364K9XLBArBYOkjLmxabtUMIVOvOvwyt5On5rv8WE4YZqWqUpXmztZ58gm6Pq
	kbVD1/vIKF+D9rIw5E2vYs4VdUB86BBN0Ar8m+I5ADX12FdSOxXkIU8PHwEOJtImLGdCw5JMFg2
	OtGo+tjm9jwzPza/I3r6eEuSIoWtx+e6UbR9edaXTuYzt7g3t9HZg0UbzlZlb+0lUV6a+uDF/Nt
	9ye1migrIaXSDHLBsfJtUCCa55Qtt3M+INO7wVzeIPsP4JMAl6GLXFSAklPNrsWtmGV1ALI4+WP
	jj0FErxm8xBEYITb5E7fym1V8O32QjQDQKdH0Ab3W3b8H6dD6/frGikJKFPxwL2tDfWeLvUgFS7
	Zo7Vf3P+k07ryhOlj29iXZIKYEpw70P/cq7Xm+/id7tcUkizNMSuMVXbMML6YHvD1V3oAw5vW05
	PgFU44cKizaf4QlTc4g==
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4b42ce46e8amr44931257f8f.48.1795993580865;
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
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
Subject: [PATCH net-next v23 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Mon, 30 Nov 2026 00:05:31 +0100
Message-ID: <20261129230558.612526-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d1f1142a98a4..d736604b86f4 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

