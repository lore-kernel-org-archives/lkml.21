Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665002;
	b=GuL5Ww2FN9m6rxVke/jb0uS5tNg5xHRD8SkaLJkg1lgQS7oFBvIStjPTQjjZg29F4eEY
	 EzsaU9q86Z4mKiyFu4ZPoGFqlc8wXCivF2qnMEVJFcWydZn43J8ggdzESWEZp/G5LGEWd
	 U4vhXZ05jNzpgj/pfNxXgEL+CKXP7qlGplfn4SFDkySFqfgPb5TB/KmmQfmDBBu0+iY6r
	 FNAYJwCSzos1YLLZ1Lq9qOMwgSi9WfUY9M8+pbDFJXZd1zsuQWkZZIxzm+eBK30g7fCxP
	 bfurZGIQO83XMIqgIqV9jYCXUnhdi0a7EIhdsWFisDnm8vT7oPYxKk8nndxg8JOI8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=r8FUR4a/zb/x5diaYTjYfPJiVQRQawLtUIDUdRzxOb8IU+8iOLmUT8OmHlmoJFGpIsZ6
	 BjkE+fCMQcnYcygHiim2f5YV49raMJbI1Uf17JzEEU6PrHf//aayuE+ba6PXaTKlLPHz5
	 dxyqwZcaACL4Dbl+gJSWV8f3nl3kRICCaH3Ew7Z1xW+Y1I+c03ZUe2PoBTR0cyr4OO4xn
	 K/AR0yt8sqB5IR9giJBwx0UXebDdz5JOR8P4siBV7l6DB0rKOtMXgFaAVaufmj+tqeFMa
	 Q5tO1cvZ5bzDB+hBEspVJgz9OKzshZWeE6VzAm9ZDiqnVZd/ubdZUFen2OY2hfiwumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja3i9fhE;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7F0606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7F0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja3i9fhE
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86579a5c818so1636035a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665001; x=1798269801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ja3i9fhEi73hNx2pmHWWh1MoLlxWzeNF2CET0fkCacHIiIY6+cdYuPgX/67JvmwefM
         JvD8Sz5H9SjTDlxz56bj/CwrGfDb/48wz7U8TLmipaJ0+BnB1v4IdsST8/FvxbC9Zn4Y
         4t6lW0MGAMoEGSh844Dz/RsIaEhQXNpXRSQo7hgkzZ5aB2FPYvBf0NSFVZKChTnU8Lig
         M1LYLxCHJ9xFkv6FPUEFQVJkVxMk3XXBkKPL0f8z4ty36ReH2+ZBGgDF0eHM/y8sKbR5
         XejHqSrA1dZjEFUzI/YFVDukQ7XkVMQXrJQQWPCMQt0wW+XSf5sq+jb/oN9zzHT4ajmo
         QsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665001; x=1798269801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=S5nMpXHr6H4NtPxEiiBjanKg9l+hdIbGj31UnyFd///rK5ln0I08nnkkc5eoMseC4q
         Dkymc+sQIvdq0SO9jHEDNtV4OSvW8vTok/uI5sXh4VeZYDLT9w99jhZhZ2yL4xuOBvKc
         GJGgBA/dcn7lYREuidnS40HVuIbeXsmg+ZCCQIIs08qrzWTcnP6+QhOMTEwhz/lLLisy
         qD4izuPBhsmRbuLb+bc7oAf4FmThOubfLfLHeFEVNzvC17j3UrVUGakX3jQuL0jnWBrH
         PHFWSsMt8qTzV9sDRzHqemYmEHHe5e/AZyyk3MYWYysrXgbsmtXV1E+mKhvRAkuMTQxQ
         YVXg==
X-Forwarded-Encrypted: i=1; AL+hErFd2eUt476LuTkNwVQA4s5G/kDTkXeFXHwmxS/vRnS0tJO9dap5tyVIbrJEFBw1BEoBRo08ugqqrLl5/SU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEitfDfar4Z5vdSzG5fXjsucZXBakQ++vb+4tr+Ecqd3gXggXZ4
	qSechXo3objvTxIw0+TFAgKP2eHJoZNcHTeiUtLNnYCV8SuwNqi8hfsJ
X-Gm-Gg: AZFdTZc/4d2qxcATL8taVVsBXUiVZ4cIUttrufPFKY0u203iiCB2eH6dS9u903CpHXi
	lq8cbzZj1uAG4rPJwEeApBtrETRhaS3JF7l2BtVE6bN5F3EgkWSC7lAIelTqeWBKqfWJiDHskSj
	Es5hzkR5kdkTSySADKNN2d+R/p59TK3ac3MOCMO9mpyEqvyZGThioFNfcFJYIhWVkAn4EqHPgMP
	EriQsXY9MdWqWNDOkRdSm9jiFk6tZReocAR4ha69ZJuotahm9WlMLhM7f6beozERy1/spQ/5zMc
	vczgFfgw+rFyNEpr6OOKzJiLLupYM9QyFhSjqEVKvRA1B9poUYW7WKAlw1lQ0BbE2/R3MFShj5G
	BrxVVpnsa7vJB9X+F9scUXZdx7oblBMJ8arnk2hI+Jz2fM/Mef7wykLSqBVMuHsKM//i/gjAMkK
	IbnFiIbeL1yQfrCFsS0Ks5iDuJ8tX9N4iOas9Cwgat+s4US8KUC1n32oJWAVP1nWRWhKHid9dxl
	wKgalVRnYHcWYhF70vSBG1Th6x21x4gZv5YzWDwBJuCXXY76+En1ykqav6rtEl6n5JYORiXWw3D
	/awgwcgvsxakB1UTqOa9uRvYHLZ/TtrTbG208dSMUekMBUWSLvg3dlq7cFPPHH4LpTgy971zRCl
	2mcB8B9yyugoxA40LSko3LrEw82LiVyk8i3qAlTPkPQsI6zzLL+larFTZiqD/dZJJCungsK3m7U
	xM20Qi2SSprMykX3FfH+fzRL2KTquuCSNAlR5iZHehZl28dA7tBnAtu9elFc8npMIhPdpgywTnc
	Ns=
X-Received: by 2002:a05:6830:43a6:b0:864:acf6:4aa9 with SMTP id 46e09a7af769-8664e5c0030mr367913a34.5.1797665001597;
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:09 -0700
Subject: [PATCH v5 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-4-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When an audio client queries the position of a cyclic transfer,
tx_status() walks the remaining promises under the virtual channel
lock. The end-transfer interrupt handler needs the same lock to
program the next transfer, so a longer list can delay the restart.
The next patch extends this locking to half-transfer interrupts.

Cache the number of bytes from the start of each promise to the end
of the buffer when preparing the cyclic descriptor. In tx_status(),
use the first remaining promise's cached count, substituting the
hardware byte count for its full length only if it is active. This
avoids the list walk and accounts for a short final promise.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 94f17ad15ba6..390d9943434c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -206,6 +206,8 @@ struct sun4i_dma_promise {
 	dma_addr_t			src;
 	dma_addr_t			dst;
 	size_t				len;
+	/* Bytes from the start of this promise to the end of the buffer. */
+	size_t				cyclic_residue;
 	struct list_head		list;
 };
 
@@ -860,6 +862,7 @@ sun4i_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf, size_t len,
 			return NULL;
 		}
 		promise->cfg |= endpoints;
+		promise->cyclic_residue = len - offset;
 
 		/* Then add it to the contract */
 		list_add_tail(&promise->list, &contract->demands);
@@ -1049,7 +1052,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
-	struct sun4i_dma_promise *promise;
+	struct sun4i_dma_promise *first, *promise;
 	struct virt_dma_desc *vd;
 	unsigned long flags;
 	enum dma_status ret;
@@ -1065,19 +1068,22 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 		goto exit;
 	contract = to_sun4i_dma_contract(vd);
 
-	list_for_each_entry(promise, &contract->demands, list)
-		bytes += promise->len;
+	first = list_first_entry_or_null(&contract->demands,
+					 struct sun4i_dma_promise, list);
+	if (!first)
+		goto exit;
 
-	/*
-	 * The hardware is configured to return the remaining byte
-	 * quantity. If possible, replace the first listed element's
-	 * full size with the actual remaining amount
-	 */
-	promise = list_first_entry_or_null(&contract->demands,
-					   struct sun4i_dma_promise, list);
+	if (contract->is_cyclic) {
+		bytes = first->cyclic_residue;
+	} else {
+		list_for_each_entry(promise, &contract->demands, list)
+			bytes += promise->len;
+	}
+
+	/* The hardware byte count belongs only to the active promise. */
 	pchan = vchan->pchan;
-	if (promise && pchan && promise == vchan->processing) {
-		bytes -= promise->len;
+	if (pchan && first == vchan->processing) {
+		bytes -= first->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);
 		else

-- 
2.53.0

