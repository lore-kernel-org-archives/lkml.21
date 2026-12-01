Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128296;
	b=K4C0HaZx+FXy6Rt4QJLRjoX8couIt7UdngcaN8s9wziTc5WbN0X67jxv3b0T542hNN/k
	 +en++HOoOMJJoShaK6fLz+eayXnC2yLRgLYLbEAidjEnnYeELNJ4Hq5mcn/T25oErEVBw
	 ulHuYmXgEMAw8vFEC1WxJyDKiYJLymj02mxQF2ut0n61z6Y9bA+w4KLgBml8u3is69979
	 2DuwrMDdX6+Mrob8RT3UFzxyLYDdILoAciBABn+i3L4McAhCTm0O4c8KkDOxfWEjtmq9y
	 TglsQFahmAfB6DHKElJAWb7LcPcS7G7YyRo3kKRnwVwh95kBS0rCV/fG8Qo5CfrwetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128296;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=nDoBIRMVcCBrSB5Ttp62yPuHHhKk2K6YAxFp7Yb4dFo=;
	b=StUYeUe2j6RVMb9xjdDxatLlIQdPb5GP4TqAkz3QIzujBGaTsCI54UhF9/KW6kJiUWr4
	 Wo2JlSu39MLsKKD3sX/X5lghFN36VeYxs4aBZnvq9rfJxuiwFoqx3gdF33+os35naMSDB
	 cENowKCf4DhJFnCZQ4b7YMn590s7RjGq5r7/8ueDd9vFj1U1CT+hAYDyD+7BnP6SALibL
	 dZUv/qgjW0dkhPqKxBPW3B0YeIZIwMOpwb66ZwvzANMIvnkWZvGNXzp9u34qrGmes24Po
	 hrHyBD+3SqGNdtFuC7PimSJEuGlltRvEevkbN1LlGIz6u/2/OE1nfWfaRMPHWvjsykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FinsJoqk;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D0B606A320;
	Tue,  1 Dec 2026 12:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FinsJoqk
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af123ad;
	Tue, 1 Dec 2026 20:31:31 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org
Cc: radu@rendec.net,
	shawn.guo@linaro.org,
	maz@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] irqchip/qcom-mpm: Fix potential stale power domain on probe failure
Date: Tue,  1 Dec 2026 20:31:30 +0800
Message-ID: <20261201-52610d65e6-irqchip-qcom-mpm@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa23196bba103a1kunm09e20392530d52
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTh5OVh4fSE1OT0kdHxgeGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FinsJoqk/1JXUybA0VzhIk/HwRdiiGEUvqAP2VADxxIViHiAp4ZK6lelGUGkjB57F2NGcAjdAS1bQE6yHLJro89oShS1H1JEUV4kUk9gGotkRVE1E/fsAXqjViVEWUaNqaFvn+P/gB5DbCEG4/y9LueWMOr3h01XGWSpYbTCOjg=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=nDoBIRMVcCBrSB5Ttp62yPuHHhKk2K6YAxFp7Yb4dFo=;
	h=date:mime-version:subject:message-id:from;

Failures after registering the power-domain provider leave it pointing
to managed storage that probe cleanup frees. The mailbox allocation
failure also skips removing the domain itself.

Unregister the provider and remove the domain on these error paths.

This issue was found by our static analysis tool under development.

Fixes: a6199bb514d8 ("irqchip: Add Qualcomm MPM controller driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-qcom-mpm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-qcom-mpm.c b/drivers/irqchip/irq-qcom-mpm.c
index 86cc3589cdf1..94407bea184e 100644
--- a/drivers/irqchip/irq-qcom-mpm.c
+++ b/drivers/irqchip/irq-qcom-mpm.c
@@ -440,7 +440,7 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 	if (IS_ERR(priv->mbox_chan)) {
 		ret = PTR_ERR(priv->mbox_chan);
 		dev_err(dev, "failed to acquire IPC channel: %d\n", ret);
-		return ret;
+		goto remove_provider;
 	}
 
 	parent_domain = irq_find_host(parent);
@@ -472,6 +472,8 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 	irq_domain_remove(priv->domain);
 free_mbox:
 	mbox_free_channel(priv->mbox_chan);
+remove_provider:
+	of_genpd_del_provider(np);
 remove_genpd:
 	pm_genpd_remove(genpd);
 	return ret;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
