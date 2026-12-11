Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005908;
	b=Mf8D9mnctuClOrD0JXPHzlPTeYev8y+xItvOgnPzccxIPBUZjRWs5RBmEcKfCsLY1ulH
	 IfQneFD7OOCu/EURVv9I6LUrRKkVlXF/Mk1K8Ud/Uc4xaEq3iGspPICgvcQjksuEPsf01
	 yCjlsfmdZ8urV0u7iwrnas68wCbZHBQfQ9O+ObaXNW4dpOH2ATyv77o7gsb3kv6pEGZ+7
	 y99Vv4bZSwdM2krYGYxdad1sKWhde46pxlH7vQ0BbQQP/5eY+9ZPq9WoFBGSuw3He0RRD
	 xu4zzuizutkmh7ORBCP5/13ERcKoRuOWf+OJS7VH/CIJnvxC/NMSPHyMDCw+60JWt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
	b=V4fi2cDk63nKq8q4VTtXUbI83RYFXweRfTWlKmybrSEdFS9SjAttCXSmLhrsZOitJstQ
	 1b5FVl/6Tg/1omCpmyOGU+AMOJydhFUb1XhXGNkujauedbEqHl7buDt+MGP/qAwmZJyeB
	 empO53zcv70iXBsBNBbzFXtKBjZ7tz/X5El/yVLZKHNqvEAP8PpSYFh9zh5GK1ikLi+Un
	 VRZXB1WNNuDYqA6yAdBdFEj9+2Wop+bI4yEMWWmXij/H+KXSltmIyWmZdCXGhHRg575G6
	 xjX87K9Dhixm/7TDmLJOGXJcn50YZQc3uPD/oomgdivU5qtMgEyZozqUE7urig6+xwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/PZXdAe";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E06606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/PZXdAe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso5167615e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005907; x=1797610707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
        b=V/PZXdAe5eCM8cilu1kiEI1hTrw3O6h3Q9yY5xo/r8ONdg6q8MNw6CnHigxipYUomI
         +LCud9gWYzVt4lSRNq3LhpU3SNf7DBmz4W1t3VJ4iqSPx6UtfBPMOGGgdaGwpULOs69Y
         oxkhdQaCZi0ia4o20LZxg59yqrQYEdvPAgF4CbDXRN2MJRXrDwJyMy78H9Fc8BxjzW41
         EI4wEnjyZoY+wuznvuoIZbcL/Q2CEfPz6fZavd4CviQhlly5ws2N7Ye05q+KeUZEizbV
         CQF8KtstXDjwORoRXSyanrmp99jzW5WBqLRd3ZcN6iKEU6bv4wbsffBOGPItJjbfqbEZ
         qsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005907; x=1797610707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
        b=sBoSN3PS2NkijsOIdzirKTC0xUhFDZIc9pA3/JuDZNIpDNaXYjuVag5pFUmPgV5Cly
         cLPr7YGMAKFqRUCriXA8LZaM6m2LjJ9lu1Aq6ZeBd2rdqTKE+fwM47CWjpDeC+jyu7Cr
         fY27eTTui2cTuB39T8W3Z8M15+jAGxpMDy6k/dbStzX0uyfTTPv6X51FN5O1o5qeLooJ
         uP51f8kGtK0QYtkq1LN8wQ/tRs0yyjdWxqFFwVZkIkQDLFSeGelrwBOFed7BW98+P8kp
         oQR9A6mL1mexYRemsKJ42EnbyWkJV7m5BhFp2XSV2YBcKsCWKkVlkOuoXm/IGYJULWeR
         qssg==
X-Forwarded-Encrypted: i=1; AL+hErGouNS5VglUyM7qi/LfMiAWbjA6uhUB2wOUIq9EtZXytAT6bCT/NDTobMK5ksVnIDOpSF7A3mmSjUzWNME=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HxDLFMZ60yiJEdrDH++CwW+J6AVfe2kxkTaro9K7JxGt5P1tc
	Bzbg7oPa1jZa04zb8rXy7yzqO+q5EqK/+l0bNXTjg360eCjASyvwEw5C
X-Gm-Gg: AZFdTZe4ecMASsIYyMkJLtOnLTZu9/Dse2NO6EmsXF6h4Muv6LGQQvt0O23pCUCw1Hh
	u3v4nB6NsxYB6FXVF66QZSHa7lx91YGvHjuTFzdh31DO76hs1JMFC2MNMrU9H6lNMU7zi8Z/ndf
	ieQAC8AfBqwUrqq3Fi4FsflCrYULeWDc7ZtY8Ys8xrY5Lrc+OmtzcO7GM0DrYxID9MrcKma032Y
	OtnFWaYaWWPfI8Vla7rd6nh9ohv9k+Q+vJCTYx/TW9ntCJ6/jBF0INvMIzUtiBYC0916aYFc9tJ
	A5wXUtu6Zj+uWTvHv3lSUZLOpxhzexNuQXDj5FVYnZKm51QSbYO4kzFdNj2QdPC83c7jQc4DoSN
	8rzmUcMgdBnjZNPGTtmqIlf6WDWlb641KduO5jzgzNm9uchPqCxLCPWXWlvcj+MUQB45tgsdMsi
	0hNArj1iR6FajtHm2bHvDsDLYNZX6kKEMSsDRSWxC9V+DOSXd3eniBSjX9ZVHjwYk0cjiQWhHTD
	VodPIMnAIXQLZ3CQtxjpWdJYu/SDDNI+xl9ZBJ8Av96suzAZvZS2qujBtVsC2kMXfGJ461GBSKE
	FAMuYDToaox/PCVlEesFvz9PBT7Z4QUCdI94CzPro12FHLWjzZSo+p1jnF65n9vQ4Y1CzAtxdzL
	/eSeeTmxUhyBmYKOAxi4=
X-Received: by 2002:a05:600c:c104:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc27a583f6mr59584785e9.13.1797005906895;
        Fri, 11 Dec 2026 08:18:26 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm63162355e9.4.2026.12.11.08.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:26 -0800 (PST)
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
Subject: [PATCH v3 4/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Fri, 11 Dec 2026 18:16:05 +0200
Message-ID: <20261211161608.1773-5-tvlad744@gmail.com>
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

The GLINK interrupt is not suspended, so notifications reach the clients
during system suspend and resume. The clients handle them in work on the
system workqueue, which can then use devices that are suspended. On
SM8750, unplugging USB in suspend-to-idle makes dwc3-qcom access its
registers with the clocks off, and the SoC resets.

Queue the notifications, and pass them on from work on
system_freezable_wq, which is frozen before the devices suspend and
thawed after they have resumed. Queue changes of the service state as
well, so that the clients see both in order. Responses are passed on
right away, as the sender of the request is waiting for them.

Clients treat a notification as the latest state or as a hint to read
it, so keep only the latest of identical ones, and at most 64.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c | 192 ++++++++++++++++++++++++++++++----
 1 file changed, 169 insertions(+), 23 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 0e354fcd87c9..805c4ee85bba 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -14,8 +14,11 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
+#define PMIC_GLINK_MAX_NOTIFICATIONS 64
 
 enum {
 	PMIC_GLINK_CLIENT_BATT = 0,
@@ -41,15 +44,23 @@ struct pmic_glink {
 	struct auxiliary_device ps_aux;
 	struct auxiliary_device ucsi_aux;
 
-	/* serializing client_state and pdr_state updates */
+	/* serializing client_state, service_state and pdr_state updates */
 	struct mutex state_lock;
-	unsigned int client_state;
+	unsigned int client_state;	/* last state passed on to the clients */
+	unsigned int service_state;	/* last state queued for the clients */
 	unsigned int pdr_state;
 	bool pdr_available;
 
 	/* serializing clients list updates */
 	spinlock_t client_lock;
 	struct list_head clients;
+
+	/* serializing the queue of events for the clients */
+	spinlock_t event_lock;
+	struct list_head events;
+	unsigned int num_notifications;
+	unsigned int num_dropped;
+	struct work_struct deliver_work;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -66,6 +77,14 @@ struct pmic_glink_client {
 	void *priv;
 };
 
+/* A notification, or a change of the service state if @len is 0 */
+struct pmic_glink_event {
+	struct list_head node;
+	unsigned int state;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 {
 	struct pmic_glink_client *client = (struct pmic_glink_client *)res;
@@ -149,13 +168,62 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id == le32_to_cpu(hdr->owner))
+			client->cb(data, len, client->priv);
+	}
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+}
+
+static void pmic_glink_add_notification(struct pmic_glink *pg, const void *data, size_t len)
+{
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->event_lock);
+
+	/* An identical notification brings nothing new, keep the latest one */
+	list_for_each_entry(event, &pg->events, node) {
+		if (event->len == len && !memcmp(event->data, data, len)) {
+			list_move_tail(&event->node, &pg->events);
+			return;
+		}
+	}
+
+	if (pg->num_notifications == PMIC_GLINK_MAX_NOTIFICATIONS) {
+		list_for_each_entry(event, &pg->events, node) {
+			if (event->len)
+				break;
+		}
+		list_del(&event->node);
+		kfree(event);
+		pg->num_notifications--;
+		pg->num_dropped++;
+	}
+
+	event = kmalloc_flex(*event, data, len, GFP_ATOMIC);
+	if (!event) {
+		pg->num_dropped++;
+		return;
+	}
+
+	event->len = len;
+	memcpy(event->data, data, len);
+	list_add_tail(&event->node, &pg->events);
+	pg->num_notifications++;
+}
+
 static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 				     int len, void *priv, u32 addr)
 {
-	struct pmic_glink_client *client;
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
-	unsigned long flags;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -164,12 +232,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	hdr = data;
 
-	spin_lock_irqsave(&pg->client_lock, flags);
-	list_for_each_entry(client, &pg->clients, node) {
-		if (client->id == le32_to_cpu(hdr->owner))
-			client->cb(data, len, client->priv);
+	/* The sender of a request is waiting for the response */
+	if (le32_to_cpu(hdr->type) == PMIC_GLINK_REQ_RESP) {
+		pmic_glink_dispatch(pg, data, len);
+		return 0;
 	}
-	spin_unlock_irqrestore(&pg->client_lock, flags);
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	pmic_glink_add_notification(pg, data, len);
+	queue_work(system_freezable_wq, &pg->deliver_work);
 
 	return 0;
 }
@@ -210,13 +282,14 @@ static void pmic_glink_del_aux_device(struct pmic_glink *pg,
 	auxiliary_device_uninit(aux);
 }
 
-static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
+static void pmic_glink_update_state(struct pmic_glink *pg)
 {
-	struct pmic_glink_client *client;
-	unsigned int new_state = pg->client_state;
-	unsigned long flags;
+	unsigned int new_state = pg->service_state;
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->state_lock);
 
-	if (pg->client_state != SERVREG_SERVICE_STATE_UP) {
+	if (pg->service_state != SERVREG_SERVICE_STATE_UP) {
 		if (pg->pdr_state == SERVREG_SERVICE_STATE_UP && pg->ept)
 			new_state = SERVREG_SERVICE_STATE_UP;
 	} else {
@@ -224,13 +297,78 @@ static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
 			new_state = SERVREG_SERVICE_STATE_DOWN;
 	}
 
-	if (new_state != pg->client_state) {
-		spin_lock_irqsave(&pg->client_lock, flags);
-		list_for_each_entry(client, &pg->clients, node)
-			client->pdr_notify(client->priv, new_state);
-		spin_unlock_irqrestore(&pg->client_lock, flags);
-		pg->client_state = new_state;
+	if (new_state == pg->service_state)
+		return;
+
+	event = kzalloc_obj(*event);
+	if (!event)
+		return;
+
+	event->state = new_state;
+	pg->service_state = new_state;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	list_add_tail(&event->node, &pg->events);
+	queue_work(system_freezable_wq, &pg->deliver_work);
+}
+
+static void pmic_glink_notify_state(struct pmic_glink *pg, unsigned int state)
+{
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	guard(mutex)(&pg->state_lock);
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node)
+		client->pdr_notify(client->priv, state);
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+	pg->client_state = state;
+}
+
+static void pmic_glink_deliver_work(struct work_struct *work)
+{
+	struct pmic_glink *pg = container_of(work, struct pmic_glink, deliver_work);
+	struct pmic_glink_event *event;
+	unsigned int dropped;
+	unsigned long flags;
+
+	for (;;) {
+		spin_lock_irqsave(&pg->event_lock, flags);
+		event = list_first_entry_or_null(&pg->events, struct pmic_glink_event, node);
+		if (!event) {
+			dropped = pg->num_dropped;
+			pg->num_dropped = 0;
+			spin_unlock_irqrestore(&pg->event_lock, flags);
+			break;
+		}
+
+		list_del(&event->node);
+		if (event->len)
+			pg->num_notifications--;
+		spin_unlock_irqrestore(&pg->event_lock, flags);
+
+		if (event->len)
+			pmic_glink_dispatch(pg, event->data, event->len);
+		else
+			pmic_glink_notify_state(pg, event->state);
+		kfree(event);
 	}
+
+	if (dropped)
+		dev_warn(pg->dev, "%u notifications lost\n", dropped);
+}
+
+static void pmic_glink_release_events(void *data)
+{
+	struct pmic_glink *pg = data;
+	struct pmic_glink_event *event, *tmp;
+
+	disable_work_sync(&pg->deliver_work);
+
+	list_for_each_entry_safe(event, tmp, &pg->events, node)
+		kfree(event);
 }
 
 static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
@@ -240,7 +378,7 @@ static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
 	guard(mutex)(&pg->state_lock);
 	pg->pdr_state = state;
 
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -260,7 +398,7 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 	pg->ept = rpdev->ept;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_UP;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 
 	return 0;
 }
@@ -278,7 +416,7 @@ static void pmic_glink_rpmsg_remove(struct rpmsg_device *rpdev)
 	pg->ept = NULL;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_DOWN;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static const struct rpmsg_device_id pmic_glink_rpmsg_id_match[] = {
@@ -315,6 +453,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	INIT_LIST_HEAD(&pg->events);
+	spin_lock_init(&pg->event_lock);
+	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_release_events, pg);
+	if (ret)
+		return ret;
+
 	pg->data = of_device_get_match_data(&pdev->dev);
 	if (!pg->data)
 		return -EINVAL;
-- 
2.43.0

