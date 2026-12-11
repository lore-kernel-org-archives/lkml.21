Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957296;
	b=bI+PIuwFYHPYHucWpFHIJesdnDpkrAxHrZCARIuM75RI3j0U/hi3NVoJticny5InrQw0
	 Wpx/eJ8npkcB5pUdwH5DBfzNhT/fTFq64XTCJVNhiwLwo2i8lLRPTa3ExN0gYy1y2G9Ny
	 UxEjiOaEeG1ugjpkVjFJiXfLeJnKNkN2nmuKW2NmqcpUFEpImfh04srsfyzH/INyzl5U3
	 oyCbaZyHYcXHOJHIXTOWh/SVFoNTeYMSqURDyHnl7gNbGDl0k/x1NapEX3/8gos/TbHy5
	 9UkcwEKeNvzUQFJHL4XaTpa05lECtA8g9TU1ldw9hTb1bg3xK9zqDLX9V2vM1q0Yyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957296;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=707R2osX6OnpG7UPaC5ay5xnW+vbUT7RtCkxYiAzqKo=;
	b=S5Zhbp63XnPEXLea9wmf8z52Kv2dxgJOMMuTIGeiTj8v2+TqMuUzy3AC2TENOMXhgW1D
	 lPaSapSx3ECcMgyHYNAZTfJzPjuAWw38uJIycl3cT1R5YnEh5h9YDB/EM3tWFh4yImzXE
	 DKQw6JplFCB8skJR9IkgpuREU2Hz+5llx4yEoeYRaevgbfFtyKKn+V97O3/f9cVJwm/2l
	 Ogk9eEmpOwNj6Kr4NRuPx2KDWfhTHFoe4Ucm5j3ERLTPPCZH/w+URihsGmeLeG73SQhnX
	 cCxYe5DOqc59Oz+PWr/O59889hCGEzccRTi8efdgL+WZeKapsDgcg5JAZaLLDEldByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=zXKR8QQo;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9811760A2602;
	Fri, 11 Dec 2026 02:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9811760A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=zXKR8QQo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957305; x=1828493305;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Fw5Dl0LI9UopUylxZd93Gxm2tAzJOw7hngyVm02AXfU=;
  b=zXKR8QQoDpuV8vmjGNYYfmVim+hKUXYPa7Zu8L8NMUfFhIrlv85wqoM6
   Gq/8ElvsFEXb0Hr1TdekAM+3JUyLHT/mHOaYQ2WPpBtXh+LM0UBSvGN5o
   EhkG05BOK+EKXuiY/olzDhcOUBxnRtb5MjkMZ42HQzvbtbuD1+zpP7LYA
   QTrDFbagb+MYBXC9tK/vxmvTFVBqUGyENo/NocbOmcaqJt4gq+g1ljcSA
   mAS3XdiRquDcLxRCmSPQ+vxIfh11MfRZLytNrJJlPi5DbxPoVMND0zOIo
   nibFAboE7HveK9Vr4XsOXin2tE0VK8mDYniFNZGcJpzMDhH0Nx2UuIacI
   g==;
X-CSE-ConnectionGUID: hSrn0xMhSRS0tQRAnvnstw==
X-CSE-MsgGUID: Kt6kRR+ETHO52ubmUtHbAw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67764764"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:20 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:11 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:10 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net-next 10/11] net: dsa: microchip: update IBA driver to handle turning off conduit
Date: Thu, 10 Dec 2026 18:49:27 -0800
Message-ID: <20261211024928.12686-11-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211024928.12686-1-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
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

From: Tristram Ha <tristram.ha@microchip.com>

It is not expected the conduit to the switch will be turned off as the
IBA driver requires that to be run.  However if this is done manually by
users then the driver can gracefully handle the situation and restart the
IBA request process if the device is turned on again.

Again when the device is turned on the transmit queue may not be ready
for the IBA driver to execute requests, so a task will be scheduled to
check that status as the wait may be very long depending on the MAC
driver.  Note DSA may send commands to the switch driver during that
period.  Those are ignored as accessing register will result in error
message.  Currently those requests do not seem to affect switch
functions.

Note DSA will disable the DSA devices when the conduit is disabled.  When
it is turned on again the DSA devices and the bridge device if used will
need to be setup again.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_iba.c | 132 +++++++++++++++++++++++++++-
 1 file changed, 131 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index 8a7d7a14dd61..7292a0bac070 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -113,6 +113,7 @@ struct ksz_iba {
 	bool registered;
 	bool packet_type_registered;
 	bool conduit_opened;
+	struct work_struct check_queue;
 };
 
 static LIST_HEAD(ksz_iba_instances);
@@ -872,6 +873,33 @@ bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
 }
 EXPORT_SYMBOL_IF_KUNIT(ksz_iba_supplier_unbinding);
 
+static void check_queue_work(struct work_struct *work)
+{
+	struct ksz_iba *iba = container_of(work, struct ksz_iba, check_queue);
+	struct ksz_device *dev = iba->swdev;
+	struct dsa_switch *ds = dev->ds;
+
+	/* For USB MAC driver like LAN78XX using old PHY model there is no wait
+	 * to get transmit queue ready, but for new driver using phylink model
+	 * the wait can be up to 400 ms.  That is why a task is used to check
+	 * the transmit queue is ready rather than indicating IBA is ready
+	 * directly in ksz_iba_start_transfers().  With a fix to that driver
+	 * the wait can be lower to 40 ms.
+	 */
+	poll_timeout_us(int ready = netif_carrier_ok(iba->conduit) &&
+			!qdisc_tx_is_noop(iba->conduit), ready, 1000, 400000,
+			false);
+	dev->iba_off = false;
+
+	/* Use this indication to avoid waiting again if a real suspend/resume
+	 * was executed when the conduit is down.
+	 */
+	dev->suspending = true;
+	if (ds->ops->resume)
+		ds->ops->resume(ds);
+	dev->suspending = false;
+}
+
 static void ksz_iba_stop_transfers(struct ksz_iba *iba)
 {
 	struct ksz_device *dev = iba->swdev;
@@ -894,6 +922,12 @@ static void ksz_iba_stop_transfers(struct ksz_iba *iba)
 	mutex_unlock(&iba->transfer_lock);
 }
 
+static void ksz_iba_start_transfers(struct ksz_iba *iba)
+{
+	WRITE_ONCE(iba->stopping, false);
+	schedule_work(&iba->check_queue);
+}
+
 static int ksz_iba_probe(struct platform_device *pdev)
 {
 	static const u8 default_destination[ETH_ALEN] = {
@@ -956,6 +990,7 @@ static int ksz_iba_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_register_switch;
 
+	INIT_WORK(&iba->check_queue, check_queue_work);
 	platform_set_drvdata(pdev, iba->swdev);
 
 	mutex_lock(&ksz_iba_instances_lock);
@@ -1024,14 +1059,109 @@ static struct platform_driver ksz_iba_driver = {
 	},
 };
 
+static void ksz_iba_reprobe(struct work_struct *work);
+static DECLARE_WORK(ksz_iba_reprobe_work, ksz_iba_reprobe);
+
+struct ksz_iba_conduit_match {
+	struct net_device *netdev;
+	bool found;
+};
+
+static int ksz_iba_match_conduit(struct device *dev, void *data)
+{
+	struct ksz_iba_conduit_match *match = data;
+	struct device_node *conduit_np;
+	struct net_device *conduit;
+	u32 cpu_port;
+	int ret;
+
+	if (!dev->of_node || !of_match_node(ksz_iba_dt_ids, dev->of_node))
+		return 0;
+
+	ret = ksz_iba_find_conduit(dev->of_node, &conduit_np, &cpu_port);
+	if (ret)
+		return 0;
+	conduit = of_find_net_device_by_node(conduit_np);
+	of_node_put(conduit_np);
+	if (!conduit)
+		return 0;
+
+	match->found = conduit == match->netdev;
+	put_device(&conduit->dev);
+	return match->found;
+}
+
+static int ksz_iba_netdevice_event(struct notifier_block *unused,
+				   unsigned long event, void *ptr)
+{
+	struct net_device *netdev = netdev_notifier_info_to_dev(ptr);
+	struct ksz_iba_conduit_match match = { .netdev = netdev };
+	struct ksz_iba *iba;
+
+	if (event == NETDEV_GOING_DOWN || event == NETDEV_UP) {
+		/* The supplier can hold the platform device lock while
+		 * unregistering the conduit.  Track live instances separately
+		 * so GOING_DOWN can always quiesce IBA before DSA teardown
+		 * issues transactions.
+		 */
+		mutex_lock(&ksz_iba_instances_lock);
+		list_for_each_entry(iba, &ksz_iba_instances, list) {
+			if (iba->conduit != netdev)
+				continue;
+			if (event == NETDEV_GOING_DOWN)
+				ksz_iba_stop_transfers(iba);
+			else
+				ksz_iba_start_transfers(iba);
+		}
+		mutex_unlock(&ksz_iba_instances_lock);
+		return NOTIFY_DONE;
+	}
+
+	if (event == NETDEV_REGISTER) {
+		bus_for_each_dev(&platform_bus_type, NULL, &match,
+				 ksz_iba_match_conduit);
+		if (match.found)
+			schedule_work(&ksz_iba_reprobe_work);
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block ksz_iba_netdevice_notifier = {
+	.notifier_call = ksz_iba_netdevice_event,
+};
+
+static void ksz_iba_reprobe(struct work_struct *work)
+{
+	int ret;
+
+	ret = driver_attach(&ksz_iba_driver.driver);
+	if (ret)
+		pr_err_ratelimited("ksz-iba: conduit reprobe failed: %d\n", ret);
+}
+
 static int __init ksz_iba_init(void)
 {
-	return platform_driver_register(&ksz_iba_driver);
+	int ret;
+
+	ret = platform_driver_register(&ksz_iba_driver);
+	if (ret)
+		return ret;
+
+	ret = register_netdevice_notifier(&ksz_iba_netdevice_notifier);
+	if (ret) {
+		platform_driver_unregister(&ksz_iba_driver);
+		return ret;
+	}
+
+	return 0;
 }
 module_init(ksz_iba_init);
 
 static void __exit ksz_iba_exit(void)
 {
+	unregister_netdevice_notifier(&ksz_iba_netdevice_notifier);
+	cancel_work_sync(&ksz_iba_reprobe_work);
 	platform_driver_unregister(&ksz_iba_driver);
 }
 module_exit(ksz_iba_exit);
-- 
2.34.1

