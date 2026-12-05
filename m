Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453912;
	b=t7pqIHLO3JtmH1kCMQ39MnhSPOD3INRmpcxdS86/VgbyxV1nJWaYk0G8oQM7268Mem+K
	 zsoMf+SGFwrwIn7p6F8+zSNsGcncuIF1m9zrFDJy2UKfArB2nVi9HioNmaFtRHnseW/3N
	 LYwrzHhuZN4hsvy97AGaGkOmN/Sfs/ntKNe7QSAiVBFBUooSbjci7Exjbbrpy46Z2OPrc
	 Jd+MYTxlmgYSilvniyTs7qxen0sfYuWQ5iJkRd+xdVVPIXIu1BQjlkxE8i1lrZIWf7L8I
	 yeI/DVDynFA9v/3ET9rBmZV8lv+SKOzOPms+oTfowRvSlBDXMmupfo5wBQTNQkefHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
	b=ghTUEIEpzbubpT3WmxYZLQ3SvLWIAFolcCwS3xuBLZnp8BxEPHRKvDOjrhtgJfqQTbE0
	 vOPcA4uPUm4crQPwpZVsPkpj519Y8dTZOWkGr9AoWTpRkXnVx9miVsCIChGfNSADUIGnt
	 1G4OT3mwfQ/Cor7k/WUKVhIR7kQLAGm1m8rkg3EZtUAck+w06QWrAdG2eGR9JvpsS33z6
	 nq4XG9da8EVIOarI0MhPJKRvVOWpIklbWOywTzPSa3wGAV4N7NYpyj1Nj7NzOkOUGVpMN
	 YHNe/fpCCH0PaCz/5Qw9rP9/ZGRa6WZ2YlLVlzGBnhEttjNCDhqt2e0LUE87prxiL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHXTEce0;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D57F606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D57F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHXTEce0
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a06e79e152so826732b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453911; x=1797058711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=PHXTEce07/3P15hRot/mToA07GfIOdJK3gQ4Ws4vr9+RC8jTSUJrXOIDbmTP40xzVo
         u2MSinqjn7kBhMey4aN4rklUNNS8QOWK140v3G3oSJBc22ijdLQPvRGAs8juxUK+kJD6
         BAgnbrJ5MpsEzKoRjGWOUnEUvKwCSG4jnrp77k+kmf7M8tyUVzeFCcjbczU3d/Tc0m0I
         CiM1+thiwxay2l7/q9rXq1ukiyr7IqG3GfB5CtXCNDfgjF6cYxFcRmSjwn30qept6FM3
         mf38Oo+bhq6Y+mnp4npiXboy0sXIwumyPecSzSY9mb+BGrT2S/flmHvMhw9e0QmMs61z
         PjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453911; x=1797058711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=OXgOn3wbClyujRy+cAnoPpcQXpBQ8Fq8KK7400YRmug1f8fT8XK0ei50/COcw93hmS
         x9oGNrGzvWHzlG4ijgLTY/qoOPfpOaMWJCPdsrXcl390eYkgbxHrrbFFIJE9b6Gxk0Xl
         MUPAfyV8Wby1TEIm4ylyJauaJVmgxANKoDWoHhxLr9eEW+jnoqZzqB+/w3Q+TWyl8gC6
         wv27ZmbZYkd0HySIg6InFsRmAX+1rMO5JOotTUkB8s8P6raKQDw6YfbzWd5yGq+XKxgD
         +DE/sXnmq/rmys2+Vli95C7ndY6supr3qIO35lFhBdN9mu5dp2XInWQOUJaikW24UG6W
         nm5w==
X-Forwarded-Encrypted: i=1; AL+hErG4+/ztr3TKcc8TZ2TW/dOxqChpHeya9KhC1eMdEn2l2H9rDQC9vRxtCpoJgSk8Ml8AFdr782NzSr+E8Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3kCjqRBMHK9F5zvHaxn6kgiBMUBA30QcuYn2o/mMFOoxNbyJC
	kNmt6Gtclq5P9MDKi12uyYWt1ICAqDxccAwevLM76+Tsk/iiMS77byy9
X-Gm-Gg: AZFdTZe3TdMV1IK4aYV+wOvccUKrJ/sZR1y2rbkLoCqSmODSAzqJAYKmsBofdKlqUWo
	EMwKmwCgbYHznb9iHdH/B2jZqJ17/EN1zOKr2iVttklRZSf8fsrIehJJW7W69KhRSCJ7likg9jE
	sP4yldTGcKSReHX3aXnTArmrr4ce5f/NXcZabUOjOnP9GNWrHT4Be8pONEaAw23BwEbmIz18ju1
	dmflK81cmZVLJccLX3rvHZUq3ZNN8YQPgoMWgZysZGvncbpEOqnny+GN5hyJDvJwoxktTl8pLhW
	kjMRALg8UYE5Qwysh8/7FqI/cWQt8FCEItR1XtPWJ9qo/A6cxEEiBLx8b2x1SwMW1ZoHM6C1ICT
	/5nWE6LXbC9urvTb+klEP3BggL5ZNLdU5NonZq+OmexPKyg9Trig4ZApzzNuSyBVzXu3MToP7XW
	CVPDFa+mWTXIqQ24SnmyfF1Buanx00PiaJIWtVryLWIxcqwvUiWBC7TWhR69PONwv6jF1hBciGD
	m8oQH0zstoT0Ku5SwIgOVCoKLXYv/e8SOm0xndtW0aE/GSUSrb/XCmRkacVZlQRev3m9YYTfijM
	SwSHzbtQJ3o5kShLU53rEGnurK1I3gb8Dkf294z8LiXt3fPP4Yy3CH2567x0
X-Received: by 2002:a17:90b:1846:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b5e0659d08mr3113120a91.58.1796453911478;
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm2885905b3a.15.2026.12.04.22.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
Date: Sat,  5 Dec 2026 12:27:35 +0530
Message-ID: <20261205065735.382138-1-shaunakkdatar@gmail.com>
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

ia_css_refcount_init() was using kvmalloc() and memset(), update that to
use kvcalloc() which returns zeroed memory.

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../atomisp/pci/base/refcount/src/refcount.c     | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
index 168180f3873e..b4be21955245 100644
--- a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
+++ b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
@@ -59,8 +59,6 @@ static struct ia_css_refcount_entry *refcount_find_entry(ia_css_ptr ptr,
 
 int ia_css_refcount_init(uint32_t size)
 {
-	int err = 0;
-
 	if (size == 0) {
 		ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE,
 				    "%s(): Size of 0 for Ref count init!\n", __func__);
@@ -71,16 +69,12 @@ int ia_css_refcount_init(uint32_t size)
 				    "%s(): Ref count is already initialized\n", __func__);
 		return -EINVAL;
 	}
-	myrefcount.items =
-	    kvmalloc(sizeof(struct ia_css_refcount_entry) * size, GFP_KERNEL);
+	myrefcount.items = kvcalloc(size, sizeof(struct ia_css_refcount_entry), GFP_KERNEL);
 	if (!myrefcount.items)
-		err = -ENOMEM;
-	if (!err) {
-		memset(myrefcount.items, 0,
-		       sizeof(struct ia_css_refcount_entry) * size);
-		myrefcount.size = size;
-	}
-	return err;
+		return -ENOMEM;
+
+	myrefcount.size = size;
+	return 0;
 }
 
 void ia_css_refcount_uninit(void)
-- 
2.53.0

