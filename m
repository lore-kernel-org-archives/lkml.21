Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972805;
	b=gQ8XZnZZ3AQvJKJWn3zeG9J5Fxv+MrAj3APtEl4J7gLpqMWPyGKGD97lOAKpJ8DS3eDN
	 5BmQVAXeBPAjbI5zskGuGf5YswMROLNcj7WDK+Zt7aRbTKhcYE5NvyCkOkL9o8oJybYHX
	 4fd6MZLn9Dqsk9o8MDVOIE64x9CGdJQmoOl1bTGecl5wIP9vGC8Wtw5exfgdWJxy5372r
	 qp9Zy5kmT+sjTIxowwirU0uzQwPazkdr02cQX/WuTu3UsYJn6zLiugTYyUWTGAQQbLyZj
	 4NUgaQoM903j+CHqjFESrlGYHDsVkYREnkfXhkey8anQlREGmhu6KDz+EpHuRSWIcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
	b=PIzihNP/P4VJKFtdhdUvK9QbeLInBYyUhSlx70PX10efjNNALCWmLbZA6l3l19HsJNGp
	 EyOI8wdBCcQsusNTjHPyhTT/ygyJKiHltOqnxDkslqCiwcVH4sKbni/0NRPz2z8RVYlCi
	 dwuvOLtE5Mt30jzRvcJGkgrtVj96+aGGX/eGADvUXkKMBnmjxsreHLNN0YCEJb8PwNl5h
	 tO7w+qLUBENVLkHfYjVnM26q7wOgeek7XpBiF/Kllw/OoTqinjKSjzsmMfFUGqAnFpYIx
	 T8HvNXNVb3LKRlUU42BCCkEq+9PvrLqkUUD5IT68nRbWw/VbAsL3wnoIb+KfAjoF63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVFsyyNf;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48159606A69F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48159606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVFsyyNf
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1728262c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972804; x=1798577604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
        b=BVFsyyNfxC2ZxrRu68WmY6xIaaJ34NCP0eDs3ktRzflDGah5776VLd7hzceEmLUROt
         ikaeGK+kPQQDf++fjkph+cATkkZwIceYOkwHvV122eCpTom6do4eTDg/Q1ylQgA6H4oB
         +9x00ov49dSADoKACjTTVWriDAJ3bosjjph7snjXau97yQpTMFvAY0scUQ2V2BMEWsea
         2+WNGEJ+yU1kyaanyjtQZCwr8m1qxcz9FrcGAjW5AxpKdIF3p1lcyY1LHGfag8V9uxM4
         +vzJQLVPvB2Uz7AFy3TG4agB3N5ZFPKwNfIPF3PeiNj0x7TJtGnYwYHomSaThEKfPHUH
         px8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972804; x=1798577604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
        b=zjTM532noIRBQ96LDcbx0buXvbqPx3chDk2YNNySb7jenju4ad69Ag81zMBEqo+6x0
         aAaFchiTNZ9MfarqMmsiOMltFLH3E1Cda7GidvN4ukrAiEBc5+s1LsnZol5iR+qf0erm
         LCH65TgA7BQ1jd1Ll/cm7PJHoSTt8WI7VHkZh1bWGfcHasjEqi+n/htJnJmlDzeUHoDn
         NkGQhQRa5UmrKXr0MJlUdZPDKWEAaSwAAz+ACAYcQTg7WISfspGhhwT4ColGtxMlbR10
         hLIjD3ZO+OjPePRB3a4evc9Oiooipsp/owhmRNSbZcgMzMjLkOn/cx5oWWAAku2b3ciD
         GMNA==
X-Forwarded-Encrypted: i=1; AL+hErFE0g7ECOG98WJYb/zDYuAqcWRNXXwj1odtbNHG2cMI7ytkXP8VWjGmVj4mkpT8CbRbffvuhSw7trN1MVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpP+s7EU7CGAfU3DTEgPRCUH74d1xUL4DaHjPC3hMEKIDn56P4
	BshtDFKJ2FhXUS8w3KnIWAMd5cqg2NEw8pX1p1YAqNIuPTiVVHhOedTOegUV1KdGXOI=
X-Gm-Gg: AZFdTZdVrfE0uGdSen6JowmZ5PUfZoB0r8n7jDi1qnT/mXiPS3y3KWlisURiumyWW6c
	2i8vnoY5rdt3LYGNgF7qp84+ETbKjAbSfXrE85yA2aNsPuujbm3rZI81EYyejADhmIUr2VruBfi
	3rZ0tzt8z3rO1SPkZOQz57HLXV2Yd/+8LixOrvrmmpGtotTIxUf84NWdI6hy7NOkx2VUgzxWrQM
	GNRUSE3meP7L6fBvTgbJwL11HGE97AJcAmV4qC7unvFYdvRltOwUOpOV5ufMFb44ke+nqibqmrz
	OyB4fd8AOsubbh48sIAWSl1PMQ/6+F5XVNdqVy1+R3h3guLleV51Q9Ftd3zJ4aG9d4l0g5byKJm
	AhkHzpUa7zb+AOfsAlNbhQhX0jx85RkbbaYLLMaihCBH7KrqG/OU4OxBhs8dHvL7tkhpCjFrEYz
	XKyo3UPnHSbZ/I81R/tWxNeyMWj3DaJCEA6Blz+mdwg5ZNAxqQ1sxmMCdi5dYlTTBo6GzkFWtuX
	m9ma31z5bv80cs7OSU9LNWjUINE5nVj8qdgni7zNK1ghzjN1H17wm+ubiqxXkvcsgVdHwC+bV1X
	fXvZB7eACDq/lLxYjZ7mM1mwkt3yWFISJMSlqGghNZXQ6ItI5mYYdfr5ogBNFAEIFjEr2qPTB2y
	D4VVNDny+0FDBLpIqg0NXYaMm3VqX3FIwF/CrCKoJHq+cbp2xEJ86E5h74Nx7bpuwFQY7EOtX0Y
	/fACAyEiyfpEDdK3XvETk=
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr4153785eec.6.1797972804444;
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 11/13] pidfs: allow pidfs_exit() with interrupts off
Date: Tue, 22 Dec 2026 13:44:52 -0700
Message-ID: <20261222205311.269442-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

pidfs_exit() doesn't sleep, but it asserts that it might and it enables
interrupts when it drops the pid lock. Drop the assert and save the
interrupt state, so that it can be called with tasklist_lock held.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/pidfs.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index 8cede01a1bf8..460faaf713c2 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -860,10 +860,8 @@ void pidfs_exit(struct task_struct *tsk)
 	struct cgroup *cgrp;
 #endif
 
-	might_sleep();
-
 	/* Synchronize with pidfs_register_pid(). */
-	scoped_guard(spinlock_irq, &pid->wait_pidfd.lock) {
+	scoped_guard(spinlock_irqsave, &pid->wait_pidfd.lock) {
 		attr = pid->attr;
 		if (!attr) {
 			/*
-- 
2.55.0

