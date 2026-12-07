Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657793;
	b=zY8HHdrXA8Pc8mPybURLRl35Y23IJj7uCn7N1jpZKW1lEgMMkYNbeluZmsVYEHAkyAxl
	 tvYpbECA2L/Q9witctL8FgeHlGWeEwziVqXT4JN5I44zkDoWmBGJrijiGOuewkYJ1iNKx
	 oAd3SOtJVwtL7hVsEGk8OnTgdaKPqDVZUJs46eyI9gvjESjpXwFpxAAd7CkUe8eSCCLwq
	 CucASip7yCSaYj0io+hx8Wr6VaqMfTm4lKlvfy3BRUNLZmdM1caWB8qEJ6Y1TnBmJ1/CT
	 U9zCX1GyZOpcWCBLmVaFyJlnLZYe2506gYVV4SwBKHExsUSc9xBelJPfJNi57l/SNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=;
	b=iDmHEqz7pm3KSroGqGCe8jCZaOIwwgnf3q02X2u1YCtfnLwhGiTLK+T0vyzD1JRCx51z
	 pZu2myypQZAqxnzEngUVY3MYsz5G1DH+dORaMhc3876dkaaBArxfu+ZdbXKB6SRCCHNV+
	 M5EsnMgP+CJK+kdqIjSR7+UYDsw6Mmy1cYHr2ocIR3nke7LzR3DZ5uxjT0zYQ1GhQIVhh
	 Cn224/AvC8krz6+SRs0sOjJsMEB/WqHS+HefFPcuTfVLOxJQS9QTjnyekzEdXaPPR1NYf
	 KI+W5dA5UQnvKI5b9w3Bc7fAx9BSN3uVICr1ZGVqIMhnHPL0lN9ud5REbjr/L9/eusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxPR02Bi;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4A9606A690
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4A9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxPR02Bi
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2231321a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657792; x=1797262592; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=;
        b=DxPR02BiruSZoBnwmYCWLDOSjU5DMFO75ZLB0pzSBCHrYL+vpydWEBQVlADoQ/dVwR
         4I1MjbG9FqKr2oDqsnHyDFT1/rkWgqNvbjjyGDe7H5sKGZW9wLFKJk9Nno0oNyyQC2A5
         voMfwXNc0xsXXJMo508KFUi71+8m3wZmWiglQQ9PWuufu8mAf5oYtfThJZ8bmI3WfvvC
         n5k7emiIh3Rte2HS5xLQa6b/godiLFNO6c1HKJq6bV4tWPfleRieZs2VsYwC4YzOojPT
         jxaDGAWytPPqXdM98uhC0iRGJPqF64ciUISugNYlpzhlecUZuQ/xeM++DrLhX4L+VHh8
         3qYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657792; x=1797262592;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=;
        b=kcblQ77pxmxgktRBPoNPJV0UcjRkQCsYv3DTvPqE+Hb9CIBq42R8GOH3te+40R//w/
         Qgh4tf5UhX6gXMYlalL95wZqrWTSiHNO5oVQcz2Ix0KNG1lGr1iCLoGHL2QJi/IEaLAZ
         Oi9k3CpU88QE65+jYW2HZkdz5OeRqUb2nkZzDg33Vx5hDbb795cUvw7GAsiLInUXBNnm
         qSwfzCnF5TysAeoPzQVDJ0geHvVK9UYYt0VTOnf1l90pdBOoRpXEhGl9fP+OxmUwuGym
         wevR8+rfvLo7Wj1OzqwCUU1coOjZE0FO5+KdhOJ8U9aQcuDyLlLQ0s/O+X+vlFM2G55c
         j1Bg==
X-Forwarded-Encrypted: i=1; AL+hErEH87bh7SpwHRicBUJLF9+oXbUJrSl3HCMYNU3j0GEqoKVowQooUoWFSWyu8L8UR34yuO2gPlgaq9BNkfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0U6PphPSB/wG/7TZbancJ0cS/z9UPqVKeWbUJxl/djUXSbgDB
	2zQAa7U9FDw5TquW0LiyXKJv4q0utZPX0PbVCA173dEQxm/YYoJA29zb
X-Gm-Gg: AZFdTZfScnYA/OaTtWHqSQHl97HjzZkNeUnN1/QP2qTmlaEZH87iRti13Uad5kUaOw5
	lCzCo+udLO20/otj5G8HTRDZqhmHDP4nnJw+F5nSSnIEehZk04OqGfnZ8gwRNQ4VBtsSf6g00Xl
	4UeZUyXJ2qld1evYnBIcSLaLbvaHQcUjIiEjA9Jt6T/VsMtUEhalcVOG6GivdTbiY1Q8Sv3K3mE
	C48E0MhgWjW8PdF+rzJNI6WgjtiWFZt3L2gT5S/vH12NCf8JFi9K6wU1OEkrHyYqYUIYynUc/cz
	ZeNAZ+DCeneBrEq7jzZwu9KTTADlNTepVD5sRdmZegpx+2JZ4yntkJn0AKuDw2t/4q9T6UmXc8d
	crKkEAKmDVQn3TGl405KB46UOZ9De3mYbWY6hrVGTdaJ6DIC++wE1B1OlrhYolD4JVetYRxURJp
	hR3/8d+T+B9gO8UMyt/D+PSg5MCdfBKuoBj910JVxA2VSiO0KH6Ffbg0zS5dh+Qmfeq+WEB0gd/
	PDaOpDK5TlNuFvCMIdlpGkYpdFO2NgchhROPC7kmF0qp8iilSgOzU1TtqkILB7ja4ZnPda4/msC
	/9xFzSPMv0RAd+OgEKaPB6Mzf35XJkQ39nU0IvXp
X-Received: by 2002:a17:90b:5690:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b5e061a0dfmr6227391a91.14.1796657791989;
        Mon, 07 Dec 2026 07:36:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm18050281a91.0.2026.12.07.07.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:31 -0800 (PST)
Subject: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: Alex Guo <alexguo1023@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:36:24 +0000
Message-ID: <179665778498.1183099.8246812044237467973@gmail.com>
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
the net_devices of MACs added by earlier loop iterations are never freed,
and their netdevice notifiers are never unregistered. The notifier is
embedded in the freed private area.

This happens on every probe deferral, for example when the nvmem cell with
the MAC address is not ready yet, and also on an allocation failure for a
later MAC.

Make the -EPROBE_DEFER exit use the free_netdev label, and clear
eth->netdev[id] and eth->mac[id] there so that mtk_free_dev() does not
free the device a second time. In mtk_probe(), jump to err_unreg_netdev on
failure, which unregisters the notifiers of the MACs added so far and then
frees them through err_free_dev. The later cleanup steps on that path are
no-ops here because the ppe, mdio and dummy_dev are not set up yet.

Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  603ea5e7ffa7 net: ethernet: mtk_eth_soc: fix memory leak in error path  (mtk_probe() error labels fixed for a resource not released on failure)
  8110437e5961 net: ethernet: mtk_eth_soc: fix resource leak in error path  (same driver, same class of leak)
  The free_netdev label in mtk_add_mac() and err_unreg_netdev in mtk_probe() already exist for the other failures.

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..970fa4105a9c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4867,7 +4867,7 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	err = of_get_ethdev_address(mac->of_node, eth->netdev[id]);
 	if (err == -EPROBE_DEFER)
-		return err;
+		goto free_netdev;
 
 	if (err) {
 		/* If the mac address is invalid, use random mac address */
@@ -5026,6 +5026,8 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 free_netdev:
 	free_netdev(eth->netdev[id]);
+	eth->netdev[id] = NULL;
+	eth->mac[id] = NULL;
 	return err;
 }
 
@@ -5288,7 +5290,7 @@ static int mtk_probe(struct platform_device *pdev)
 		err = mtk_add_mac(eth, mac_np);
 		if (err) {
 			of_node_put(mac_np);
-			goto err_deinit_hw;
+			goto err_unreg_netdev;
 		}
 	}
 
@@ -5391,7 +5393,6 @@ static int mtk_probe(struct platform_device *pdev)
 	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
-err_deinit_hw:
 	mtk_hw_deinit(eth);
 err_wed_exit:
 	mtk_wed_exit();
-- 
2.43.0

