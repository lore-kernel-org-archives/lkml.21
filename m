Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181434;
	b=RwAeEqlHTaIoICP4vge6JsRCYsQ1w+0HZC59ju1FXFZ5LrpPZMJ8cnLIN/5Z7aALpyxf
	 lS2+h+cevMOHHEzXAb2Xn45pNMaDbU3Lz6RdPoXSLVLu4l/s+dV4Y7rvqx5vPCAoEHtuU
	 vzazrJTxFoITJpJ24q+Gc6MszG/yIcWWsbgBa1Wghm6QA7DEpigwL/doGRoGrWkEQgZUN
	 DWIGS5nsdvoaZ9GKPl8V7gadjjz2+8yaTXLyFRjf5Ci2PSNPRcZMGLN2WZtK1ZzPGawrz
	 1hMFgG6TWdto3f0n6hWnPs/08MUjzfvkk7mIXR67yZHFOsJH9+he41QmqN35YKTKoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
	b=DaLCUEn5SnCEFXQDtlfetOt1rczbKmVo2001ZnE3eVot/QrJdYATP9HcNxZ8dtaGn4Pu
	 R6ExHw3eaHhgCfflWMdf7lDwvxya156EB8jEUHW/RPe+6uh5rbs+8nCyX/XbGpGLtMWbF
	 uaV0uDm8O53KBJ811skUaTVWxfImcBnCFZHqGXT9uvdDR0HZ5PnAuDuDvC55ZyToUy9IJ
	 9IjLGRJZMlVDrzTZ2fqZc7gyoWhmymFRHfr6xaibeK5i4orenYoWcykenLsJ+Ch3QkIfx
	 Y4FcPWk2skQp5lEwkgX5djeMehQYm1Aa91MIDC5EmLdmYYFE+XBaBVEogtJAxdK1TpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXEWo5gu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE63E606A6AE
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE63E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXEWo5gu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11964493f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181432; x=1796786232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
        b=TXEWo5gunYqwFJT0ha0KPRglo97Cn36C6INkLBT9VowxGZRKutlDNdE2hUV3svjgff
         NGTU++QC/4nsaTP3ubvqjl2imr3cxYq5PfDpiKsQ8Ei//QTuJjf/tyW05E1fX4TJhuJ1
         kdyKPJX/3oLKe6C2SRFLqPJkVzBPizLuzbkY0/rTzh7gkYpzK9/1DfpO3ButbtLFeEVq
         JtupZVa2YMisJUPhmFLpAkMN2axENZgrBfzDgYjlLYmSIw/SpLmv/qOGjq7l7Y17bcuq
         Qj3GPUF7RlLvx+EPm/td1CJIs04ulnx2iJ4S7bEyeVXqxgyPvUOks2WrGP3NwyG5x7Tv
         mFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181432; x=1796786232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
        b=F0d6ygeesBG1cRenvuv48E4iKmR/ftTRpmSiiAFr8mm7ILgiiPrfvVwYfyA339DN51
         37Ei4RKdjmy1Y1+WMfwZBcsZsE0EJsunwecZXb2KV+LYwdIhwiG6Q/JsKhVm3nTC0flW
         WtBRN4sDJfulClTdCF0S8Xm7ciGc91behejggvXzsXBBwUVBEsS4VChNs4Xz5z8ozgLF
         kM219qLH+AhXzpJmifZ6F/a9StEjPTi/pTBGzUjFxDx+991y1IEwI4xd8ncD6Xvs49fb
         chLTNdr7zZLjYJpOGNwpkeVX49vmCL/woMSYoyyW//8P/1X78wkjpXydgz7l003AzzVh
         wS4A==
X-Gm-Message-State: APuU4Z/eZgWWOR2AjrWXXBIlWJuchywxM+B5OtKhCVVAhy5d1Crk0zfD
	6ekXLJDfh6u158ddzaDQ+zwEZylnP2vW7LV/jbhVLVQ9T+XvLm0ldYsimRIFIkQwMsIuaCLw
X-Gm-Gg: AZFdTZdpwcgOj2+X46xXmerPHtZTt/5yQJImA0oAMAHJHQ6FA0gJtW4cDquLaI/s8pq
	31JaZwEVV/kDjeCOqxr2EeAHBiT0msrFeDCSmvtr4uZImTHLotl+S00BhjDe1tZR2AuXQT99+Hw
	DTmalK/Xok5KeJYpr4k0QY6EjDa+0Jh5kAAx0LJxv5+ED/3K46dYyhQG9Upk8RF2Ut59vRcB65+
	jRIKzVoarjidAxCksjvW9S7LtyNMCHHzC3ZJKVt6U7ks8pI7Dk6xs60qp3LjHpn/8PZBGqxQTGU
	NyKfVzAAp1xZzNAkLwdLsjYiTJd43wCDp33REy70rf16pcW/UQuBCE+QvFrcj8f8DI1vU9pzm4M
	G5Kmt8WOWkBYi8MZImLWXbHSWswvP+YxbXVa6eqwQ9KG6HWcPlEuWf4gUs+t5/Edk3sd7ttEnIf
	7O5tVf4SCM4yRmx+rs88fyUhfjQ2kc+JcQX5jecmYoQsN2Di2Vq0SVJSGgqUKVU5dHOCN41hWCU
	bXt5NjQntDuw9zgbJ4KU5697WDvjbkvGFIkcUh6F/kM/lwDbbhtRIt+KBeyDEyMz8yofRkqokvH
	0AFrTfO2MnZ11hhK3/k+TlA1I3KYkNLzYh3XZw==
X-Received: by 2002:a05:6000:3101:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4abb36785admr76976681f8f.31.1796181432340;
        Tue, 01 Dec 2026 19:17:12 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 07/13] null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
Date: Wed,  2 Dec 2026 03:16:28 +0000
Message-ID: <20261202031647.1690622-8-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, but struct nullb_page embeds a bitmap with one
bit per sector of a page plus two flag bits.

Add MAP_SZ_MAX, based on PAGE_SIZE_MAX, and use it to declare the
bitmap. The runtime logic (NULLB_PAGE_LOCK and NULLB_PAGE_FREE) keeps
using MAP_SZ, derived from the actual page size, so the extra bitmap
space is simply unused on smaller pages.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/null_blk/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..f5a02a861daf 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -46,6 +46,7 @@ enum nullb_device_flags {
 };
 
 #define MAP_SZ		((PAGE_SIZE >> SECTOR_SHIFT) + 2)
+#define MAP_SZ_MAX	((PAGE_SIZE_MAX >> SECTOR_SHIFT) + 2)
 /*
  * nullb_page is a page in memory for nullb devices.
  *
@@ -60,7 +61,7 @@ enum nullb_device_flags {
  */
 struct nullb_page {
 	struct page *page;
-	DECLARE_BITMAP(bitmap, MAP_SZ);
+	DECLARE_BITMAP(bitmap, MAP_SZ_MAX);
 };
 #define NULLB_PAGE_LOCK (MAP_SZ - 1)
 #define NULLB_PAGE_FREE (MAP_SZ - 2)
