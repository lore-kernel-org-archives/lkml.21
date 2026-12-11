Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964785;
	b=MGKjdaBDaakOhFEZ0fq0ZIzE+wq7AX/uCsiJ64e9eDOpamqGW3EjpTFVUGWV/Y1g2xCe
	 /BaEDOYw64U6k8p/HEMtz0+G4gpbPqYC0fTtYP49WOTwGf3CQnX2NJfXOTEIf8WZKI+Zm
	 ISG1wEq5+1abk18W4WdeFNfBc8f5C5L38/dIwyu05OXypagoJju8KU+s+PkQK5Pch2gZ4
	 HvrupN/BOYu41JZwydhety2fBid/6e1X4L3GDFsvtZGnQu/WcrBH0FJqQxAnvRF/fiZsv
	 sugfhZRzv5fDHdqVQqbjRJYtFsFo7gtICkd97D7WGMatDATw165D8VMZKbohM4+Jxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
	b=jabmQmkgg5/Sc4jCUu4Jn5caxa6L6e6zt5epYPSP0s9OPdotnJciwCGeUpQwv9HPUgXg
	 y92vNwHrgYEvRfe9YsJ1pd0Tuu1DYr8CGWHly7uGkIPVElPoMFyNazxG5DLntVlu9YzaZ
	 4Dl7o8Ctz3nI0Yx/HlNx1li2RvH1zsBOcBveGFtjak26TKb7avTEAulfSDpa159v2D1kW
	 U3LMB73hxypzfXZ+Q+P1oIPHDPf7CrvngfN0t2CLbUPHQ05c0LKo5A32OSIBKXExUlhDA
	 kSuAbCRA+fxrGNpe9b9sFlR/pCs4Q9AXUJ+4QX9vm9N6GaUaKnCH3HJW/VMNQIEDoMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTwg84qM;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EC3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTwg84qM
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso144198a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964784; x=1797569584; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=OTwg84qMdnYlc1LST5Di+y8wyjWxJmJQBY8UFQiBzuXQWnkp9jcIBOk0UuU02lJ8Yi
         PiFQm/Ldt924IO4BJPmxw5HDlIIozWG/W178wL60P97kvHffZONu6d6JvPEC44wTmmdw
         J6zjjlKJETjsqgwCegDSW3YhoybtTldYFG0hcn7O9N8ITYVv1bl5smVMLC/l3kf3bs8K
         nPbXl0B389ltJWWee+htQEj1ZLVD3JEgDwkPYP+kKaQEnDRX8BpnKRnbSfBFDt2irbs1
         cngF4DLj6VDOsgtfOSI3DjOGlCnP3acgN6e2vcSQZgBzStcS7EjSxqZaG2oH1dS7y1nn
         Q39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964784; x=1797569584;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=r0K+8Ed9SJTU30Uc4SR5C2ZpmfuYRyHk2JMbI/Fwkubqz2Wr+vi7lPMOuD/F2OgZ8W
         GhbJdIbKH7W4vIPbhuxfueqM/if4pjbvOSGArm/yRB17oScATDwLmm0tjWPuptRev8hy
         gYnBKZnko23ETVFML+5E3LR1oVVrjFKpVMUXhz6yOKBJWhrJXPGzpdv3rf2irQvnjVsj
         by/aWNMtG2/Xr+I1RSDzfm3cTUTurKLrLTiS8k7AZ/0giHyJGvxv54lxJc5twR0dIWef
         1eHWI6c8xL488vxrtQJzM9bdp0HW7+0h8MWad9ngVr7WpodDhdDeQzkFlSAL2XsJs0ZE
         hOfQ==
X-Forwarded-Encrypted: i=1; AL+hErGfDJPshs8dNFYPCSn+5NEiSX7S9oLK1hSC37MJUbjv0V4GHD7SxHL5LYhb3BMkeli6og33OT2yI5KIrC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKyQzNXzduvZLyJTfhYUPWedgvgPaAFafV9cpRZ5XBgftQloih
	ZeZPKOxiqV68zSjSwVoB/JeG0zYMnz8ak7lh3xmYdlS9hOqKKrKIwhth
X-Gm-Gg: AZFdTZfeb8PKElQqTXt2aRqB8Ksj5EGvPEn2RSFaH9BmXcNjwO2QmrFDTDMCqhUQ7rP
	f1dQ9NS9aGJQQKzOLYqIsQZL+rnvUsGdsBAXJRhA8Ss52Sa7SKo9CLpWVR9/rJT0cnWQ3Q8LM4d
	zEICNhc2FkNjync/C5lCD2Sz8ehVYPnbWkWjCnVOObh73AjfxF9O1ZWbaGH3rlkpnG8B3OAnzWQ
	az9IF5ovQaJUkq4TQ8Z4UkMsjPUgOaW4IO3R9t5I3uJPGQ0KlWh1LuIMHBEyHold18rNFk0zVvy
	D4P+Eyi2vTz5dR1ZUPp3VgYVs6mQPVrx60hrJhXYOidoFjUK9wgK6DfebJMlsfzaqWwRT5+m+aV
	DN/KbHjwPoEQbYLbd/a8XJmo1379GWlfUUX3I/Dnl2FZ0/k2HB5b/OEfJIm5k1LY5+fc3jW3vat
	W1JtoIEbhwZVmzl/0EoBAYt1QD/vgXRVfsizyA9YaoRbTLup5MO5rJHFubUtcfFqiUWY1KDyzh0
	9QadY9HNE/gglnw/REj+rOO3bqO/nQBrQGE8uiJZxJqdttvP2Eic8OZWisx5Pof0dkGfopr1Ukq
	x3zn74gzyyWhdx/IpkZQMVE0dPGGpqeZdAFcdB2x
X-Received: by 2002:a17:90b:3892:b0:3b8:529b:b730 with SMTP id 98e67ed59e1d1-3b8c27fd96cmr380286a91.10.1796964783908;
        Thu, 10 Dec 2026 20:53:03 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8c9e4sm704222b3a.16.2026.12.10.20.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:53:02 -0800 (PST)
Subject: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: Alex Guo <alexguo1023@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Daniel Golle <daniel@makrotopia.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Date: Fri, 11 Dec 2026 04:52:55 +0000
Message-ID: <179696477524.2232737.1081229942572447236@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
of_get_ethdev_address() without freeing it, unlike its other error exits,
which go through the free_netdev label. In addition, mtk_probe() jumps to
err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
the net_devices of MACs added by earlier loop iterations are never freed.
This happens on every probe deferral, for example when the nvmem cell
with the MAC address is not ready yet.

Freeing those net_devices is not enough on its own:

- Each MAC registers a netdevice notifier embedded in its private area,
  but only mtk_unreg_dev() unregisters it. The other probe failures that
  jump to err_free_dev (IRQ requests, mtk_mdio_init(), which can also
  return -EPROBE_DEFER) skip mtk_unreg_dev(), so mtk_free_dev() frees
  net_devices whose notifier is still on the netdev chain.
- Each MAC has a phylink that points into its net_device and may be
  registered as the upstream of an SFP bus, but the driver never calls
  phylink_destroy(). Once the net_device is freed, a later SFP event
  would write to the freed memory through the stale phylink.

Make the -EPROBE_DEFER exit use the free_netdev label, and clear
eth->netdev[id] and eth->mac[id] there so that the device is not freed a
second time. Move the notifier unregistration from mtk_unreg_dev() into
mtk_free_dev() and destroy the phylink there, so that every path that
frees the net_devices, including mtk_remove() through mtk_cleanup(),
does both first. In mtk_probe(), jump to err_free_dev when mtk_add_mac()
fails.

Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Destroy each MAC's phylink before freeing its net_device; v1 started
      freeing the earlier net_devices while their phylink, possibly bound
      to an SFP bus, stayed alive (Sashiko review).
    - Unregister the netdevice notifiers in mtk_free_dev(), so the other
      probe failures that jump to err_free_dev also drop them (Sashiko
      review). mtk_add_mac() failures now jump to err_free_dev instead of
      err_unreg_netdev.
    - v1: https://lore.kernel.org/r/179665778498.1183099.8246812044237467973@gmail.com
    
    Similar fixes:
      603ea5e7ffa7 net: ethernet: mtk_eth_soc: fix memory leak in error path (mtk_probe() error labels fixed for a resource not released on failure)
      8110437e5961 net: ethernet: mtk_eth_soc: fix resource leak in error path (same driver, same class of leak)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..fcb727b76b6b 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4483,8 +4483,14 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
+		struct mtk_mac *mac;
+
 		if (!eth->netdev[i])
 			continue;
+		mac = netdev_priv(eth->netdev[i]);
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
+			unregister_netdevice_notifier(&mac->device_notifier);
+		phylink_destroy(mac->phylink);
 		free_netdev(eth->netdev[i]);
 	}
 
@@ -4502,12 +4508,8 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		struct mtk_mac *mac;
 		if (!eth->netdev[i])
 			continue;
-		mac = netdev_priv(eth->netdev[i]);
-		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
-			unregister_netdevice_notifier(&mac->device_notifier);
 
 		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
 			continue;
@@ -4867,7 +4869,7 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	err = of_get_ethdev_address(mac->of_node, eth->netdev[id]);
 	if (err == -EPROBE_DEFER)
-		return err;
+		goto free_netdev;
 
 	if (err) {
 		/* If the mac address is invalid, use random mac address */
@@ -5026,6 +5028,8 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 free_netdev:
 	free_netdev(eth->netdev[id]);
+	eth->netdev[id] = NULL;
+	eth->mac[id] = NULL;
 	return err;
 }
 
@@ -5288,7 +5292,7 @@ static int mtk_probe(struct platform_device *pdev)
 		err = mtk_add_mac(eth, mac_np);
 		if (err) {
 			of_node_put(mac_np);
-			goto err_deinit_hw;
+			goto err_free_dev;
 		}
 	}
 
@@ -5391,7 +5395,6 @@ static int mtk_probe(struct platform_device *pdev)
 	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
-err_deinit_hw:
 	mtk_hw_deinit(eth);
 err_wed_exit:
 	mtk_wed_exit();
-- 
2.43.0

