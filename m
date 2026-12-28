Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491690;
	b=iJH7gtftWYDI4q9K+wB8UQk6eTL/9bOWhjtQDMd+0OfVQYHjkZ/ru5PZut/5gPrxJMFD
	 KGozeD5AAUQpS4FGTvFVgxo2N5NgLiz+dkeIXwGQRzQGTtW8zLyDSnENEGApm+tsEEOjs
	 YS6muyZ2aKbc6wCOTn9cyYySGhu7rnHLS+zut9fn1miLbHxaKbiJJJ++hb/ks4d6dOMqc
	 5NFqfglQ7mmVXQsgkqN8U3aQbPF7aB+bRCe2dtKyLOeDMgq1MefgD9DRx9fkBnjGNTflf
	 SwbuCzixQ1BeCsC1Ib/74dlV9FO+5hZwuNzUUrakZzySYRLkaepC4g/SW8VPuFBrDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=V7oQBckf4K/OtGOVMkPCOuk4v/JDlRmaJVwWZDmk0SO6L0Ro2CbvoT6DEUsYtk2U3UA8
	 +bojWmTIXno1bce2jMYVAqkd6/Kaqpng0YnuRqYwE17O+TEkFNRvOzRcr1Y/Ayqd02w4/
	 zXjvoJqGArHVzaUW5ZyT9frwGXZHW2fFznuDkZ+IypyjPOFbVGm6N5XiVhXLqQVg9TXkF
	 PVI2T7yf26NCfFwWqdo746pXZI/j/0pm+LdghF9T4UojqxGWtVd1WyDY1Ir41gY9hIniA
	 Ou3affE7PeGJ4GG+qgAkoji1zAtWkKAc8H7wi2ntx+ehhmUe6LY1KtiPakaqjSgdMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZOZpSbZ;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63164606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63164606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZOZpSbZ
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-7255d0d41ccso2920950eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491688; x=1799096488; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=uZOZpSbZDOv3E0PZNpsVkDSKi6OmNr9gx+Qsu2btegGXDotkoGM/xsVJSHFaDlwtG2
         oC7xlfUS1x05HpnS/kn9bzE3jOJMbmg/ZKHF/Mzfuw3GerlcA8VgjiEM9xeVx1T+6FsN
         4rN86sDDPB5XmGZ3kVrif7rYSL6FpoUy88yARFcbwlLxiSWzThfWngdjBDUAPo0kWYPi
         Y22L1vwy5GAgUEl5xVFsNz1KgFj9gL7brPXRREI0s1cFpyR+4Arzu/xJ+sYjcpYBhdKu
         Jq1uGQAQLoZbziPaHgSAweMsmiJo42IKCd0g4Pf6DhQ2XuxCeyVblWc1VBvm1Wj+sj9p
         xi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491688; x=1799096488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=G0vpDIgVZuSBvVLvH+psTFgNzRrMrIY+kR4/E8w5vHWtVjIkTXA7FwmRjg/2RXF6oF
         uG93C0iZYbSDv9mKh8DmKTRyhFQ4SRjG6S9+A/HxxYOOLWkIC6IJOPyo2OAYtfTj+8i1
         /1cjNyWAr+2Y3Ukqo7KXMGDPTsQceuXWqUpCi3WHv4N5GEO18Bq5aW9aRspUom1qbGS9
         WXjWS184fTNnqhyEP1agrq9rjI0+Y1y1nxxRXwtQ9b/HsPvlwA4DEzWIFGAT65IYF4FC
         /zVBUwFIflzouFvCyXR6LoJZ2IsxAHXx9qhlUtzrhUkjLDcq603ibvtObPubzsHjczJd
         18pA==
X-Forwarded-Encrypted: i=1; AL+hErEvNaarnOsK913R98qFwm7bWJUTEvenejeq2JfzbloNAVj8SgIH8S0XF77h9xhpi9PqCWEoVoy/SWd2otE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG8tQMjCeV4grZiPhEOGRO2tYs5PdSyx3+tUnEg5mU5G/zy/lY
	75miR0xoBrBLUxs9XSv3TNMadSyw4qrmDcKKY6SfjW7pppNrYu4TgyI1
X-Gm-Gg: AZFdTZcUgh4C2ZZIQB7G8UAEcW1456auU9IeObj1SayJzSuyZVBvuSzO6/LpyjZHWYj
	jA9hgWpO/J1WKUs/pM6+nr02oPtBArHWF8eInxYXFKOgyTjHoc1occfG727kOHMJ9VLHzP5FDnP
	umvpCgZie9rtoF7XfVjA0U7v4r+4qh9YhwzeuazM2ZQWOqmdQI4vEO7bM5lIU7lj/jjpVwrNFKy
	gZB36fIeGPZwSRYJTRrc1eEh0cttNry6PckU6eiG9BFtwLUaffunczPL4AYWYIWJZtiiE9N1sL3
	hDP91gzRPjCWlc8XfcF+epDh02fVJGBU5VhCmu5qlNxHpEaovaRPOwaPneWsRDV0qW0CaubB6Ek
	rn5t3aOHutPKoosI3tmapCEMZT7AEwiAHVG1TbZAD1gntRCUBQ5GSpFynMKlXoRghy1v8NEiyWc
	KM4INtxj5kk7aabKuhD7jwznFARhTkV2ekBUQP1IaN6HjMyaA6CFZ7Nwt+kyBpIRs3Ubz1n0KWQ
	TX9QK6UxL9eG1W+ivsaIida5k/jjnKMezBP2wEm5Zq9XW3l3GVxH56WqPnlQB98TMLH2G+SRaQA
	5BLb0/nzuagGRHPO46m9Cr5a6pMqlDFMWFW+7mVUFcVfeH8rhkOuSL1ii2Fy81bZoB/lBLskN3w
	VydobWrrc/o2IIR7JcBek143BClr7GZ8DKUZs4+tExzdbDkciZwi7Lc3DuEGc2fGbjBOvpLQ7KL
	W7YoahZVYYxXtpScyw2zciSi1Bb7dCQ7XQLBU46KzkalN5+Tnsw8Yxg27/cKgXDec2tC2Gg/nbc
	Pst
X-Received: by 2002:a05:6820:1384:b0:71b:d111:221a with SMTP id 006d021491bc7-73ac6866f49mr16547232eaf.60.1798491688256;
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:58 -0700
Subject: [PATCH v6 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-2-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0

