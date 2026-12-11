Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013130;
	b=MVmNm0kKTMzpmOZKvI+jq85o3JckwczKIak7t4SQCDI3ILmrscZ+woJwA7FSS91/uLeX
	 /P1xyLtUJtqQ8jE1Ul0RSSh3yqFKupKqFUWFdjArUpDHVx7R9GGW72bRnKQstHfE2q6FQ
	 ynDyYhgohcdAbv+XNcIhx7F8thdXQvgSAQBE9FB/zKZNQ+6pOHMFS9ykzfpalQAT8/5SB
	 8CUA18V01xLcxLyQmCUGjpuQ7zb5r2uR7BXfUJVepnxVr9Nplf529sGcrVtFeIA24XYaF
	 zL/TJq2RJLnBN1WgfIac+IbuNd3pUPBhGehm81nWRHB121+Lk9fN/tbDzaHQEoHZiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pLc60xwVzQ+YoADmTMOufpezLu0Zt50/1Qm256beSME=;
	b=W5LtP5j8AbIjk9S1jfGnuI6X6ar7iTF3dVuze+zNv+DJYJ/l+cgGh8gxRKuduRq0dlr9
	 TD2gWxE7Ztf6waBqlrIdV9akKQGNFLd4tmnAb2EPp/IESDcs+abmMuUumcjwgik9ZMjSW
	 tXbrdV1SZ1r1M2sPUQ283Q1bB4WF0O/cvJ83Ng+4mY2XodbzFoy2Yz8sYsTJO/RkZnQj1
	 CC4SXfaND1Ggmr1ax1Uw8WhscgKAD4QfWJqWRTcimPHq4du4cK0X63x6rJYslqkaGCjsb
	 bQ8D5TzMFxhg2zJ38v8VyCxVgYV2Y7BcYl4YqA+FCkuzvQa7vjkKt8O72Z6iNZEoUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLTAska7;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77098606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77098606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLTAska7
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0634667aaso5558975ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013130; x=1797617930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLc60xwVzQ+YoADmTMOufpezLu0Zt50/1Qm256beSME=;
        b=zLTAska74S1bI3nnGVBz6fhraQ4njw1l5M80P8ZUMCc2uFN1y1Se8Sxo0AGVXplJbr
         G9YqhCqc3aVK7ar+x7AaFJRnBR5vvrMtylT6Kc/WK0J2B77cc9TnY8EzKnWPjThwC6/9
         I9MB809H/8O3+b2yCDNtW22OVdUCfPQkhJ5MlvArbE71VIaiPTsJpKZ+988M/ltstYqW
         AN88UxDr2SKDRkOplkfkSZQOEVVBmzTzWcWH+egmSL5rFhqavbQMq3BbaEBLRVCOujST
         ThoRaFvs/YazmFbO8TJ5Bo1XvTEBRl7ev965sKmkim08zBVQ7BQLz4im/SOBFLEJtdEy
         jgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013130; x=1797617930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLc60xwVzQ+YoADmTMOufpezLu0Zt50/1Qm256beSME=;
        b=RUhAVO/8bQjzFyQABsiYEc2IhErqMRjzcGSZcKsrt9bJ8x0qFWZskfzSpLCbkLKz0q
         A/sdjEvlTh03iMxC73lR+kkgqUSpekjKXjONK+Zg0CZwcO3ZZkAUnfqoqmEYrQmRRdi0
         QepnH5t7wNyuoWBkWpwGGAj+QDPHTYGiYH6nK3AZBnuom+mvC24USpMKKAad2gaQHvw/
         DXTC1Su8cUSXTWsmJSpK22SjctAZSpdXqNNq5q0RDNrnEbxdRDfquSQjPhV0qyyYxF7r
         IuHmEBWYCj+dsfOgcZM4SN8m2wxhhjCV48KcARLv4cMtfz4gnXwt4mcM0fxgorcbRShW
         shDQ==
X-Forwarded-Encrypted: i=1; AL+hErHo/cVe0VMqMmdAIRamvajUCwI9dR+IvwdjjNPaiuIex0j8t+Oc/TXUFfHi8JzmFC3kdofrBwjQR4ODZGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHrkN3gCmoTobPBeHQSdXKdKmmjZOt7BxlxpvomQn76nqQKQhp
	WRNrf71lKy2/QhcnWYeFB0a/cRwDj+HDGkYs+QQDvWkDR4BespDW5cX1
X-Gm-Gg: AZFdTZccneQQRbIlKHWwakYlxDiP5zsO20I9TiiAD4RQvV9eSOIKnCAIpOqUY+dHbE5
	GVqtV/gLI43JkIqsIQhLC6NKX5zRfRjMqQFxrn0qJSTFfvNgpSmpQSdP0+D9F+axRIRJaAVycTk
	BjZj1vsTtddeBkk+SFeI14sqi+9Wd2Rh4esxEmbr9fQArD7+k1e2UwMe0s9DMAi7t6j5vMJn0Ep
	33zEE6kU5f4pyVji1Qzz6A5EyQEOTS67xrJIiCyJ6OPElxWdirrOCh3cBAS0xV+aFdPQNA3qWrh
	m62Ph2qdgWLlKyehFAjkEYb0j0s6vnrq+tL4M9vu/iiw3g97ZEIOZj4eVqXZpJDFkwJ01egrfU4
	xACbsQ5pB3cwmpbPgEgt7nT1y4wWbnSFAP59tEkW5fSE02dV7sQ651ifdE7gJYRLtDa5hEVJJ2D
	jgqjDxCIkl0MFWc5wM0kOsPg+k9u1P6TJfbSE8Yd5kAyO70gfyPqztMrt2SgXHoLbgWhOrvEFEN
	bdhFpaeDyXvucmFOBYzOyBCwXbfA+f6cybJcgpcNV4ZAcJapDpHzx3e5DU7o3dMHlkEBTWD47Bz
	RS+cow5fhgEl9L427wUwxzRjrsJzXA3z3E9H+sFkoZ/1HrP1TdGrma/JsjBqDez/U1qGNgh/dY7
	6
X-Received: by 2002:a17:902:f641:b0:2ea:1e40:624 with SMTP id d9443c01a7336-2f49aca299cmr830955ad.17.1797013129718;
        Fri, 11 Dec 2026 10:18:49 -0800 (PST)
Received: from cachyos-x8664.SNU.IN ([103.27.167.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab83esm22726385ad.62.2026.12.11.10.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:18:49 -0800 (PST)
From: Shankar S <sankara1626@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>,
	linux-kernel@vger.kernel.org,
	Shankar S <sankara1626@gmail.com>
Subject: [PATCH] lib/lz4: fix output buffer overflow in match length encoding
Date: Fri, 11 Dec 2026 23:48:22 +0530
Message-ID: <20261211181822.166267-1-sankara1626@gmail.com>
X-Mailer: git-send-email 2.56.1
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

LZ4_compress_generic() reserves space for the match-length bytes using
(matchCode >> 8), that is one byte per 256 units of match length. But
the encoding emits one byte per 255 units, so the reservation is short
by roughly matchCode / 65280 bytes. A match over ~1 MB with a nearly
full output buffer (limited-output mode, used by LZ4_compress_destSize())
then lets LZ4_write32() write past the end of the buffer.

A userspace build of this file shows up to 11 bytes written past the end
for a 1 MB match and 63 bytes for a 4 MB match.

Use (matchCode + 240) / 255 instead, which counts one output byte per
255 units of match length, so the reserved space always covers what the
encoder actually writes. Page-at-a-time callers (zram, zswap) cannot
reach this, as a match cannot exceed the input size.

Signed-off-by: Shankar S <sankara1626@gmail.com>
---
 lib/lz4/lz4_compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lz4/lz4_compress.c b/lib/lz4/lz4_compress.c
index 2a397bb2c6..2c06e7f64f 100644
--- a/lib/lz4/lz4_compress.c
+++ b/lib/lz4/lz4_compress.c
@@ -367,7 +367,7 @@ static FORCE_INLINE int LZ4_compress_generic(
 				/* Check output buffer overflow */
 				(unlikely(op +
 					(1 + LASTLITERALS) +
-					(matchCode >> 8) > olimit)))
+					(matchCode + 240) / 255 >  olimit)))
 				return 0;
 
 			if (matchCode >= ML_MASK) {
-- 
2.56.1

