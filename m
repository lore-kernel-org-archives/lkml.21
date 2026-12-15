Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375356;
	b=bOfPR9CeEB783CeQis06xoZtiC32hCF9YbJe06Bf97swT5jgwcsTZIbGrV+Ptzu5734Q
	 gjKcvDza2RhKxG46957D79+2wRq9n/E0DH2qCwWDbLelksX4K2hwDxJqNW3MPGw0AeoVB
	 rosr1OkVapI+/pu38/Ihuk1ymZ6k+poXtKo7Wn212RYc3TKX9TVfl3c8+kWUIkw1HE/z9
	 SG/1MLb3al3BZJ+x+0RQt9gRcF1ohLeqZ77FAkY880BgDZT1tBXsOOi1xekS4+XTCdmX4
	 DvtQ1VBpBWt+qTyWGBdiJoqmpRXm4KCuzL7kn6XTF1bKb4wVCwA5wlKdoJGS+sINTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=GLARGuVN0ZxLgxt6oR3EfEvC7CMYEqVDeXMZe0vUhqchg7ZMHMXloDG++/wbjsZxU/YQ
	 lEjp3Our6RX6jh849KOtqFHby1DXqNIo3Lqfiq49HaKNQxJiPM/WIFm1PqEvG+rkwEovp
	 saMy1FROXQdFRm+rcx3l4P5yi1mH8KkNOrtYXu5CmlFTabnJ70VQnkOAaQX+ztzsQK1BJ
	 m2iPb5DuI9X+yMYN2bPV0Ira1bBU5qx0O8q5XQvjqYhP7nDG3pqwuU+HC7h8acW/ulm+f
	 3LZE0QdzV1+zq5rP8zl4jdvu8oKmduG5NHWwj4vyC5uyH/szrC/IqgxFcq/aCwle+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIlfUQV7;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D42606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D42606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIlfUQV7
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe639so823344b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375355; x=1797980155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=QIlfUQV7lNbMNDPBep6FsbrHrj+nQ29apFZx4rVwWn1YpxtWLDtjvbUasueihRcRs+
         TJraI7C9pF2Fu66HcwjDcd2sQRXGtHuvE8Mzaaohe0WyDOnQSYkE6zSX51sA7FA4QBHq
         ICRk+DySG37GCvVJf8iHtZNEV5xG5Y7h6yaLjWkA3q/nQnGRji/L6IYA/nmF0fNMjLjP
         vrocr308NDDC2C3ZKt5S83EbBhJ7xyFegdYR7AKvltbYzuKHALUfVItwoOCXW802LCfY
         N40+zKhj9l6YG0EHRzY1gdZvu7cYia7BxKd5FucCRAt/cSDf78BBQyEhi5absehFihBt
         D0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375355; x=1797980155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=nD53AXQ4WxpmFcQ7ZAQYzk0zeuLtWKq12eIi6PUrJ0N1uCB0PNOOoLMLdwHnm7ZfGo
         jNvjyIZtsfN8OU+3Pn4LLcIZnv6MDBt5D43p0WZnS66rnn75WMxc6WG5elT+HFgqN1rn
         f7ARnfeC1yOaeFqBxxXQRDr4hOFYENk7VcuHSJXOGVyhI41Y0dK0rueuhUaWz+zh4ThG
         XmEWddzT0AyTd6zR6Oi8GDTCMh+wSoGOAgJ2ahrzDTL3ks/52ISaTHocmpDlR7L+gV8R
         Y1wvckwTwMNB6nPDN7APhIwpj9l7/Gv4sueFbk2DNPltXxslND90MWC/pjB8oEtgtLK5
         Yo+Q==
X-Forwarded-Encrypted: i=1; AL+hErHQzzQiRkkvyD4dz8XOSUX6r//NkEMVUJ2kpVVZMTyDCFVyzKHNfBa8UEF/GzCs3+gnYlz8bYkn+tWQHnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpcjg5ZlWTKjgu3l/lRUs9bPESq3MgXEpKgUhlA/OR2AqA8Pwa
	XNxfEaxuAI5lMl/+rbsFsneNPM/v0RGpGg0V75PcrMuH2X53oroKHMF9
X-Gm-Gg: AZFdTZfGeoX3Vm/qCHP9l87C2YpOnZbJyFOv/EU8yy74NWsKVyPPZPu9nVV2F8UTOcs
	GO2Hi2gjtnbOr01ZWn5gvXGapZ3xerBxgqUsMETvrs7pxfYQClpcFdthrmu3cbjQCq7iXiYs3JG
	r96A8BzZUrYxRIAPrOnmLLROY82QE97MZSZmp2tNvMbJMrrHoyTvo4jzwXN92HV3bHEblJpPfQ5
	kH/ri5CB71tv2OuvgX9H2FElj6A5TQQHlcjiPUAU54P1DT6P1/8LXI/AS5jYs5vsqkjroC6sLSr
	VeRp1E1Nt4uHxUncyBUitX6BiYnV8GPn/BQoPgZWGabFRKlkVe3sY/3iw5kLqhLUuo6dFHGsOq9
	+Tz1ap6nqff6OCnpX3dZlMxzxLtemYv70Ryusxbqfww4Nxg9Zp9D5wJQxZi2cDcUcLQo291rPxk
	lypn9cdSV8HGA/LB+bV6K36bf82yc2iXaggUVCYfPVKSmMW7X1vvoUwINNMI3auCLKJrsA/Wy4i
	hS0wTnQbib7SsgNMsFyHMRnBrDDWcnOebh+wfueXTlXDkICqNPR/1gulo3Or7EL5s2yNRxs/8Cu
	SWplriri3PVipYHCFATGFLn8aZLdF76KPR+Cd34eee3ryqrMVs0/UfYKqpazBZLdYpGMy7KGgyd
	AS7+ST262LuRRsWxlCrCpR2jQ7qS97SjzCEW90er6ODQ5JAdgPavAOZFAXIRSetpWgcfoiAQ/gc
	n8qxCDTlXthegVWyAG5gZFtTbdA8zklCcVYEpfWqZbA3njUx/IWhLUS+u3IznZwh45LSecBpo+4
	JUZ+w==
X-Received: by 2002:a05:6808:1984:b0:571:dd6a:378f with SMTP id 5614622812f47-581f22887eemr1110881b6e.62.1797375354643;
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:43 -0700
Subject: [PATCH v4 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-4-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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

