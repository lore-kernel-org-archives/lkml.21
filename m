Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167446;
	b=4phF9jJymH+y0NzDX+8n1V48v7jvKEvpcBIXrUS9+00Eo74RUbJp0K3ePfUCG2BRbUrN
	 ugyiCrma4Uhg24++VndXjeFzyTb+4hE8w7ktL+Ctmp7/w8lCpVbrkDFTS84CcxQVjvSCB
	 Fx5t3L1R2GBonIVm8IcIAzJHi8PILGvffuCAHpuPtlibBC6uknjzSkSTLHS+W/qF0XBXH
	 h14W5tiGpi1y/l3T9636CXqJTelPzpB0tz6KTQYDIf4Fo6UNj0vpo+y+RtIbJwq/+KHx4
	 rg/kvulRWxrg8dtKPpsryWGu2TnWfA/DEkWW9sFp5l2ACCoAPqwo0OCXx23/xyzkDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
	b=v+PJGWtJg8owRRmHI9elsLZFLWPpvVItVKxsYbFWMAhGtBvg77KFPIUa8whC8BLkaEei
	 FDQRWLFb5FFlib9dD7/RQE2tSxy4FT37KOLydjPQb/DvXroTRwpGxPaLzkmmbcr6ViG08
	 CLgJ75Joe0cFqbzrFw14rLcVkUXKviVd+aU/CN+A21au1IjxOdn8Cr1JS+8uOC9nv/WHE
	 LOkIr8SoNOSKZNNdsCyNd4bsMhJ9r9e6yk/Owb2S6IS7zdxHlR/fl+AUSMMVr19wAOiUm
	 isoDi+IIJQEmXyT6bErd7JTiKksOEyJEgqImN9ryZoZUMJ8Vj1C+zVo69BqLTktnT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvWtWoaW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A7A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvWtWoaW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6415336eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167445; x=1798772245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=XvWtWoaWdTO26g7lJm5knGyFt4mKc9C2DNme9PlvctL07SHm2RIm+C7qAHTu0mnkfH
         3fZjiFrHAtZ16L5ywUw7/71TwTW/adICc6ANeA4BuSo8Sybu8kVm9gHZoJR2peQsmAtr
         VogVojT1a1YNnT0iLtAc6EO5DUmVUhKbbXY5cxkwttDV8bOV5TohxTtKJhqXju67qaIJ
         1Xubo66vpXoOag4vp01GEys4QyBtUD/oZh4FvpMMtnKSe4kLCiGDTqq8IrS7XsI3ZIMb
         zPYnOcZsszjvGiQ8zu3yEXsWPz+MC4baZO7i/ZavhFC0J/XJx6bvD9/lYhsI8JZoxB1Y
         1Vkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167445; x=1798772245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=Yx+Dh/Ck+N++UvG8kodVoctBAcJom8vS8R85GktXuwoX7jXeIj9s4NxYQYRmZL5H7P
         pAit9i+89l1hZiGZNRwryymHV0cR9Rk4AINmNBLACGBU0cXMuxUia4shUDiSY3ysYStg
         NU0zCEUwavg1JRdSD4ckhHFMb8tJxSZa1up3qS2tCC/LVIKUFW61JpZF4zyNPEVoJpmF
         O9uG5XIVwf2t4tVXFYm0aTi/Ejn6Hoo57PR1X4Sb7BCjsqB+kTUHFVoQMzy0wDqk4KqU
         ul1Fc2nS7wht9hqGW55jJdpsEC52nvok5jN8HjwCIbDbG0tCxhBAUG5nVQT6auW9R+f9
         NF+A==
X-Forwarded-Encrypted: i=1; AL+hErFtesWCSabeZ2RK4t+iAVBKctmWcEQ5fh0WcixbmX7loc1LuxhSo77YHzoDUimS183ONT7jTxEAaX+yMng=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOw2wQgbgh15YeH7GTrpv+WCdKS32oeBLEmaxcAXN7kk1rkwtb
	DSgCUeSP1ostYx5BNJOPZiK2QWTljPiXK4A0StKKPiQP8R8lpWbvmFBu
X-Gm-Gg: AZFdTZdKaTfC3lUt9eYW9afIZwAWVB53v0KtLTPIcfe/jRZ/NUEwrH+xvDmqn+inF+2
	dINyZ02Ii1AU60nZVZBPecP2QLqv0m/NLd8z3DhU55+QUMxVAyWxgl9b4hXB8+OmyAsUnySLqVR
	p4ZYP+nyx7IBEtJwrEKIYV2ycSAc9eQD+K1h46J2PXKT6qJGU2Ohz0e7Lol38kFme2JENgsX3z2
	cLvkOKHiPz3lrnAKrNyhNJRQqtL7aF8cJ0+9VcmR3vAKVPmIB6aVwMUUqFAMMSsmvBd8XUaUAUh
	9+eJ8mQs39GTYuCkKcOSNERfpEvau/p4Qu44mvYE8QS6nnMLqqsgp0R2loJcqfljT07zwxp+Jn2
	KuDY4g3YKvCT60+gtCzrrroNORk5/0OS1agMAlST7yIEDVHbKc37ygeHvAYTQY3O4j/8AvDK9XF
	HTPyCOJLO31iHxOHzVdiLbJ+p6Dx+xfmjRjoxTvzO6f05vAq8s5E+iVRiXhJbDaO41QGS+jsYqW
	1pwjNAZ8A2L7gFegGFfv6HlNvR04hxxXfmydc2b1QQG4gOuOUBsoEcevFHM1KNqm0woJi55LUvd
	XOx95YttY7Cnm18e74PYV34LYGIn5VBb4/0hVRU2C1/5za+tRQN5qqo=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr13458752eec.19.1798167444798;
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm11324537eec.20.2026.12.24.18.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Thu, 24 Dec 2026 18:57:17 -0800
Message-ID: <20261225025717.103336-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
running net_devices attached to a GDM port and writes the result only
to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
devices use PPE0 while WAN devices use PPE1, so aggregating across all
port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.

Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
MTU per mapped PPE instance across port->devs[], and update every
enabled PPE instance's MTU register for that port. When PPE1 is
disabled, all running devices still map to and update PPE0 together.

Spotted by code inspection while auditing Airoha AN7581 PPE offload;
compile-tested against net with aarch64 GCC 15.3.0 -Werror and
hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
updates, confirming both PPE0 and PPE1 registers stay initialized and
isolated.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..f055df7 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
-	u32 len = 0;
+	bool ppe1_en = airoha_ppe_is_enabled(eth, 1);
+	int index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
+	u32 len[2] = {};
+	int i, ppe_id;
 
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
@@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 			continue;
 
 		netdev = netdev_from_priv(d);
-		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+		if (!netif_running(netdev))
+			continue;
+
+		ppe_id = !airoha_is_lan_gdm_dev(d) && ppe1_en;
+		len[ppe_id] = max_t(u32, len[ppe_id], netdev->mtu);
 	}
-	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
-	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (ppe_id = 0; ppe_id <= ppe1_en; ppe_id++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index),
+					   len[ppe_id] + VLAN_ETH_HLEN));
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0

