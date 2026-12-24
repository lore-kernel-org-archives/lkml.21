Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097083;
	b=QgdVFZwxg/9bBsgL0hG+Ec0Q5xbCGaVQQT6ZqvAyHt3zr0uoJ+/nm0el7028/6qBmFam
	 VhjBUn32UtfvcfY+Ebc0iOhGVDOvndqz+yAU1FSYipW6TU2Ey0YOMeOswQtRbLxXOdxdM
	 1JAiL8IceEOpLx/84P1M441QMLp8lNULuAM5N46KSwmaKl/LRqlb5BlLgCpFPKJzdjsYc
	 rorpQe3IKoAjC/uSuXlwIZvcxWN24skcc8wFTqluIlIUinxxEMy3cMx+tMFybSq4iLaQr
	 cGN3MoaO1P5Hoq3k5EDhbaZRsRxr76GU9EVUdHdBQL9nQj4RAfY2uoYg4VUBhvEyXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
	b=HJc7NRo8IijOJslLds+ijDetQAxGKQ8+ERnICVF1xRu9RL0wEwWuy13DHJdSSX5oI9CR
	 fSEY1NqlGTCHvX+CrF/LswcxKN3gnpapZ6dcK7dcanOlA+Tmu8L7fMRtA4piiw3Q8kGQ/
	 zlU0KOk11ISNwkYYLr7xHnJjRA6QduzrUW84XZj/yonxJYmyJUdm/qufbRRHjBXknGxdr
	 1PTM40OXwUQrHVpQVvjGD1mNpEIWHRyFNedq8qWiBi3UyUqKDHGY9HL84YWqgHLoBgD4z
	 pP+5eip/dQ25Ovjlt8xjTYeWxNtusevORSdL3vQG0kpjDGc4sBqn7pZn9wBl4+DOE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg3C+gBE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836AD606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836AD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg3C+gBE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so18805845e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097082; x=1798701882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
        b=Mg3C+gBE4ow9fi0NMJ1yDc+phkNfkqfTXxw83b30Zldq4XcU0F0yye8oOzA3XUVGA0
         hr+y6NWlPvdoqCqLO9laSnRwNhUAEhXKAmdedgpkZ9H01k2WuPysh7YYP7/gv3lIKTB9
         Pep/WA7GNzdqK9OPcmYqEHMDYeoFcATrVIazv0QmyEERS4jIhXLMvl8paT79X0I4MsvA
         SR2h4+Paq8K9ao4m91GoKZDSkMbfBABIpKh77x2JoCXDalbJiSxS5XvncTVvwWyveydu
         AMyI8+UHGX6v41+Igru7j3VZfEQm8B0x5OFwUYGGdsJvsKrxZ+VkvBejy0JFB1zz+HDd
         ndiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097082; x=1798701882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
        b=yhZB8WckVJ22sY9RwZQcjUjDO9J4COJUcDfGprxSBWDoSP4uPAKyvnkOwP6rKoNDp7
         FpFiEqOcXpk7v978NF1V5W/2taASK8SxhTcZwU81nYy4jaAvxWWdM1+W6RLjXaajAV4b
         qAKyZRbWAdn4wDQUyOrNZRbyHUrKdnCslQEsrbsNTSsyT+x+kAnakcDa5iR8e9OJkmrw
         NFFuYfIOHCgfHBn8pfHCrq4UBgqcyYFYkMcbuxCT1/ajhVp//8ycmUZfUncibKeHUFTY
         i12nVa34SFgFwwbkDqujJ/Eh+vD/lpPNViszvLDoHwBzA1OboHVEJjUSzIcZJV4nHCCD
         YmIw==
X-Forwarded-Encrypted: i=1; AL+hErHASjt/pmcatf+8yEyRo09RlGg9R2uLS8Zt9hyiB+THqE3gxejJouLceL+l8q1KY83O7fdoyhCEirsDv1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1CLRkPtWsjJM9EsCdwfx+44MB91wPHAINlKkLOUxOfhSSnLD9
	pzUR3235SCrXPHEO7nFFiuQuJuUKoEc91oT+AdAn/yU8+ymgeIZ160teINsWvFrs
X-Gm-Gg: AZFdTZevKlSND5Dz+h7tCy0pDmoAmES4e/DzBocDg8Adg6+BQCXpweVOOl2whUTcCfW
	T118gfyVLKGukrF0mm1o74Gk/eyEgaW4dIKc11gTS3pCqiy04ybqqT93b+5MnhDzGlUHYqGPaDi
	6mmYaQrv1GSlU0Jm1EEg2+LeiFWal3mb87so1i+YrWOth+0WYtbd3axtHcKH9u5KfENh2env6Kv
	52m6f/7oqwERqDRp8+npqFbZbODEACpmOZ791TaDV+RBnS+8pQhS2LsYlgFVbVLNoFMT07NyLyY
	cmiG1hUmP+xeY5mblWu4Ihpuxjw2vqdQm/sY0tP3kQGykpN6s9GHIVr7YXddEEsGVynHWQT3G65
	GHkZhQD288xrOcAE0bSr0HdJf+8gODihOpk0LZOQ9uQMKozkUA0e6NMmAsjIdPGS3fmirVPwOZG
	huNQwTm0p99Ikh7AanuOgjxFKR7I7rNoV+qEZPPNDO/q86WLZ3shUpWE/S80hFnOf6h/DHyLCkA
	6wq4vWi1136euKsFETiBdvLceZR+Trjo6yoh6ZBVW9hzHvgDWAW9rIqQ7rMr9w6AphToeSoDENk
	ouLKohWOOKga1++IokZtYIuuS6oLFRXVUiyQgbkMQxg/aXymLE4m9qxi
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr145494015e9.24.1798097081823;
        Wed, 23 Dec 2026 23:24:41 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:41 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 1/3] fs/nls: use the unprefixed byteorder helpers in the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:33 +0100
Message-Id: <20261224072435.2834522-2-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224072435.2834522-1-moharaka@gmail.com>
References: <20261224072435.2834522-1-moharaka@gmail.com>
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

put_utf16() and get_utf16() use the double-underscore variants
__cpu_to_le16(), __cpu_to_be16(), __le16_to_cpu() and __be16_to_cpu().
Those are the low-level names; in-kernel code normally uses
cpu_to_le16(), cpu_to_be16(), le16_to_cpu() and be16_to_cpu().

Switch to the unprefixed forms. No functional change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index a5c3a9f1b8dc..2fb3f37a8a89 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = __cpu_to_le16(c);
+		*s = cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = __cpu_to_be16(c);
+		*s = cpu_to_be16(c);
 		break;
 	}
 }
@@ -180,9 +180,9 @@ static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
 	default:
 		return c;
 	case UTF16_LITTLE_ENDIAN:
-		return __le16_to_cpu(c);
+		return le16_to_cpu(c);
 	case UTF16_BIG_ENDIAN:
-		return __be16_to_cpu(c);
+		return be16_to_cpu(c);
 	}
 }
 
-- 
2.34.1

