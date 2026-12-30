Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634453;
	b=fMvG2gUMxeKocYWysrAZXabevK5Ffrsqy/Ou1DTwcDIzJeKcrNMNPi7er2lfUrzuCUZ+
	 z2DFs6H9C518DcIFX/LBSWPE76+qBJ6DnGrsg4+n0/WhO4V8ztPbe3t5+oP7xsn7oOhar
	 1Sp2kWms143hY3MQRPIHDGN6GWZSgpavf4dXek8QiVszM4tnb01neMZZWIVFW2qxl2+S3
	 dvMnNvN17RlO7TIku6t0VmX8FySCe+KTWa+0pH/i38M9dXjdzN6h/SMSLJYSTTDi6FqFb
	 Y8R7JcVENfV9kor9VndhLeXaSvqxm7BOE+be0qZPzZ8hjBNNw+Q04Y/kkq5sJWS3n1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MDUKq3FcjzbWhBRAsdL4QnVNUdm+RSZSfXx4jtAOUYk=;
	b=WeHUBpLR6AKBOFQKkHydimoLVqnHd9wR69n6ScrvOxdxZMpTHk4WShagEWPfCPn3u8Rn
	 AMjuMbfKTnYV/1wWSeaV12viZlo9CwmInJMjc6xJSZR7/V587G+KuwA9RGub17lPeGjoG
	 4fck4YQ+hZ8tdbpzRr3/SBBXzvz5Zt3/c3R4UcLJUG6yaz5HluU8OL0CsT0ryhrQeHzRk
	 vbTjBLWXhabmcwBhO6dw1d/Lj6xe0wdK8ITiEhUeITy0mQCbfzokd1Mpg6ZUcB1eQ32z+
	 bGTSFPjYI/OcFZAenVPaerQ42M+a47LttIXm5PPRIC5xzvY0HdI0DivkUs9ZVyNFdVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/X2LlaD";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43CA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/X2LlaD
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so1692615a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634452; x=1799239252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDUKq3FcjzbWhBRAsdL4QnVNUdm+RSZSfXx4jtAOUYk=;
        b=p/X2LlaDEISTWhziCFxrCOMBPs7rQ5qc05pUYGXvEITJHTgcOt4+Khwgf3JhKIbgZK
         FEqbrDF7FT4WwSjlLb6cCDFRgacUZ6ny0Z28Uw32fpxEKkYa5ynGUFono7ZYcMz6R4IW
         7DgFmjxquTploulF14B+jHH9TALbIgYurDMmRbKvHKdjA5T3/Wem8zjY/v9NFUYbpFF0
         Wm8QreLQN4eUgEYYKdTaWgNAd3ZBoxXMuz2hmwE9wXZeDpAPtaHHG4oWBsQJ+htREhn0
         3yd0qXXRFfHy4rMRlgO8nZJX5XOjZSjG+7n2UJl1N/wI0cisv7v+esnPGqZLEMz/zTJO
         AJFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634452; x=1799239252;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDUKq3FcjzbWhBRAsdL4QnVNUdm+RSZSfXx4jtAOUYk=;
        b=FNadJGkui2/3z+MCSPbs9zaXifvGt+43XQgUkeHK7tGAtZBPeOP4wrIF4UijiALXQc
         URM48ENPLS67a1n/A9vkAkSqleis6jZS4y/R4wqQMzRg1SmsNG+pHZliryh4qgQOrYkI
         ZlyfWqTBgXVLpPsfb9M7i20aLqyrGDN65idN0KZ/WZlzp1nPatAX5rW3ABRVzikYB2lE
         c/a3O+ruZm5aQtmRJ76lxZ0PLm62lB9ZqHlv23j4MoI/E0atA7hsmPqV1QXOVEKQlvMx
         z5FwY3W6kx37yUWiPFhDPsQaDprAbaGFIZo4mcum6DvWyvtccnDGQWMNW8iMf1rAek4P
         oTfA==
X-Gm-Message-State: AB4q+uEbf7LB50tQbHYhd62IwFHEjMwKQ1wtEwUW5JJ3h5Vu8HkgLHZ1
	lv0kXVHzCKWCI330gX85zYtGFcX43IPjqnP2wH4UbGloSAiBQYoCtCUjEirwRHvr
X-Gm-Gg: AZFdTZdI01VG0yLXPFjVk4vqy5UjTFs0qLIAqbzFSrFNYppKAhW8ymb5ZVP7J2zRFvP
	pxN+7tus6fD6gGgnl8AbrBtr/BC1ZudalXef9ItLU7T2KlaHhOqku6nbngnOxgxhwni7mDpAc2H
	5tRum5ALWEL0UwV3SJCZ5+zH+ElFfngZtjo74Af9Axx9/IyqJogTUFrsKxiMPKCtp7AVyg9Hz5D
	3xUT0Rp22B8OZPqnM3OKjI/JDOW9Y2x8YpBneSPpqfHBfDsEhpQ6vKb0AkASfttLjGgB0F0/hki
	aQQqiHko7vMD7tUIh2wsWKTPDpJjNG8jB8WOwLy5YWInpgb/KAwN5dBZDx1mDQqQziN7s0HZfQo
	JrYJisgs+KzXudh+A6QroFQg5v1WeW3+wD21CZY89EKUZC6HfnA6WTLQdPtB9pgS3XErO9UCEHH
	Mlb2ww1BVzqi53mebtmxaiRBkvrgqcp5r03oYjZ3is9WaGYGGJKy6xN/AiNjCsX+D9NLc72ZZD5
	37hILhXJ74izdxYvpUEJdHMYekwjKTKwzPgc+f3b6UCkSDtwhaLrFqnZzLjYLFz+R5foqSMrlH3
	G/K7Fni2fpToOdPcxUqjVCz1MGo8UrLsbBtIM5tiMnXJ89Al0Q4OZbq+0sIvpw==
X-Received: by 2002:a05:6a20:734d:b0:41b:17ac:bdf3 with SMTP id adf61e73a8af0-430dd12c4c9mr21712198637.30.1798634452073;
        Wed, 30 Dec 2026 04:40:52 -0800 (PST)
Received: from oshada-laptop ([124.43.23.194])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm8957519a12.20.2026.12.30.04.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:40:51 -0800 (PST)
From: oshada imalka <developerimalka@gmail.com>
To: Nick Terrell <terrelln@fb.com>,
	David Sterba <dsterba@suse.com>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] zstd: use NULL instead of 0 for matchEnd
Date: Wed, 30 Dec 2026 18:10:44 +0530
Message-ID: <20261230124044.97384-1-developerimalka@gmail.com>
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

sparse warns "Using plain integer as NULL pointer" in zstd_fast.c
initialized matchEnd with NULL instead

Signed-off-by: oshada imalka <developerimalka@gmail.com>
---
 lib/zstd/compress/zstd_fast.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/zstd/compress/zstd_fast.c b/lib/zstd/compress/zstd_fast.c
index 60e07e839e5f..b7c4710555d2 100644
--- a/lib/zstd/compress/zstd_fast.c
+++ b/lib/zstd/compress/zstd_fast.c
@@ -746,7 +746,7 @@ size_t ZSTD_compressBlock_fast_extDict_generic(
     U32 offcode;
     const BYTE* match0;
     size_t mLength;
-    const BYTE* matchEnd = 0; /* initialize to avoid warning, assert != 0 later */
+    const BYTE* matchEnd = NULL;
 
     size_t step;
     const BYTE* nextStep;
-- 
2.53.0

