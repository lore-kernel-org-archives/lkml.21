Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097082;
	b=UOnKz0/s9VcViAKGmHMFhaHi9YwQa2hyoTw9QckjQyjeFqZEbcm/NkuaJoMvajAT6lQn
	 3xCsrs20PCwEmPN9WynEQ4qzx0niYjIL+pOfK+SEvKx0zuGMbVCKxuBIBFYFbLzGi0VYi
	 oNoXjqw4o8JoC6+ZzmBVj8MfpWvpARmMMLpInqTFWFiY9rqHwhyPY9kDz9j6879rByLsh
	 NQDuOcdUGR14WCyQOeR1BEZFPajJKUWUMkCqucA3Hopms0GTDYb9fReOD8g2y+iDeina2
	 S2jTPv1ODazNsU4euxZ9RxqYbm9ajL7/axFK72d+OnhfbICEGfFXHSc+t1mhudPU6cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
	b=mUm1XWV8AZO93PPVd9lg2ZlzbmgF6fp5HXB9XL7T6IW0fArmYoeBaR4kNMrpeOzhY9ML
	 k/cRe07BnkVIJeoiTzKaMMXLeFC0L07EYqcxDAuZaxSkcKOt3VFqhQyJ2EX/zZqwkut7h
	 /Bblj+qXSwH5AkKi6fsU5Aan0COOdsurvX0oooN7LYkBbwjgS/vbETTqJVgxQexfwbcgf
	 Y8nbXyqFP8A3hPSoqkxF3nMHZGt+FSJ+D3KaEB4RKdYs2DEm7fYMhOU0ZJ0uy5Hlx26BD
	 tZs8CKrCpkrvD0rVDFjHJE7FNzykS/1DVkesI8Q971eSSzT0wnT0HRqgn+5tkWJyZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxgVPXUO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B91B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B91B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxgVPXUO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so19013545e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097080; x=1798701880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
        b=RxgVPXUOqaZzusROOOfd0jLYdM2PbUo3SZToXMiKLErtRrsW8FRjMle6h1GK7ER2E2
         XyCZd3lbD5/OgY5CA91lzLGPMIYvtz+MEOqiR/OxDbPjlUJN4LJlT7n4dyd6QSrG8gE/
         4ivKhGKIOow79EvFMqkbZx/2k0R7gghgtt5ba8Ko/QkDUoXjV1HQiyWsk1byENRMW5uI
         TpE/L1ms9+DfofG9odK2z2FZufmnugVbiRoNXmzwNQrPPgHeJz2xZEvoO4JMGl84uoMF
         MoHt2xU1GE3Uj9tjVIBejgxY/bNC9l1ep9+XKGmmB4g0HU3vnFYx3DmulxM5Lwpy0F1C
         0KRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097080; x=1798701880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
        b=stleLOZx3kS41zv6KqmL0L2MWjlTHR83WAHF6esaFpCOxFpblq1OCGMy0jt6KPiTv4
         V9sTdzqnvp9ljcL4M2QNAXVSg2NUr/taFACw2UUrxUIYG3qxl5QLNnWPHtBXhVZOD7wK
         XxI0SgcR/D2yvKLz5fGO0yXPizctnEm4Hz6lQXgwGM+PoGtm/H7Y41+DzUpq9XxSPLYZ
         /j/17I2a1FBEa/lzFz2qquczjhCh2ZlTWqBJe6u7mRAe9inrqWAyuJcarrZTsKeJ3QoY
         2sVVtxwed3gzs9zTJR0jjreb5FEcfwixYk/8NJl6wogUQ3qdAiIHHp3nc0F76fRFMS8Q
         GgrA==
X-Forwarded-Encrypted: i=1; AL+hErGRiOMfrzUMdXAQeWyMZ3P2GbnEbxYUu9wCiTo6X2kjLZfHvBdChweVHeIFz6ueqiZaxp45mkckt1BxMK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+lAOUXlT3tJOSNaaLWWPcBpzjn3kCvmomtTaUAR8jG+z6CVKV
	e2qcuiv77ylcvuo1s+DuWj7qf0IurknC3/qaQOUPA9uz+qhzvCGW/mL9
X-Gm-Gg: AZFdTZeiBVp1SjC4CxYWt2pgDBO90z6CEo+sH1N/DbvOH6cvvUVdcjzfkrrTXJmUN8F
	qFQ6GZrmsjb1TN1y5p3CIdXUWv/zcvDYqXBkU/ROwXOK/Jtm+SPdFPm4I35kInuM/uHQ5eNP/Lv
	s74VxGLQgpfGsE70/ILPwFCbQUfb19aoHoMk7oeLFVrhwapNP046X+PFMNmy65VyRuq8ZVgUAYx
	N1ZXAMa2Qlg002j3T9heYArJdkTApvkYSrl8Zjj79dh4B+L7QDyPSKnndylUUwirmxYIP5fCfMo
	gKbAD47WKpiwjInKrI043TqhS3/AipFAc+H5BlESoXZRzMMppNE4aoCDSwUAiIEcEZa7oFF7vNr
	S7Q5vqO8vjqsjNaogiS6lqwN4V3kZec8aSKecbhxEjO8vV0ZMUgTfveHBoXeadVw8qkq3e07Lxf
	FsToGQKDAIMroOdUaPx1gtkiJgq0Y6ErkNLWYzsiDz0/qfF6ntheiEINNwWAoH+N6TqqA/WBm0V
	Aotpw8+gLrdVaByrdOOIAAljAOQJFAN8x9pSAoublfPn1Rjn3ZOyQLj8QOELI2rI7IKST1nKg54
	j1te8SkvYR7xGlgjmlk93hon+OXR8QuNhJoV9xAVD/m7KwJLvu1LFXzY
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bdcf8bffccmr141336995e9.33.1798097079673;
        Wed, 23 Dec 2026 23:24:39 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:39 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 0/3] fs/nls: clean up and annotate the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:32 +0100
Message-Id: <20261224072435.2834522-1-moharaka@gmail.com>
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

This series cleans up put_utf16() and get_utf16() in fs/nls/nls_base.c.
It started as a single sparse annotation patch and was split up after
review of v1:

  https://lore.kernel.org/all/20261222134959.2148853-1-moharaka@gmail.com/

The review raised two points. First, why the double-underscore byteorder
macros are used; they date from when put_utf16() was introduced
(0720a06a7518) and the unprefixed forms are the usual in-kernel names.
Second, that get_utf16() takes an unsigned and returns unsigned long
while put_utf16() stores a wchar_t, so the two helpers are not
symmetric.

  1/3 switches to the unprefixed byteorder helpers
  2/3 adds the __force annotations that silence the remaining sparse
      warnings in both helpers
  3/3 makes the get_utf16() argument types mirror put_utf16()

Changes since v1:
  - split the change into three patches, as discussed in the v1 thread
  - use the unprefixed byteorder helpers (new)
  - annotate get_utf16() as well as put_utf16() (new)
  - make the get_utf16() types consistent (new)

Note that patch 2/3 overlaps with the get_utf16() annotation Hsueh Bo
posted earlier:

  https://lore.kernel.org/r/20251112083324.60209-1-HsuehBo@126.com

If that patch is applied first, I will drop the overlapping hunk and
rebase.

Tested with "make C=2 fs/nls/nls_base.o" after each patch; all patches 
produce identical object code.

Mohamed Lamine Karaoui (3):
  fs/nls: use the unprefixed byteorder helpers in the UTF-16 helpers
  fs/nls: annotate endianness conversions in the UTF-16 helpers
  fs/nls: make the get_utf16() types mirror put_utf16()

 fs/nls/nls_base.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

-- 
2.34.1

