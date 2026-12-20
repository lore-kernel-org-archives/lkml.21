Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730019;
	b=V3GeMFsv2jHdfhVcL6EIw1WJ93070erLAnM7fkkWZGRVi4EfHAwvH8k1C15k92rI783E
	 iSg64XgHUZSzP/Ziyui3PSWufFqsdG+WOcm6fL6wvG04NeKnfnMKT6E1aENZX6Q6jN0xw
	 b3n8DttWyDeapto9K94Dpu7lFdj7kSrYqmbjgXoWy0YWhxfllHN0pEUrJZA5ryisUvBWi
	 ebrnUQEf6lqztQwsEAmzEnAuVyr9BzTezgf20JFwbNkpESag15PlaJ97rebZnTdnpn8bc
	 Z1aQSwLMCJGTDw/LMKBcvQhLVnPBJ2cBHGe0yqkQhQmRyQqDXUPJsm6pWq9LsVzUWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
	b=2Fz06rgsVXwY6yF0aKrkhXS/sRPl+KUV8yiID3UlZ+e0wempPNtloaHw+duTyqqzbcYN
	 xNaRzC3PZRF+iWAph+lPuOmyKTeqiZASdSk6ZZ6cFwZnVxhLBkGIqZXhp3QuxkDjXW0Zl
	 lnvk1e3SCRuSUOlyuNGZA549kqsFYSqrd5TqYQiSwF2vBp3jQyyQFSXppXsI91OVAKwpS
	 YaGn6Z4SWxEhPIBsYKLuumRuAC75TbcxZWw9p9/VG2R90TXIAfWa4XAYwbSoctLmAOSzA
	 rN9bAZnRrS13/9r3KRX1ALrqr2LLB4EVQqI8nOqHYzWFDZ7dPZDZc6Mh5AfpkAq2PvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfvDcfnF;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06F4606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06F4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfvDcfnF
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7324cbf47c8so63151eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730018; x=1798334818; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=LfvDcfnFP3jn68WeMrlVSMR0MkLBYz1MuIZOJHmWPqDwwgg4NlVQyBuNV51C5OoeC2
         kP1Rkn81Q9IZrbDlUtdJ1C26Nf2g2kpVesK+TrGliYn9iAbJKy/nvFVVvDTJ84YFFXTL
         LlOMAC1yj/Z+5rXBM9OQFNUV0ZTNgta7DD473fZY2xfhXePnH4UfK4dcqVt2pWaFQXRl
         mjXK+zg4v/x84k2IfeldFqUKfEOnvcKFKMklKQiehGEwxB8/bZOLAALit3BQz2Uz3GPf
         OmSrBfFIR8ylKuLtFAXEwv2ZySgAJh/st7EqsvtGq5jALBJtIuTShWGCjDQE9TvwSjSG
         zOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730018; x=1798334818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=GotPbPiqfKOXJ+9Ir4nUzuWEXluWx2Rqg+sEbcmlW3VhrJL7bhHUuOSGSDHqAxxYrm
         Fmp5FxX00+90e/NOTMOByXeFLz0oaje/vCZUbX9U3VkCYUcXYH67kyj0ZlAbng6NLEUu
         DrS4MwWBWF7CSbNgFZ5kypxuaoYKc6yKnhuyEhHGk5kDXigt1T3LcrIzwEVHm5TI2iGj
         ycYiSTcKq1PaB6asOzFnC7F+oLLf4LvnQF76qQd1APu7ZozdqtDkEfe9xC286y64x7RH
         +hEE42Y9Z2M9BggaqSwaS/nefhAADH6JxaNMmiAEEwm+ffkEXgJb2dWmOuIdwBnU7Ct5
         o+3g==
X-Forwarded-Encrypted: i=1; AL+hErEX4HGZ0fXZJQUVHEiNuL/blPieRorRUVduIM4XEJnV5f1Fb95HyfVugD17lgkhYEN2+coP0JFlC3ksPlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4erH5EH8pKlHi0FYC43OVf9oLK7N5ctwfsl69P7g1gBE68sei
	2IYDc3gbZZnMf8KkZLuw6Cd8Prme0RZGaS/6ffkM7y0lHkVgqV9j0dyz
X-Gm-Gg: AZFdTZcp1DlHO/mWGrEydMh3t34WKZyGp2KaVzsM1oGfjnfiIphKPYLNcwcWL+xhN9U
	g0BLa5UodFqvJCeuN3XemBs++dJnBIJOX6HG13rgB5hsOz8b4EiEgOhCRAaiZFIzf5rSZvJ6neX
	DV0w1+2Cd46MdXS0cfQ6G8Cwu51jxjwpElYabTgVUYQ0wbWs7BXuEKkDfzPRp/JLGQQkCQ1fMnY
	fu3yomIE8uYk/IdDYsjcIUmrH5o36d5sJP20j/YP/RjutIKQlxex5plx5HlcAvh0ZcQiphD/gJI
	olfL61sG3Dj+7S4MUQyaL+u0NTqdoS4VOhvuf7z93fvzzXIps/UcxN8LV2Bx4j2OQY3F9o+m+gN
	GLPVMaSIDn4lklAVyUF8XrZtiAeW0UjUdFKXa5c4+NFWRip5CcyzBC5PE9Woz+hXpnsNG93TZ1K
	CcC49Fn8yeJt4O75gcfVsgI6lr7n00xTSu3vsHAklQdQPuA4MnDhw4FwQBnoXD+VkJhbO8Nibye
	P6Dv6LIjxKiOtupfBiyqvYOCvJOFs01B2EUPdB6KgiZmtywiYGdO/o+cHoBFbOaJhlVOHI+9w0B
	VTR7T/Pfh7kACFqPHDfEbN0mB4jgm5AwXmVZIOS0KindMpLsQS2Tduiyacw6qiEQWiPxqKCA8oD
	ElB5KmJzORkC/0U11XRhxHlxRNF/oTwn5FgRjnXNs3wE9yejqPld1b/pq+Z99/UzmCb0D5ia3Er
	Uhs7nvPjGfEOcuGAeY0UAlL1aLNu0H1Np03K8qTrNUq3JeC5i2kiiqXsR73ZBYlf8qp88+6VKVY
	pSp
X-Received: by 2002:a05:6820:1898:b0:729:2561:d6e8 with SMTP id 006d021491bc7-72ecb2e8ae9mr1853300eaf.88.1797730017737;
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:12 -0700
Subject: [PATCH v6 03/16] dmaengine: sun6i: handle the last partial
 interrupt bank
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-3-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Share the register dump's rounded-up bank count with the interrupt
handler. Stop processing the last bank at num_pchans so unused status
bits cannot index past the physical channel array. Use the configured
bank size for both limits and the physical channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 6fc3a587d622..14daf3662aab 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -247,6 +247,11 @@ to_sun6i_desc(struct dma_async_tx_descriptor *tx)
 	return container_of(tx, struct sun6i_desc, vd.tx);
 }
 
+static u32 sun6i_dma_irq_banks(const struct sun6i_dma_dev *sdev)
+{
+	return DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg);
+}
+
 static u32 sun6i_read_irq_en(struct sun6i_dma_dev *sdev, u32 irq_reg)
 {
 	return readl(sdev->base + irq_reg * sdev->cfg->irq_stride + sdev->cfg->irq_en_offset);
@@ -269,9 +274,10 @@ static void sun6i_write_irq_stat(struct sun6i_dma_dev *sdev, u32 irq_reg, u32 st
 
 static inline void sun6i_dma_dump_com_regs(struct sun6i_dma_dev *sdev)
 {
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	int i;
 
-	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg); i++) {
+	for (i = 0; i < banks; i++) {
 		dev_dbg(sdev->slave.dev, "Common register:\n"
 			"chan num %d\n"
 			"\tmask(%04x): 0x%08x\n"
@@ -589,12 +595,14 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +612,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

