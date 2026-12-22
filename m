Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947406;
	b=TTelb7ocnY38yiZzUy57HVSXafK6NAOTUlxixtatr2lCuObHXsrfeHngdqyF/MSS8pGu
	 o5zqpKLkwWSbyMnzrq5nvG3eNRuL1bQW6zT/74swYHiDRMfVzIiwifbpbvcsNxp9wFGAj
	 C9y9gGnqsVU+mBW6DT5tlNclYsTYLY0HADEo5wKgZWWYgdfyyxqdpjBGg4KhDvY3LqF8x
	 vSwLgiUsAcR+qT1jfPIiF+/uWtr2r50+Es+9riUzin+dNcWRAw1rMea0t0GqzdcCgusuo
	 vPyV+D5LUhMvB5uReP+5gqxVayLQWNzRR/rHLPp+M9mpZFQSu/0gPwZ6O75A7kjhoqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
	b=iOVqN3wF6myf7xXH9UQt2fv5r/PSKCqOJMfaL9Dddz+v2KaoJs8ODUlIb4RdywygXyyz
	 3IcsnkwqwCN+2BsikJVRRXTXiCSwoL9LF9KFwqc3Gyi10kEyN2QqsN1wC2ARSkZbKN26g
	 +QWdupcyIQFFkggJn+pXIs2f/AOBOhWwal7vWV2pEVQkc6eTQP2GExZz5PDOgEm/Gfm7m
	 ymuMAf3orSr6+f4tk1x7lyQ3qEaLGNbtIMiHLeAaEg2K6v7UenGHX5vb2wqVnhb3WKoci
	 0jfSuDby6ahfhwaWv5QI7JqfbT5ska6ojfVRvRWQszJF2HKH5oRdB1JwW7f+2Z+gH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy7SclWB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6178E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6178E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy7SclWB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso7857275e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947405; x=1798552205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
        b=Vy7SclWByx96b4Haynmq3NfCStwQFYIFxblV69s3Pk69NXG+sF/8ZyCUPA8Naat55+
         LZ7UMggPGY0apnCPx8QzrY9vHAbSsNOuWLE5yPdcYsQCIutV8it021BQ4EyeQdcagSkP
         DSYhUAvj3PNdY5pT7KvKYD25/QPIv5c042F9SBCIscwGyFaVFUMPhOcoMs4XKKf7tKI9
         11M2BO68Is2qLNnSnGMSXakiCZJUuMAxq9wV2nlX2Yal1yajj8vK9xvNbDAwvQILLYjo
         PRSWGbobepKVFe6hIU2cSuX/1RrYzWRzX6tQbK0YJwiChMSmR+8ddrGKo7KaiaMaioHy
         f1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947405; x=1798552205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
        b=ix0RoZkL3TIzpKt0L9hIBBZl4pTJubzyfRJo63Ee6rkmFvr4XhCbeIY56E40B1uANA
         4btg2udWDG+ZbBVzzjpNg172P9wDxxdlPhBy6gKFnwLxNYDy41AZt5QwUsomoB9piING
         fv5TGWtfZr5TufaJAskJPUtAR2TMjLjPJlWe57oInwyk4uNMx1/PeuR6t87RO0NPVDxv
         vWiDvGW0bdLrw5t5bn+qmQCa7PTNvL2iaBqRKSFuHV2k+K7O1Yvw/PW4ANFlJcIt62/J
         kLWAEkOWG8oee4Gd7CsP8Z2PRZ2m+ZIOrmoxISyr4/hMeMHtonTTtBKvOnk0ps7AXMjC
         SjkQ==
X-Forwarded-Encrypted: i=1; AL+hErHVZKiUFS3DCuktM5Isjvcnp6Uh/WEIr7YPhqjXTbFenQ6mnObx1QdYIimPfLfY8K2mc12GRi+dG6z7U30=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUDhZdUNt+EyR6DhHlUKhVJPreNGXAZYQ7dN5c6oOHMLjm/xbN
	/szvKL1tXSGESpwn1c4/W0tFHhIsGAJUMYpJ6QlAN/IEtg34JyG91/Oe
X-Gm-Gg: AZFdTZcKaUbf7KPKLE+sBu0HO2pfbODJiaPpKedIlm4MrAMRztW9nNOsKWrwWK++OHP
	NdhdPBq7J6lCraSLyk6L/XyBCcd87EmtvU+tzYQOCEvq3LhGNUU1KVILL5BIUO9q16MCcyhea3J
	CMRFw1PSJkmIvyjRXRHkq11t55MM0tJj5JGtkrxkWxmoljaxei0gKJnY0QKwxSLHgdreoaX8mCA
	oGljtM34k+41i7TpROtRmMaYyKWDQ5T9EB+1//9VPn4cBgyZlb4bmCR+jTCYLJFShprzqN8D6nl
	yXFXYCOVcrFhCUmhojruuxnK+jRwR+lpkpWZweZPm7y5IvLCNqqgpxT8UpGK7VycKASy/3v7Mx3
	AZ/u7Tluf+lrOuKuTFXp+spwcPwG3vZMnnNB97mP72Q5u9qFvGa7GZl/+yAg7CBSYkfmTZrwYl4
	9bdHbyCRfIfuyZFn50Yuqdgua1bKc1f8vJlyws8aDZQxVVeyx10yzyfdjLdOjCxW5trVm3nlEha
	28IRlOD4Y3uGg3SwneGRdgRPUT7KNPnEsfWCrtp6x+Vz6R6AXMRfknQC0r6RiHQHFNQaqhNV78B
	t6qqcJg7qem17A8noIiOp9FK596tfuuXKoE771rk57qdzfJYTeUuM4QyYQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id 5b1f17b1804b1-4bdcf85ebc3mr39609595e9.4.1797947404659;
        Tue, 22 Dec 2026 05:50:04 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm24657762f8f.16.2026.12.22.05.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:50:03 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
Date: Tue, 22 Dec 2026 14:49:59 +0100
Message-Id: <20261222134959.2148853-1-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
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

put_utf16() stores the result of __cpu_to_le16()/__cpu_to_be16()
into a wchar_t, which is a plain integer type, so sparse reports:

  fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)

Add __force casts to document that the wire-endian value is
intentionally stored in a wchar_t. No functional change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---

This complements the get_utf16() annotation sent earlier:
https://lore.kernel.org/r/20251112083324.60209-1-HsuehBo@126.com

 fs/nls/nls_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index a5c3a9f1b8dc..29e3abaec0fc 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = __cpu_to_le16(c);
+		*s = (__force wchar_t)__cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = __cpu_to_be16(c);
+		*s = (__force wchar_t)__cpu_to_be16(c);
 		break;
 	}
 }
-- 
2.34.1

