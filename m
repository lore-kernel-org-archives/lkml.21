Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868199;
	b=2unBjozyQJwOHIx36I5+0vvH1JMNTRy/LoTg2BknX4eEk7TKM7hOr5jF8Uh0tknb5BVj
	 7Ts8WJyzjRxdXaXFLPeuftzXrtnhTj5lcvKOMnqWnAsMEPmSXrq+H5EIF1hd4flMZfv4q
	 be8vtKcPue5v1TVOlALsiZkXjzj5SYU4g3qHTIVjpcpkNoVfnab+4KdKNBb9UO9psrzVI
	 paKzWPzmzE3Jp8FTtpYwynqPllnw//cZb9mgdDB4Sm0XvcW0JiRPPPaZ7NVVkERWbi290
	 N4rgs7ubMsTHr5m2JT0ngvBM9OQozwQ7qn5EXh+q0jYPoV16k/hBQRMySBKY8Wi+mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868199;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7F8YWzjBVUBXsDvSPp5dOPYCpTMlNIWPygJhxYldKgs=;
	b=YkmRE2PMbArDcDsi9Lor3vMcsSCP1PscTtM28vCy4Nuw/Xn9TFNWEv9s971lEwTYLhGK
	 DRfPzjwEzcj9jiWwEuVhEYc5sJt8rAmRHpH/HOCL/sQ/w3G4Os8yzTd8NNFwgy0QqWu8w
	 19/9gPq5vW+85KYrDunoaGOBHgPWRLTj03JRr3zEuCb2fd4Cw98S02RNSskduJlhYQcFT
	 VwbEy3CExr8iJ8moAwBaKhQYrVBU3qd3cV77trR4POx5NYlKkLzMCe3ViSef2n89NyrFt
	 HXqdEVFazxgwxMZnFJBG9xR65vfQJ08cAGX5G3nC3Nn3CrghE+3hj++MvKlh1ijF2zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1BRhUFEM;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A965606A684;
	Mon, 21 Dec 2026 15:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A965606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1BRhUFEM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7F8YWzjBVUBXsDvSPp5dOPYCpTMlNIWPygJhxYldKgs=;
	b=1BRhUFEMCTdk5mPpvNFs2HhjqElGqqipCniK02ZsCET48lI3vnD/05YuhyL4pZ124VH9AYfx7
	G1b5t91PWZOtuQOJFEdbeqO1T3oDMg9HaDOqQIKUbQN2nnkaVqmgZ+8IHkbZLgSCoP5orgOC7vM
	6VyaKE+nW5RXD/MrH32DgQQ=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jtN2N4c7rzLlTK;
	Mon, 21 Dec 2026 23:48:12 +0800 (CST)
Received: from dggpemr500007.china.huawei.com (unknown [7.185.36.121])
	by mail.maildlp.com (Postfix) with ESMTPS id C103C4056C;
	Mon, 21 Dec 2026 23:49:54 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500007.china.huawei.com (7.185.36.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:54 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:49:52 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Ioana Ciornei
	<ioana.ciornei@nxp.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, Dimitri Daskalakis
	<dimitri.daskalakis1@gmail.com>, Harshitha Ramamurthy
	<hramamurthy@google.com>, Larysa Zaremba <larysa.zaremba@intel.com>, "Vadim
 Fedorenko" <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v01 2/3] hinic3: Protect vport up/down with port_state_mutex
Date: Mon, 21 Dec 2026 23:49:40 +0800
Message-ID: <d96c409a48681847e27e75f344652efae267a1bf.1797868220.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1797868220.git.gongfan1@huawei.com>
References: <cover.1797868220.git.gongfan1@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemq100015.china.huawei.com (7.152.185.230)

hinic3_vport_up() and hinic3_vport_down() program the port enable state
through hinic3_maybe_set_port_state(), which takes port_state_mutex
internally.  Keeping the lock inside the helper means a path that
already serializes port state changes cannot reuse the helpers.

Drop the inner lock and rename the helper to hinic3_set_port_state() to
reflect that it no longer takes the mutex.  Take port_state_mutex in the
callers instead: around the vport up sequence in hinic3_open() and
around the teardown in hinic3_close(), so port state changes stay
serialized and the helpers can be reused by a caller that already holds
the lock.  The open and close paths are not changed otherwise.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_netdev_ops.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index aacfb36790e3..2e1bc7d804a3 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -342,16 +342,12 @@ static void hinic3_close_channel(struct net_device *netdev)
 	hinic3_free_qp_ctxts(nic_dev);
 }
 
-static int hinic3_maybe_set_port_state(struct net_device *netdev, bool enable)
+/* Callers must hold port_state_mutex. */
+static int hinic3_set_port_state(struct net_device *netdev, bool enable)
 {
 	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
-	int err;
 
-	mutex_lock(&nic_dev->port_state_mutex);
-	err = hinic3_set_port_enable(nic_dev->hwdev, enable);
-	mutex_unlock(&nic_dev->port_state_mutex);
-
-	return err;
+	return hinic3_set_port_enable(nic_dev->hwdev, enable);
 }
 
 static void hinic3_print_link_message(struct net_device *netdev,
@@ -381,7 +377,7 @@ static int hinic3_vport_up(struct net_device *netdev)
 		goto err_flush_qps_res;
 	}
 
-	err = hinic3_maybe_set_port_state(netdev, true);
+	err = hinic3_set_port_state(netdev, true);
 	if (err) {
 		netdev_err(netdev, "Failed to enable port\n");
 		goto err_disable_vport;
@@ -422,7 +418,7 @@ static void hinic3_vport_down(struct net_device *netdev)
 	netif_tx_disable(netdev);
 
 	if (nic_dev->hwdev->chip_present_flag) {
-		hinic3_maybe_set_port_state(netdev, false);
+		hinic3_set_port_state(netdev, false);
 
 		glb_func_id = hinic3_global_func_id(nic_dev->hwdev);
 		hinic3_set_vport_enable(nic_dev->hwdev, glb_func_id, false);
@@ -468,7 +464,9 @@ static int hinic3_open(struct net_device *netdev)
 	if (err)
 		goto err_uninit_qps;
 
+	mutex_lock(&nic_dev->port_state_mutex);
 	err = hinic3_vport_up(netdev);
+	mutex_unlock(&nic_dev->port_state_mutex);
 	if (err)
 		goto err_close_channel;
 
@@ -499,12 +497,14 @@ static int hinic3_close(struct net_device *netdev)
 		return 0;
 	}
 
+	mutex_lock(&nic_dev->port_state_mutex);
 	hinic3_vport_down(netdev);
 	hinic3_close_channel(netdev);
 	hinic3_uninit_qps(nic_dev, &qp_params);
 	hinic3_free_channel_resources(netdev, &qp_params, &nic_dev->q_params);
 	hinic3_destroy_num_qps(netdev);
 	hinic3_free_nicio_res(nic_dev);
+	mutex_unlock(&nic_dev->port_state_mutex);
 
 	return 0;
 }
-- 
2.43.0

