Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229907;
	b=MSr1D4wqul7qJWmrxoDbo3i1Hl8ewDRv1IsUpEuDDBNuPMrcHqdnWz3AgSrGHRweBoUm
	 ykwXqh+ltOW8Zyn6o17ucbU2st9WnpniK+iXwS4WoV+pb7dMba1QvgA4Hd9DvFjf9Eo0r
	 ABMOv+lFifv4n5X7yeR8y+T8h1vMeS+5yBsVKqJGecK29cqtrL/r6E6Ej/LuN8RaXloB0
	 6XxId8nODYsKo/YmDGVqouqzSqwR8BGSeQC/xRYBvkeA+WDQqzKzsYV405ynIPFk8v7XA
	 aZcqOa6MUfud4XuS9pnyzIhravEbX0p6/QBey+YwEBT871lY2d8KTBN6CDuZP8de6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229907;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=vfO2SvYTdPPr6SCRWL7mkFpeIhKqYvZFKudL0838Ciw=;
	b=RDwY17ePUPbEaaDq0IcmaHoq1HdVaHwnZStbJ1OS7Yze2kkKfFG3/bKTDq+lZKguTpj3
	 sZ2Chk382Byse2nzGZkmtP8RW4MKCgsG/MvHhjBJYHCNZVcmm4BZNXZsAKDWOmNgc0zYU
	 TttqqRP7F4UggUN0lTQM1/Yxkop/lxy9D6DsIaQiWgtWZ1fnbPL99CKalRm7ILZBz6GWY
	 oN45V6LDIzBUKqYSIjUFJekXUhRuttXzrggAf0xGL1rb/F96Eg1bwK0BAbAzRmPi+EAlB
	 PzF4JKZ1ml7ZrYtRm5tkiMTQ2Cp7Fs/lVewe6Hdv5zntDs5G9CbWaYYNrw6m6/q9QPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71268606A331;
	Mon, 14 Dec 2026 06:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71268606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S5;
	Mon, 14 Dec 2026 14:31:23 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:15 +0800
Subject: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S5
X-Coremail-Antispam: 1UD129KBjvdXoW7GFWDJFyfJrWDZrW7JFyxKrg_yoWkJrX_Ka
	y8CrWkCr45ZayfAFW7trWUGFyfW398AF1qqF98WF1aq3s5W34DXa47Zr93Xr45CFZxGF45
	t3yrGa4kA3WYkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWwA2048vs2IY02
	0Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xv
	wVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UM2
	8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjTRM6wCDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Add definitions for the channel ACK polling behavior for both sides.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 include/dt-bindings/mailbox/thead,th1520-mbox.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/dt-bindings/mailbox/thead,th1520-mbox.h b/include/dt-bindings/mailbox/thead,th1520-mbox.h
new file mode 100644
index 0000000000000..c193b1047532b
--- /dev/null
+++ b/include/dt-bindings/mailbox/thead,th1520-mbox.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * This header provides constants for binding thead,th1520-mbox.
+ *
+ * Copyright (C) 2026 Institute of Software, Chinese Academy of Sciences (ISCAS)
+ */
+
+#ifndef _DT_BINDINGS_MAILBOX_THEAD_TH1520_MBOX_H
+#define _DT_BINDINGS_MAILBOX_THEAD_TH1520_MBOX_H
+
+/* Bit 0 represents whether ACK is polled by the remote */
+#define TH1520_MBOX_REMOTE_POLL_ACK 1
+
+/* Bit 1 represents whether ACK is polled locally */
+#define TH1520_MBOX_LOCAL_POLL_ACK 2
+
+#endif

-- 
2.56.1

