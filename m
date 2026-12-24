Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114823;
	b=B51JyCbWlpU1FcWup+NfPp2UQZC4PU6/5pZ8Cie7Vz7q5UX7M1btUqZ9bj5ZHMPSuCgQ
	 ivJAJIO4F3AfByf4f1FfaovJ2cSAGurr74fYH6ibhd2u+RQ6+OViNPsAa4uNkeq2KWe+J
	 AbLCfTTCBPHuGCLTWpdvOxaqlxUiwTheRBZvf0mD5GIMvMs60z8vPYVWrNO9WAz0aYIUw
	 U0DN2M0AUVpmBI6EToXXFMhT0+3YALfwiABJIi1BNNFY7EapTIE0UXwLyu/gVuzBynYVW
	 gDqzAJG6g5DSCSWDNNMua+7K2u+qjewr0YQ/sEPw0qFXxfwiC0z0xQoSkHxaKFrfUKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
	b=mMCvsFN4W9c8WGnJiyrLfWwhAMSQ+uJkjqA5WQqfnzn1fa4SAkgqPUHa8T9bKi/ZEC7S
	 +pky1sETNgSzb9Ri18PcW9kOMwgWxe8CNgsLUkMrrZKkNzhf06cG7qIr7jbbw8DuGSp/f
	 +Chy9DBswmYq5I34WFohRuLL+RH5Z0kfNw+SSK//FmWmP9HZaJ8ihOO3UnE9nyES7GGZS
	 rbPhx4srBB1tIytB6gy77U3mgSeeb+uc4Z3vtsHZMw51vLoq4c6/hiWaBqFWNIHI574iR
	 BDN4O5WvX0J+oPFxipvT6NUYeN1kXZlRRBk48vIzv6mZf+NleEXZoZQUArDd/cJzAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E241E606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E241E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so3838213eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114822; x=1798719622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=wcDrKMrNgpy8EqpdNAWML+MEvj4kqGsQnyZfeNW6f6Poz+EDPz7ZtiEmW62HT5lnpe
         +KML0Pp1iu3nn/RGiy1QSMLBrwo3rR0Cw9cYAFQa6rkbzQmTvvoT3d7QMTboXiKSJHgb
         z1DFZpXY0zg9Fex0nku5lifIvVs4tTjwuYGiYRLR/gNm4/U6sw52UWevk8lxxpUKP1Qo
         gbF18ZCEd3jY2Q/7Nb4NQYKLMole8d+O3Ee6ZRMjp/V2s2fdKaIBaEVJ0rBZA49LT45s
         OaYmZwsMQi6BTFLuVVv77eT62yKJdkyl5UrikYmcaHDspPh73JVrLCQd/m0+GsQabMSq
         qCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114822; x=1798719622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=KgYasPCf2VCreTDMotKwgExzWyNWXKmMyYAj0b+TbPCBqO31kHQlKQ/z3sXdl/O03+
         fTuUSyeF+arldMKfsh6YdDOltJ60hDX9ocrYKxHkFxQKqiEuJ6nwLBXEqv87sJGXkkfp
         4Tjsoy9WemggfWHoHjNMydh6Ss8SVfp3zz2LS0+y4kChslLJPYdLT9fHlOT6MqgUAGI7
         /ms800vIM+qK9iD8761xl/b6hgmC9tg7GaZmTA5tBsW4bFoSC3shipy/KYhI3WzGWuif
         DS2I8ElOGXpEsDgqVRfMRwW7/GhzqGHYS2L1yit7Al5cWgtVx+uKbGiELqjYhyLL9p9Q
         zhaw==
X-Forwarded-Encrypted: i=1; AL+hErElhUKbmJn2a+oa61I8mQmyULMZ60a7CD/boiJUFyNP45bSE0CNB2k6oZR5HAUneqP3ThewGNqJaON9M2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqoPatPUYoorrrIgLKByThx6oukG7IjAwW4KdiKaNQdfI1/u+R
	hl6AGyD5oceCOE+MKIuq6Typ9vAn3+O071YeFID5/lJaMiOFSxL/tUlG
X-Gm-Gg: AZFdTZeW4FqG8sYMGoMLbeKoJ/ULluaEE2vTMgaQhy9xai7WUGBX7K6hbXlz7n4SUqN
	RCTf7AXl15EXHrJSlPfTd8nxNvHeDj7GWYyIT7++XX8oz1XsWKNXuQPL6d0lXEj3TKwKLl+RZQn
	Hx6DGnGb0ySi22nefVvzJukZg9iaXxriud5BH480DEc1CuM4kaUom2cK508vsg9ihGDe9xbwoiO
	Vd+DLrcONuRafb/v8CNcWhFE31SpnL4iB2dUBr8RRsYKxZlnrGqBaYvXzTyE3z0EQc8VEXTBS6T
	zJNj4tmyH6MoTrEaKFEdPlrMOdFDkr4AesqwB2P0bsmeLziqbh52LgUU1GehJwgTPTXZSz18+Nc
	1mgcnbmyMLG3h7Y3OES7/pSmTiBnEswg45qi6jFNR7BJSCjPmE1k2WKa65wXLN885FaVnlPAMcy
	JDvC3r7g0jHlra6i4zYZxcvEyi6vOOjDrS2Z2mjyKCWVVg1Dgf7GuIUCkGwAmlC0pZluQfsfHie
	7+8TtcEpP3toiQs6UH0Iskx6bh4F2NXkMhmbFt7eUEwx8FIcaGZGzVWnYBWcsmbcHasbQue8qh1
	CnyRlBhJOJuq7aAFn2Zg3lfrG5X0oET6WL4elgrKPPY4kpHv3rDgwWTUTTT5neJDNYpa8439iFV
	jFDOuqnXzBieQXZuGMLqqx48unqcsb0r7
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38b1fc8a847mr11212048eec.25.1798114821686;
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm49865324eec.21.2026.12.24.04.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Thu, 24 Dec 2026 12:20:17 +0000
Message-ID: <20261224122017.968448-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

proc_boot_config_init() calls copy_xbc_key_value_list(NULL, 0) to
measure the text for /proc/bootconfig. The formatter advances dst by
each snprintf() return value and subtracts pointers to recover the
length, even though the sizing pass has no destination buffer.

Count bytes separately, as xbc_snprint_cmdline_filter() does. Only
form a pointer into the destination while space remains. Otherwise
use snprintf(NULL, 0, ...) to keep counting.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Booted x86-64 QEMU before and after the change with no bootconfig,
mixed values, a large subtree and an init argument. /proc/bootconfig
matched the expected output byte for byte in each case. A host harness
also checked the required length and truncated output for 170 buffer
size and bootloader comment combinations.

 fs/proc/bootconfig.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/fs/proc/bootconfig.c b/fs/proc/bootconfig.c
index 87dcaae32..673eb15c6 100644
--- a/fs/proc/bootconfig.c
+++ b/fs/proc/bootconfig.c
@@ -26,8 +26,9 @@ static int boot_config_proc_show(struct seq_file *m, void *v)
 static int __init copy_xbc_key_value_list(char *dst, size_t size)
 {
 	struct xbc_node *leaf, *vnode;
-	char *key, *end = dst + size;
+	char *key;
 	const char *val;
+	size_t len = 0;
 	char q;
 	int ret = 0;
 
@@ -39,10 +40,11 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 		ret = xbc_node_compose_key(leaf, key, XBC_KEYLEN_MAX);
 		if (ret < 0)
 			break;
-		ret = snprintf(dst, rest(dst, end), "%s = ", key);
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "%s = ", key);
 		if (ret < 0)
 			break;
-		dst += ret;
+		len += ret;
 		vnode = xbc_node_get_child(leaf);
 		if (vnode) {
 			xbc_array_for_each_value(vnode, val) {
@@ -50,29 +52,32 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 					q = '\'';
 				else
 					q = '"';
-				ret = snprintf(dst, rest(dst, end), "%c%s%c%s",
-					q, val, q, xbc_node_is_array(vnode) ? ", " : "\n");
+				ret = snprintf(dst && len < size ? dst + len : NULL,
+					       rest(len, size), "%c%s%c%s", q, val, q,
+					       xbc_node_is_array(vnode) ? ", " : "\n");
 				if (ret < 0)
 					goto out;
-				dst += ret;
+				len += ret;
 			}
 		} else {
-			ret = snprintf(dst, rest(dst, end), "\"\"\n");
+			ret = snprintf(dst && len < size ? dst + len : NULL,
+				       rest(len, size), "\"\"\n");
 			if (ret < 0)
 				break;
-			dst += ret;
+			len += ret;
 		}
 	}
 	if (cmdline_has_extra_options() && ret >= 0 && boot_command_line[0]) {
-		ret = snprintf(dst, rest(dst, end), "# Parameters from bootloader:\n# %s\n",
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "# Parameters from bootloader:\n# %s\n",
 			       boot_command_line);
 		if (ret > 0)
-			dst += ret;
+			len += ret;
 	}
 out:
 	kfree(key);
 
-	return ret < 0 ? ret : dst - (end - size);
+	return ret < 0 ? ret : (int)len;
 }
 
 static int __init proc_boot_config_init(void)
-- 
2.47.3

