Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646485;
	b=BNbfc+NILuyGTDhccM9VrlpuLIgRzzLC+VsDPi4xrCNXRJQMVpTuYdf40/9G3gW/2mC9
	 vNPEkBUQJhfJMhmCY2xyiLwdl6U0zZbrpHluZLy5BD1FQ3J7r0hqK+D9X2FgJ6RcwTCLf
	 b9RAVTapN7NvIojzDWSmilz8bv6hSS+Q7onKNBVTLyQf/mXCWG2MzMHWW/mVFbwMN/PVT
	 LY21GhCv8jmd3E1zmaOrCuPzNbGiSLexoqUZolsQc1uQfOkAnv6da8iQtx9MKUvaqPB1W
	 cZBzWdrfQoSAK0oDQpZE1L/5Arzayh72re/UP3PqPfTCf8mvzzmuD+nlS49eglx8C2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0lI2ynYuYs3zCIAid5GT9/DOYuu4WKFovWb4wWuRQQo=;
	b=1KFqKG/nNh84OtBH84favLxTj5MRW+N1s1rfin9NFA9Bq9v6wAapo70gpvJuJb4m32JN
	 sglNOODKEOXSWw5oMNQivCdp0QrsOlYMYusw7Zo1+CZUTOXPKTVHWspTTIhZ7jxd4EcLI
	 kwkdj32nwfWzCehBYqCcVFFxwaHxwKh6ZjGDOloXv7xwym31775BP5UT6F/SbFbw952Oe
	 rDum3K9wP8LXAreeheWKyWAQoaQLmv2IAgVqTpG2zwCaGmKsR3U+CaLkT46jyalRl57w1
	 LuC/xHu4A256hezRhXMb6WAUa4EYDql4aQD9GCVJLHZiLYvMTzk44uBpGMbzrv3XlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TgM9TTIZ;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BADA606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BADA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TgM9TTIZ
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso3186792a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646485; x=1798251285; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0lI2ynYuYs3zCIAid5GT9/DOYuu4WKFovWb4wWuRQQo=;
        b=TgM9TTIZop51vKT0hm8PgiuE04NlwGRhTOwTMFrifJrVBph49LnutDGJ3iFlYV1mFw
         aVcSSdWb8hW66MaHrLgWf0EtTSJ21X4fDqe/zeShkG3x0LWlK5aKWvaFoscf0fjOrjQW
         mll+o+mMrnVKxJxIpmQSvAf8IuY9HJiif8b05mP4qjAP/cFjQlbcRoyD7kTwUJRzpwCk
         PBUvPf4ZN6brtZ8jXhJnWhKT8kNwaDKbyJFbItbuXeunNmb5HPO/TtWfuTr2h2TTVkqV
         GbO5JkBuh+giWCTL+p351bdY9gThA37Mgh2YoEcgHE44nKtv60/4Zjgt8lSf/Zp3vMd9
         5aLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646485; x=1798251285;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lI2ynYuYs3zCIAid5GT9/DOYuu4WKFovWb4wWuRQQo=;
        b=zxnPqAT8b+BhNNHGXojCc06g0qc9g5cFjuPO42DRoYMrLTivaDvP0U1mSXjR56gD01
         sDZBb98KKkF7VUAsWGt99VoRzVThmoAKy/DEeuEF7kQ/YpP3zm2U0LhlbH5gftjM2Jyo
         lRNL24/AZRMsssYo7UAExREovcHGhSqOKWjQTK3XuZQpFnfRXSi7slmyYrTmKFDuCOvS
         uEJYfoKrrWpV+KACPAZJNDJTEDId0G7znTPgV431IMUNwxRgdCOCOat4nyJn+7i9PfwK
         jY6xU3Thht8scoUsGUvNAGAqEe1k49T2DD+Q4RCDti0GevQR1x+jHXdtIDx6jU/13t+l
         rYSQ==
X-Forwarded-Encrypted: i=1; AL+hErEZyeHrRJ4JoCeL3v1rEDTQwo1yZFsGDS0NdL9i8Hxjv6oRKGvbc1iyqCR4mrS/ABWNDa6tpsEXwqYE2+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjHQQhEocdxXJ9v2lSfb/VNzGCT3OUfP0X7BP4dXMOpNvHXCrs
	WCrBiac5FQeIR4/MSfQPW/Q8qwuJvOIROk7b6cZqnXvRHQcKi1tE8hmLRhwwTaBIMx4ErS8twn1
	QKQ==
X-Received: from pguc4.prod.google.com ([2002:a65:6744:0:b0:ce1:c803:c42e])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4b88:b0:3b9:7019:b7db
 with SMTP id 98e67ed59e1d1-3b9b69361f8mr216243a91.52.1797646484687; Fri, 18
 Dec 2026 18:14:44 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:32 +0000
In-Reply-To: <cover.1797645133.git.akorn@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797645133.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <ff34ef5cd310a5f1ed5cf5aaa6aaed36512c3f5c.1797645133.git.akorn@google.com>
Subject: [PATCH v2 2/4] hwmon: (fsp-3y) Mark pages as virtual
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

fsp-3y maps logical pages to non-contiguous hardware PMBUS_PAGE values
(0x00, 0x10, 0x11, 0x20), caches the active hardware page in
fsp3y_data->page during probe, and waits 20 to 30 ms after switching
pages in set_page() because the hardware returns stale values during
that settling window.

Mark all fsp3y_info pages with PMBUS_PAGE_VIRTUAL so pmbus_core does
not issue raw, undelayed PMBUS_PAGE writes behind fsp3y_data->page
during probe or fault clearing.

This patch and commit message were drafted with assistance from Gemini.

Fixes: 1734b4135a62 ("hwmon: Add driver for fsp-3y PSUs and PDUs")
Signed-off-by: Arthur Korn <akorn@google.com>
---
Changes since v1:
- Dropped the four speculative write/block-read wrappers and -ENODATA
  translation per Guenter's feedback; kept only PMBUS_PAGE_VIRTUAL so
  pmbus_init_page() does not issue undelayed PMBUS_PAGE writes behind
  fsp3y_data->page. (Patches 3 and 4 do not depend on this patch if you
  prefer to drop it entirely.)
- Placed Fixes: below the AI disclosure line, just before Signed-off-by.

 drivers/hwmon/pmbus/fsp-3y.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
index acce713..47820f8 100644
--- a/drivers/hwmon/pmbus/fsp-3y.c
+++ b/drivers/hwmon/pmbus/fsp-3y.c
@@ -177,9 +177,9 @@ static struct pmbus_driver_info fsp3y_info[] = {
 			PMBUS_HAVE_PIN | PMBUS_HAVE_POUT  |
 			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 |
 			PMBUS_HAVE_VIN | PMBUS_HAVE_IIN |
-			PMBUS_HAVE_FAN12,
+			PMBUS_HAVE_FAN12 | PMBUS_PAGE_VIRTUAL,
 		.func[YM2151_PAGE_5VSB_LOG] =
-			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT,
+			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_PAGE_VIRTUAL,
 		.read_word_data = fsp3y_read_word_data,
 		.read_byte_data = fsp3y_read_byte_data,
 	},
@@ -188,13 +188,14 @@ static struct pmbus_driver_info fsp3y_info[] = {
 		.func[YH5151E_PAGE_12V_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
 			PMBUS_HAVE_POUT  |
-			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3,
+			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3 |
+			PMBUS_PAGE_VIRTUAL,
 		.func[YH5151E_PAGE_5V_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
-			PMBUS_HAVE_POUT,
+			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
 		.func[YH5151E_PAGE_3V3_LOG] =
 			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
-			PMBUS_HAVE_POUT,
+			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
 		.read_word_data = fsp3y_read_word_data,
 		.read_byte_data = fsp3y_read_byte_data,
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

