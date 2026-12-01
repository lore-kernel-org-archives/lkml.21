Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128253;
	b=Dpn6XkaeL/RiwiEQbdhThITvRMCbEu2DiLVUyhuqdzqUDVx46zAZaFG5y0Mhhlpjjjzg
	 dp8FlyJ3T/hF5iWNyDV7wJMqS+U8/VfAPEKGCdnVd/8huG3CL/lvohyjyH0z8cMWaaUWc
	 g1NI0u0FXe5UR2CGazgsBtyD5htCsJV23yZKqQQm8usZu7QuO+R1TWaTuTubvyueqd4qX
	 GxOXYc4nUmHz2kzG9EdjnJgd1iuByo+j2nH1xU7I/kHdwgeoHSEU4pQc2GKUg48g5OsFr
	 a99XkNCMQ4QrqDVehsEKcdivWV/8OmRvcyXemBhsfQX8P/nStSwmdqiBZ76ZoNiQ/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128253;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2AoAvn4UaDOanwowV3sMEaBjwDfN9y6edOgIVl/81vE=;
	b=ww/lCnJiRevbXQmvg99MpDioHU3D0oe1EyYG7OWXp1KwlwpsHgxwBTE3sqv5uDsVl0Oa
	 RY13nci7c/Pc5LS8B9zZe3YcbIfI9RtH3pdQXSpuy4If8SaHScOfkS21FA09XwC+tPIt3
	 L7YUtqHVESAENidYe/HH+CgiE+hYJP2CRvjTCGx5PGPsa0FBGcaRW6fBmF+ZWEUie8Jkt
	 deW4eUjobP2Tn9WEab/N0ZFlJtHbQ3TQPjZC9/VussN64JM0RdvG/4CyjTzvzAyLYr4sW
	 qGhOSykKYviL+uh6c05y7xNv96xtAVhMD1p3Bltb5tkT1ivimbx9HLRjCAE/38N3EsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=K6MzPagH;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16560606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16560606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=K6MzPagH
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af12176;
	Tue, 1 Dec 2026 20:30:48 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	michal.simek@amd.com
Cc: radu@rendec.net,
	maz@kernel.org,
	Zubair.Kakakhel@imgtec.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] irqchip/xilinx: Fix potential stale domain on initialization failure
Date: Tue,  1 Dec 2026 20:30:48 +0800
Message-ID: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23196145803a1kunmcc13d12c5309e7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkpJVh1DSU1IGEgfSElMT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=K6MzPagHh04B1Vsheee6HI9O1v0ire+MMOpVLzWD4vjQiq6w9KMXUQtoHIPPMkpT77fRrRERZE4DyzyOHl7PFQuxsbGk1QmEHHm66QuCYWKkrplX1damCxDpOCu0bP/KPsTJKpfKKddvQlPIkbvB3fN6Z3OqUf60Hx653U4P7Iw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=2AoAvn4UaDOanwowV3sMEaBjwDfN9y6edOgIVl/81vE=;
	h=date:mime-version:subject:message-id:from;

If mapping the parent interrupt fails, initialization frees the
controller but leaves its IRQ domain registered with the freed
controller as host data.

Remove the unused domain before releasing the controller.

This issue was found by our static analysis tool under development.

Fixes: 9689c99e4950 ("irqchip/xilinx: Add support for parent intc")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-xilinx-intc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-intc.c
index bba6f6dc405e..6f37383122c4 100644
--- a/drivers/irqchip/irq-xilinx-intc.c
+++ b/drivers/irqchip/irq-xilinx-intc.c
@@ -229,7 +229,7 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
 		} else {
 			pr_err("irq-xilinx: interrupts property not in DT\n");
 			ret = -EINVAL;
-			goto error;
+			goto remove_domain;
 		}
 	} else {
 		primary_intc = irqc;
@@ -239,6 +239,8 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
 
 	return 0;
 
+remove_domain:
+	irq_domain_remove(irqc->root_domain);
 error:
 	iounmap(irqc->base);
 	kfree(irqc);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
