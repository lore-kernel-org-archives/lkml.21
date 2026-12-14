Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230313;
	b=WeVw1IfVNVw/rY85rAnClet295gOypsJay9ZTC8VNXaAyW0UPgqmDRIXm8crUPxD5Rn+
	 SR2/G0HjAe6wI9YS4bXS2ncb1+eS6d58Ebs8t68CTAnbqs/CX5EkEK9Dk+KYPXDJBW23d
	 s5r2dbtgWgvcxj5LsOaIHVeoUSxvthsaiu3Hp40fwSFo+8U8AMT3SkQr2od/1M3Hn+CNU
	 TyFE4T5K1U3uSnS3nkEC0vgDkDlvQAuJro0ZKo6R5vHjFTuIeFNavGl1/vWhHXMTk6XVp
	 TXfAnwQLoMdgDd6l0VcEzuKvo5EMneFz8IIMiX/hdjInsEXGRYg86LYYi0PlbKN8MVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230313;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=1fLDx44d/YZjWClJn4o0EGpVOoauvsQuafRxhzPiYzY=;
	b=sz/lCx/yFXq6zRRiLW/fFgwBzju45xPzJvc9FrtlFPy0x+z4zk+NtCpZIwL7/qHxBd5l
	 LWpSyGSAZRHuUSwNdKUY1qGO3ScfDdPu6Jn12lMw/Vy0d5Qkgq/nzWZAt4965M7tMWFuE
	 cr08eAc+4A1bikrrerHeUz6+lVT9WxxnOZCYWq4LPfDBmiOK3L8buOmJTI5tB19wwIDBM
	 ixvo5ixGJNTAG3KYXh9K97Zm2/EM+I8/a9sQzsI2J44IuZ6mKG45ZOuhl3YLdXhbB8nau
	 1PI9IVuC6bT3eAZJhVvnzKhup3XYicBs3ApDsOYLMo9P6anBUKR1qq1640dRRrpuFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B97606A31D;
	Mon, 14 Dec 2026 06:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S7;
	Mon, 14 Dec 2026 14:31:25 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:17 +0800
Subject: [PATCH 05/12] mailbox: th1520: remove the hardcoded 0x4000 offset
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-5-248d1d2eb083@iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S7
X-Coremail-Antispam: 1UD129KBjvJXoWxJF4kWFWkWF4UAw4DCw4xtFb_yoWrGF18pF
	13uFWSkF4rJF13WFWDtw17Awn5Aw1IqayrZwnIkw17A3sxAry5JF10kFWFgry8JF92vrWa
	ya98AF1xGFWDJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

The MMIO resource assignment of the SoC device tree overfits the SoC
memory map without any consideration of the mailbox internal structures,
thus the "remote-icu0" address points to the start of the 2nd mailbox
instead of the intended channel for sending interrupt to that mailbox.
Then in the driver the address is offseted with 0x4000 to get the real
address of the intended channel. This overfit would prevent the driver
from supporting other mailboxes in TH1520 or mailboxes in a newer SoC,
A210.

However, by happy coincidence, the offset could be removed without
hurting the operation of the first mailbox:

- Each mailbox in the SoC is sized 0x4000, and duplicated in the memory
  map for TEE/REE access control. The first copy is assigned wholly to
  the world that the mailbox belongs to for receive and the second copy
  have individual channels assigned for different worlds for sending.
- The 2nd mailbox, E902, belongs to the same world of the 1st mailbox,
  C910T. So that the page at 0x0 and 0x4000 not only points to the same
  register block, but also have the same access control assignment. This
  means that both pages are interchangeable.

Remove the 0x4000 offset for compatibility with further mailboxes.

Testing with unmodified devicetree from v7.4-rc5 shows no regression on
GPU activation and system reboot.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index f908b2c0a54b8..3195803b10ef7 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -373,7 +373,7 @@ static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 }
 
 static void __iomem *th1520_map_mmio(struct platform_device *pdev,
-				     char *res_name, size_t offset)
+				     char *res_name)
 {
 	void __iomem *mapped;
 	struct resource *res;
@@ -385,8 +385,7 @@ static void __iomem *th1520_map_mmio(struct platform_device *pdev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	mapped = devm_ioremap(&pdev->dev, res->start + offset,
-			      resource_size(res) - offset);
+	mapped = devm_ioremap(&pdev->dev, res->start, resource_size(res));
 	if (!mapped) {
 		dev_err(&pdev->dev, "Failed to map resource: %s\n", res_name);
 		return ERR_PTR(-ENOMEM);
@@ -438,27 +437,20 @@ static int th1520_mbox_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/*
-	 * The address mappings in the device tree align precisely with those
-	 * outlined in the manual. However, register offsets within these
-	 * mapped regions are irregular, particularly for remote-icu0.
-	 * Consequently, th1520_map_mmio() requires an additional parameter to
-	 * handle this quirk.
-	 */
 	priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0] =
-		th1520_map_mmio(pdev, "local", 0x0);
+		th1520_map_mmio(pdev, "local");
 	if (IS_ERR(priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0]))
 		return PTR_ERR(priv->local_icu[TH_1520_MBOX_ICU_KERNEL_CPU0]);
 
-	priv->remote_icu[0] = th1520_map_mmio(pdev, "remote-icu0", 0x4000);
+	priv->remote_icu[0] = th1520_map_mmio(pdev, "remote-icu0");
 	if (IS_ERR(priv->remote_icu[0]))
 		return PTR_ERR(priv->remote_icu[0]);
 
-	priv->remote_icu[1] = th1520_map_mmio(pdev, "remote-icu1", 0x0);
+	priv->remote_icu[1] = th1520_map_mmio(pdev, "remote-icu1");
 	if (IS_ERR(priv->remote_icu[1]))
 		return PTR_ERR(priv->remote_icu[1]);
 
-	priv->remote_icu[2] = th1520_map_mmio(pdev, "remote-icu2", 0x0);
+	priv->remote_icu[2] = th1520_map_mmio(pdev, "remote-icu2");
 	if (IS_ERR(priv->remote_icu[2]))
 		return PTR_ERR(priv->remote_icu[2]);
 

-- 
2.56.1

