Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116042;
	b=iIsAlMVxp/cjkg4RulB5W/OE6t0FdOc0TdL/E8Z8VSKMpk+VSux42M/8yBbs7I2goYgh
	 X+NVV1spZA34Q80i77deF5qwehh5noUPsASITQUKR940qZBMu6OYh1IEwOP4QQnZigAUY
	 vahQULhfUL2Kh8pgT9pXS7hVq3jWFr2J1ivUMarVvX5FNDaZl3kLQ0A4IoLKAyC+AZ7xC
	 oFps2oGw75bG935FXspvGWXm4z/tLWn0Pb++VBVC/rFGggS3mGNaHYXkP5ZojOBtlcw/5
	 /zp1ghaYUkLVBdwOv6GKtpsWn4eRbf7O3EktBYr/rUKxZfVyD2f3XuM/he8GSsDf4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
	b=YO8ntsCwecVLajLGLLDzwmP2yGZ4phNXjQDSMxJ695am1vk22sbUnR307gYGiHAJCXtY
	 Ae2R/C/HvNTLyqSbarMhz0cLj0ZP1qnlSHv6RJZ16QeV+TcF+eeUKKIomyLh1uwEQU1Ms
	 +UTmX1WhxQhxjZgeqStF23XDqrdI82OqQNbCandT6XzF9IIXCapXsjKnPFdnYTSVcyFbA
	 PY5/VQF+fknyNYas0rjxJOXC58zugD5B2x1u54bp1t8ffpsKgZsf7fZrLsOIcm0jJcdKS
	 vHfKkvowU+oh1sd8YfCz9w41Pa61AbWGOZxKsKv8r0ie47twq513AMJ/yB9w4Lch04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Lrp6K5g5;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3DD606A6A7
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3DD606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Lrp6K5g5
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7325915a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116042; x=1796720842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=Lrp6K5g55Q+AKqbgCwcsVO3eOygEZh7rDtz48UhULIOqohppxihSWF1OKlXO1FTDMf
         Z81dyDfXEo5JqWVyV7ac2CRgarJoKXK+kL8zq08gp7kQrVvI/boAdOQOkECd6hRlf5ZE
         Be1KuvsBTV+zKHO53hg7wuvugCxRTHn/eh6G4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116042; x=1796720842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=MScaiplRdWJv+uZ2rvDV0QVhoUEoA4244ZD3g9qpcqAQ0jTTBYT4Sk1FULOTs7C29a
         Fl7FAwjIQ9GEDXZXF9pOxHHl3/rV/T+IHVH2l3gSIUDJxWVVHukemrzkm0ZN1XWOtRXh
         t0WGhU8g4zIcw/RNZTbaOYJQRNDbIyyfGKg88h8vfVOfqh5mSWg4lhxKaFKHnN/Z15fZ
         tCqku6AV8q21tFAC+Pj84leIDU1Z1Wz5MbPMGWhmNTS2PXbgbpEetQ2URonDtqmPKvwh
         UIa898QmdWdl0MdzdZLggKmCIoOiYBgpHxw6I3BRABOmxYbnbgYzo/wfgsfkkcEF9DCb
         sacQ==
X-Forwarded-Encrypted: i=1; AL+hErHnoWggFtGDlRr6G56JwHvGdHHnxKghSyjuFMIlFAh0wmilvrbwIcwgWEUJzEujCf8R5UgDjAHu2gEEwZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yY5gyMuyS6cPV9xem5D11hyjzdvaG7S1FJ/pLqU9wgFerVuc/
	ZnWkc+8GH0wOeEtQzvLcwpykfj4xSqwiC59YoxIVOxXNZxYdUafw2AU+PTWF/eDpbg==
X-Gm-Gg: AZFdTZc/9uZfBqvDd5dqUOS7cM85ob/oirUrkK45RBzp+XdQFnewCKMNUJP7aT/RJ7A
	iR2elzwv2wNgg7kllvRrtYaFf+8HWbDleOtSF9MIgEloIhulkTWxroqD2Fj6SVeBRXoWo5AN2tV
	RhL5SwV6kge9Xc+GDSZ3MdtuvEH08fE9EoUBoYQ81anxN4nU/YiCfF3Nppaq9fg0ZCSvJSf74j4
	pnTFZTNTJp0TQyKG7gPRodTTzuuTVUNu/uYKNs3Kr4lgViRaVnlsZ1aF2WLWHZQK6KyomDLyTSp
	HssZhEq57xmlhAS1lW5if+pY3lmDgyA/kLEVTjNKvSBYKdVm4Mcm0T9AY6cffLrsFbXj5eydgc6
	xtTqNj8x8qlANGOppjEviX5zgUeT/LlxGW2BrH7hm05kbuY17etY7XzSdVpnncRRMv41/zKOeVE
	ojq48k9Vj2Zf1fGS8r2yry6lVQtZzPCcFSKop7lbE/HQ67TNVTHpr0lj/GcoqGGftox8pwx11uM
	+8vBrPXiK9ic8LaRlhQszrFzQwSXFxeDMlxmh/vuxswtdautkZhehPEPdG1ADX/HGh91quha70Z
	azd0b4gM31F2cIY+NjLaFU3wE+QCet/wUkGWjdXM+qTvkaQ7U4MjcqCGn/sW4G3F1u9iZWdOPWP
	MGz8Gt2S9foEEC16tLQ==
X-Received: by 2002:a17:90b:5289:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b41c92c416mr37330861a91.42.1796116041559;
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 4/7] zram: remove out label in recompress_store()
Date: Tue,  1 Dec 2026 18:06:37 +0900
Message-ID: <20261201090703.1040645-5-senozhatsky@chromium.org>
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

The only two jumps to the out label in recompress_store() are the
alloc_page() and init_pp_ctl() failure paths.  Return directly on those
two paths instead and simplify the function return path.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 76778089b376..9b9c21e6aebd 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2594,11 +2594,11 @@ static ssize_t recompress_store(struct device *dev,
 	char *args, *param, *val, *algo = NULL;
 	u64 num_recomp_pages = ULLONG_MAX;
 	char *kbuf __free(kfree) = NULL;
-	struct zram_pp_ctl *ctl = NULL;
+	struct zram_pp_ctl *ctl;
 	s32 prio = ZRAM_SECONDARY_COMP;
 	u32 mode = 0, threshold = 0;
 	struct zram_pp_slot *pps;
-	struct page *page = NULL;
+	struct page *page;
 	bool prio_param = false;
 	ssize_t ret;
 
@@ -2689,15 +2689,13 @@ static ssize_t recompress_store(struct device *dev,
 		return -EINVAL;
 
 	page = alloc_page(GFP_KERNEL);
-	if (!page) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!page)
+		return -ENOMEM;
 
 	ctl = init_pp_ctl();
 	if (!ctl) {
-		ret = -ENOMEM;
-		goto out;
+		__free_page(page);
+		return -ENOMEM;
 	}
 
 	scan_slots_for_recompress(zram, mode, prio, ctl);
@@ -2727,9 +2725,7 @@ static ssize_t recompress_store(struct device *dev,
 		cond_resched();
 	}
 
-out:
-	if (page)
-		__free_page(page);
+	__free_page(page);
 	release_pp_ctl(zram, ctl);
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog

