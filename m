Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229907;
	b=vpcr4ARcjIrS9IcJKXM16k/rvseAugxtR7jV/s4IuSX0tLuiqgzebl32waiOpynzp5aT
	 D3ukt6XqH5wizEhaDWReitC5k3YOguSFPajyBO5J54sr7oR/KwIfSkuugCaqi1uet8iGM
	 JTmM4PbjWcSfITLCpTvmgpo07WDHNJPyJ4txG88J2r6lyO6+MOvtsiU19y7WHuozpTr4T
	 yBumKHDk+uMBamkK1K18DzpqU5lSXowEM6ASbpKN4jE+q5k25b/Yv7l0GTgWtoBjr6lvk
	 E2KyG6G1OZFKFe3YCXBQCBwwYATPKeRXbj2m/Zboa75wWbc6MAd1d94OD4/983Y5Rxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229907;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=0Li+WkwFsiVcr3PqgUHoWVpbZJkY6e22pLPC4w+kT8I=;
	b=3rKDdl7aUlYaOr4of+O+wRW0aop/P59jUtkyoo0zgLpzS+rpKK1ZWgJ0+lCmFQhTs6Y1
	 XHD1D8xrQYfeJHVctErxOaFloN4iAo2egHK9OXDv13DjuSLEOlnFYDX1xP0G7WHGCl0IL
	 IYI82l45UnJlJyMpzbi6GXG6DWBuMFEBlv0AYYEck8on/7w3rVrurJ596t2u5tRfU2pKo
	 6xoqHDfWoU0jm3ImHO0Vcr0vSLr51dUWHXqI6++6nthtzSL6CwUp5nouoNfMn1t3+QlhT
	 uKeTn7CL4yeRr36wwzVvC3srrspcLjvjwwZhIhumeuTWiBEd/hyW/Pk3JAtU3VOh+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD69606A327;
	Mon, 14 Dec 2026 06:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD69606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S13;
	Mon, 14 Dec 2026 14:31:29 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:23 +0800
Subject: [PATCH 11/12] mailbox: th1520: add support for Zhihe A210 AP
 mailbox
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-11-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S13
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1furW5GFykCr43uF13XFb_yoW8GFyrpa
	9IvryftFW8XF4agw4vya4jyFnxJF95XrWagwnIgw43Xr9xJry5JFy7KFW0g34kXry3ur12
	q3WDJr1DJFykJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

Zhihe A210 has the same mailbox design with T-Head TH1520, but comes
with only two mailboxes. The second mailbox of A210 is designated for
its C920/C908 application processors which run Linux.

Add support for this mailbox.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 323790502b424..c0fa2ffd0fe0c 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -45,6 +45,9 @@
 #define TH_1520_MBOX_ICU_CPU2 2 /* 906 */
 #define TH_1520_MBOX_ICU_CPU3 3 /* 910R */
 
+#define A210_MBOX_ICU_AON 0
+#define A210_MBOX_ICU_AP 1
+
 #ifdef CONFIG_PM_SLEEP
 /* store MBOX context across system-wide suspend/resume transitions */
 struct th1520_mbox_context {
@@ -557,8 +560,13 @@ static const struct th1520_mbox_driver_data th1520_c910t_data = {
 	.idx = TH_1520_MBOX_ICU_KERNEL_CPU0,
 };
 
+static const struct th1520_mbox_driver_data a210_ap_data = {
+	.idx = A210_MBOX_ICU_AP,
+};
+
 static const struct of_device_id th1520_mbox_dt_ids[] = {
 	{ .compatible = "thead,th1520-mbox", .data = &th1520_c910t_data },
+	{ .compatible = "zhihe,a210-mbox-ap", .data = &a210_ap_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, th1520_mbox_dt_ids);

-- 
2.56.1

