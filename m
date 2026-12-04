Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363531;
	b=C++Nw5es+n4RZN58Hny4tQjT6kSZIpNZQSdX0Sv9OUnKysGaK705KcPlkFyU3jRtL0y9
	 ybUGaUxS/on/G20KKsdYVwbnkmjuNqqBQP8AfBXPs43nVpv/3ZPMfuCQP0r8ebW1SO9d7
	 e4UxxJv5FoAaEDWifqqd/HTEmkIAR0v6ZHo2ZyPnTewmpRBod0FPqjKI8RXhErNTnKBOB
	 dkorNN00V3u4MowJChWl+u6KsO24yUZHl/1UC8gsJnIB4jtxbZ5Ui2QpgxvL/meGYPaFH
	 f/e9XZ5eaQdflCl3EjWyee9EFGcSsStDJ6T3BzZVw+P7Sa4qFAqkwQzetum9Q5bqxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=HVcbGCkJisJi6b89NCNZPObMZ33cG0W8RBwzR8rvki0=;
	b=BHXsI432uT5ol2KGBvLrmotUjXfeDtDElFo5tJc9m4IaqQV8TttV4Kr1VNo1jlyaewC8
	 RooypuZGPhC/7AUJ6HwqoF1AKrxK3j+r5xG3Dzv4clGjlIy1LFBmwGo5VeMb4DpgFxYDE
	 JxMuosIrRlW3jfzJO4M1gDXYhxPjEpyRspPU6+eMSAwMIEtyoHCsLUTVzBN6JhOFyOVul
	 xfdAoTweyuvj5mysWSvBp1Vp6vg5EMLCbB3fF7i/73P2Pe8CuWwIYxCPKY4v6sp7z8Fvr
	 NXVPPEeW+Gb1b5W25ysQHmUxCyXoOeFkcq84osiWvd3w7Aymfz++q+1iBzoqm6fn8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YBGU7yhm;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392DD606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YBGU7yhm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=HV
	cbGCkJisJi6b89NCNZPObMZ33cG0W8RBwzR8rvki0=; b=YBGU7yhmSBs2PKXbVC
	2jTJ8rZxbeYQz5A7gFq1ORmFd+o1O3jn2VK8is4Wdwhb59/ysl13zAIJFmzxkWXw
	5b0mv+NrQr4FHkiW8hq4+0K/NX2a41MawqXnThj5S4mt4EuDeu7Owvk5Had9rbFh
	eIkVsv+UEJIwe2SFkhVFBcNcU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v77nVBJrt7g1Lw--.37252S2;
	Fri, 04 Dec 2026 13:51:37 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafal@milecki.pl,
	srini@kernel.org,
	a.fatoum@pengutronix.de
Cc: linux-kernel@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] nvmem: fix a reference leak in u_boot_env_probe()
Date: Fri,  4 Dec 2026 13:51:33 +0800
Message-Id: <20261204055133.1491612-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3v77nVBJrt7g1Lw--.37252S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw17Ww13GF43try3urW8Crg_yoW8Xr48pF
	WDGa43GrW5GFWUGw47AFW5Za4F9ws2qa4xGFWUGa4Sga4Fyr95JFWktFyFqFW3AFy8CF4Y
	yFW3tFWUCF45J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_J5rUUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gmuHWsSVOn9ywAA3m

of_get_mtd_device_by_node() acquires a MTD device reference
but the reference is never released, causing a potential
leak. Use devm_add_action_or_reset() to drop the reference
when device is dropped.

Fixes: d5542923f200 ("nvmem: add driver handling U-Boot environment variables")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/nvmem/u-boot-env.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvmem/u-boot-env.c b/drivers/nvmem/u-boot-env.c
index a9cb1bc5b779..fddac8b07ee5 100644
--- a/drivers/nvmem/u-boot-env.c
+++ b/drivers/nvmem/u-boot-env.c
@@ -42,6 +42,11 @@ static int u_boot_env_read(void *context, unsigned int offset, void *val,
 	return 0;
 }
 
+static void u_boot_env_put_mtd(void *data)
+{
+	put_mtd_device(data);
+}
+
 static int u_boot_env_probe(struct platform_device *pdev)
 {
 	struct nvmem_config config = {
@@ -51,6 +56,7 @@ static int u_boot_env_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct u_boot_env *priv;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -65,6 +71,10 @@ static int u_boot_env_probe(struct platform_device *pdev)
 		return PTR_ERR(priv->mtd);
 	}
 
+	ret = devm_add_action_or_reset(dev, u_boot_env_put_mtd, priv->mtd);
+	if (ret)
+		return ret;
+
 	config.dev = dev;
 	config.priv = priv;
 	config.size = priv->mtd->size;
-- 
2.25.1

