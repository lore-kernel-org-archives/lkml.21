Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236664;
	b=LNd9QNGr1O22DG/COuSPjsOR6DKmX1zMUD6amHGNNV+0BsCvKoAya/XoryfR/l4pPXMk
	 O2KdqMzwpiqaT4DCbaK+5W5PaygjQUhnyH5Gi1NGMaBN8hQ93jqfcX++5Z8oHZTOEflS0
	 rFt7YTIBOvcR5aScZM2hJ4bg4PfZsUlaA7lLe8GDVyUtvz41TDn7XcqM5LxLNj2W0hZ1X
	 GNp1aBkWqeWaUyNkuOXvp7LHKp0m4m6qHi2iNA9Fl7jE9GdmZsN3hCnkeNEcEm/UI2Bnw
	 2jROkxPZfGfwm6kk7nIL08hB1rS2eIK+UrcbDD59nYOXjSIAvXOu0PcKzfVy510rDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
	b=kik9T6H60Rq5CnmkADw3Bc4qi7GKnrb4mSVJO7+dEAGA/VCglB0DoWGigFRrENZjttUn
	 MuQgv025XD2cvA6Mfevjr60o4sesdIct9vYqCikrprA0LUN1hpnJDtDePnTxHlSZz6PAH
	 0wttBldY0k14Bv6SuTulwO54m5uYKoBBNg+LJFA0HNQXtM9LUxfYuJLUS7lL7vMpW93Ma
	 XYyj4j7Zf/66PetTaYZgSOFA0pnil3UtMwCOgNJThYjKEA7uyt7rShwicjAaY/oprmpn2
	 Ev4tXsram/KS4PgGsEtPZ8Z3f86bjsO/muXiwF+Cl6qdRetKa9ohaodVChP60uAA/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="F50ZrjP/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91471606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91471606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=F50ZrjP/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24214055e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797236662; x=1797841462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=F50ZrjP/ca1S2U/0wkVvFQF+VGexHrJ+Xx0Ib6qzFwZmSuX8VbjpZX9VfGUMId2wYv
         c3rIOrVgrbjfMtPVmIhKBGy0ubINnmFJYrTrLAT1SwP1HfljW4DVlU9YLX54VtKstSj8
         qDp8IB+ql4qnD4IXDfSyrQyTsnpwdaZsKK1c0f+SyifGYvjSstPvfBM2n84d91B86B1J
         GQtAXViM8V33mTBUNY/S5OnEWOd7i/q+m05FKvMfxkxv3rP6CQPG+Zthbz2Y5ZPh1qmM
         HTePLcef9iLxfDh2SnhyO1uuaHKWpx2ZXwy9Yw9mBynP/lMXMV2nqnXt1CywNqxMoknd
         93Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236662; x=1797841462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=EzQz3Z1XuGufxa178u2ESLVMMBLJrG0MhQVkVtw/dtz9W0WArXulFRfDkokk/4W+js
         zKXdIlAnXSmAAP4PrEo3Fl/EfhnSjAI3Kq6iMf+V9bjUcqgudFqIbod4t9ZdiF+1pI9V
         nNTnUnlH55AmvAvQ19we2+kPKh5puYiEJX4LQT2bx1TD4u+YQ6g2SQuW+CIgYQBGzoNg
         XK3NBA/sSYR4Y9L4orErYgwJiMX3xMGuaCeOhrZmvZxaUwpyI7vWrq8iM5/ATB4Si9Cm
         NsekanRDnqfhWu6QNMkZpVWlnxfREnunT7kcH29lSPxMvPJbKsdYdA705zyVCN+AQiFc
         yRnQ==
X-Gm-Message-State: APuU4Z9ichyhdzlW1TKdyzp6EtQ2iLxFCo55IxvS5OCXHFZrIbp33qCx
	CEOWOryDYW/Ak/U++j8DwcKbkWCQk0dDN4LX0EJRY6QtVF8YUG7AhHJ+RZKuN48Pqmg=
X-Gm-Gg: AZFdTZctA0I7Oy2BCIBjySmGGQbbVN15j3t/9reMRkKSwY5DUN0BiI5U6AjhA1S4ssf
	omxdSE9ZTMc0y9A2novESfpNlKFq+Adnyo5Rel1UoaRlQOlQEZ4UeODmONkiy7o9QwsL6wLiug2
	6yDbBNR49skV+7llq+ezQuNiNXT+liAyRLlhA6tiJdOFffkP4cuMyjzvSFksnsWctTKHDO3nWF/
	0xfKJJqkuqEB9KnLON1FgHUhPF5hPi67ttbCJyk6kNumu+h+SHuJbtWfEM1LcHfdoG5akJ57zA1
	fe7cDWSbaBkDDHs3YSlv4hi+491ALlgtA8whD3I+nOhpgD1BUsOS9ybrZuzCmXKchV/zc2D0cfc
	xhKmc6jvTEpSOmZZlmcsKyTJ1Z8qTtFF+8Y9FzfIftLVIWk6azpIkgMXScorCgmliqVR4We/3i6
	VimtSjDTCNSaXozyJNgdubZqiv5Z6vZeg/w4qpMmLNs7m1nnfGKhOJv+ndN5FFQinynRyhlMz7D
	F+NTIFzNNlYAmYULP3gM4NT23Xa5FJtKf77PsnFKf1SgOKt51vShBg6nrmB2jLuBRi4ceRvk3wi
	qWf/BM16sHx42Oi9KHi5xrI5k7r0ObjEASr74ysT5Pk0qDz+iFJCeW0Plu22UO1wDoNACjVz/UW
	jJ4kj6mrPPXiehQ==
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr49764025e9.14.1797236661643;
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm181754245e9.2.2026.12.14.00.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
To: paul@pbarker.dev,
	niklas.soderlund@ragnatech.se,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	upstream+netdev@sigma-star.at,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Subject: [PATCH v2] net: ravb: Honor the promiscuous mode state on device re-init
Date: Mon, 14 Dec 2026 09:22:40 +0100
Message-ID: <20261214082240.24812-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.1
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

When the device is initialized via ravb_emac_init, called from
the ndo_open implementation, the ECMR register is initialized
with a configuration that has the promiscuous mode bit cleared.

While this may be desirable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
or ring params on a running device. An interface that has been set
into promiscuous mode (e.g because it has been attached to a bridge),
now silently drops out of promiscuous mode, but with the IFF_PROMISC
flag still set (leaving the bridge no longer forwarding frames
correctly).

For ravb_resume(), this has already been fixed by calling
ravb_set_rx_mode() after ravb_open().

By moving that rx-mode call into ravb_emac_init() instead, we can
also fix the configuration change cases.

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Fixes: 3d6b24a2ada3 ("ravb: Update ravb_emac_init_gbeth()")
Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
Changes in v2:
 - Move the ravb_set_rx_mode() call into ravb_emac_init() instead
   of fixing all register init variants
 - Document where this was discovered/tested
 - Add a Fixes tag
 - Fix typo in the subject

---
 drivers/net/ethernet/renesas/ravb_main.c | 27 ++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..bad456fcc8d0 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -597,6 +597,18 @@ static void ravb_emac_init_rcar_gen4(struct net_device *ndev)
 	ravb_emac_init_rcar(ndev);
 }
 
+/* Update promiscuous bit */
+static void ravb_set_rx_mode(struct net_device *ndev)
+{
+	struct ravb_private *priv = netdev_priv(ndev);
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	ravb_modify(ndev, ECMR, ECMR_PRM,
+		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 /* E-MAC init function */
 static void ravb_emac_init(struct net_device *ndev)
 {
@@ -604,6 +616,8 @@ static void ravb_emac_init(struct net_device *ndev)
 	const struct ravb_hw_info *info = priv->info;
 
 	info->emac_init(ndev);
+
+	ravb_set_rx_mode(ndev);
 }
 
 static int ravb_dmac_init_gbeth(struct net_device *ndev)
@@ -2322,18 +2336,6 @@ static struct net_device_stats *ravb_get_stats(struct net_device *ndev)
 	return nstats;
 }
 
-/* Update promiscuous bit */
-static void ravb_set_rx_mode(struct net_device *ndev)
-{
-	struct ravb_private *priv = netdev_priv(ndev);
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-	ravb_modify(ndev, ECMR, ECMR_PRM,
-		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /* Device close function for Ethernet AVB */
 static int ravb_close(struct net_device *ndev)
 {
@@ -3278,7 +3280,6 @@ static int ravb_resume(struct device *dev)
 	if (ret < 0)
 		goto out_rpm_put;
 
-	ravb_set_rx_mode(ndev);
 	netif_device_attach(ndev);
 
 	return 0;
-- 
2.51.0

