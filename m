Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121936;
	b=fcmpv5/m/3G8En0HaJIsKvg+jwJEy/JKBtnpuUxKoesu1BY8r1+EDjrfruarcq0Q6+HQ
	 c8bRoOo7I3KzS9rtUxegqLLuSyLSSJARkjEGiCJMU17bBHUzB08BPmcoCoF/Q6lQXoufV
	 r5DG5Ixi+jrS8p6fUHmsNhMnG6KD0ZY6eUIaBMh/MFdda77QZA2ZpV65rova1owcf6x4u
	 1krlRcGvvdldpjCgse7GDV8/NjymgXzTfnflLZPWi8DMuMH3SIml73ukSNFl1FRyU9nnG
	 gosHlAD7Lgy9YhoL3LjlX5QMYm3bUFyweo5GlTu+ADQUS5D0+/cMhx94vqdiCD6yr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121936;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=+8o05O6LhHCzazE82AN5kpExYv/7lD7/vx+3y4csg50=;
	b=Cs85eIfka8AwaQhi8Cc12BfcnvvQ95sz4gP64N3/mtConSToa1PKvItf9oxerF6HVFHf
	 MawCnSut48oc2sDRpMMiq2Aw25F+s9+RNwmIoHVAQdQ+MVK+xQjpiCnqJUQ2sdUWWseDy
	 irmq/HosCr7Pr+GjZ68JWCbUFOgcCeg/XVL8AUiUA9ieSC4W1QgG+BlXekwvnRYf8AWT/
	 M5cnwAAM4NGvZlnjgNxLrhN8bJ224Avplm1H5m9uItvGVBG/UokuK8m/etgFH9SiJ8Q2f
	 lxH3yKMjoBhSAFLV4beYzjQltO+yfJ/u+8ahKlHUyAPh/zwPc9QxOkgR22q10tM5xZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OKXii5wg;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26A3606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26A3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OKXii5wg
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7224666ca;
	Thu, 24 Dec 2026 22:18:44 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 1/3] irqchip/ls-extirq: Prevent manual unbind of the platform driver
Date: Thu, 24 Dec 2026 22:18:39 +0800
Message-ID: <20261224141841.1265627-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2a86b266603a1kunmf4c5a2541d69b3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGR9JVkpJHkIZSh4aQxgfQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=OKXii5wgcoyrcVNGXzzy1LQv2028hKM9v/UEbI6UpY6Iu1O/g+hN7T2haVAtnm5t0bRS0rgc6udjnc0nA0fqdaJCrTPx3JceGaPc28bpGHKWv6kTpR7xUYOmLx2auI8yG8NqDJNSUa4vtbCnEI+uVkH/Mhuor4DibWfwBbywkRs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+8o05O6LhHCzazE82AN5kpExYv/7lD7/vx+3y4csg50=;
	h=date:mime-version:subject:message-id:from;

ls_extirq_probe() allocates its private controller state and register
mapping with devres and creates a hierarchical IRQ domain as its final
step, without providing a teardown path. Because ls_extirq_driver is a
built-in platform driver, unbinding the device via sysfs frees the
device-managed controller data while leaving the IRQ domain and any
downstream mappings active.

Set .suppress_bind_attrs = true to prevent manual unbinding from sysfs.

Fixes: 05cd654829dd ("irqchip/ls-extirq: Convert to a platform driver to make it work again")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Set .suppress_bind_attrs = true instead of calling irq_domain_remove()
  without disposing of active mappings, as suggested by Radu Rendec.

 drivers/irqchip/irq-ls-extirq.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-ls-extirq.c b/drivers/irqchip/irq-ls-extirq.c
index b791cb03a44a..1addcebad0bc 100644
--- a/drivers/irqchip/irq-ls-extirq.c
+++ b/drivers/irqchip/irq-ls-extirq.c
@@ -225,6 +225,7 @@ static struct platform_driver ls_extirq_driver = {
 	.driver = {
 		.name = "ls-extirq",
 		.of_match_table = ls_extirq_dt_ids,
+		.suppress_bind_attrs = true,
 	}
 };
 
-- 
2.43.0

