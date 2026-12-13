Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196194;
	b=U7LujtDN0OVFKI6+ppEXaS/D3gTUA8iQgFIQYCDXkTDsVq7XtcBGkO+/Sf8Wee7dp5Rh
	 oqA7PuMz/XokpqeVilFyg+J2zPK/eoiORMH8hCVtm71Nx1j3MN2SPgKvDFwrm/HMYiTTX
	 V7myTjeTsgJfqAl1EMUJRnF3nJr3FPdgbfDgh6K//os4qV7DmjaHAHPXYot8nO1QjnAAh
	 6FFHIg5JiN0+f7enRhyf7RM9yI8qNIECj4sBmvzQBQo5YCUSmiWBD/v9HNllkvQ74fWen
	 MUBMOm4MnJ3x4dcrcVFemrnmpWOGqflE7NDwsPLbAEEN6AyVB+Kqq9NMan1iIg7pbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196194;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QWslbrUJAs3dXM8IyNmknndHs/LQmKY9xbXn71XCZJ8=;
	b=dOm42O6gzqrOcDVIZ8ovLsImcwKK1xxKOuO1nHIioHWd1kF7YfPddwjwyqOmmZ+50D+2
	 vt4Jw0Oct3cOgoUkKinxkFHBUIKiw6eA0ugfR7ymt190iAlOK4zgbS8t5qEqQVC52tZnc
	 hBLK/nHSJmfCkOBooSqJwxW2AF3wqSmki5/gtM8NsDuR5udG+iXi4YJ3vdxznXyUpmhFu
	 D36osRoaCWPsHMAbODCQza+cGY4GNzWPDeUWnq9tB50gfwsen4KQhekGTS2uWlqpcxXym
	 PeLUlWmhYxvgnHkw3786UDpkikVr5P7O/ZGWBZcaMWYZFnvRTxIOoHAUZhhxbM3Dd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AM61xpOx;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86588606A31D;
	Sun, 13 Dec 2026 21:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86588606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AM61xpOx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QW
	slbrUJAs3dXM8IyNmknndHs/LQmKY9xbXn71XCZJ8=; b=AM61xpOxMMrqncNIhZ
	J/VJMsMwqvRy+/DGdg4YJJlKN+ylaze9n7t62Zw2oW1W9dTVneTFJd0/amlWp6fK
	ps7ay6axMkw5sBJOriNQb/iLQE2mG+yoBrVTsXss2nNuWcUSc6BMBvT0P3cXeCCM
	Md3jiUA6l5OVPDQRlQTFaxA5I=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnL4CUCR9reJzhOg--.6160S2;
	Mon, 14 Dec 2026 05:09:41 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] soc: qcom: apr: install the callback before probing
Date: Mon, 14 Dec 2026 05:09:39 +0800
Message-ID: <20261213210939.3281-1-zy349931@163.com>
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
X-CM-TRANSID:_____wDnL4CUCR9reJzhOg--.6160S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1fAr43Gw4kuw1DuFWkCrg_yoW5WFWUpa
	y3uFy5CrykJr43AwsxAw4UCFy5trZ3tayUJr97Wa4Yv3W5GFy5JFy7tFyj9r45A3s5CF9F
	y393tFy7Ga4DuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRrMabUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RUKD2sfCZXB7wAA3-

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
cannot turn the indirect call into a NULL dereference.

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

