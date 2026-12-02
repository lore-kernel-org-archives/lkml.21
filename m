Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215659;
	b=gFKlScp4EprP3/9s0a2xtAaTDtRk6DvvlH6EduKxbRp7JqMyBwLLP2axWe3jX4fyJFB+
	 K5riQ6lY1H/CyAW1hwsCmZ4syACQLEGNoXysRnrzRmsylSccwLv7GFPjECIuC4VguG+TX
	 1SRcqtnQw2lUUgweIjY1XRQW96LH3w3Vo9F2q3oQyMBZGCzequ/lKrNEJVVaLUnwJZSFv
	 TjFb3sSLcf9pb6lNFyddZ54JN5NH4uYR26CfC+cxG55tNna0AOAa8O4O8XhZ2hVd2K796
	 Q3/0eWZZJoXIyUGYJ/oPRQ96u1hbG5Zx/IIrtdwfVFQcqXOWceWPbCPzJZX39nV8gaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215659;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xKplHbz4qaz1k3noQh04jJ9y4OgM/iTzuY+p3haOPm8=;
	b=RNjOpaKg5m5SVokAxvn3lukG7U1B/tKoTWjJ1WEQgwd8PxprUgps/zcrn5L3IwDCgijR
	 QHeVZaba3Cm0xqloDsYhskxoGUpXMWj6F/YELfJAYHbFZx5hbatOjIa/WLvrJ8D2ScZfz
	 ELdA/t+emPJNpK1E2EScO9Irq1RPygj2OfysZsY+SPx62JnsYFxpvRGrHJApr/HYf4AI+
	 0r7YKgkvyxIkd1X4fYtFfHavozwm1tQIm19dlvbLnEpWwWfsWQFoeCQBj+hEsDGhh1hMt
	 h8fc1u3i4kvvaAOg6gKxwXh/BVXqQk67EV6PJgAC7fp3vP8asUIpR9lrI41OfXA1TJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="ZCAG/9wa";
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC0A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZCAG/9wa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796215648; bh=xKplHbz4qaz1k3noQh04jJ9y4OgM/iTzuY+p3haOPm8=;
	h=From:To:Cc:Subject:Date;
	b=ZCAG/9wamVJX4cXU7R0+Jwu8MmzqGrIuchH6OTXOiZzhpqoZI7QDoOaVZ3QfqIZ1G
	 EuB35kz9j/uIm4vsyTk+smOFDsduhZt5auyYUw47yAU7hgae+tX54Kbd6VRqcJ28jZ
	 oCV84aWQjllesJAHsKWm/ChCwSN2LRVyQ2n/zmrU=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id BD980AFF; Wed, 02 Dec 2026 20:47:25 +0800
X-QQ-mid: xmsmtpt1796215645tla2ydc0z
Message-ID: <tencent_1938C9C4D953E5EB2E8CA8500A6FF583DB07@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0Cu5pesExzmpSUcmmLOTJLFeHY2Yo+Yp2MXXZmspFh0N6gvyIKeY
	 V8CpsYdEUeGJJzWtU92/oIT0TuG5d8bz9R7u9YI7wdnjsxGS3sM/H2VnurpEYl5kvrhIt4Fv+eeo
	 m6n4uNPfg5Ua7HzW7KNDGU5oBAtg1TLdJzQsXDbGPj6myyoc1urcz17uGUHm7rrKTZRKpUJVX55o
	 QNnymUgcmVs4kv25s8ucJjPYzeQEMh0bCw9CIp/T4UzDTre3BeN9VeEauDaJRpT7dDj7s2GtKIDu
	 YXOx9ZwfjynYpppjkS1EjWrmcxzrKFAlzn/4in+wl2k06vb1AcmKtZl4gT6pPMHQ+auLk3XLetnB
	 7xyE/gVASeYrWVxO5B1KYo3T+5/UeM6F7TvNB8+xsUXbEhMPTGb7lQqDXdw4FXQ7cybgqA1r/b1z
	 eXEc1ah5g6Z6a0VYAc1B+AREBmWOjJ3iPJHmPNHT/+jY+x//Vwf7AM7qyJjVUzcTKM+GeHxzm9ga
	 PS46Lmi4XnDIcr665ygqkdsl1xYyb+ZMGcENvbWiMr3k9tYUk1AggbRMigAuspJyk9Wlg0KUegsQ
	 NQHY5vkWm5pkS8rD68tRodaPEF7N4VMvO6zjkLReM+wOXe4YBBXz4LvmhCnzECn9Fg7Vew7JyEUl
	 cF2jSSVruUpTjG1j6T2n0fGZF4c77To2VX2vd4IFSHTkBEWYqQqgaw6gkpZyr+UzsdRHJkLUXaqv
	 BgYCPW+i/z2MmIS+LSL2vx8h8QNbOdkvKYq4pepL6SfGpcWbECSPr6IimXUAw1gwmBEjafC7MU2j
	 wf9tB6PlbqYwYofClHU1/omWoixd0ZWVtgKyFDyMKqmNXggt9I05EET7a58IFRqAzDZ3z6N6Bs5H
	 lk71f4YEv2vb3bE7jgi4N9D4DGmCkL1/6/0eGK3EfeTAW69Xh/SNuqm97vqtoadvhPjiGxVsNlP/
	 AKdlggNl3Db1uVYj8ir39aWWF2pGbuyej9TSTkl7NczqiIxpzqMlfBw/yR5mWJhE2PMuk+8XiALH
	 RedwXPdZxIKTrkmxKE
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yuwei Chen <2522445001@qq.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip/ath79-cpu: Fix device node leak in ar79_cpu_intc_of_init()
Date: Wed,  2 Dec 2026 20:47:24 +0800
X-OQ-MSGID: <20261202124725.1894-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

of_parse_phandle_with_args() returns holding a reference on args.np,
but only args.args[0] is used and the node is never released.  Drop
the reference after storing the channel number.

Fixes: b29e8b87d589 ("MIPS: ath79: Add OF support to the IRQ controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/irqchip/irq-ath79-cpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-ath79-cpu.c b/drivers/irqchip/irq-ath79-cpu.c
index 9b7273a7f8ce..604cbe6c8f15 100644
--- a/drivers/irqchip/irq-ath79-cpu.c
+++ b/drivers/irqchip/irq-ath79-cpu.c
@@ -79,6 +79,7 @@ static int __init ar79_cpu_intc_of_init(
 			return err;
 
 		irq_wb_chan[irq] = args.args[0];
+		of_node_put(args.np);
 	}
 
 	return mips_cpu_irq_of_init(node, parent);

base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.55.0.windows.3

