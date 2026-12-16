Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402090;
	b=2iiUQu8bZPSQstdhYv80y8GoNE/A7/2y0A0wghHwZGEoqZLJ14k08EmN7jh2BGiLpBWd
	 GW7hoDl4Yq48YkeqnewAQKN6p3v9ohxbIoyfAxUlN8WAwf35AsDtOvWWi1Q2S6L6w8IgX
	 6OtFFXUPK8N8JHUu7HO1HBBJ03L9mxWCSDBUYJWrJyyAGSDewSGrIP4NJvql3JxawGTVr
	 lCiqxinXivWpSVW/5wO9icQploMgeCFzyTcIJOw3VFaHTP7wRC+JKnULVT6snCCQz1HGB
	 COJNXlUxRwj4LCDx+8j+PmwRWSY8+e2hDwkortzqa9G5E90L5FDKIol3Q+vG590afcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
	b=TEEZMAQuqvq1YXZbuy/8+y2i+k06ucCqy9jYDwl6H8OcnKQuV7wxxuHZMU5vGPXR7Jzt
	 TcSXQ+VMa2MHe6C4Bzvpwy4oUnwKYcvhq0OMJ+/udBWksveD/nCn8+kl7FAGDSina0qwu
	 v484yKDujEZd7jnZQ3el0d4DhWblxoEdvcUA+poElkJdLJe4pA15rKwPEkChm68W4LYLk
	 6rCD+q3neSkgZLElZm1Awp2hm1ZIUngGf4zZEfDC6jBX188Y8iqaMofzw4kfqysgvbqwt
	 gH/zdGkacNQ4YWviw0VZr4u5ln8UKxAPyD9rYQXQ5MMhr7JbqSMwwp9b5vn1PuUm8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOeS4WHN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32308606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32308606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOeS4WHN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso749911b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402088; x=1798006888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
        b=DOeS4WHNkODpRzEECuVSYTVw5Xo8pgCNSnUnWuESCz7IqPbQGFhM6YBTB73t2pOTYR
         xZhhEVUUhKCxrm21iPAPipkItPZeVIOr1fBD0Y255KJC8wRh5Z/JXdP95NhCl/ye6dKE
         xR8JpJoPzws2XGWxe0bRpgvSrKW/pvWLdgBg0aZXlhSMIL3KVsBHxz12WEOzFoitckkO
         Gs4F0rONooW1F4Y6dF3h46VA3S+mp8cnsnXNtfBBfC2CWMo2M/TWHOFNIxM4NrabBTzk
         omyRFrnBl5pHTD3LW/pvyBBwh/n4a+25+noVES6iZblx2DMfJNY2zkYdy9YwUtqtgbJB
         nhDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402088; x=1798006888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
        b=sJvWgv3pLxB7wP3Vn3W7m7fXCXOINJ93KQoAOgml8DoTntS8jbRoQYqKM2lcn/MDQ6
         haQgJJ2xFe5th5+6RotImMg5jvgn8AksYhinGu9X/iXw9TD3w5ZP87j+LSwP1HVfZlxw
         U5hpg0LU2OaOalbzCMPYqxNiDW0aKbWzJ2MyzvHF0cDzK9r5ogxpsWPWI0/lP2mvsyNL
         Q7k+g/S9xUSEq+FZDh+4Bj4twlaSgQ1vVlHXTVrEj5NH7H2Ye6v224eVhmIyMwjih4vt
         fLSg884nMoFhNL+CibFocsF8XaHcbGTLoCknJNJMuERZ/nddp0mojzgqcQd4aU8LGpSF
         7xLw==
X-Forwarded-Encrypted: i=1; AL+hErHQZiK28z7tn8dPks+Y972NzhZkGKadcfr7k4Fn5wi4HY6JfS54bcVCKN7c2nD6i4ZfcVOLDk2A3QKGoFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ/h1M15zPsVqSZ+DqxsiUnyyVYmhWqN17CCOk+YBUsnKXrLxo
	jvcXLvZkw/0sEzntdsEOJJTAB93YHk3tVNHoE7OWwGBZkMl8u7DCGkav
X-Gm-Gg: AZFdTZfv3lyXb3ZkPaH2HltxPgpj9U6X0EPVI6yf2W92420dTxpydUQEo8LF/ayz7wZ
	s/sgxmqjJZwK0TlWNlh84ybjSvshBfewiduIUnkTkFSwNgaLSPHeLaQJ82QBIUQ+Xm8tjei79Bx
	i5m9udchzTbyQcU1WVVvDvQsRPver50OK6Kz5AaveKNmIv/c18s4jg2nmolL9hLz2xF3AnWlneo
	9XhbbrxKEwE/2/vbg7mBh4YMiBa0qvN5O97CIVHkbBGWFfY6J3lxI7o8s8UNAfOS3KiTbcqO+2k
	Hh+or2+vV42JMfINWOP5sSfK5jd3D5ynkMDDM9qmoz6mcb9JgAaT53tw+2C8Sd2i0P9mktRxOej
	s9ngSo67Ij/ym9GHsi2g1Lk8l63RznjlOu4x4ob+vKTU01NIRue5Y4tiHR/7KcLCvdILPdUwS4o
	/BgOFcc/V1yzXurP+8X3FqegjMas8GMXPSxFjMSmIAAxQMjUzF7fcLcyaw0ju060qFQ77fNw14Y
	YjHa4dWfahFzH4rrRTepTmRUs3lseGyv10PB/xBR/N3k/nSluCoHt92fjI25dtu+j4sCNBc3ZdC
	+cOwa5gKza7j0KAaH4O7fneCtgCRty2EBPqnOKkKEbpwg04f9E3xbeH4B754Hy4mj/cAxBaA8OD
	xFp97dqxZ
X-Received: by 2002:a05:6a00:6ca5:b0:8e0:d02a:bba6 with SMTP id d2e1a72fcca58-8f08cb1bf2amr1156215b3a.41.1797402088450;
        Tue, 15 Dec 2026 22:21:28 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:28 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] unittests: test_kdoc_parser: drop duplicated sections_start_lines key
Date: Wed, 16 Dec 2026 14:21:12 +0800
Message-ID: <20261216062112.72213-5-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

The expected item in TestSelfValidate lists 'sections_start_lines'
twice with the same value. Python keeps only the last one, so the
first entry has no effect.

Remove the duplicate entry.

Fixes: eea0d807dbd4 ("docs: test_kdoc_parser: add support for dynamic test creation")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/unittests/test_kdoc_parser.py | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 21462a1c391..af7ff39e2a7 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -487,11 +487,6 @@ class TestSelfValidate(GenerateKdocItem):
             'Return': '\nalways return 0.\n'
         },
 
-        'sections_start_lines': {
-            'Description': 4,
-            'Return': 7,
-        },
-
         'parameterdescs': {'arg1': '@arg1 does nothing\n'},
         'parameterlist': ['arg1'],
         'parameterdesc_start_lines': {'arg1': 3},
-- 
2.47.3

