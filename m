Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229908;
	b=Ov1t56YTlkcEY/Gde0ZoysEO8X5b6O6tZpmgNUkIWYtPg9CuFlV2jsO0J6qKz0yYjamv
	 /NEA+dWkdDrL01GslRozQIRngDO55OAhsbEqpiRG6yA8k/t3ZqRQKnoWykHmixwRiqc4B
	 COXNbKQlu7ln82pM2qcooQjZnoeOvePZIjkVyU76z0SiYXwEB3rpo67U21Zk2T9sXuCTo
	 r9mdbJhLROXp8VmBKLQu2oqboWusQ4ccE5YBYbJoxvS40DDE/et4pVEJwXyTf9NzvJ6Jx
	 Vi6R27vJz4Ae4TlG0Tk4gUykpxNI5M8aivkS0Ycxyno91RVOO94APtN7JFrI6l6+gDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229908;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=GAKvDoAUmLIn/kNdl1o5V9NkdmMh9BNiVfjNmOsAXYA=;
	b=AWdpuNTgf296G0omYwoE93nCxhlhYZbvpbAbrGA04yFwV4AHZ/FaMYfEGNNtKaALO1zu
	 BYc/7HXOp78gj/jmyAMd3CFpyP/oDu9a9yFRrSYHvMgcSfqChfQxLjgo7Uj7VVZpMQZNX
	 sGeGIa4gs68VVVHT/HUZaKIDKNgMEdLBydElMMZ7IUdLpMDM4yBcmTvCjMFYvmPRg8PAW
	 EGoKgDFX2KsfWWdzbxhV04QE8mXwErmIYfHCgBno3OGlRpWQENwN3Qv33nXpDZ6ylUYmY
	 ACsWDI9FwVPiXmMnOtkzXVhUqkpENEitdNKDnMb6B6Bkr43L2L7pDs6gS6gpUg6U9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7292A606A336;
	Mon, 14 Dec 2026 06:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7292A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S12;
	Mon, 14 Dec 2026 14:31:29 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:22 +0800
Subject: [PATCH 10/12] mailbox: th1520: drop th1520_mbox_icu_cpu_id enum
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-10-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S12
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1DZFW8CF1fCFW8GryxuFg_yoW8Gw4xpF
	4ayrWSqrW5JF1S9ws2y3Z8tr95JF95XrWIga9Ivw43XrZxAr98Gr17KF4vgrykXr1fZr42
	v3Z8Jw18Jrykt3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUma14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr1j6r
	xdM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0D
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2
	IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7sRiHUDtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

The mailbox ID is a per-SoC thing, so having a enum type for it hurts
when adding support for a new SoC.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 578fd989a4d0a..323790502b424 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -40,6 +40,11 @@
 
 #define TH_1520_MBOX_ACK_MAGIC 0xdeadbeaf
 
+#define TH_1520_MBOX_ICU_KERNEL_CPU0 0 /* 910T */
+#define TH_1520_MBOX_ICU_CPU1 1 /* 902 */
+#define TH_1520_MBOX_ICU_CPU2 2 /* 906 */
+#define TH_1520_MBOX_ICU_CPU3 3 /* 910R */
+
 #ifdef CONFIG_PM_SLEEP
 /* store MBOX context across system-wide suspend/resume transitions */
 struct th1520_mbox_context {
@@ -47,19 +52,12 @@ struct th1520_mbox_context {
 };
 #endif
 
-enum th1520_mbox_icu_cpu_id {
-	TH_1520_MBOX_ICU_KERNEL_CPU0, /* 910T */
-	TH_1520_MBOX_ICU_CPU1, /* 902 */
-	TH_1520_MBOX_ICU_CPU2, /* 906 */
-	TH_1520_MBOX_ICU_CPU3, /* 910R */
-};
-
 struct th1520_mbox_driver_data {
-	enum th1520_mbox_icu_cpu_id idx;
+	u32 idx;
 };
 
 struct th1520_mbox_con_priv {
-	enum th1520_mbox_icu_cpu_id idx;
+	u32 idx;
 	void __iomem *comm_local_base;
 	void __iomem *comm_remote_base;
 	char irq_desc[TH_1520_MBOX_CHAN_NAME_SIZE];

-- 
2.56.1

