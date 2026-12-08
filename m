Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710590;
	b=IXy4EMdH5khMCtCvgsgRF7AbGIO+4lPTlV9DghyOrRqF4/VYDPME61aA1Ox48bH6C/EJ
	 bGCaWp4JcR9T0zZS1HpSFx/t1Wi3eCuyYLZqsp1CeYEK+YssEq0hRtCsQ2WZ6Q/GYydjF
	 zmU8kfwSIWSzsPQY6ZIJ335AQmNp2KmaP2yunqf5uvDNU9qxzp/UXoc40B5DxUgXGmvXn
	 /UXlXu9XAW03o7i7pXN6DO7xvd2QjDRFFc9kvsv3Q4iWWtdWTkBamBKJAQia/34NBmbRu
	 ei82mwfmhU0wCT3B+szxGksmW9EDbxOtsJlI/3ha2QXFZNvaN1U3MvFsQfsItuEc53g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710590;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sn0xFwrxcmHEwomdP5gi5dBXYIznG79OAt3jMYvFwE0=;
	b=2QpA4pl6vOK411mNaNwReMpio5Rrr8P3xW0ZwZBjHvbG6Sjjb/VTEdFh6MN+CH5VDm+T
	 RxDwJExTHlkctXrbF51DjGhHxmcUyDJmXmV5ehVWpPsMOXtwZaPHmHzQzK99CcGyJbG2X
	 E650R9A0tf93FhbRcWOKOfLU16IT4LvD6MePCRLTkzgm0yJ1G5M6dAPEyFNoXvsxd/Mss
	 gDC5Mbwnp6Nd/wP94sENmUmbKf50cjKCB3BdvXiVZHrksRwu7HbdC2XNxVtLcAwp0eJcl
	 7lmqrgiEH6nOvOlol0kGdK7cNokrTnn13eVG8s1sjWJkuOfmU8NHO0CgchO83L2KEng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmCLyiho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43BC606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmCLyiho
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796710590;
	b=dL3VvpsshnZzl/KtMScSh9m+ufgV0FM4Re3QbXahUIRcsExlkC8Q9QUHdb8a4tAcPltt
	 kxsMIMxywAGrwjN/1IkkyNnP/ottMadwMbLy0JQxP6WbjBLk4y5QB2+RAyB4EHQm3tOcL
	 0z/y2h+KjXfbPdaF3IUi5UIatMCZT2qgHXyyoIeLNJE82QdPN9ZL+RwyRLcmG9PTJdY/H
	 Bd77csfFFQn+67ZZJ8jJErS+zzwYMUnalu7o1emd3UIffxQXJtoVKqW7jEls9J6GYlapU
	 3IigzFK1MsWHCYS8LDwVVuRyKWgjOMpKnLOTlltPrIOHL+ymkOoDHWZCWU59n6u6TEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sn0xFwrxcmHEwomdP5gi5dBXYIznG79OAt3jMYvFwE0=;
	b=BTOSygBNlfFAvFQHhA3Z4wr8uzNf3wxisaYhnnjtcHCwKZ0CUCvujUj4RI1F6q6F6mbN
	 NWws4uXLmG2/ETOQ6BxVO4+X+Ir/YnoJdy3jhEtbJe9VkougVY8KhenHldBCwo7hP2sbR
	 DvLtoa/hKtyBt9wjF5iuJgx9foxqHC8g2n6soxYw7lhDgNtIqIE7onl2H3T4GgRRdiN+d
	 k5VdXj4k/nPAY5dv07ylkp1XiSXg7fuMr/GL0dRLJjrndiQfa+R3I8NLgBqaszZopeUsk
	 RE5nb5WPnYhoqNoa+k23kj7d5ryPEw8KV00xC3DngK8OxslMzdPPlrcfkr0Iaef9TaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5BC71F00936;
	Tue,  8 Dec 2026 06:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710590;
	bh=sn0xFwrxcmHEwomdP5gi5dBXYIznG79OAt3jMYvFwE0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TmCLyihoYoLdvhiwZUFd9OeediI9FzS0TwFtU1+vdqXEtFcEyzbsM2IvYiOO5wEM8
	 U91lphyzlHO87RvZ6xePSxD/bpF08RjfJ6453087LjgfmW2vO7+mopSew/0cWaOkhD
	 qULbAuL4QvwZzIibtfzouV5OPvx7jvV1rAmn8hemZaabz/clyjbjk+yJOCWeL0+Jvo
	 lmEd6WtW4g97zL8wXlZumcVdRk3LqJV3QYqZ097WzigPMm2FxLIAjVcb+n/Riu+X2S
	 1ArNZx/DatxfV4ZkAmhbklNOA2EpWJIuxkAj5CfEz7Jn4dUPhcC270WTTVo0mn0mrs
	 9LoB7Gs2ks8eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61AD551187;
	Tue,  8 Dec 2026 06:16:29 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 01:16:18 -0500
Subject: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt
 handler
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
Message-Id: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2Myw5AMBAAf0X2bBNar/gVcaC2bEQ1XUQi/l3jN
 JnDzANCgUmgTR4IdLHw7qLkaQJmGdxMyFN0UJmqcpU1eHoUvzFux4qRFoMRHAe3oi5tTXoqamU
 aiL0PZPn+313/vh8ASdYDawAAAA==
X-Change-ID: 20261208-up-spmi-mtk-pmif-rcs-bank-35f7e3d472c8
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796710589; l=2383;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=B52JKuoLq+VQOkmFmC3YJ8crn7vSrb7zn1P9JMM2O9A=;
 b=ax76Xzu88PyOE3i2fNi48jAglb0IifDOLuc+wLmd2SLJitbaUC7SGmAn6h4yBzHrXaq7c8Kx5
 pjSO7b4WhdBBdOnG0NY3nw8LW2ylpJMdxbZK2xhDl1KG5ABo1HAWCs3
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
instead of 8.

Divide by 8 so the calculated SID matches the status field and each
iteration clears the selected bit.

Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
Hi,

While bringing up mainline I found what seems to be an arithmetic bug
that could lead to a lockup. I was able to observe a hardware scenario
that could trigger this but I'm not far enough on the mainline kernel
to test a fix, so this was done by capturing with the vendor driver.

Checked on a Motorola G Power 2026 MT6835/Dimensity 6300 with the
vendor SPMI driver on 5.15.189 Android kernel.

An isolated rwmmio_post_read trace on the RCS IRQ thread during wired
headset insertion and removal captured six reads of
SPMI_SLV_7_4_EINT = 0x00000080 (bit 7, SID 4, ACCDET IRQs 129/130)

dmesg excerpt:
[  269.764326] spmi spmi-0: hwirq=4, sta=0x80
[  269.764450] mtk-spmi-pmic 0-04: top_irq_sts:0x80
[  269.764497] mtk-spmi-pmic 0-04: [77]Reg[0x2323]=0x2,hwirq=129
[  269.764843] Accdet EINTx support,MODE_1 regs:
[  269.765220] accdet MICROPHONE(4-pole) PlugIn

Using the mainline /7 arithmetic the 0x80 samples wouldn't terminate.
With /8 the captured register values would be consumed on iteration.

LLM assisted with captures on the vendor / Android kernel.

Not runtime tested on mainline.

Based on v7.4-rc1.

Thanks,
---
 drivers/spmi/spmi-mtk-pmif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 833c2b30d09f..ef3cf4e045ad 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -513,7 +513,7 @@ static void mtk_spmi_handle_chained_irq(struct irq_desc *desc)
 
 		while (val) {
 			u8 bit = __ffs(val);
-			u8 bank = bit / 7;
+			u8 bank = bit / 8;
 			u8 sid = ((i - SPMI_SLV_3_0_EINT) * 4) + bank;
 
 			val &= ~(PMIF_RCS_IRQ_MASK << (8 * bank));

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261208-up-spmi-mtk-pmif-rcs-bank-35f7e3d472c8

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


