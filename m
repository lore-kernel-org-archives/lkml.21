Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527517;
	b=LdzTJejByITOIA7sZzBkjZ1RiB7HvhDBsk0t3XJM4+Hbx0v+tw1G8nU+GV8rbMC9opYC
	 K92GVq1LWq3q2i38eCjmD84NlnNgcDGr111BDVynqre4I0aPC4xYJ5hWiPf27zWshYEje
	 RzEZBq+xDWKLRrrVxkOIYPW1gkR5/4NrMmIT1sl7UPO7+qDnHj6FK/yaENi/ffPVo77Ff
	 Wwn/3XzeScC4TAgpiQ74IUug3lWw5mDrlkZaqxuE2ZXnZUMLzZ60zCf5t6/FvUtdULOnA
	 cPiprekEgyCN7xFv0GXwbh5oD7+ylgk2PPF8JWL9YhVOHngVri824BREO24TXOrLZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
	b=bKDvOcdZG3rPeFDheCOdPyy/67hg589iRn8IwFX9jdQ+/ktcejEa86ZtQChD0Os4Z5Su
	 qBH0b5q9nrDDzuTjdOaypwXbWJOU/NctR/iTIK2rVvyoOO7ih26neIRMqlHY9WVHAERYf
	 0plgjb7NrbRbAXVSOTzEMNFJGoyU0eGbrT6PkxdZpD9ujt5hWEIbN4WB9PEouf5gi7f4N
	 wm3dR+G9v4DtG8UZEU8cE7PAieoT8ZXxqSPqKdfS3RToefjQZ08nkHujQnkDJrN80Okb3
	 iNyg4g04J8vbqX1IrP/D3dsoS3ZZ+cdEFNg8LLu8QTAN7CUCzv6i9mhYcWkjn710pvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMeJiwHX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C0F606B4C1
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C0F606B4C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMeJiwHX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49412eb1474so672882f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527515; x=1798132315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
        b=wMeJiwHXO+0KTO+CL1bBBXIb9IcFDE8Ag0CEpWCuhGSA68AH9l+bTpFyfTBj9+89wf
         3Kl5fnNozuX31XfqYJuNCO5SGpRd4XKh3Ao62BW9Rs9ArmlR2Bj4ya6HRU8GvtJfNvPq
         MvET1wohf1tzQYi+0uRReRJfhF75eFMYnmNcgdKxMSgGtTA3Q3ILudHZyrtCFL6tXvtg
         Q6P9XBi12tilLkBAV4WNl96Mr7SFqw5ABH1ISR50zMVJuetZ333df5CmJETrPNQNfx+6
         MlWiBy6Wmh9DLsNJn4gVaXvz2QgoPq6g5wuPCRHXShzhkbYjzXfPSg1+jK1+3h+ph3or
         HXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527515; x=1798132315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
        b=WKNvd1wRjy6ytgoWSEwh+0j66cAQjjbQ9UQgt0l4NJIcYyMujT4UlJA9CIaRvCRth0
         C3DxL/RtS9qDeLvKEQ1Dt+mBaVwhzFuR95z+C7RSB1TlAPcKCVGYYFmeSA7wdhtROdzs
         gJ8Km4AC2MiBzK4GT4BLd0DQ5ahZH1nS0rvCjG9/d/mjOhf/MvvYIAE1JRwYCn16N61m
         lrtWbkTUx+FNNS9A9DfjmPKL621z4Q3+SjpLgWoObe9rjAEB0qHIOv79KcplaND5RPDd
         pmXI3IEqImc4J2vbqoZy5HYdcVDRBM4XiRGoWP7EOUN1aHHLkte3WL8YPJS//P4bJomq
         nGNQ==
X-Forwarded-Encrypted: i=1; AL+hErHzvmBL12RINpAzRuV69wB6FkvyA0ix+54XrWmRjEm0SESteAethWarBdHCy2Qj7wiHOyRcLqDAGEuguJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmWN+rx0Jf9tciTSeTLNGder0h9KdsCCIFkqof+BLkOhRw/KvO
	Hr20Z0PqysqXHXUfktJv+DEVZXBvDTW5LWplHC7yvHQyaTsXT6hmQCfVDwX+yA==
X-Gm-Gg: AZFdTZdVLUFEJl+yTuSGvTQD5jEArgnBzroDQfXpXnXFBHNiUKCT9oUBRTY6rg3kQAJ
	ZGUHHfcUy4vGtW23PYB5oUILwFIvoW1sp3qeDxgORA96n6ZnewwsH4qtYOkbpibB/waqAAaDiYp
	cLNWjR7Z7j5ffa2Bs+owkepaaRuxMYyNRMqNW8hvqn9tcWF8RvdXfv6cpoHtzfW5GLqdbca6bts
	N8m0smQTYqvSDz//n0R4RQcaU0fLB6aV5l/pMxaCkZOoh50zY0c4INHz7AIEQeCl5EeMVpC6c2Q
	tH7Hz4FNnEzRcJg/uKZcV6+azPwZrwuq+ejQiqBSzyvU8WloN96pEnCBhUeHewDTivukPgQX23v
	72Q6DTR2TqC8EXYb4hnANpRvmYM9bHaesK2+8oC0DE6xFRG5b0nUbylt+1dgyRL4v1zE/PA5SJm
	GglbpnoNAKukovDDHLQSZVzAzptxMra9gpHoD/EbhsOKo7WxxiU/7M9uuhScjhtMheYsttyGr1Y
	BWTQ7mXLVA+71orJXs389i8i4Iny7WjkZRWTYWLf7cMSywomx4kT5NAKdre5y3IdMTrLd2luEuL
	9ctzwQ5iChYpVuCLfl1Nq0lxE9QaR6ctpabmhJW+UNKM0FHHhSGHuPocBzLRKrNjkV6tMQpZTDM
	=
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr45298435e9.16.1797527515413;
        Thu, 17 Dec 2026 09:11:55 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm13271112f8f.43.2026.12.17.09.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:55 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:08 +0100
Subject: [PATCH v3 18/27] selftests/landlock: Fix regex_escape() error
 handling in matches_log_fs_extra()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-18-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Use a more conventional error handling interface in regex_escape():
Return a ssize_t, which is either the number of bytes in the output,
or return -1 and set errno.

Before this change, the (log_match_cursor < 0) check in the call site
was never true because log_match_cursor is a pointer.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h  | 20 ++++++++++++--------
 tools/testing/selftests/landlock/fs_test.c | 12 +++++++-----
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index d26002a8ee16..d96c1e2604df 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -279,11 +279,11 @@ static void __maybe_unused set_unix_address(struct service_fixture *const srv,
  * Escapes characters that have special meaning in POSIX Basic Regular
  * Expressions: $ * . [ \ ] ^
  *
- * Returns a pointer to the NUL terminator in @dst (cursor-style API for
- * chaining), or (char *)-ENOMEM if the buffer is too small.
+ * Returns the length of the escaped string (excluding the NUL terminator), or
+ * -1 with errno set to ENOMEM if the buffer is too small.
  */
-static __maybe_unused char *regex_escape(const char *const src, char *dst,
-					 size_t dst_size)
+static __maybe_unused ssize_t regex_escape(const char *const src, char *dst,
+					   size_t dst_size)
 {
 	char *d = dst;
 
@@ -297,21 +297,25 @@ static __maybe_unused char *regex_escape(const char *const src, char *dst,
 		case ']':
 		case '^':
 			if (d >= dst + dst_size - 2)
-				return (char *)-ENOMEM;
+				goto err_nomem;
 
 			*d++ = '\\';
 			*d++ = *s;
 			break;
 		default:
 			if (d >= dst + dst_size - 1)
-				return (char *)-ENOMEM;
+				goto err_nomem;
 
 			*d++ = *s;
 		}
 	}
 	if (d >= dst + dst_size - 1)
-		return (char *)-ENOMEM;
+		goto err_nomem;
 
 	*d = '\0';
-	return d;
+	return d - dst;
+
+err_nomem:
+	errno = ENOMEM;
+	return -1;
 }
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 80c8b51981ac..e78e1483e7cb 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7505,6 +7505,7 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 	char log_match[log_match_remaining];
 	char *log_match_cursor = log_match;
 	size_t chunk_len;
+	ssize_t escaped_len;
 
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,
 			     REGEX_LANDLOCK_PREFIX " blockers=%s path=\"",
@@ -7522,13 +7523,14 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 
 	log_match_remaining -= chunk_len;
 	log_match_cursor += chunk_len;
-	log_match_cursor = regex_escape(absolute_path, log_match_cursor,
-					log_match_remaining);
+	escaped_len = regex_escape(absolute_path, log_match_cursor,
+				   log_match_remaining);
 	free(absolute_path);
-	if (log_match_cursor < 0)
-		return (long long)log_match_cursor;
+	if (escaped_len < 0)
+		return -errno;
 
-	log_match_remaining -= log_match_cursor - log_match;
+	log_match_remaining -= escaped_len;
+	log_match_cursor += escaped_len;
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,
 			     "\" dev=\"[^\"]\\+\" ino=[0-9]\\+%s$",
 			     extra ?: "");

-- 
2.56.1

