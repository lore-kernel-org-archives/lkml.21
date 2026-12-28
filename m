Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491691;
	b=NJPPBQ7pQk1hMAqH4SrHTC86tyemTRQInSz0F4snqpeF/hdVJgNASFbqSpEj9ViMWtPA
	 yztR/weUkFyha9KxFt1CLclMAUtr49yzKAmZjlFhaRrVoYO0UPs7daOBj9az/YTqZ8gSB
	 g51DS4g0SbvcyEI7U/mQkf3UfDCsQCdnvHhII3l7UDK53qImdtpQsy7WqCunmrL4nbQ/n
	 +iq54MeCzi3dw0eDO+/fK0fQQxLvLUdKzCUqBN+1HUMtfs+Do1LYhIiyOLKChxkT3Znx5
	 0KJtRPtMGS2AOzhpIF5hsaUTEky84zkZipSAAE+qIT6DqWwnT5i4Z9S4zKxDdHt6rBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=ZcjzV41Yh5pmb5FYkvQxX1oo8dHvE5IdQsU4EE/PYmX3MdJ0PDLkohHzWZ+4xUfzm9OE
	 IT2r1zui192W05treglwl/M++xjl/BUDXa5jx+eCuIrLTK00wV2AGNcadpBKIwuHK1trZ
	 w2aCuzlXwqcIcgyV/kLdElhy/y1mwIbIVla182vAZAK8XtB908lTEyVEuBU4w8MLheBlE
	 qlxNHM8ecL5kDcGlmDzRdVGZz4ueBghBYFyWCmWA+dAuFGPPjRAbFiyG/2Q6rpzuqIha4
	 2d2Zd+3Vv3XgZkA+6NQUvBF89otJHByGZ74AbkQlLnLpoQRv2bnMu0mlKTTJqFMLJ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BKd27V//";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B31606A696
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B31606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKd27V//
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso3272214eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491690; x=1799096490; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=BKd27V//7PqEGKt0MewJ+GjUM9J2lKR5JGa/H4rgvDoRgLa/1koKilYANxv+Yw52/1
         2XQrhR1GZrh6hSoi5gABFVfusEKp9I68e4xEQRPl70v+ir6eAZ3OG5Jp3QFopcDfTzQY
         5q/2z3HrB07gtbt7jpLPGNCXbE7+kMcKsm+bKs3z1VlhkNoUvVAd99/G+HngQN2IG7T2
         WCDUqEnS92uq8pvRwCw4e0+GBAWzT1OpFWXvvlVYqxJdWACWQYTy7vdEIlS67fJewDNy
         Dou3KG2ymseG2dHcXEVhaHIpexqXvMxSPI5Y6nEKMpdzQL4myxU3kkeBVN6YYGr9HE0Z
         dI3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491690; x=1799096490;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=MRZ2QpKtDZxOP2J2AMg9WOJO0po+ofF3lke0OO6ntFCKKBVvD5C17hQ4SRgYAbcVJL
         HSqx1I6ooxs/fulq30KqaZ2MyfHadII2CZCuC0B6vGuOyMdN69mt533ShT4mOolraMrM
         FDTyJvcjY9VVcpHeCIBRktnHhBjtjjcfnyzQIH4lzkh9Nfvs/rZy86lcnnfCsoSLgM1h
         c+QPXINLq/WR6lvnubmvzScj5XKWMFZcwqyHLcPl+NrIw1BedGqNj6MsRk53VlvrA8A9
         7szk1oZvm9qwBJRoxE14jyzZukz70fMF3roSDxRyw+TQo7uat1jKcXL1DzBzSHYKb2Uu
         s5TA==
X-Forwarded-Encrypted: i=1; AL+hErEtYSnJq/6GaSiWB/mfoEphbB0ZWlsWUAMyzQonhdjiIPCP61uQMlccXXoN2vKNOyLweELppK0u8NUh/Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyGPweZcPO7uurkPoxx9BEbf7YWFODBcKDm57E66Ijbr2djIz6
	FoR9dMS2V1/PoRBx4V7gkIRwxUl0mwzjP2eD/ISMy9O8wWwvIbHADKyY
X-Gm-Gg: AZFdTZeba6k9ZiWsWhUMf2mVixWkiFsNWTI45slQD6qaABLp1ndk3sWXhnYm76V0Xi6
	2o7gnqqH/u9aE7qVskze6t9XjF5/ACpLhFBwxuxu5foahr6eGIHhHEvbdE5wyedr8JvH4QbXuFq
	U5QYL1ZJ9h9ICvosuUY0FZNkuv1q7McueebWglCbpxgk9WVmJLnRGi8W6O1V86Rc7Xm9T4Kia8s
	flo8XCqVm9UUfYpFYzLxtjH95oEvtj2hFThkL0ZOgZW6ocqULfNiWC9OpoQ+pPqV53Vmx0CFJ5U
	rVC6vZ3dm70CNRxkRQHW55vkOy5kBytdOPmSYKJ014XJuW4tG/7unh7X2o4rtfluQu56cTQBpvA
	k97uy5rz4Oe5CUanQf6N74hYOLs0CJA8LOaxy3Q+0hniGG1xTeGcs4IDHfScDSXS0w690uTeQID
	kJEhLhBDWG9e2SPieD2BbarPBAcndpU72S+gifU3vHm8PUwe5xrsulE5le0DrSfplY6QC+pXlNk
	mB9jB8miiweaUBtFmlPWnOoDpb+cevdU8hfWafFTDBi3FZEbC4L0N00CyQrjOKm6yqqPasbHmQ6
	oDoO3UGBew++W4ijTYIhNt/5M9Xan/sDQ8SehWi6VFianJW2SRcYMO8C94wlWeyvFcTJlp9pswN
	SXp9T8uKcGW1w/dg7sCgvL9nW1r+I4JNPfP6yVkVqZilfI/LeBcGJShekzZ5yF1pIt6e7YZq+jb
	41qca8lsCB6+k4uNXhPSjv5a5i/zqwkCYm0M6UXpjt1x8slQutwJx8a/kPtJVaW9tM72UJewDPu
	lsZ
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr15722003eaf.74.1798491690157;
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:00 -0700
Subject: [PATCH v6 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-4-1d58e487b30a@gmail.com>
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

