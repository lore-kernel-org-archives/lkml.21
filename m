Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116048;
	b=VQekKXSwmCV3XTiWeAsnsP8DgmO2GmCvogSGd5FRaI8N0cWuvtBzTvKelc5Ff6CqvuHY
	 lZnH8vnzssaIq/pRyILU6t/hFEl3pyZR35naszpQvrNc9az4WhBX6uON3KLfPaf5+A6Jb
	 CKN3HvLW/nHEO0qp4MtVKgDs6/9XQmqpeDuSWNdB/K26NU3IZwENVNSF3VdFlYcjncb3g
	 CjEx84nVEJL/haP78CBTUHcz4Eda+MeZcoBOHsN6LcKaWi0C2pREt3EvTy+pTVPp0ZUKy
	 MF0mdxFvD6kAfpoibZ7pqtMXjgKIDMRRdj9QOMfQt0U2gOPIwLTJJ6qC4QtmEuVg1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
	b=GTESe12jgKhAfyrwj6qGFPTINjx2jiWxoNDOxgr94REBnH6Hg7TEWXKzkT9TnDjHeBhT
	 ue5X9/1SuJ2dRGlg4tAJKs5iKWECLWkhE7gkqTm1o/IV7jUtEcZT4kaIpd9UZowShvfF3
	 /aZD3/aRfsdCaAZ+rxXJGksd1+q8R+h/f+C719VK04UAbk63cMJL+4nX9dHqGNrB4y3h3
	 b3UdY/0KEaljPAsu3wlhqaQOGb8xxmrKbYHEyT7j+XOQq19kh0MyWlmQbcweATs3CPbau
	 k7deYdAOfALA3czAbsNrBg0qZFJ6YzGbodiRZ7fdWDxXSojlRLnPg0oDacy/mY6LD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DRyscj1T;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EBD606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EBD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DRyscj1T
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso4790668a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116047; x=1796720847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=DRyscj1TpWOo93/PAA6vVd86TO0WkY8YPKAZ2d+O0D5Tl3aUvlZOPgEj3DEz689D9i
         iciATzOUiD56PPFmSy07Nal+ruKeqg+FG8uFhsg/0r7TPVIAh1f9kdoMAH82qVEv0aVq
         x5zFUmQ3UCyizaDn2tM4Q3ztbhi+rp76nBjrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116047; x=1796720847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n40PetHNIXr4yFDXf3rsop5Fmf4xRUm4w6gEBim4yhk=;
        b=eV7+hhF+rnpNKyvQknhhlaqSBO+VI2MOFyudzcqmncAGfj7zTE+Y7hdz2OywGlpYPr
         bqU76uUkGXyNwjrIT+5wbAI8ubbVFdvn8aXAAEVYI0h91wwwosJ52xhZ8Qhg9J/y3pgq
         39GTiABsj3AusCtXILpY0b1SVab/gE5bZ+SuZz9TunLnhhySNaxnINLXVfwQx423sNF4
         ZDjOduiswJsx9b0KT9eyiQi3+ryl6JPth5HwO7HsubP/y1Hi3sh3auWZ5BMmqSl9v58k
         Y++p85vfUoUq8tWJtek91oIOlPgiA2YnsnCRTlGIEbvHJFIz0x0YZD36N1+PDI8kcqnu
         V8pQ==
X-Forwarded-Encrypted: i=1; AL+hErH5kAbf+qsV+REYO2RHJIhPD083PJ8YzRIfZrRRc1KiHjMVCMee8XdS3naS0MhT7aH1Rz/VLNsX2crUJQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OLFr/DJ5yf02y0CrOgLJgXhcugHkKDluQvZ7sZnG0GOXrYNuw
	GdEve6D1M+rxc83/07/xxzwp2AGH+lbCZP1V3qL9diQ6M1u6MGMQa/1ldlMA/HIH3Q==
X-Gm-Gg: AZFdTZd6THAr5jrbPsuNbBI+K/ALt2g7FkVmZYKjcj2ize9LXrZrUeARUIx+g3JuZ1i
	MFMiLQ9K20eOd3lo+7SH/5RGD/i9M/viwiqjYQNfx3OvrHA/TJmdlCtOCVE2i6rBsM+5R1OuW7h
	EAISnCR9oxpLmJqX4o/atG9lZ23ENBWN77vZWAE0Zd/FVuIFncN/1Hrtabqw4etQwfNNCEDjY/f
	2YYcHr0PD31Xpy7cQoiIZ89WkeDhA76mbDd86PKWn2AL58A90CZNgmK7URbsfhQajpj86rY/PFE
	7awYYJAiw3Q+a2Ky/cpdDMLqgUpe9TsMZcthfbFp1hu2MM7Vh2Slxgg49gBMS23AvTswls/KcZ+
	ZK+KbKYrixmSazoJZJLS6AFei00WnCzaFas6njboZai5P482TBx8QxTAcEyWJ1lJTtitSjyPam7
	bXirisKRjF+W6xnEFZ+6jTusvotz+iLcObXugOjhidc69VE3c7h5a4WCnRwvUxq/bdlfKXR1Set
	hfl825ec6M4FyKdO5TfCErHOycxgu+BTZs/GPriWc478elK/31GqTNjGPMmKqM/5zvltUpy9GqK
	wcF8oQP7BN+c9WKBqgWYGJbWg+pF71oWMil/IGV62RLD3B6CKZMH0QkfIl60pMV1sETS8FHGHG8
	0cBWdZ+WV0rP86YJwSA==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr32994281a91.36.1796116047370;
        Tue, 01 Dec 2026 01:07:27 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 7/7] zram: rename mark_idle() to mark_slots_idle()
Date: Tue,  1 Dec 2026 18:06:40 +0900
Message-ID: <20261201090703.1040645-8-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

Rename mark_idle() to mark_slots_idle() so that its naming
follows current zram conventions: mark_slot_accessed(),
set_slot_flag(), etc.

While at it, fix up the comments (there is no init lock
anymore, and the cutoff check has always been strict)
and make trivial coding style tweaks.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6a48f11b26c0..36873b655d66 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -429,10 +429,10 @@ static ssize_t mem_used_max_store(struct device *dev,
 }
 
 /*
- * Mark all pages which are older than or equal to cutoff as IDLE.
- * Callers should hold the zram init lock in read mode
+ * Mark all slots which are older than cutoff as IDLE.
+ * Callers should hold the zram dev lock in read mode
  */
-static void mark_idle(struct zram *zram, time64_t cutoff)
+static void mark_slots_idle(struct zram *zram, time64_t cutoff)
 {
 	int is_idle = 1;
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
@@ -455,8 +455,7 @@ static void mark_idle(struct zram *zram, time64_t cutoff)
 		}
 
 #ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-		is_idle = !cutoff ||
-			cutoff > zram->table[index].attr.ac_time;
+		is_idle = !cutoff || cutoff > zram->table[index].attr.ac_time;
 #endif
 		if (is_idle)
 			set_slot_flag(zram, index, ZRAM_IDLE);
@@ -497,10 +496,9 @@ static ssize_t idle_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	/*
-	 * A cutoff of 0 marks everything as idle, this is the
-	 * "all" behavior.
+	 * A cutoff of 0 marks everything as idle, this is the "all" behavior.
 	 */
-	mark_idle(zram, cutoff);
+	mark_slots_idle(zram, cutoff);
 	return len;
 }
 
-- 
2.56.1.839.g22a8290db9-goog

