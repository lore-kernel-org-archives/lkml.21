Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737776;
	b=V02Mh9/ZPqXoUkngVWdksmsR+F4HPpR9xOqAp0kmyW/HHcGRLuXjJpxmdZy/dturX7ci
	 nTgPqrwkya0cEBOXAU1LSWxTOp3QOyrx/dgNrq7mCwvkBhpRkJ56UJofD04Cqya+GI7Ve
	 YcE55EBsKSk5aAmn8eff8dwYyb4lQcpIpnQmfOuj4SuWHjfl94TXHFQLNUbXd1rj4ATS3
	 Am6B5JyT7/V5MmI3YXKqTwr/I27srSz123XWEw2NVPLYD6jggOmEotx8aj6tdNmrL8Rrp
	 4bB7Fw46RvtmjbmCpcELiwnvDk0M0Cb7LKP9CPBggUA8KmV5pZMRXK8CzTVHcQqjubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
	b=qfeqf+py1nnDHK6EbMveAg+41dl8/cFELyD6ec1Ryh2rZszrnJbjQBr5dExnvJ/NqTwo
	 O1thJ9gB5WFEvYfItqOEI81+wJ/HS01/F65qXPGkK6MNsjd+fnx0tFSzNQ2w/xiNu7BKb
	 2RO+nULjP2ndhGn5N7ypqoupfz14MH/P8PFqDu+JDYaXtRWT6DCWbM9MX8KiI7iE8/1v2
	 R5XBdwiwcRGC6wEejxJ+Ki8n5OpIT+HM+6D8RIswe+Tki6+RZgihGpSfzeLS9CLWf4iPy
	 wMC0anp90RU1+5WHwvoIVuTUQ+bZMmuJ8oreKGDLzvh7lLB9AM9qDnNAqSbd3dgPnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32F9606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5463485e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=uWVuHlk28OCalak0/1Xc76/kc3MVb9itwNUIyBf4df1g8rm+0caVT6tnk0ouAohQoL
         kTGGRUULhQWMnkJrGvRY9R7+qYSLlBRRTsS0/+0CXSUDbgWpi0iVb6fUvipKNFxFNRx+
         KspIufRPvVAUiOSJ/TExEwOHkrQYqHAzdLc7Q2lrY4ZkK7N4SXJZ7gT37zPWxsbpBPDY
         WvsQm2GWMhWKwQeO8kwTiKsUuZCc8h4Xl53RgmpvEp5zNcOuAd/wC68avhkqAimamGdT
         H7CfCKBHgbDPCdBtUDu/F61Bg3CqPaGUwqHUt2v7EBXscEgWpQnF62w/foMJkNJoPnz4
         vPwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=qRMP3m1wpP32ITJMCjMIKMaxXqxmsZbPzF8Zw55Ral/NlVol9yoYEjpDoF5QF0YF4t
         T3uVBmCrWenN0j0smdB37+/bDn2oicT75yBTzWBcjscQRfZzOTYQ7avgQgdGig/k2RGX
         ACenQU4lfmzGg07BIjIRFQzeqVRW77KCZKCIIgzSePtwmL0LOYX4QRy10HaVtpPXwIoZ
         q5PXL7W6KCm67dgUVkNtTTuGVdewbZo+cbMgchYiMMFoSsFSO2IWv343K3hJmL8Grvbp
         bOHr7x2oLtBO6O6Tzn1IWPd+Q414DLfzudkc84BZsk8tIOKVQAebILgseIrP17EwPcJl
         t95w==
X-Forwarded-Encrypted: i=1; AL+hErHeOMBd3fD/5TGNZVz/yjpLRTzZFL0JPbtBgQgdpEkA0kPJfAUuVwbHZy6aWNpK6VhLrNeeP0MK0k8oYMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bkWjaMjCYGa18OsYiVWtWN1T1AgiOksE+wfRf59WdoKhjQb2D
	WAyE+wHZ1BF2eP3WyE2brcGyiI1ZysBbunjmVTbzZ3o3TL8P+jYoWtvh
X-Gm-Gg: AZFdTZdQRwgri7TEJzSEKXnURndE6LyVjh+WJAslZYkqM3q875lBfMN3towtGcYUmhe
	qqEDdrsegBYTuejrKZKnPo5E+j7PEwt/3RLEYP4IlBhXNp0ToPtktX4jZvYXNFA6GOeJNOaHjkv
	3IooqM/9vzJXcI5CDvCjIa21TVtUMtGYbsCN8RlcjC6cdYfMkpu42/GcGHkr4ZJrtO/LJqRAUxj
	u+VL1Trg0HidBHJmgu/E19y7eEuGhk9npRlf3+p6jJcWJBFQkIqNaq7ECB2jjhmcP0dFiLHQVJD
	sGOa6wEofe4ReoDmG5obeZMoFs78CWynP4Fkw6igecVByKW5rJqCMbp8TO9hdp5D/oW4rn+V4iX
	OQeOHj9XirRz3oMDW3dpayc/TIYQK18ePbUIy+wVAdW8Aw45ThagPdaqrGbgK2kCyVfZE0rnM2w
	i+P8vEdXImT1++xSYrkcSA04frhtb1KNK+/Zvu83FmU8jI9UlYF5eibg40sMvVsl4Hilqb+AMUf
	8RWgMinaogOQxADD5gcN5DaKUwBEiD/h89mGVEF0quFeuUtP97Z8xIqL4AuqoWpPlqqWDMH0uC+
	AIdE/WkJR/phArZJhNJFwHWXU0cOmhA6VqEdRAJ4OABnVyEGSxeBuQwhsEL501Iksj5Nfzkpz6+
	tFcjzfETcyfU7CPU3dQ==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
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
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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
index 030330a5c373..b2cef28367b1 100644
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

