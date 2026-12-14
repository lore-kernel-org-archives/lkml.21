Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797207606;
	b=ZCkI3RukwkRY8gZwsM10iuTWZekrD9KmyN5hvS2XzPSl0gSjs5Z0Nab5jcY6z+O+bEL6
	 VHLYcOnoP2fP1R8n2QLZC1mHRum+2YEPhEHM3FvtgcM664lqtSUBB5yzl4U9IQADCbAer
	 PpJBCAojcXbguFo6dXavORJ2gwKi6PvFmiNg77s3TS4UqYxW/TwQzE1vfw44Ab8t2L55q
	 om0HEPsNOy1sG0ni+1UVaGJ6DyOLscysGnnYMcFi2UULP2h/ZnK4umtdufgUlo8hlwyd8
	 QEUw3+B2392jvHCzu0RbA1WPvhsRa/036YvyODJUe5tHAOJVFtSaQ0gRr4CazNn/kQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207606;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W3wglnWtRrrGAQVsdgqIkRYG9e1rAYWB2I+NMWrCXYw=;
	b=vVBnbrSjP2bU2LywFkDcatHUgr1jdM6I+1Fo5GAtypAN6ChhFn0XqwR+qh8iRS/o8slH
	 JcGtEoi/Dbe9VVVr97nlOX7MGPvPbsLB3YotDO7mHgTL7PJoB/hLxqdPm50lzNmH30u02
	 ZvgUANrKHT8/Ce7JKSvqdbcS1LCz3ggxSkMEIkCtwaOMbPeFT24a6FE+qQbtzz4FU8AVk
	 s0wZjiyxqVQpHF2uzgetzPy7mO6KDXKJez0ST4zgWHX0JmD2dFRzVWfrGFRogoCovgyDQ
	 HALJWCFI7KgWFhQ2jwKxSo0SqiL45jGyB61kZzKOOI6j7v8uv0ZFc5EJm38eIrJ+jvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JPF/Mthj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9FA606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPF/Mthj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797207606;
	b=UlIghIVUdjA+KIubq0eHUH8zR862qUOJXtyuelFZ2S+IJkoR6hSZ37/+5RWkIHe6g/R2
	 Ty2fQwhZTfv0PkSzyUzPAF0PvCHMEG0h7hucM5IiPrAVnTdRnVXiWfkRoPOHImbMFq111
	 D8RWLz+g0cs5uQvLh9dVx8O8z8wmJiyBGKxZOlnSpeQ5v3loSk6+tzQ4FkHS0jzd6pBga
	 AgFwi5lRLr1eO65nB9UPEn3Qis91VQcqoKejZ28WarDTFttal/ieJ5Gg32uXFBIQiZRi1
	 Wz/8Le9mxTh2Ec34OtLLcmyMqtTpM0KPCREMFiMvJ5MTojopbHnfhFDqKJ7loL8ROSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W3wglnWtRrrGAQVsdgqIkRYG9e1rAYWB2I+NMWrCXYw=;
	b=moDmCU1wj/e+xVm0KS0Ho6Hj3/CaqxrUnBCRPLrO5dh7E4DcXXi1QN4yZ2moMhaKBlWA
	 Pe++G+cfeEOdwUj8zxwslS+UPJ9J0fm781p6HlDU6oJxnxxgFrLtDgxyvbp8cnQQdgSey
	 qv8bPBY3AMOiwpiYPS3qWT9fFS8s/DfkkXciDY/u5QDUEvt6RFagoFvPt+/im/hF7h61T
	 iKWN+XodzC840fb+WxyVyFLgnS4pmeUA4VLeNrKP9oy70UZ6wCd6P1A8Y0FJMHVAVYHgF
	 q5/iyhOaIsFBknhAwog0T6wIRKRoKC3S/f2APAcn9+FJoiYA9uzn6v+SsGyNW8iTNYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E81D21F01568;
	Mon, 14 Dec 2026 00:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207606;
	bh=W3wglnWtRrrGAQVsdgqIkRYG9e1rAYWB2I+NMWrCXYw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JPF/MthjYaX1jMR7fxTOfUhsWZkwRl3K/i6owhekL+E1Bvq0pp8+dcWBZWUNlUSpD
	 MwPQ1x9aCIqOv1H816JHBAbRY4cgFokDMKTwlv/LffKe9gCHsgQbtYuELQQIzBKe7b
	 ETmoSFTar+syLT3qy4HW/BacKBKxB0yHSVBRVDfpX/soXkX0dxQWkjAYdRLz3AWXKG
	 euIqYfHsGfD+4COIfmvIBmw9vIthgwcYmrdWYPJBQYIy8gmiB5VEMRmxdE4gzCDhph
	 9phGuurMErMA4uzaB/A7u1vH22qjy6f9x4AuHMS+k5Kxwx7YsDg7hYMJjpoyv2fmwE
	 8D3LbAvZRWf9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 703F8537DC;
	Mon, 14 Dec 2026 00:20:05 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:20:01 +0800
Subject: [PATCH v7 1/2] soc: qcom: apr: add a helper to publish the service
 callback
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-apr-v6-v7-1-c107a68a654d@163.com>
References: <20261214-apr-v6-v7-0-c107a68a654d@163.com>
In-Reply-To: <20261214-apr-v6-v7-0-c107a68a654d@163.com>
To: andersson@kernel.org, broonie@kernel.org, srini@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797207603; l=4818;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=9DnmQhNd/kw1ndJV5bW7ETXyNQ4drBV/wKPS+5K4lyo=;
 b=glpiXtA7c2Zcw0rYJRI3xwZk3w0Kk9XlMaY5uB8ASkP2wf4Kfz9E99U1R5f5BL+DM7hFStqXg
 g0MgEvTIpq6DW2A1fUIyVAZw0Ps7EtVM7BTlmI1p+hrMsD68DfoC1U8
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

The service callback is installed only after the driver's probe returns,
so a driver that sends a command from its probe and waits for the reply
never gets it: the reply is dropped while the service has no callback.
q6apm does exactly that with APM_CMD_GET_SPF_STATE at every boot and
waits for the full five second timeout.

Let drivers install their callback once their data is in place.  Add
gpr_set_callback(), which publishes the callback with release semantics,
and pair it with an acquire load in gpr_do_rx_callback().

Drivers that do not need an early callback keep the existing behaviour:
after a successful probe the core installs the driver's callback if the
driver has not done so already.  On probe failure and on remove the core
removes the callback, and gpr_set_callback() drains the receive workqueue
when an installed callback is removed, so a reply cannot run after the
driver data is gone and no workqueue stall is added for drivers that never
installed one.  The driver core clears the driver data itself once devres has
been released.

Tested on the Xiaomi Pad 6S Pro (sm8550): the reply is delivered while
the driver is probing, so most boots no longer wait for the timeout.

Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/soc/qcom/apr.c       | 50 ++++++++++++++++++++++++++++++++++++++++----
 include/linux/soc/qcom/apr.h |  2 ++
 2 files changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 028e57bfa..74a9bf5a2 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -259,10 +259,36 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	return 0;
 }
 
+/**
+ * gpr_set_callback() - install or remove the service callback
+ * @gdev: the GPR device
+ * @cb: the callback, or NULL to remove it
+ *
+ * The callback is published with release semantics, so everything the
+ * driver set up before this call is visible to it.  Clearing a callback
+ * drains the receive workqueue, so no callback is in flight when the
+ * function returns.  Callers must serialize with other users of the same
+ * device, as the driver core does for probe and remove, and must not call
+ * this from the callback itself.
+ */
+void gpr_set_callback(gpr_device_t *gdev, gpr_port_cb cb)
+{
+	struct packet_router *pr = dev_get_drvdata(gdev->dev.parent);
+	gpr_port_cb old;
+
+	/* Pairs with the acquire load in gpr_do_rx_callback(). */
+	old = xchg_release(&gdev->svc.callback, cb);
+
+	if (!cb && old)
+		flush_workqueue(pr->rxwq);
+}
+EXPORT_SYMBOL_GPL(gpr_set_callback);
+
 static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf)
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
+	gpr_port_cb callback;
 	struct gpr_resp_pkt resp;
 	struct gpr_hdr *hdr;
 	unsigned long flags;
@@ -306,8 +332,10 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 		return -EINVAL;
 	}
 
-	if (svc->callback)
-		svc->callback(&resp, svc->priv, 0);
+	/* Pairs with the release store in gpr_set_callback(). */
+	callback = smp_load_acquire(&svc->callback);
+	if (callback)
+		callback(&resp, svc->priv, 0);
 
 	return 0;
 }
@@ -345,8 +373,18 @@ static int apr_device_probe(struct device *dev)
 	int ret;
 
 	ret = adrv->probe(adev);
-	if (!ret)
-		adev->svc.callback = adrv->gpr_callback;
+	if (ret) {
+		/*
+		 * The driver may have installed its callback before it failed.
+		 * Remove it and drain the receive workqueue before devres
+		 * frees the driver data.  The driver core clears the driver
+		 * data after devres_release_all().
+		 */
+		gpr_set_callback(adev, NULL);
+	} else if (!READ_ONCE(adev->svc.callback)) {
+		/* Drivers that need replies while probing install it earlier. */
+		gpr_set_callback(adev, adrv->gpr_callback);
+	}
 
 	return ret;
 }
@@ -359,6 +397,10 @@ static void apr_device_remove(struct device *dev)
 
 	if (adrv->remove)
 		adrv->remove(adev);
+
+	/* No callback may run after the driver data is gone. */
+	gpr_set_callback(adev, NULL);
+
 	spin_lock(&apr->svcs_lock);
 	idr_remove(&apr->svcs_idr, adev->svc.id);
 	spin_unlock(&apr->svcs_lock);
diff --git a/include/linux/soc/qcom/apr.h b/include/linux/soc/qcom/apr.h
index 2e4231092..d956bb31e 100644
--- a/include/linux/soc/qcom/apr.h
+++ b/include/linux/soc/qcom/apr.h
@@ -149,6 +149,8 @@ struct apr_device {
 
 typedef struct apr_device gpr_device_t;
 
+void gpr_set_callback(gpr_device_t *gdev, gpr_port_cb cb);
+
 #define to_apr_device(d) container_of(d, struct apr_device, dev)
 #define svc_to_apr_device(d) container_of(d, struct apr_device, svc)
 

-- 
2.56.1


