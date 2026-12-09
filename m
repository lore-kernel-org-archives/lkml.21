Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835661;
	b=2LyghG9KcemR2BbBCU7faAb3InDTlIyLnEVKHamMeOeL2xiMz5Rm7J+VNX0ARFTK7akt
	 DtX8jWnAj5iI0rOfj6F+lVIde5uSKL44/dojyLv/85+ds9oj59RNMpRvfutooI8evIBLB
	 jQUD/kj5UFxCRKHLJTJIvpsUn3YmVYyYlKjscJF/E+/YpxCYQ4DNYpWXXsKFwI0lFXId7
	 /N90qOSznoxOPLXxUhw+IUGaQ2WVDSrD5iHwLgQj5bxcVcbixTZgH7EdPzzcgKd5Jqh/7
	 xyL6g062Ww8OYd7jfeHRPW//S+OKrSMnWlSMQPSWd2aCum+yRbxiQVv7ryI6qg1e5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
	b=z4+GnW4qXaZrz9+jIJWDS0kn71ZoRAlvJBAw3z4ZFb1oU4NT947jBYtGUQvV4m9wggi0
	 1GYTwmZkkxG7d70wNglQSeFHQuBk+9NBWoq9HN3lIoRRD2Q321Noe6MJNE6TMc1rLjT/r
	 o07oYTJFKM1t75jY4sLRsWnsREyY+nLMO5m+EUF1Lq+PK/gyVL+o0JH9B+d3OqV1I2ous
	 F0hdAIDgOH0Qe5Y1cKTUl/+LnoOH0zB/5sU4MgYoK9L7yhY5ir0o8voqJhcgYKGr9lOfn
	 WrLpu+7P7QuLjgiewicrZ00rpL91DFEYUeiSCO77bF7GOqGG3PKSVeMXcGK8XSNeCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXg4ZmKT;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8164B606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8164B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXg4ZmKT
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so491202b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835658; x=1797440458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=PXg4ZmKTt3h096NjE0ApXTn48T+2qMKWYLacTNjT4zU62hoq+oQS8/xAiB3QH6YDHP
         K6N/qe/T8uv4wZfw28zxTY4KselDHlw5XdsgImcYbfVOuRCb+IYQLOQ8PF1efHioVkV3
         nbyXlZbp+WBEe98zmj/CyGAjaOmJX2giVKRrR4zAgEEDPS0DOS0OXtXifz7GnkwP2EEU
         Kpe+fCO7MmOXiY3J/+3R7t706ubPyCQZwDxnibkeUkFYlqFUs2cpfT7qO1qhpPy4v37j
         9eXE7Ih1celSTch3hhDlDaNpV0kQF2z3ydvCFscqBr3fCztHl8ExLwff3h4tjFheCl/9
         vOhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835658; x=1797440458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=PHStOu3GMLxHk373EfyBwfhyAgRGlX1UbV5/b/xVI2K7L7kGZAyxGqzHftYA8J0twm
         rnnA3oJsRR4Hm9taIole0MYg6+S3gcaIY1GZsg6f2/jofmFqt3xVBT5xcvMW1ZpAXDLL
         d2toZlsUuJ9mIycYv8D3p7Qs81RUVY044Cp56k5VUdqIBqDimdY53QG1tz0203tpSsVT
         ec6wMoSf0niwIZg08eF7g+GiVIbN3HngHe7u6QWdPQRcTM2OqZIGK2qSzNKdMIOvM+9E
         13c0odjNOWei23fZoAFgVKXFsQDdqoj48ia2q/IocCnPRkpkcOrwNxscKxOhGRM9OWUk
         sJhQ==
X-Forwarded-Encrypted: i=1; AL+hErFCzoTDWWM+8C9R0veqtcsNTfoPrxfTamq9kHhAQqPLZFfPQUfFM9TZAZIfklYK1EyK1W7V8ifMAnc+RZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXoioefd6PO14cddt8ZENgdumagwwh4zveUP7DkTw4ADWVohyk
	qpY9TI5pw5l/MEcIGyk3V4h35qKHXwFI1gqV7ExOkxwrzuGi3fL9+meB
X-Gm-Gg: AZFdTZfDbn2vFVhxGK7G3Z0Ib/IdK/MF33euVV2iuvLWcTmrBkJ7Uqxj913nk/RF9Fs
	YJy0PLujEGGiA1yvb9m3qAPfkWpri9WilJYWNHk/W3Qp/DHjqVY2mODlMByfQUCV5fzEA84FTxw
	ItoYflGECF+q5Q2pIueJZjWHtsw2aMEs6/uiD83yy4NkGOWkROJ+fW1PDnQmnm8eeEt8XtCArhW
	ENe3gcs2Nk4hfqpUBFRbaaHd7v00tWRYpyCO9leQ25Fvz3GScmZQu3O8b6wWzdCB4SqZ1vzVRtL
	ZDBHklJYrLxxR/JH8NrbJ0J6s5V52xDRgRQUryLfnCXhQ+6KtuaWmFUmuibM51oTZku6UhoIPNf
	jLuUu2CVxGLpXSZx/rfOnw1wjK+9cDDWrfP+sjgDheGFjcckHVyudPG7+vz2aJdyMNGhlScpza9
	cxpXQPzh9jQ+kZ3XfqRo7SEhi0NkCFXcM2odmO3UWa1KvGWaTowTGTDEwWWRmd3u4Zz3BgBYYGM
	XENozunM+97HB1kkrsGUUjP6A2XTjDmLjv5kuwFvS8nFP+pnjKTNKkrCsaWjjEMMyf+x7nkk9rH
	k7MpnS0rHJCNaxa9yux3nFSYqcjudg==
X-Received: by 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr3743133a91.5.1796835656858;
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d297c9fsm49991a91.15.2026.12.09.09.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
Date: Wed,  9 Dec 2026 23:59:42 +0700
Message-ID: <20261209165942.245898-1-woradorn.laon@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..2404f5c9b106 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -127,10 +127,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
-- 
2.53.0

