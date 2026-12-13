Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123788;
	b=UO9/XgNAQH5x2u64V3GY+xZA/FBDVd+H4LJsE8qwzMrxU/4OGf0BXoDQKIE4PhL59wh2
	 afoit00gX0wKdUTYR5VlFmAuxOgfaqO0Ujj8qr8ybSbDDpl3zhTGHup9jaIRpt2sFyIdJ
	 bI1mdJP918/NIzUVrAZtLkGIoTKckqR1tqV14EzuGseMoaFsqmM6hUMHbZS1Ot5BJ4Kuw
	 5zubjGuWXGzy8WmZxdqztpNeg6m5N34cvbM0icFO5vsjID7a/ottadK1Ve3UWI27W+lh6
	 Ucn/mxn0X53Ayw0oNFDAHBcgSo0ttzbIlbOyWQBzZpcuxMz9za50WskFQXIbEQ62GhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
	b=LONXkZLL/ND6BRkr+h9qMJAG7eXUYRFYtMRg+s0ZBeBMhBt2FZ2mPT9TJRMxX/hTpJP/
	 5tzcUJVOamx2mxMHmyd5iWqR5kPxJcD6NuZWonX+lboy0iAJ0XHVmedSE+/jDnfGbBZi8
	 D1vu+cPd147UA6HyW8niJxs8obTZ7RmrdXIjhuN5NC7uAQcfuWFeW/HgqsrYvtvKkJbdN
	 beooRCAhuRQw6yNnipKd0jaTiwtBL5l8eRpz807+Zh40nVlRz1abjcVCNVhHPbQIMD9EU
	 9c+RZ41gWOzLUXuJx9xswjSn1d5YE6R+b42v+8ZIAFP/5Hl+D/RNAyssgQLEJuHM+JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=InVVr4OS;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285C1606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285C1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=InVVr4OS
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02f04a426so18581685ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123787; x=1797728587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=InVVr4OShbX5lNsUsqE+31+g/4TR9RtdRehUAcMc1PHh1ELFBOcZngDUBGCrxufIRv
         UTx3V7Bg3xILxSyGwJpsN5QlMmCUaCdUquz2h9V2V9m92EwRb+eTBddat5L5aY1+mvnV
         cJomQU2SJvQvgpa/mYxwAjTsXYMA0FV95P8NJp/TS9rwKGRNiJCGBlL0ZLc4KwnttdgV
         iGlwCf9h/IsXul+l0jouy2R2zQ21aBgg8Ryf+GqN98F5q9oGgFsypLYOy51lWCvfq24p
         FHPG0yXapNenQxGl5/DNtzZwQIWTibNVvIIAaUswgA2uUZAkGkwldc5/v3BPZUJkr7cU
         ZFsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123787; x=1797728587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=wEG8l+wr6vHGE5h6FlaUnkFRtP7TYNpZRbdb0pAtt1xZB9uF9VANOoH0Rpxt1bX5Uy
         oGT/Cue8WBsq0mAO19MFiXHdnzSMFwOQ3JKITWsBQX1Z4PQ5S3ysbe3PGOpD/B/1aVQ8
         jL7JPxCJa+uhlTKDVXjDwiQrgPn9Dl8rb6xYRP+g8UdcjoldTTgGNymV327qNtbtztNq
         YHGkW2lHw1tRiowuFPfvX2i2dyLd7bRPLMJYKvc504q6dcsaHUuSbkDir57oT47N0sTv
         a9wTOY8jG6WzmSVwhxVT/O2PkrrdaC9BT8ysQCjqb2GEoSduTljr8d/3+dk/gu974OMm
         boGA==
X-Forwarded-Encrypted: i=1; AL+hErHOW67GKMWqFO+X0XDEvxVByiU8HVdM+RcbedZtwN+NhFeQUWGPF0DBQXs9wSph0ibxkq6TN367fRcZ4Rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXHP3gMbx29U0EXrj0wAknFKgtMcT64YsvQXpD2SqMFUQOMYN9
	d8XJKD44uFu8PgijBL+kRjJC3QXiOsSH8D9zpHDd6hQh4rzrOpLVWaPE2wKlTkXetoKceYSieB6
	IkbihuUUsZQ==
X-Gm-Gg: AZFdTZcllyQWT69WIR+HRh2g/sHRuroFJVbmC1zf0LcS9KxtNzjf5PLqQAs3IHR/OQL
	u+vEmf3hcGX7rokh/PHV5kR3/OzEM8CVOi5NP9y0bAfHXMmO73MG6Ij3Y6cMla7yUxVP+/aPfOk
	OClppqnRpns5V4CZ2/CKiofES5ig/M76VdV7AMHHYIub1GG80koA53bq/SysuUFkY/DATtRFNF3
	1SCTTirap6uhlIaQK0uzm954i62OeiI9Xs/GTxeDbjofwAU2SvRqxl69l0sk2ER26YlV+lQlz8O
	SHyvGQIRv5z6eiVIEP+HVNTwymcoyOjnIZCXYto/VV5LSsv9iK0vTRNJa6nNWCbyYTo6nGl9f6j
	aDfy7mcKTX0/of5qHp3oPNkR7vWdyAsG3Uj8H+s/oF8cuj4hS/cRf2qkV2qihyO7C9+uyJqmnFQ
	94D28YEKE4Yt7H7hz34VqS/0C3rIf0hMBFdHKVCbuhwb4hC6bN2BL+Ahovw3aLQK1x5LRlKeFys
	+XIe2QROKZZbX8QO7depmPkxvY65u6NFdsVd6gKlomUwaOWJRmwDTYHI3s8mNJ4ywTvVUUc8r5H
	oj8OvJGCcoqjaV3bg8BJsv8mbtYG/QLerBY9xaRn/W7RTrl9rClxkJ57G585L8ghKHJMZkQsdVm
	WGs0eL77Jbf9DnszFPfvk3tSh24EUIQ+gqV0=
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr24054485ad.4.1797123787454;
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Sun, 13 Dec 2026 01:03:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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

Both kcs_bmc_npcm7xx and kcs_bmc_aspeed request their shared IRQ before
calling kcs_bmc_add_device(), which currently initializes kcs_bmc->lock
and kcs_bmc->client. A shared interrupt arriving in that window enters
kcs_bmc_handle_event() against an uninitialized spinlock, while moving
kcs_bmc_add_device() ahead of IRQ setup instead exposes client chardevs
before the IRQ is ready.

Extract kcs_bmc_init_device() to initialize kcs_bmc->lock and clear
kcs_bmc->client once before requesting IRQs in both device drivers.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c         | 10 +++++++---
 drivers/char/ipmi/kcs_bmc_aspeed.c  |  1 +
 drivers/char/ipmi/kcs_bmc_device.h  |  1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index 8b1161d51..c821b1979 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -101,15 +101,19 @@ void kcs_bmc_disable_device(struct kcs_bmc_device *kcs_bmc, struct kcs_bmc_clien
 }
 EXPORT_SYMBOL(kcs_bmc_disable_device);
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc)
+{
+	spin_lock_init(&kcs_bmc->lock);
+	kcs_bmc->client = NULL;
+}
+EXPORT_SYMBOL(kcs_bmc_init_device);
+
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
 	int error = 0;
 	int rc;
 
-	spin_lock_init(&kcs_bmc->lock);
-	kcs_bmc->client = NULL;
-
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index c99e6ac64..5c1ce4eec 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -595,6 +595,7 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->channel = channel;
 	kcs_bmc->ioreg = ast_kcs_bmc_ioregs[channel - 1];
 	kcs_bmc->ops = &aspeed_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	priv->map = syscon_node_to_regmap(pdev->dev.parent->of_node);
 	if (IS_ERR(priv->map)) {
diff --git a/drivers/char/ipmi/kcs_bmc_device.h b/drivers/char/ipmi/kcs_bmc_device.h
index 17c572f25..f4f0d92a8 100644
--- a/drivers/char/ipmi/kcs_bmc_device.h
+++ b/drivers/char/ipmi/kcs_bmc_device.h
@@ -15,6 +15,7 @@ struct kcs_bmc_device_ops {
 	void (*io_updateb)(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask, u8 b);
 };
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc);
 irqreturn_t kcs_bmc_handle_event(struct kcs_bmc_device *kcs_bmc);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc);
 void kcs_bmc_remove_device(struct kcs_bmc_device *kcs_bmc);
diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 75c2efd91..7f8c8b09f 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -195,6 +195,7 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->ioreg.odr = priv->reg->dob;
 	kcs_bmc->ioreg.str = priv->reg->sts;
 	kcs_bmc->ops = &npcm7xx_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.56.1.987.g2ec0ab4260-goog

