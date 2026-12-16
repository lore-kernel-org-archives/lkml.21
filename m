Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420905;
	b=XEBuJnm6x1Ls5eLMh1m/nw78r7meZJ8yHu42FymUVtiGEgI5483cy+4bCnlKbXsyZwe7
	 UgdqdQKfUeIiyIUa5NLoYuFVA0/lu1SK+A+ooZ1pfhpvEeIQDP/yzhUBSAaHwm0rqLoPR
	 fCBkpiLDuu14cZaiAUn5DK1vKxnv22VbGtrC29vdCZPQk8EcTzIuBeB1ZFARttKOUQ5ip
	 Q6UJNGoeo6SlmMFVFCJJ4ZgcKNzwFv/hFA5g4DsfTKxx6i2IV3zHk2E1d0MO6QWlirOex
	 0ng/os7giSLGiwBzsZ0IfiHYpP4+wdfbA3NuRLEc6Fd+qcdxrcr1gyZn0yF2RJMPp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
	b=qsl5pSOiQor70GIDorFpnCK2tnL+2lmm621i0Z8Z0vllKsfeHP4fqoE8Xy/uDSnDw1Ng
	 17FOo2ZM5vphA3VQiV5cI2uC4Ofb2QeqL1AT3Z4MwCKC2fLz25QVuQpDPoCkxlVCfUMxn
	 MqgipTPqGMAw8F2sncXw6Vj6/OiT/KhUnOYkoEJFpOzfa+/AeI5zbNqqpPl6HvJdSFE4R
	 OSecrGgzbc0piVLVbitKFh3/ozoFeJX7eJ9/QKQAPvURsuVEpoGcQnwcaK4fHNGRjdC8S
	 OeOazjPXQRrFjJrnwpGvZGkbIfzMg1/aBo+MdhDJpQ3rtA54jqnFriuRYHuNAJuUQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBjkeMyG;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCDD606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCDD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBjkeMyG
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f533bc59c2so1093135ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420905; x=1798025705; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=JBjkeMyGxpgM6Jf5cP1GRqRV6ufpXXq4iDA3g1+JZ4qIlaSZlo28ynIxpVfV06S4ie
         fsPaPUlTRoQdWv87iAShAKZh0QQARVspdTF9qERemEleuyIONJfuE9TtlSbAZ6HtbioY
         J75TVKzk0/tECMCvtKD+gzcDvDtwOpig+2tpOPp4TAwcTwaTDWvQfJnfAXQfz3xDCQrT
         xDk7htoQppPiAl+gtWurcAN7sIOOoVlnl4HZtvUBpo41ghRBcUtJbRl9g4CyDA1omgnl
         VASIQ1C0KxaroHyMM7izPYnvHypVGKTOyqWQy5ar2Qjmh/qds5TSZuyZ4CYpUS40WX4F
         qS+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420905; x=1798025705;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=VnQPvel0iAVr8WdFvPv/GYPShYaJYsiZemiBrV+XdtymI6QunQpCPsTLH4NGwroEyC
         ULbFghGF5ofK3lZLOeeDzjWd73zNK68lHKOAWn5305V3q65+3jk3O3xt6roaIqnvwTLd
         4VKEoFNSuYOHXo+o6gT1lPDctQV8cHUdqTPCQHXvpddCHn7l8MV9z4s//wGooO+2rDEk
         071105EqnX8RQ2yWwqYZLGkQiPmDTSxkazxcfAHHNew8/6rHXpDeMX9d1Yj5kfIAkLtC
         A2b6grkpkAlh+nU6pId8Kw0/K2iEWX6qQVLbS1vD/6c1LuqBkM4iZSGpvffitToA5Ae1
         2vgA==
X-Forwarded-Encrypted: i=1; AL+hErH63yRPTHXkJVYRyUI9GqSMhfdnRJtBenccNPoXIWCXMHjXKfoea+9Bw9cljYZyfi2j6Uow0gnzNVNfer4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuPGdu/81B/fhvfWNICg6vhCfOlOcZt4KqtQApoMKbg6yd8rXY
	q3oycOlwRSskSBZwg014YpQwZ5uBHc268yy2tc/W4HHATcrZlQro3ByR
X-Gm-Gg: AZFdTZdGuHKwIaEKmuoB5zAlQz8fcQcwl+fOjbNfXyilue+xXd+y/rjvuIvQWGAZKXv
	YRl/TxFtGsBt4Zrjqnd76SaC9ewlar3FG+PAoMCFYFN3k5W+UOQv1qnwBELh9A+3YZKfdPoIbx3
	3PrJSBvUQHp1z6dtrP511HWlisf2kDKA2eH4JAgC3ZHe7YrHGNEMC0HifzU2I/l6FQLaDq3bQQl
	h0bOiHtl2Zkzu87jyf7pc2e76txI5l9ngsVmuUhR5Mux8ZIBm/YkLZmEFZvwlxovISXO5AZNmNn
	7UxjTsJQ9d2nKWv6PrOjMy0Gxi3PK5SxEetllatWzbmmjYf0E/390VGQKzEGO8FXVjp616s7Tlk
	PKh37lfInaqgNbLMKqW2ot3RXGVdlxC2fzp2KBJ3m1MInak6Hs0aAuHIPiUnJhNKz68ZpigyxFd
	mjzeUL23K3bn5ZIO6EuO8GiI+t9GXxFD3DYO0tYCkMU2DXnkUpbLQ7BlT/z9pC8QpQF5et/5WaZ
	OV7+lFvN4TFCi2t1+v8sapSH17TAhrWNM177U9CYTnB0GQ2HZXXmwrX1LTcENl3rfKbn55pfFaY
	AcVHRu5N2yHuz/K5HrOIs05Fu/hBU6D0ach4eXvlpcWIRdLqfPcsX6s=
X-Received: by 2002:a17:903:1aaf:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f51f2945f4mr19061415ad.32.1797420904826;
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:26 +0700
Subject: [PATCH 2/4] crypto: sun8i-ce - fix comments for struct ce_variant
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
Message-Id: <20261216-hmac-v1-2-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=1184;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=PG/VzRlpAf4gJrKOo+PqgJ74H0zW0IohUP/kSF90a64=;
 b=ZIhMjycTDg4f0l0IjfPZvUM+OTUWvCawBTkxvpMJWMOuUbtOwG246Gc7pbnRucUjLZvZBNeux
 zKp2EsuURXjCDXKmpQx54Pymk1cLqHY8WL/YpQ8g6tJdGnDN1bQnpFt
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 60fdba963023..349d0736e0e3 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -128,10 +128,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register

-- 
2.53.0

