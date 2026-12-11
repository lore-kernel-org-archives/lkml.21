Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005941;
	b=zO9qohMYe/cxqR1PrL+F8pXzbw9lKEq5i/GYC8/doWDppY/RSv11iM2rfYt5pj16gEzL
	 r8f6HOjSnn6A9v1rE3k0pyLeAKJ/1vWhwxPyN2jPFO2x0M3WjarMsYMdaPhyeLbGxwCS+
	 MFDakWN/v7wjuql5PQwtew+DpK46Xxb6a9OPxIzkSKhAEjy6C1sbjItnBMY3z+uHXpywd
	 o+J/lCD29O54kBXCWCvMzSjEksWbh+O4NGZnJH3zbdOex9/w3aagh+VKNGWqrbAgiZ3d5
	 1JOZLTMCT1FnzyfDH124Kjum4Jw3ViKaKd17zxCL6t1JR/zSr3fa1kwAKecXaL1kJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
	b=ucskIL8dA/qQ9f6Jy23bddTPTwYZ5Ifkc2NdPGoPWacUs1ygRZPDTU8Q2geBAQM0RQ4O
	 lRgxjYJwnMV9mH4Cwh0pR1ank4BX62ASvMJQY1kOQZYeS+QxWj07oVzf1fXWYoGMLc+Qm
	 Y2LaSKm6vuY+8SzWtwstPjSuJv7FYPeZD+AxZcZIXJUAD34zC5pMn3uhRUog2UiMM6RCK
	 FHF+ExmjURQTdi0tEwIdWG7wZeyH0d2xzmmtYsL9jiT02z1siiezNvC3gnJO0BryBAoFA
	 8YUDZer8ZRrAgqxDt02h/VKVjclzOA6qTlQoQDptdBSATllQ9ACDZFiYRZCsdXQcRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1521606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so7275975e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005939; x=1797610739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=QAI2uDEhD3X+InEpaMHgzi7FISwDod7WAST0ARvRxVIwTDTQ/GBIqFZMbsJeitknH9
         +BqCrwtZq9mDruCYsyS/wQxfqkdBYUtJUMFn7/Oup2UG1HH2Rj2UpVKFt938tCEOdhUg
         3/pYjQoS83oikuU7COJIFj0O8kEbGf/hTulU85aa/XKBzI4sg6eCGjOO19hWxWBg2kQc
         waX0MkEvxzgkRjNmHVbpnzHUkgWOm3qUtfcDwj8tJprhUfi3CjqNQaBKo9vT/R7QvwpW
         7CoVan7iOeaNVjmHUzaLUkzcpuiXZRMR+l49oc3rKHHwx+YAh7fTZXOSU3VmNxvH1msm
         3qCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005939; x=1797610739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=HnUwRnsgvrQmia5EnH8D0j/hZ5QCNmTwiKBeC9hK3OuRbn/66BcGmVDWjFH3RF35/b
         /YNCxWKCjnujd0B8cTXuKgwx5JFB3UOeJTcdC02j8gklOSHkPwVoQ2kB833veWDGRx6c
         POT6ftdzVg3pSJtbFTdoI976oMAm6PIJXJKpuMBBis6MPtnPZ4Mp7xMtcG7oREj1ffcv
         7B6kAM1qj2D9Y5rJMd3SHGx3l29M9Ij9ampFS0YdRsT2c4DzmQwAtNdN+NZ48jVPePTq
         ZTWc7RqGu0KhTR7jrQaJLpzsLro50ZS3o0eojNbyYjCe+sKssJeGd8IB4aVHQucb5EEL
         M7dg==
X-Forwarded-Encrypted: i=1; AL+hErEO/rAz0zG5JtL8RpZBhUN7JugQsi4VkENrcMMxz/STxjB9Crii7rOMi2CMjzcvmHgWmQ1BdHU2d7pe1m4=@vger.kernel.org
X-Gm-Message-State: APuU4Z93QdWaQ1NuIiiSdPHYOvMtJw4Ys55F13xnRLnEem3RzM4eQrYo
	sKBIZlKN59wxDgQAcYDNyVhydtEa979It3r6TRlxz2OXeg+VqLsag/ls
X-Gm-Gg: AZFdTZdorHORivXKphricEhz6CnwpjVqqgpjOtcXvmwsJ7iHPlnx/zu6lJVl0NyxPlz
	PV/dQk7O9GUmTayp5eOuZYaD6m+PjdjOzIoy9LCo/bssNR3o8pGFETtCbEjR/HpHVbDxJlv+27F
	boXMzO5Izfczb4ukyzKRvXBrskrM4w7dDQosLsj8RfkXDessBtvDn9G+teRi9+PdW1F3wPprCzR
	CtNz6Zaa8SEGxJhZYmtnFlkL4MxyqGjUiro55feqveEpWDz3eyxyRHZoI5t0InACIqrbRP44ysY
	jL0LrKbfwqqMS/zAnD9AnMxqO+nGZKpPkJeI+Ipelid21mVGneswwNPDfXt046wQa/Uk1ESrppi
	JnHiBWTgzCBarMYSqM6TD8x7HkE4y1pG4r48LnbT2jwxA9CWWJTrZIiWd06+Ug4neFl4oXQ9lqI
	X6TQ3gs8MluMlc0yAHgLamk697+nyQQeOBov3a0HAtvtvnQoKEl162fHLHwXq3kie7Feccm/qNR
	r0bATTD2qSqGkaTAqEBW0jIqCeQokmgIdP1MZZV68ICFKqs8QNxTd9o/UVAFtSkvdx8ePhilHbL
	MT3TW9jS0LYeLVifIrebMo67uNdpkWU/ATZrSPEmpa87SIWFWZaBNPH+dbPjORRqSQAsVHF6Qgw
	Woi06X9yDUUhMLCmOOA8=
X-Received: by 2002:a05:600c:8b17:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc27a17a65mr64641475e9.19.1797005939133;
        Fri, 11 Dec 2026 08:18:59 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm87130085e9.8.2026.12.11.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:58 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/7] soc: qcom: pmic_glink: Report wakeup events on behalf of clients
Date: Fri, 11 Dec 2026 18:16:06 +0200
Message-ID: <20261211161608.1773-6-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

The GLINK interrupt is not a wakeup interrupt, as most PMIC GLINK
messages must not wake up the system, and the clients get notifications
only after the system has resumed.

Report the wakeup events in pmic_glink, when a notification arrives: it
is a wakeup event if the device of the client may wake up the system and
the optional wakeup filter of the client accepts it. Use a wakeup source
of pmic_glink, and keep it active until the queued notifications have
been passed on, so that the system does not go back to sleep before that.

No client enables wakeup yet, so nothing changes for them.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c       | 80 +++++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_glink.h |  2 +
 2 files changed, 82 insertions(+)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 805c4ee85bba..a25d7967629d 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -9,12 +9,14 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/rpmsg.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
@@ -61,6 +63,8 @@ struct pmic_glink {
 	unsigned int num_notifications;
 	unsigned int num_dropped;
 	struct work_struct deliver_work;
+
+	struct wakeup_source *ws;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -70,10 +74,12 @@ struct pmic_glink_client {
 	struct list_head node;
 
 	struct pmic_glink *pg;
+	struct device *dev;
 	unsigned int id;
 
 	void (*cb)(const void *data, size_t len, void *priv);
 	void (*pdr_notify)(void *priv, int state);
+	bool (*wakeup_filter)(const void *data, size_t len, void *priv);
 	void *priv;
 };
 
@@ -96,6 +102,22 @@ static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 	spin_unlock_irqrestore(&pg->client_lock, flags);
 }
 
+/**
+ * devm_pmic_glink_client_alloc() - allocate a client of the PMIC GLINK service
+ * @dev:	client device, a child of the pmic_glink device
+ * @id:		owner of the messages for the client
+ * @cb:		called, in atomic context, with the messages for the client
+ * @pdr:	called, in atomic context, with the state of the remote service
+ * @priv:	passed to @cb, @pdr and the wakeup filter
+ *
+ * A notification for a client whose @dev may wake up the system, see
+ * device_may_wakeup(), is a wakeup event, unless the wakeup filter of the
+ * client rejects it. Notifications that arrive during system sleep reach @cb
+ * once the system has resumed, only the latest one of identical notifications.
+ *
+ * Return: the client, to be registered with pmic_glink_client_register(), or
+ * an ERR_PTR() on failure.
+ */
 struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       unsigned int id,
 						       void (*cb)(const void *, size_t, void *),
@@ -110,6 +132,7 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	client->pg = pg;
+	client->dev = dev;
 	client->id = id;
 	client->cb = cb;
 	client->pdr_notify = pdr;
@@ -122,6 +145,22 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(devm_pmic_glink_client_alloc);
 
+/**
+ * pmic_glink_client_set_wakeup_filter() - select the wakeup notifications
+ * @client:	client from devm_pmic_glink_client_alloc(), not registered yet
+ * @filter:	called, in atomic context, with each notification for the client
+ *		while its device may wake up the system; returns true to wake
+ *		the system up
+ *
+ * Without a filter, every notification for the client is a wakeup event.
+ */
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *))
+{
+	client->wakeup_filter = filter;
+}
+EXPORT_SYMBOL_GPL(pmic_glink_client_set_wakeup_filter);
+
 void pmic_glink_client_register(struct pmic_glink_client *client)
 {
 	struct pmic_glink *pg = client->pg;
@@ -168,6 +207,24 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static bool pmic_glink_is_wakeup_event(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+
+	guard(spinlock_irqsave)(&pg->client_lock);
+
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id != le32_to_cpu(hdr->owner) || !device_may_wakeup(client->dev))
+			continue;
+
+		if (!client->wakeup_filter || client->wakeup_filter(data, len, client->priv))
+			return true;
+	}
+
+	return false;
+}
+
 static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -224,6 +281,7 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 {
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
+	bool wakeup;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -238,8 +296,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
+	wakeup = pmic_glink_is_wakeup_event(pg, data, len);
+
 	guard(spinlock_irqsave)(&pg->event_lock);
 
+	/* Keep the system awake until the notification has been passed on */
+	if (wakeup) {
+		__pm_stay_awake(pg->ws);
+		pm_system_wakeup();
+	}
+
 	pmic_glink_add_notification(pg, data, len);
 	queue_work(system_freezable_wq, &pg->deliver_work);
 
@@ -340,6 +406,7 @@ static void pmic_glink_deliver_work(struct work_struct *work)
 		if (!event) {
 			dropped = pg->num_dropped;
 			pg->num_dropped = 0;
+			__pm_relax(pg->ws);
 			spin_unlock_irqrestore(&pg->event_lock, flags);
 			break;
 		}
@@ -435,6 +502,11 @@ static struct rpmsg_driver pmic_glink_rpmsg_driver = {
 	},
 };
 
+static void pmic_glink_unregister_wakeup_source(void *ws)
+{
+	wakeup_source_unregister(ws);
+}
+
 static int pmic_glink_probe(struct platform_device *pdev)
 {
 	struct pdr_service *service;
@@ -453,6 +525,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	pg->ws = wakeup_source_register(&pdev->dev, dev_name(&pdev->dev));
+	if (!pg->ws && IS_ENABLED(CONFIG_PM_SLEEP))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_unregister_wakeup_source, pg->ws);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&pg->events);
 	spin_lock_init(&pg->event_lock);
 	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
index 7cddf1027752..786d2f35a9a9 100644
--- a/include/linux/soc/qcom/pmic_glink.h
+++ b/include/linux/soc/qcom/pmic_glink.h
@@ -28,6 +28,8 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       void (*cb)(const void *, size_t, void *),
 						       void (*pdr)(void *, int),
 						       void *priv);
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *));
 void pmic_glink_client_register(struct pmic_glink_client *client);
 
 #endif
-- 
2.43.0

