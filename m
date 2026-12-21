Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811507;
	b=fDmVKAqoToipKro+Hsr4sE8IPh/hCPeVDlq5mLCfSlVjSMX3DuAPCVMtWWu9gRMgwy9x
	 ZzHgFyOZz+zsiNOoDtlhAb/iye8UjbVAkgekWDf7nIKKYTddQyeM8PA2Yr7rHHpBQQ0F3
	 5jYzC/1qhattvb1USe5j3wJ8Dkhp+F0PrvqwIlTZtOGsXug4/9/iI0mgUgQ65ANlBSXOu
	 SjG0+CzhgGVU4mfZioOPjeqiMzB+/ZxncXEschENAH3Y0W7uFfk3Qv1ErVCBPBMsCwq4B
	 fZFBIkIMyMA3AvHVW09l/NmgOpUPtDDs16daIOJV5iFQIHCSzo0kmQZrjrZSoq9A2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
	b=JH5jGqGlcdNz79LYxiOJVRr/Wf5fLgOVOHBmdzpYSxsRCtTbmrai4ToRTY/erYQ48Ocv
	 jVJLWRxFv/0UD3Z28xx9pmv0Bo4hpiqEzRxEQaMunJ+uwHy7H6ot+djjBPocahPKIVJpX
	 1AyYNcnDIXYze4FyAxqZ3szhGWS+lYOELy8HDAZGoW/veBdlETZJyLtSPtmiFtJ/59gHY
	 rCJy6chpfrQVSUojCCepyfqsSJWd1dhOyb2QN6yQLlrM86KKTQqowjMSDA6OT8xaizv/m
	 IexMDyqnknd0ZA0kGq1487MasWQsdiABOdCHmDZ6fOu15bWnbAvwJDBasZa0Si8bV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BF4606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BF4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so34000715e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811506; x=1798416306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=uCfEPvX+NaouQKUJrqdLdyVJCBYdXkTm8GvXuyHauNUGLE0uDSVBLrotEYLs1W0Iev
         0nWgdIM77xUcuMNbbuErszbd30ixL+LJPkohv2wVWLhcZzhgQmFAmqw1sHD9ZtBzi6hR
         k/B5INhr7+nzFk3XXAaWSl3jjDfmgKYtA30DH+suzRmFNEsrEHpOxLI5QCd9fNayHqDz
         ZarUFuih5vwJNZfyvglLK8wgL1IkGEJCUkT3cv6M95CpVkMJD5eflyFWkvO7Jl65cDjN
         A18XDovs2y9W9eso83CANKeM79PPShXnmmwYwB0qZ3j86jpdOJh5ghC8COizAxHol0sj
         AEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811506; x=1798416306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=f8XJmJnTRBM9QAXiA5SmR/QZVMSFEtPoZyLRCEIJcr9Qkn+Wq4IDY9h08qgQXPSKgx
         VF7IUBvrBtJTpOr5SQCZylTcaGiaJ2OykyITnc/RoXt6CGbnsTXQUwgJTBCzLMV5FvsK
         tYwwDCXeyGIrOc68nHA/TcgKEyfW9KaJuknvPR0TwNazlo+ete/811bE+T1AuqOeBrjB
         FzDzbf8faTfUhdq0BPhd9gPrg8EksIWNw/td1w3RioCA0uqQj45WN1q75R4lJFENqdOo
         IZAWsarkCJChMc7JYDyg5o6ftqiukjjya4MJyonP7wAOygHcHAVj1t5+RnzglQGHAnnF
         jxGg==
X-Forwarded-Encrypted: i=1; AL+hErFyrv9yqwt/enKDQ8wsqxRms8qZ8R1nwwV/w3/KQZ9hEI28ooQ6PFL5InD29Cymrriqs1A+p1euRDwkyrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGooKpBa4y2N4jyszYPO87X3VEevgpfGVrETYbTpF3+x70WUGFq
	tuw4sXF/vn6MmMyb0AMQqBrfjbAIIqpmzYrxlI47lqArAqpK3baw0RATgoGs2A==
X-Gm-Gg: AZFdTZduGSimLqHqI72aeqKDGcsrolczprVKclHFC6Bb4b18OSruNzf4HMvelm5WdWe
	u17KqJ5XqkacyKlHCNN1lrCpHbb6idg/Kni3N96T3adzPGM4CRB+Qc8NUwfa0McOkqw/t1tEkJx
	u2a8wc9/jyBq6l00/uIQ0rwQQmpFEaqfqbb2eebOumgCtsjl424FsJukeGJU6hGCs4se4iy0dc8
	hkhvUk4I2FSq+AmxVy/Z04mNyne8nAbdH8wO0RS7iiKSaItZdSjkYS0b2GZzLjveQbDtRFTwP+k
	grHHiT2RGgLrOW0E9XObSukciSzNz34WNi8IJV0yF7ul5yhadS2m3khwfyY9bjKipSTY4uO4RNJ
	IDBaxgLYPHMoLlNfXVqv67l+LO01MXKFxm6MIDhV83LAKOqgbg6tucg93i423GRf4/moAHBSYST
	Co0NA1hr8YlKbf+pzdySJhUxFgDnRduD4jcDDSbGSkA+Z2gmEl2Oz46Po0RLg53Gf4IimwODcgk
	VgvheNnu9kKmMaZeX9ssw3qlY1S+rRAMFNBKqvYCL0nPqkfK7m8gqVfsGvsBDOOqy/YiJsuzeGm
	tWrTQSmowkLAUPyR0x6tgJGm2t70CRsNWT4/HaiWmrkjyx3hE9edc1e3KvdPTOP1o5GJ8Zw6niM
	tYOJ98BprMNo=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bdb2540389mr98060185e9.9.1797811505639;
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm173369355e9.13.2026.12.20.16.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: rtc: trivial-rtc: add rohm,bu9873
Date: Mon, 21 Dec 2026 02:04:57 +0200
Message-ID: <20261221000500.765193-2-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add the ROHM BU9873, an I2C RTC, to trivial-rtc.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 Documentation/devicetree/bindings/rtc/trivial-rtc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
index 0bdf0ab4ff97..ea1883a22278 100644
--- a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
+++ b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
@@ -81,6 +81,8 @@ properties:
       - ricoh,rv5c386
       # I2C bus SERIAL INTERFACE REAL-TIME CLOCK IC
       - ricoh,rv5c387a
+      # ROHM BU9873 I2C real-time clock
+      - rohm,bu9873
       # ST SPEAr Real-time Clock
       - st,spear600-rtc
       # VIA/Wondermedia VT8500 Real-time Clock
-- 
2.43.0

