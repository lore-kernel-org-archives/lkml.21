Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206507;
	b=qnA59g6wRHahQ+qgPW3L/TE7J6OJ+3irT2mjwD28JrHu2HgCc9/oDPJ4fJeEhY5nQHYT
	 GqQfd6NDuBoDenfn0M1yhVoeNQk/7J9gUSnV4MdbnrcDTGfAam6bjcm3OMxR29gHCzw73
	 J27lQzubr0czTQNdg/M49LYsneNR6FP+XexWjEMUOQAwBEmS8k5VT3JhPThhF5uFZbAMZ
	 aLvx6q1YxHDyct3bKR6391T8lWADeIJ6GeZGYuAIznRM6l0nLJ1ZJbXs30GzWmdS1OmMS
	 ++ZCAwQr1NHqTNEI1VnIWUfBsTimWb6WsxgEakU6mowOC0TSYiqqyYv69ulF70Y61sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b/2hkD6efF4tNWr1PTvRCeLQ8RKk1KRK4sS41g1pxDY=;
	b=T8ChzQbHzvfMEbCQG9R94vXfKUXyAJrT49AA9+U8YSqLiT5/PcXs5DUzGrZMNLIA8FC+
	 BTFZkJIxxEi9IVbXJSiUtd3zhYlsVIWdA6c8wm20/MCnkWniJANpxkJQ/GnZqD0wZlN+R
	 mUk9tBh3dIreE9t2x2Oot+zXNjKLNC8IJWvRoa2VmqUyXk7TQ1YVAJDR1TQ7UhAxzhxQz
	 oimVYQ1AF01W1akceYptPdHAwwvnufSDDqMOfEiya+0EeKcfeK88jFZyXvlYSO3vDFf4W
	 IBStltWjG2b71KG+o9bsNNgLzALySg4VVpduzzF3omBXTOw5ULOQBMHFOtFmjNy03iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHE2OeMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3E9606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHE2OeMl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797206507;
	b=ZW4kRyoG2zH1k+4o2hcKMKJkoHpZkf3uA+w2jYgu+exg0BE0XQyDF0giuBZV22ax8nxm
	 w2Ojp3h+hhzX60KdcFVBeyFS86GYWsszJW5NPg9n4To41wecKIiUDaCTDQtgYk9+JlInE
	 8Ad7MbtTtKDW8rWWyW1X+AKNcWxbi94bxIQsJI7/KrHZFdDiiA1oik7cRbxJMSwfIXwxG
	 W37/XUEbbBm96G8ITecH6X5foNQFWPPKPWqDSCBDgaJUnVJzfbpMxPV2jJV6NJselIfqa
	 G9bRPj0P7rraUK8+54FOGDl5nX1B4mxz+mlTmvmlb6gjT8zd6wdQ6AW1YNrOFnQoKJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797206507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b/2hkD6efF4tNWr1PTvRCeLQ8RKk1KRK4sS41g1pxDY=;
	b=YNVaCEidLGmjQl3fcwmnyND2zzlccoZUXSxiDNniZo55dzgXw/G62xVGGHYmMd+OtTUh
	 jdLRDpBMMnV7iiYBrcuDgM0aX8UvumcEQohj0TrxW77APV13jmrdiPgjlT4scGtgpvk9+
	 e9XMl/3VEG4O8bxcrZVWsGW1/V7YhBrUARP0FgvOmHQPk800e9z76a/r7ITk81Vrclwa5
	 xzFf7gQgaPJ2Ecy79zGiLjhkQIZH6uSJOwleIHIArQGE+o+e9ePaNBHj2lc/2yDOBPcGW
	 Ljk5U74bzU5ZaYbj9R4f9uV6MN0yfTzWPWs40RVscF5D4yeQwiWj1xQC+6h188hbjQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 085F11F01563;
	Mon, 14 Dec 2026 00:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206507;
	bh=b/2hkD6efF4tNWr1PTvRCeLQ8RKk1KRK4sS41g1pxDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hHE2OeMl0VqKV7ETZhOCNFUw7b3D7DxJCcNtpfQJD3dkKBG72TphzXthzhKoNLQdD
	 XyyykToSkvRxyMAUTXONYYDivJVcOixTu5rUIrHQ9Uf48zjBay+BZ3udfe/mMz/YK+
	 MVjzt+eeUTcSZZQ+l3sBrf9D1+HcVQwnKNn/G7viArHTT8XEjxAePvsvcSs4ZZ8Bk2
	 iYsalKd7g+8IDfkXWBl+ajozPL/lqWPgKMGwqjFEaVxIsqftd7w9kxd1yhzXC5ONvr
	 16zvyY4+jSt5JvAdt0+tnhz35nXMrJbORkNn3uGAu12sf74b80j8uwd1CiM316IIH+
	 rNqacjEH6uthg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BC1E537B0;
	Mon, 14 Dec 2026 00:01:46 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 07:57:19 +0800
Subject: [PATCH v6 1/2] soc: qcom: apr: add a helper to publish the service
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
Message-Id: <20261214-apr-v6-v6-1-6c5aa5104206@163.com>
References: <20261214-apr-v6-v6-0-6c5aa5104206@163.com>
In-Reply-To: <20261214-apr-v6-v6-0-6c5aa5104206@163.com>
To: broonie@kernel.org, srini@kernel.org, andersson@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797206504; l=4701;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=jIcISvcdK4gf0i9Jph/+xISF/QmElN1Q3fBxvpoVQYg=;
 b=VNgo+afj2B0ew3/rIZ10PhZkoAjQU0L+tExy8PpWM6ckbh7PgQW72IIEp4pa5en6omRdkCga2
 lih1qm+PX1fApLMCMnb5/unOgX/BHLYdADtBWqxUQoFQTnavjclxPvy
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
 drivers/soc/qcom/apr.c       | 48 ++++++++++++++++++++++++++++++++++++++++----
 include/linux/soc/qcom/apr.h |  2 ++
 2 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 028e57bfa..0eab0012d 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -259,10 +259,34 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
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
+ * function returns.  It must not be called from the callback itself.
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
@@ -306,8 +330,10 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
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
@@ -345,8 +371,18 @@ static int apr_device_probe(struct device *dev)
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
@@ -359,6 +395,10 @@ static void apr_device_remove(struct device *dev)
 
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


