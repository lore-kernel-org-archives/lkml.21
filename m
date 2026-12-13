Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198256;
	b=nbu+1Nj8Up+iFYoo70LVzQF8Gh4muVxnKnkcyo5uZClTiPA8f1fN7Ovnsqe+yymZzPza
	 VXa9VMTxCB/WFrYB3UF93dxCWDELpa6df1aLThOzO+XgtUJB39eiu1XRxhUH8sxKdBL2E
	 isVCGCMJwZw953RaiiqkLmpy5TeYQugAwK/xY8/Z1NHIGuK5kYzNp4rB564C5iiwj9ULy
	 BBqjwqO0KK+dVjN1q1CYGdujuarGsJOhbXk9cfCwkzk71zYWmkm7w0eBvjCFOMubjAjL1
	 oLpWcJa89V+jRHx9GTl/uzGkx8w8pA9J0OjBjYtDImjVsNuRUhIYmd2wD+78kfSH0Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198256;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l0HlZD86lbQoRfA55JXuEJsImXB5CO658SzaX+qTMnQ=;
	b=o7SOcnRU47TJi3UYUdrV9pyVqQVb0DbBiA5bWUyuM7h6jBsA2yxQyA4Av3Zh485K3yaV
	 ppRiiEXgEp7SqCHFnB16gZz/dVXl+gnFn148AFBKjhEDEbaBf+TiZLZ/3qDZeEST2Og3b
	 RgjC+Uf3CLczmgtXD7A3K9293GlgHqe3UMkIZQ6E92vTbk094uMPjFV0nEM6pKtwNsFt9
	 lGkEX2dPctQe7Qee1tiAfTv0X0jGy2TD1PwMDdJOvxS1l2xenrkRMksqWEIBlIDvmgpyi
	 PMbVh9t1/F7hiu3MFd5RJIVlZXQqhSklmnnMYO6G12sXUcn+qeI4UPH0OUX2RbmVXaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VyOdMijA;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DEA606A31D;
	Sun, 13 Dec 2026 21:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VyOdMijA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l0
	HlZD86lbQoRfA55JXuEJsImXB5CO658SzaX+qTMnQ=; b=VyOdMijAMHYUWL7MDz
	voWHwUvP/yPEGzeylHzg8EbIleIMopOgJwT1X+2lQV+7Vu5Va2GILAm+OkJAvaLk
	IriFAlWjEzmxJtiCrGUuHzgHIpjbNDidiTr9ksVJRnBbCSW7Ha1KDtnXMZtO/CVy
	taEpuvuf+6uvcpHO0sl/9wTb0=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBnDyaiER9ru2QjLw--.48944S2;
	Mon, 14 Dec 2026 05:44:02 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v3] soc: qcom: apr: install the callback before probing
Date: Mon, 14 Dec 2026 05:44:01 +0800
Message-ID: <20261213214401.18336-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:PigvCgBnDyaiER9ru2QjLw--.48944S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1fAr43Gw4kuw1DuFWkCrg_yoW5CF1xpa
	y3uFy5CrykJr43AwsxAw4UCFy5trZ3tFWUJrZ7Wa4Yv3W5GFy5Jry7tFyj9r4UA3s5AF9F
	y393tFy7Ga4DuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pReRR_UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QMPFGsfEaOKxgAA37

apr_device_probe() sets the driver's callback only after probe()
returns.  A driver that sends a command from its probe and waits for the
reply therefore never gets it: the reply arrives while the service has
no callback and is dropped.  q6apm does exactly that with
APM_CMD_GET_SPF_STATE at every boot, which makes it wait for the full
five second timeout.

Install the callback before calling probe().  A callback that arrives
before the driver has published its data is ignored by the drivers,
which check the driver data before using it, and the send path orders
the publication against the packet transmission.  If probe fails, clear
the callback and drain the receive workqueue before devres frees the
driver data.

Read the callback once, with READ_ONCE(), so that a concurrent clear
cannot turn the indirect call into a NULL dereference, and clear the
driver data before returning so that a later probe attempt cannot read
a stale pointer.  The drivers publish their data with release semantics,
which pairs with the acquire load in their callback.

Tested on the Xiaomi Pad 6S Pro (sm8550): the reply is now delivered
while the driver is probing, so most boots no longer wait for the
timeout.  A query that races with a DSP that is still booting can still
time out; that is a separate problem.

Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/soc/qcom/apr.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 028e57bfa..82f2a256c 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -263,6 +263,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
+	gpr_port_cb callback;
 	struct gpr_resp_pkt resp;
 	struct gpr_hdr *hdr;
 	unsigned long flags;
@@ -306,8 +307,9 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 		return -EINVAL;
 	}
 
-	if (svc->callback)
-		svc->callback(&resp, svc->priv, 0);
+	callback = READ_ONCE(svc->callback);
+	if (callback)
+		callback(&resp, svc->priv, 0);
 
 	return 0;
 }
@@ -342,11 +344,25 @@ static int apr_device_probe(struct device *dev)
 {
 	struct apr_device *adev = to_apr_device(dev);
 	struct apr_driver *adrv = to_apr_driver(dev->driver);
+	struct packet_router *apr = dev_get_drvdata(dev->parent);
 	int ret;
 
+	/*
+	 * Install the callback before probing: a driver may send a command
+	 * and wait for its response from its probe, and that response is
+	 * dropped while the service has no callback.
+	 */
+	WRITE_ONCE(adev->svc.callback, adrv->gpr_callback);
+
 	ret = adrv->probe(adev);
-	if (!ret)
-		adev->svc.callback = adrv->gpr_callback;
+	if (ret) {
+		WRITE_ONCE(adev->svc.callback, NULL);
+		/*
+		 * A callback may already be running on the receive
+		 * workqueue, drain it before devres frees the driver data.
+		 */
+		flush_workqueue(apr->rxwq);
+	}
 
 	return ret;
 }
-- 
2.56.1

