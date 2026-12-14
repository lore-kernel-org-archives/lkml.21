Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229908;
	b=iGrbVKgepRWrbFu6icuaAnKlxO/vcK3tB0fLMttbKes4I1gXE8Ps7um89MP96vDPLCsH
	 H1o3xeEwFTF+f0xukVrIVxtlyZk7AZUcv8nKLjTIPSmzPfpsRAihYM1B4hCctwZuhBMPe
	 h6qLzWXSPfoiE8YbTMBiyZrT0D1tx/VlPqiUKabQ5+b6NXronvbSp8Sytuil9bCmelIZ2
	 27PXRqeHRfpiRvCJMoYx13lq90FuYeRyaRhgJe3N8XTSIK9IAx16B6TOsoSY3FrN89AL7
	 542Ydi6OybWlqrsiEAHcBWlwxm0jHZ9XnLu0JfkoHIsdubSDg28oK+BAdKkbo3Y9YCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229908;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=1ijdB6zAwKWimjnMbvdrgh2gq8PnBeskNVdnLTiH4IM=;
	b=Ok9kY9Ee47n//0bLB6qAfmogHdKTuUnoL7OfdS7eRCXd/qJAhEJRnF4E90zfi++0SHIX
	 H6IqMVxIsL2mtBEX/7ht2rWH+6hmIznd8uxfgAcgITw35Wsax8II1b6rb4vEUWjUWMtOX
	 l7MA94j77sHSIXFUzrACoRSSYqfP+04UHcsSlhLRoq/hRDPxz6oDMc1B3fKXY248A2l8G
	 YFKB4vgqMAnZKsuDVVsGU9RhPu/hM30pVbSAlej8DI/a/cPdIWVXWIoqC6BP6f+kC0o+T
	 kTOsjka2dmeTInv3Jx4vOsak5d7Er7SSbfcfr281Bw6GddX/THyJ14uNSqyxaqgVeKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70661606A330;
	Mon, 14 Dec 2026 06:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70661606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S8;
	Mon, 14 Dec 2026 14:31:26 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:18 +0800
Subject: [PATCH 06/12] mailbox: th1520: de-hardcode the current mailbox ID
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-6-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S8
X-Coremail-Antispam: 1UD129KBjvJXoW3XF1ftryxGr47uw1fGF4rKrg_yoW7CF17pa
	13CFWfXFWrZ3W2gFs2yr1YyFs3Aw1ktFW2q3ZIkwsxJ3sIyr98Gr1xKayj9ryrZryavr4a
	gay5Jr1xGF48ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmq14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F
	4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE
	3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2I
	x0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2
	ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjTRNdb1DUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Different mailboxes on the TH1520 SoC has different offset for the
overall interrupt control block, and the driver currently only works for
the mailbox 0 (C910T).

De-hardcode the mailbox ID for further adaption of the driver to some
new SoC, in which the mailbox assigned for the CPU running Linux is no
long ID 0.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 48 ++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 3195803b10ef7..2bd45234d0bfa 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -52,6 +52,10 @@ enum th1520_mbox_icu_cpu_id {
 	TH_1520_MBOX_ICU_CPU3, /* 910R */
 };
 
+struct th1520_mbox_driver_data {
+	enum th1520_mbox_icu_cpu_id idx;
+};
+
 struct th1520_mbox_con_priv {
 	enum th1520_mbox_icu_cpu_id idx;
 	void __iomem *comm_local_base;
@@ -71,6 +75,7 @@ struct th1520_mbox_priv {
 	struct mbox_chan mbox_chans[TH_1520_MBOX_CHANS];
 	struct clk_bulk_data clocks[TH_1520_MBOX_CHANS];
 	struct th1520_mbox_con_priv con_priv[TH_1520_MBOX_CHANS];
+	const struct th1520_mbox_driver_data *data;
 	int irq;
 #ifdef CONFIG_PM_SLEEP
 	struct th1520_mbox_context *ctx;
@@ -187,6 +192,7 @@ static void th1520_mbox_chan_wr_ack(struct th1520_mbox_con_priv *cp, void *data,
 
 static int th1520_mbox_chan_id_to_mapbit(struct th1520_mbox_con_priv *cp)
 {
+	struct th1520_mbox_priv *priv = to_th1520_mbox_priv(cp->chan->mbox);
 	int mapbit = 0;
 	int i;
 
@@ -194,7 +200,7 @@ static int th1520_mbox_chan_id_to_mapbit(struct th1520_mbox_con_priv *cp)
 		if (i == cp->idx)
 			return mapbit;
 
-		if (i != TH_1520_MBOX_ICU_KERNEL_CPU0)
+		if (i != priv->data->idx)
 			mapbit++;
 	}
 
@@ -349,6 +355,7 @@ static int th1520_mbox_init_generic(struct th1520_mbox_priv *priv)
 static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 					   const struct of_phandle_args *sp)
 {
+	struct th1520_mbox_priv *priv = to_th1520_mbox_priv(mbox);
 	u32 chan;
 
 	if (sp->args_count != 1) {
@@ -364,7 +371,7 @@ static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (chan == TH_1520_MBOX_ICU_KERNEL_CPU0) {
+	if (chan == priv->data->idx) {
 		dev_err(mbox->dev, "Cannot communicate with yourself\n");
 		return ERR_PTR(-EINVAL);
 	}
@@ -404,16 +411,22 @@ static void th1520_disable_clk(void *data)
 static int th1520_mbox_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct th1520_mbox_driver_data *data;
 	struct th1520_mbox_priv *priv;
 	unsigned int remote_idx = 0;
 	unsigned int i;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
+
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->dev = dev;
+	priv->data = data;
 
 	priv->clocks[0].id = "clk-local";
 	priv->clocks[1].id = "clk-remote-icu0";
@@ -437,10 +450,13 @@ static int th1520_mbox_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0] =
-		th1520_map_mmio(pdev, "local");
-	if (IS_ERR(priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0]))
-		return PTR_ERR(priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0]);
+	priv->local_icu[0] = th1520_map_mmio(pdev, "local");
+	if (IS_ERR(priv->local_icu[0]))
+		return PTR_ERR(priv->local_icu[0]);
+
+	priv->local_icu[1] = priv->local_icu[0] + TH_1520_MBOX_CHAN_RES_SIZE;
+	priv->local_icu[2] = priv->local_icu[1] + TH_1520_MBOX_CHAN_RES_SIZE;
+	priv->local_icu[3] = priv->local_icu[2] + TH_1520_MBOX_CHAN_RES_SIZE;
 
 	priv->remote_icu[0] = th1520_map_mmio(pdev, "remote-icu0");
 	if (IS_ERR(priv->remote_icu[0]))
@@ -454,17 +470,7 @@ static int th1520_mbox_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->remote_icu[2]))
 		return PTR_ERR(priv->remote_icu[2]);
 
-	priv->local_icu[TH_1520_MBOX_ICU_CPU1] =
-		priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0] +
-		TH_1520_MBOX_CHAN_RES_SIZE;
-	priv->local_icu[TH_1520_MBOX_ICU_CPU2] =
-		priv->local_icu[TH_1520_MBOX_ICU_CPU1] +
-		TH_1520_MBOX_CHAN_RES_SIZE;
-	priv->local_icu[TH_1520_MBOX_ICU_CPU3] =
-		priv->local_icu[TH_1520_MBOX_ICU_CPU2] +
-		TH_1520_MBOX_CHAN_RES_SIZE;
-
-	priv->cur_cpu_ch_base = priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0];
+	priv->cur_cpu_ch_base = priv->local_icu[data->idx];
 
 	priv->irq = platform_get_irq(pdev, 0);
 	if (priv->irq < 0)
@@ -481,7 +487,7 @@ static int th1520_mbox_probe(struct platform_device *pdev)
 			 "th1520_mbox_chan[%i]", cp->idx);
 
 		cp->comm_local_base = priv->local_icu[i];
-		if (i != TH_1520_MBOX_ICU_KERNEL_CPU0) {
+		if (i != data->idx) {
 			cp->comm_remote_base = priv->remote_icu[remote_idx];
 			remote_idx++;
 		}
@@ -507,8 +513,12 @@ static int th1520_mbox_probe(struct platform_device *pdev)
 	return devm_mbox_controller_register(dev, &priv->mbox);
 }
 
+static const struct th1520_mbox_driver_data th1520_c910t_data = {
+	.idx = TH_1520_MBOX_ICU_KERNEL_CPU0,
+};
+
 static const struct of_device_id th1520_mbox_dt_ids[] = {
-	{ .compatible = "thead,th1520-mbox" },
+	{ .compatible = "thead,th1520-mbox", .data = &th1520_c910t_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, th1520_mbox_dt_ids);

-- 
2.56.1

