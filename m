Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225379;
	b=YFAgjXly6CRJlfSAZ2qA65P5xyI8yqs5Hau4xRcB706mHwKnl4/BlwBF+5lnSe4mYvcY
	 shTnyp+TiuWQMpWjR0kS+21Vd9XH6pvyDajMVnUwOJ7luGUp1xJR1fOrxrtLcYKVubw6n
	 MkzZXKKuNrknSdI1H+EHTox1ZjJ9IiSQQXbQhQ41WF2PpliUPlNFdjjnZuMYQBaODXClL
	 f0LktvPebzX3pJadd+qzzf7VnB5jthnPk4IZS2Gh2p3hJZutiLNJJKSGLsh3vcwP81GoA
	 HiWHBD7xwqjgQ3hcW2beR8p06JWjmfDKq7q67K10YpRseAez1BFgOquXMfw1jLM0jyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=t84FYZRLVzNNTWwqJ316YJzIl7T5J/81IkEl9TC5FCI=;
	b=EDrM6hXoDw44oPg2uezoVUed/JXb7DweDSCs0eHdJ0qCr/lcSB4jWIcTGRqqAg3MFv+W
	 7VVb7UYygGlAqO4XL/Yhwz6g8Y5xWL8OII4vnG9W4EXzN6mZhzc8Kj2V8aT+AZTqyaV0e
	 JaIXuCLlP9S/q0rdkZAO23jgO0W9MdZ4uP3GkLXfRwPLXAtbmj3Tqzu7+rmeJ5ehngDle
	 PSgNNFGNxxkGB0nJbczGVxzEkftSSL9bKcPLp3B8hjBOhFx1/BlpAy1KM07h3zbmyvD+r
	 Us3nFoi2bPm5Z4MF0Iz/BIOdomgd2FbMU5kxgJZlz4EActqSBm5Wh1lWGJ9lX4TiQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=wwfNDNVK;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24802606A31A;
	Wed,  2 Dec 2026 15:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24802606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=wwfNDNVK
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfhWh1zrLz4yjjC;
	Wed, 02 Dec 2026 23:29:36 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796225376;
	bh=hvcViuSAaXleZeMrI+Rfsm7e12aQqqTUcR8gf/S7/+c=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=wwfNDNVKVwfLHBQJigvrepFCU0Q1Ra9I0MWsBflkK9rdlNKaGzpvRK2W0VQvfv5H7
	 ur1GOOicAg4mFn8O/OV07DY2KoD1wlOXAS5dKCKWCsunzpRiZpzHKyTSSRSQYNQqml
	 8RA0H4mODT4AVNN8x8FcIWIavQGy3m4yhpG6eg2rtKtC9j5vHutlHb/n06kYf9eGkx
	 3KhqGes+D0D6qzE/Pp6b5+/MS0Kd7I2K1xP6vAKegNzWwxjeE3ybPetTs7A1lAbXUu
	 ry9iGPCG5FcpJlUQ3Xg3dc267tjT5Tf+uAZKedYpcADbDmAZiKpILARjreDRPVme5b
	 yClLMteayvW2Q==
Received: from njy2app03.zte.com.cn ([10.40.13.14])
	by mse-fl2.zte.com.cn with SMTP id 6B2FTRw4004936;
	Wed, 2 Dec 2026 23:29:27 +0800 (+08)
	(envelope-from han.junyang@zte.com.cn)
Received: from mapi (njy2app04[null])
	by mapi (Zmail) with MAPI id mid204;
	Wed, 2 Dec 2026 23:29:30 +0800 (CST)
X-Zmail-TransId: 2afc6b10395aa84-8ca43
X-Mailer: Zmail v1.0
Message-ID: <202612022329309814WmFpLPY9GoyrNLipyCEV@zte.com.cn>
In-Reply-To: <20261202232355597yBiJHMO2VzCQQD_sJdWdV@zte.com.cn>
References: 20261202232355597yBiJHMO2VzCQQD_sJdWdV@zte.com.cn
Date: Wed, 2 Dec 2026 23:29:30 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <han.junyang@zte.com.cn>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
        <han.junyang@zte.com.cn>, <ran.ming@zte.com.cn>,
        <han.chengfei@zte.com.cn>, <zhang.yanze@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIIG5ldC1uZXh0IHY3IDIvMl0gZGluZ2hhaTogYWRkIGFzeW5jIGV2ZW50IHF1ZXVlIGZvciBmaXJtd2FyZQogbm90aWZpY2F0aW9ucw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B2FTRw4004936
X-TLS: YES
X-ENVELOPE-SENDER: han.junyang@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 02 Dec 2026 23:29:36 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B103960.000/4jfhWh1zrLz4yjjC

From: Junyang Han <han.junyang@zte.com.cn>

This adds an event queue table and one async event queue that receives
firmware notifications from the RISC-V management core. The queue takes
one MSI-X vector from the async pool, and the PF probe/remove paths
create and tear it down.

The interrupt handler reads the message header from the PF receive
sub-channel of the BAR message area and dispatches the event_id over the
per-event-type notifier chains. A header without the valid bit set does
not carry a new message and is ignored; after a message has been
dispatched the valid bit is cleared so that the firmware can post the
next one.

The BAR message channel handshake that tells the firmware which vectors
to signal comes with the BAR message subsystem in a later series.

Signed-off-by: Junyang Han <han.junyang@zte.com.cn>
---
 drivers/net/ethernet/zte/dinghai/zxdh_eq.c | 142 +++++++++++++++++++++
 drivers/net/ethernet/zte/dinghai/zxdh_eq.h |  62 +++++++++
 2 files changed, 204 insertions(+)
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.h

diff --git a/drivers/net/ethernet/zte/dinghai/zxdh_eq.c b/drivers/net/ethernet/zte/dinghai/zxdh_eq.c
new file mode 100644
index 000000000000..ff18b70b4aef
--- /dev/null
+++ b/drivers/net/ethernet/zte/dinghai/zxdh_eq.c
@@ -0,0 +1,142 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ZTE DingHai Ethernet driver - event queue plumbing
+ * Copyright (c) 2022-2026, ZTE Corporation.
+ *
+ * Async event queues are the delivery path for firmware notifications:
+ * a queue owns one MSI-X vector of the async pool and fans interrupts
+ * out to the per-event-type notifier chains of the event queue table.
+ * The BAR message channel handshake that tells the firmware which
+ * vectors to signal comes with the BAR message subsystem in a later
+ * series; the PF side wired here is live as soon as that channel is
+ * enabled.
+ */
+
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/notifier.h>
+#include <linux/slab.h>
+
+#include "en_pf.h"
+#include "zxdh_eq.h"
+#include "zxdh_irq.h"
+
+/* PF side of the event queue table: one async EQ fed by the RISC-V
+ * management core.
+ */
+struct zxdh_pf_eq_table {
+	struct zxdh_eq_async riscv_eq;
+};
+
+static u32 zxdh_eq_hdr_get(struct zxdh_core_dev *zxdh_dev)
+{
+	struct zxdh_pf_dev *pf_dev = zxdh_dev->priv;
+
+	return ioread32(pf_dev->pci_ioremap_addr[0] + ZXDH_BAR_MSG_SUBCHAN_RECV);
+}
+
+/* Clear the valid bit so that the firmware can post the next message. */
+static void zxdh_eq_hdr_release(struct zxdh_core_dev *zxdh_dev)
+{
+	struct zxdh_pf_dev *pf_dev = zxdh_dev->priv;
+	void __iomem *subchan;
+	u32 hdr;
+
+	subchan = pf_dev->pci_ioremap_addr[0] + ZXDH_BAR_MSG_SUBCHAN_RECV;
+	hdr = ioread32(subchan);
+	hdr &= ~ZXDH_BAR_MSG_VALID;
+	iowrite32(hdr, subchan);
+}
+
+static enum zxdh_eq_event_type zxdh_eq_event_type_get(u16 event_id)
+{
+	if (event_id == ZXDH_MSG_MODULE_RISC_READY)
+		return ZXDH_EQ_EVENT_TYPE_RISCV_READY;
+
+	/* Only the RISC-V ready notification is dispatched in this
+	 * series; the remaining firmware events arrive with the BAR
+	 * message subsystem.
+	 */
+	return ZXDH_EQ_EVENT_TYPE_MAX;
+}
+
+static int zxdh_eq_async_riscv_int(struct notifier_block *nb,
+				   unsigned long action, void *data)
+{
+	struct zxdh_eq_async *eq = container_of(nb, struct zxdh_eq_async, irq_nb);
+	struct zxdh_core_dev *zxdh_dev = eq->priv;
+	enum zxdh_eq_event_type event_type;
+	u32 hdr;
+
+	hdr = zxdh_eq_hdr_get(zxdh_dev);
+	if (!(hdr & ZXDH_BAR_MSG_VALID))
+		return NOTIFY_DONE;
+
+	event_type = zxdh_eq_event_type_get(ZXDH_BAR_MSG_EVENT_ID(hdr));
+	if (event_type != ZXDH_EQ_EVENT_TYPE_MAX)
+		atomic_notifier_call_chain(&zxdh_dev->eq_table.nh[event_type],
+					   event_type, NULL);
+
+	zxdh_eq_hdr_release(zxdh_dev);
+
+	return NOTIFY_OK;
+}
+
+int zxdh_pf_eq_table_init(struct zxdh_core_dev *zxdh_dev)
+{
+	struct zxdh_eq_table *table = &zxdh_dev->eq_table;
+	struct zxdh_pf_eq_table *priv;
+	struct zxdh_eq_async *eq;
+	int err;
+	int i;
+
+	priv = kvzalloc_obj(*priv, GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	table->priv = priv;
+
+	for (i = 0; i < ZXDH_EQ_EVENT_TYPE_MAX; i++)
+		ATOMIC_INIT_NOTIFIER_HEAD(&table->nh[i]);
+
+	eq = &priv->riscv_eq;
+	eq->priv = zxdh_dev;
+	eq->irq = zxdh_pf_async_irq_request(zxdh_dev);
+	if (IS_ERR(eq->irq)) {
+		err = PTR_ERR(eq->irq);
+		goto err_irq;
+	}
+
+	eq->irq_nb.notifier_call = zxdh_eq_async_riscv_int;
+	err = zxdh_irq_attach_nb(eq->irq, &eq->irq_nb);
+	if (err)
+		goto err_attach;
+
+	return 0;
+
+err_attach:
+	zxdh_irqs_release_vectors(&eq->irq, 1);
+err_irq:
+	eq->irq = NULL;
+	return err;
+}
+
+void zxdh_pf_eq_table_destroy(struct zxdh_core_dev *zxdh_dev)
+{
+	struct zxdh_pf_eq_table *pf_eq_table = zxdh_dev->eq_table.priv;
+	struct zxdh_eq_table *table = &zxdh_dev->eq_table;
+	struct zxdh_eq_async *eq;
+
+	if (!pf_eq_table)
+		return;
+
+	eq = &pf_eq_table->riscv_eq;
+
+	if (eq->irq) {
+		zxdh_irq_detach_nb(eq->irq, &eq->irq_nb);
+		zxdh_irqs_release_vectors(&eq->irq, 1);
+		eq->irq = NULL;
+	}
+
+	kvfree(table->priv);
+	table->priv = NULL;
+}
diff --git a/drivers/net/ethernet/zte/dinghai/zxdh_eq.h b/drivers/net/ethernet/zte/dinghai/zxdh_eq.h
new file mode 100644
index 000000000000..c80c042877c3
--- /dev/null
+++ b/drivers/net/ethernet/zte/dinghai/zxdh_eq.h
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * ZTE DingHai Ethernet driver - event queue abstraction
+ * Copyright (c) 2022-2026, ZTE Corporation.
+ */
+
+#ifndef __ZXDH_EQ_H__
+#define __ZXDH_EQ_H__
+
+#include <linux/bits.h>
+#include <linux/notifier.h>
+
+struct zxdh_core_dev;
+struct zxdh_irq;
+
+/* BAR message area: shared-memory mailbox between the driver and the
+ * firmware, split into sub-channels of 2048 bytes. Notifications from
+ * the RISC-V management core are posted to the PF receive sub-channel,
+ * one interval above the area base.
+ */
+#define ZXDH_BAR_MSG_OFFSET		0x2000
+#define ZXDH_BAR_MSG_SUBCHAN_INTERVAL	2048
+#define ZXDH_BAR_MSG_SUBCHAN_RECV	(ZXDH_BAR_MSG_OFFSET +	\
+					 ZXDH_BAR_MSG_SUBCHAN_INTERVAL)
+
+/* BAR message header: byte 0 carries the channel flags, the event_id
+ * sits at byte offset 2.
+ */
+#define ZXDH_BAR_MSG_VALID		BIT(0)
+#define ZXDH_BAR_MSG_EVENT_ID(hdr)	((hdr) >> 16)
+
+/* event_id of the "RISC-V core ready" firmware notification. */
+#define ZXDH_MSG_MODULE_RISC_READY	13
+
+/* Event types the upper layers can subscribe to over the per-type
+ * notifier chains of the event queue table. The full catalogue lives
+ * in the firmware; only the ones dispatched in this series are named.
+ */
+enum zxdh_eq_event_type {
+	ZXDH_EQ_EVENT_TYPE_RISCV_READY = 0,
+	ZXDH_EQ_EVENT_TYPE_MAX,
+};
+
+/* Asynchronous event queue delivering firmware notifications to the
+ * driver without a request/reply handshake.
+ */
+struct zxdh_eq_async {
+	struct zxdh_irq *irq;
+	struct notifier_block irq_nb;
+	void *priv;
+};
+
+struct zxdh_eq_table {
+	/* Notifier chains fanned out by event type. */
+	struct atomic_notifier_head nh[ZXDH_EQ_EVENT_TYPE_MAX];
+	void *priv;
+};
+
+int zxdh_pf_eq_table_init(struct zxdh_core_dev *zxdh_dev);
+void zxdh_pf_eq_table_destroy(struct zxdh_core_dev *zxdh_dev);
+
+#endif /* __ZXDH_EQ_H__ */
-- 
2.27.0
