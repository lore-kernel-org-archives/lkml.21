Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280219;
	b=DxYCIpeCppQIVNfgbi6WYBTf1cvZP4uGAR3fCipRN2vfBIp97SaRxtoeZhnh/C8WW67H
	 2o6QYZG7ccZUSvgkf10JrX/slLQKQdJUUuyx7vQ3Hfk8IamMATvpvdOTK/q9dZ//LTGyH
	 POnknF9EOkjeDUP3u+E77Q9ECZ4V1uVU13MVF9OM+l9QQa1Ek//mzUUcZ1DvfUyktWUkA
	 1Wuxk5GcmZ4lWft5t+DZ9rESlgrDyn7c2ujtSzx4piLbnUWKmmedFqRohfHTZ1iVu/3X3
	 4FhlYdejf4Dac1RQ+hN3RZdjsTsLQTNU4s3cIUrL3jYFkp9rJKfQZGyeXWhJ1iD9luw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280219;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TGXxIw3qhP+qCOSO/5xNkZYxREjaOrb7o8uAErNkooE=;
	b=xdMQLDXVhNTHN4mPTxHAKNId9yMPTdBCxv9aIz/coV37JbIITa69pgzTgzlGIWiDjh/z
	 undfwGCiJFGCzrpJ+G5UzQH8SYQO/MAPn4EqKE7R0bna47PhkXrTH3IC0JqFC35y7A5+P
	 su15Ncfe3pljfAsphEp6effO8XsjZyKOJkRjPDwz9UQ6R5CeMF+J+GH+7zcYR3rnzV2F3
	 amozwjcS42FC7s8ZMWNMYkVBE+E0V1/QItsXh0I5HI/rPR2YfVT4T4w2m805i14R/0nLC
	 FfUz/AlVQKvKwCQN7/AL30BPm/t1r5WYpgETC88rHVzrmY6VrNQDA3qodf51lcVqziQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c8amlv9t;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230E1606A329;
	Sat, 26 Dec 2026 10:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c8amlv9t
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TGXxIw3qhP+qCOSO/5xNkZYxREjaOrb7o8uAErNkooE=;
	b=c8amlv9tTDK+RW9C27Yy/efQicJppdnbeZliTONslAYPa39ehNlo1nAljqQc6tYA2InG30v36
	k8qXPmt9DWrzwM9PmgO5q7I8HgIt8PgJfDIu0KXDBtyY736V5YGTfIOz9c2uXfzIf6XypkMqGuN
	mv2vF147lk37ySXacJZOTLg=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jxJPp0jlBzLlT6;
	Sat, 26 Dec 2026 18:15:10 +0800 (CST)
Received: from dggpemr100017.china.huawei.com (unknown [7.185.36.90])
	by mail.maildlp.com (Postfix) with ESMTPS id 2D34F40586;
	Sat, 26 Dec 2026 18:16:55 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100017.china.huawei.com (7.185.36.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:54 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:52 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, Mingfa Kang <kangmingfa1@huawei.com>,
	<netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Ioana Ciornei <ioana.ciornei@nxp.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>, Mohsin Bashir
	<mohsin.bashr@gmail.com>, Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Larysa Zaremba
	<larysa.zaremba@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v02 2/3] hinic3: Protect vport up/down with port_state_mutex
Date: Sat, 26 Dec 2026 18:15:19 +0800
Message-ID: <757bad070743e8cabfdc23bde02538b5766e1592.1798280541.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1798280541.git.gongfan1@huawei.com>
References: <cover.1798280541.git.gongfan1@huawei.com>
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
reflect that it no longer takes the mutex, and assert that the mutex is
held.  Take port_state_mutex in the callers instead: around
hinic3_vport_up() in hinic3_open() and around hinic3_vport_down() in
hinic3_close(), so the lock covers the port enable/disable operation the
field comment describes.  The open and close paths are not changed
otherwise, and hinic3_open() and hinic3_close() remain the only callers
that take the lock today.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_netdev_ops.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index aacfb36790e3..f20edfa33378 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -342,16 +342,14 @@ static void hinic3_close_channel(struct net_device *netdev)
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
+	lockdep_assert_held(&nic_dev->port_state_mutex);
 
-	return err;
+	return hinic3_set_port_enable(nic_dev->hwdev, enable);
 }
 
 static void hinic3_print_link_message(struct net_device *netdev,
@@ -381,7 +379,7 @@ static int hinic3_vport_up(struct net_device *netdev)
 		goto err_flush_qps_res;
 	}
 
-	err = hinic3_maybe_set_port_state(netdev, true);
+	err = hinic3_set_port_state(netdev, true);
 	if (err) {
 		netdev_err(netdev, "Failed to enable port\n");
 		goto err_disable_vport;
@@ -422,7 +420,7 @@ static void hinic3_vport_down(struct net_device *netdev)
 	netif_tx_disable(netdev);
 
 	if (nic_dev->hwdev->chip_present_flag) {
-		hinic3_maybe_set_port_state(netdev, false);
+		hinic3_set_port_state(netdev, false);
 
 		glb_func_id = hinic3_global_func_id(nic_dev->hwdev);
 		hinic3_set_vport_enable(nic_dev->hwdev, glb_func_id, false);
@@ -468,7 +466,9 @@ static int hinic3_open(struct net_device *netdev)
 	if (err)
 		goto err_uninit_qps;
 
+	mutex_lock(&nic_dev->port_state_mutex);
 	err = hinic3_vport_up(netdev);
+	mutex_unlock(&nic_dev->port_state_mutex);
 	if (err)
 		goto err_close_channel;
 
@@ -499,7 +499,9 @@ static int hinic3_close(struct net_device *netdev)
 		return 0;
 	}
 
+	mutex_lock(&nic_dev->port_state_mutex);
 	hinic3_vport_down(netdev);
+	mutex_unlock(&nic_dev->port_state_mutex);
 	hinic3_close_channel(netdev);
 	hinic3_uninit_qps(nic_dev, &qp_params);
 	hinic3_free_channel_resources(netdev, &qp_params, &nic_dev->q_params);
-- 
2.43.0

