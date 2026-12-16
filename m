Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439912;
	b=Q14DruNv6Pia0Z5Vfi5cxLBOx8Y+tpVAcfwRoypvbookkg7jdS2DtFwd6Vxmmwf3PzN/
	 X4PmHhDwABgnqfFu2DD+Wz9zgwkwp3kPh9RUIKGAwynUxCsdWyFWiOrsSi8Q8aqRP4K+t
	 SOwmWbMSCdpjTI56uVfKx954TnmOXuDQlIuYFizPiADTa1G0848Gael6buLLgetyAdO8C
	 BlDvaWEw53arZGWjlWIKKisvlK3BWYjnPCjiWC0eTxmu2PCFS+8rIEkLs6Ykk/iZZHxwl
	 6yJqdYeVw/N4pKmtfDIZNupbrj/W2hmYY/mxgwEjZ/Ep95VraxhWUiJiIZRZVMVkIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
	b=WJ4d/Y0TDCyYfwEzDID9X4g9TUBLK3HRgFuReI22G6FqYvosipw1DHDTzESMV8belWz2
	 T0GlsqT6k21TumCKJkU5V6oQWLBCEviEfaxaK2KBtiJWBc0gY7q9kxB6j/GLRRgd6ekDv
	 JCxSbCdC+CwEeJdqA3nlpfXDEuHQddNWKhBmDEA7+NBC5mgv68JFBtXvEtLrFF1QqUd9+
	 gQ1NDpgVoiwLthVs6J/8c38qmfcrZWNRGmlQdA9g91LsAhDH2krl56jbDKCBV0yOShuTe
	 nVOmqYJOAjAIQSETArF4vroPmSHPcF7GQm29Aa7TLPqsbhdhrYwALOkFovaRbYxHn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D04C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D04C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso250772a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439911; x=1798044711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=S0jwOo7v1nNO+G9ytW3bLXm5OqMdh4aiB630e/KKtotOsR443hsDV2faIXiTtl/vKo
         dBkzHqcVG37Dol6UpoWCL5wRSNJKkxaYWSvdA681w7EGgAQv17+JBkbcUY7eGnS2A5Xk
         V8n6o2zikeXly00MHI6Opzow45j47p1v1J/r1bcPuNVljSDnn+9Vh9URG8wsOzeW2bQH
         LxdlMQfMNSRNwFITq0StUzEyj/4NTGvfldm3K6QspWpTZWaods9Lo4ZHfnwE2DKddm5C
         mrqIwJAyVJVD6C35d5lQHm/3QXS2XT0ixHvhXx8+anHiQsnUKIX3FMD2PE4S9nHht+OC
         kY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439911; x=1798044711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=04s+egNfHyXc5rDW8LQG3fD4FT4gNJAQZEVuD636ypltVsf6ptcJygbhQRK0X5kqj0
         KkbCdgbjPgPAy8tzsUgPFfNnzzrwdP9Ct64wasVVmP/aWNCl4GntBfRM7Q9OKmZ15QFZ
         qoiUCzZL3xGYgXIZAoX3qKHl/zc2wcc2cOVImy2Aac/M0v5uyIqdjGAfc2w//E31Ruko
         61Bb5R/EAmSQQ0nG3igRLn4CLbpWV13pNJR+1m/pkySafNPdqJA5el3RK7UZr41GxfiX
         YM1aFC6x0BaG6wK6P5l50fMjd90gKLKuNObuHOeu3Yjn6zQM1ILFA7jyB3ugyU7Bt6jN
         t/wQ==
X-Forwarded-Encrypted: i=1; AL+hErGTj/iI1gCgo2tq3ctJcm7yoxfqsALVhQXY/xMzlyZjzLGUn0DQq5AFr/Z/KR5oo/rokFAKrKTyAWeUiL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQK1r/kJkVdb7rs1j7/IFk31+fTZc9DtdZT2039wW6E62Zpz9+
	7fpS3jkH0pHvzyuEMBqz6BB86DaWyrW7hnuwrguv75KQ/Q7HD8zjLgs=
X-Gm-Gg: AZFdTZfIYs6qyPgjuITzi1LZAwJnzRWwavtRAfKaDTfYp4TwjyVXJ8oj1K3KdbOghCp
	nEVNIw4apqJeFCWIHSeD0CN9tPBrk3iBNqn9kY4vgOrneorPe7EvBCx8VvlapdmIyNzCkDl4mUw
	DA/Dub9z485HU3aWRHvtnX0l/lvOalrUwCVi0fEsf+zD518hpsymyzAqa1Pbpr8FFu0A+ovUjWI
	a81YtZjJZwF1eFYweB3NxdeOswV/7MvDsa+J0k6hJ8jA8zvfS6+9dnnLkfyoKAL8FkWgfWBB/IF
	nDPpgPXYlInkRd7fK/Yz60YC2qchQR1Lr2Bu4h1i+ivgbPK/V45ROW9HQh4GXWFhM4dVKl8iJDo
	kUMVy+KOrCnjINxKB0NqPJ/NLK9oPO1GUFsZrejspw5vf1TGWhCAP33vwLdpivx7jT3Jlq4mCnu
	0Jj5rH0JZ7BQMjJtdueR0pedy0v6tLHW5VwNklNkGt0Y1osGzNcbGFKfsWLqu/qcAhGWnIExHGV
	pKazieDwElhk45iTS9lvBgDyKNF8bCNsnHNrJXrISKtYR6+acgt+ZmTP2dXqnKDg9tiI0vaIgoI
	Pt1bkcHfqY6LmT6NHlFh1VE6vS2/hrXfKsEVxtTBaP0CmDKzei/bztve1gf+EuzNalqpKcdDzf7
	AUlpVBY5fZi0DrA==
X-Received: by 2002:a05:6a20:958f:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-428316d5a2cmr3754495637.51.1797439911050;
        Wed, 16 Dec 2026 08:51:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf90c99sm3229672a12.28.2026.12.16.08.51.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:51:50 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: xgene: release the SFP/RXLOS GPIO on remove and probe failure
Date: Thu, 17 Dec 2026 00:51:44 +0800
Message-ID: <rc-900-20261201-vc-503-c0a8c5be4dd5@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On XGMII ports with rxlos-gpios or sfp-gpios, xgene_enet_gpiod_get()
and the link work's xgene_enet_gpio_lookup() request the line with
gpiod_get(), but neither xgene_enet_remove() nor the probe error path
ever calls gpiod_put(). After an unbind, a module reload or a probe
failure past that point, the line stays requested and keeps a reference
on its gpio_device and on the GPIO provider module. The next probe can
no longer request it (-EBUSY), so the port silently loses the SFP
rx-loss check and reports the link from the MAC status register alone.
Root can trigger this with unbind/bind or a module reload, e.g. on APM
Mustang.

Put the descriptor, if one is held, before free_netdev() on the probe
error path and in xgene_enet_remove(). The link work cannot run at
either point: it is first scheduled from ndo_open and then re-arms
itself, and ndo_stop stops it with cancel_delayed_work_sync() before
unregister_netdev() returns.

Fixes: 27ecf87c8a9d ("drivers: net: xgene: Poll link status via GPIO")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_NET_XGENE=m, CONFIG_ARCH_XGENE=y, CONFIG_GPIOLIB=y (object only, no new warnings).
Not runtime-tested.
The path runs when root unbinds/rebinds or reloads xgene-enet on an XGMII port with rxlos-gpios or sfp-gpios (in-tree: apm-mustang.dts), or when probe fails after the GPIO request (device data).
Found by our LLM-integrated static analysis tool under development.

 drivers/net/ethernet/apm/xgene/xgene_enet_main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
index 35ea9a024736..0e3be3a7d6e1 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
@@ -1674,6 +1674,12 @@ static void xgene_enet_gpiod_get(struct xgene_enet_pdata *pdata)
 		pdata->sfp_rdy = gpiod_get(dev, "sfp", GPIOD_IN);
 }
 
+static void xgene_enet_gpiod_put(struct xgene_enet_pdata *pdata)
+{
+	if (!IS_ERR_OR_NULL(pdata->sfp_rdy))
+		gpiod_put(pdata->sfp_rdy);
+}
+
 static int xgene_enet_get_resources(struct xgene_enet_pdata *pdata)
 {
 	struct platform_device *pdev;
@@ -2105,6 +2111,7 @@ static int xgene_enet_probe(struct platform_device *pdev)
 	else if (phy_interface_mode_is_rgmii(pdata->phy_mode))
 		xgene_enet_mdio_remove(pdata);
 err:
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 	return ret;
 }
@@ -2130,6 +2137,7 @@ static void xgene_enet_remove(struct platform_device *pdev)
 	unregister_netdev(ndev);
 	xgene_enet_delete_desc_rings(pdata);
 	pdata->port_ops->shutdown(pdata);
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
