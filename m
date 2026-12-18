Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576744;
	b=F09GuHwsn9J7QWIpdWm8JzKW9wQDH+VELrBzBhOJ/rqsKGVb60Zh/kFu5903oE8IckJI
	 ab4GctH5FNWXUVFrG9fw3fOYRJpNN8thP8X3WP25M4TXdmUkMjVhIcsTgwJG678ZJaDFq
	 cG42xKHgASA8APztm3Wdk+Gg4FBrkUGWi7rUW32JIKCIPHDRtBqezOHwpzHJ8mOucVmGO
	 bV1sMArVFDJkptS0/dNh+6y5aokMhbcVpZObLdnjlwoZXMpmAQ7+2+MfQ0F5TQdwKaOKY
	 bxNBJm3m4WHFpa8opXXJrM0/xzWgSRXV6APvTmKTqajEYmSd7HJQvdPlQ+cgIVQOIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
	b=L9jBsrzT3V2RJAdtWAavjH1ETTvYoYoQilD3+/gIo16MBI2wr4Y1r1Zx9WJE8NilgQ8t
	 w7Qs7JuJ+o6fQaGQQIKePFYXJbIJCk88STjfi1xG3xg65KJlEYXK/hgK0S0Oh5cq2ohEV
	 pBnyQoI30JQC+Qa0dgcJ7QPzeJxGjUoOxmpqcOQAkojoEbgdfQ2d1mtLzeD5aGWSJxX7P
	 AHUxNtiX3qxQlW2I9UGp747TYFg+IlQbDOEHR2SKD1ulEWX00P5zh0hrIvB9rpOhS9oT3
	 EN87MQ6lM3iF7YAZX5eIlgHFZEODsYNBStEURd2CsG5jXuEchQi2BhRl4rsUk6/d1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF4A606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF4A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso1289286b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576743; x=1798181543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=MxmOC8LUMy7ILWHS/TMzDK+TzV7YpTjHAKC4gIj4LtcZJkClysz9rWu3k6aXUIToMh
         /keDLMeZZRAoxIDKpb5t4xeKGK2OLQxGz/s6hq5B0bbmLtPm5UmOYCKKKLsE2xaQm4Ez
         QOA+6E5hnuJlcDNBNbABMzYG4D1V27/rEv/uW79HkU7NX6yqwCziW+dDex77yh4cWgQ+
         NLLMlg/iLYZwpd/3kBcqPjhqX7zvPBGMxDKZd1ronHgqTv43jaUHhYK0+8F6eXOzebTM
         jovX9DOX0dc4kyI2Rbzy/v/wr3JmfCQSEXaxu1677xx/mgNBpE+mimXhfsHM8K7Vn2Fg
         NXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576743; x=1798181543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=DRkJAQaX+F/M20yM6M+EFzxe6vWNsQMNRRscM6zO5mFcb3USc3KDMeCd9xuSNCsr+v
         yz6Z+58IT7Ff+Gwg4FgDu30WkJL5JNkb9yeV0l1r1vKgtrC3HB0zn0k5m9UGXu4GAlCw
         RznLibu1gXr05mKsWYIbqi9VkyLvF1OqXuE0TDhCDKARwFdNBEOMBOcM8q0VQzCj2OE+
         cEx/SGRdCfAOsBdY4k9PsJFT0gfSrhvAeX2nMG2r/Luj7p3ihoX81CQA/gikJNZp6EmT
         wDKQKn3QqPx7K88nb70ZJFQZNoDDoE3JF4aNuRbAujtjVPXD+y0/chKKq8a2cQj5uOz7
         fGEw==
X-Forwarded-Encrypted: i=1; AL+hErFyBnQfK8T4tzuxTn2pW5TGWTR4P6ZB3j+V97iR83eod6S8lwegoMnSYMo1hTcymPEqOzBEKJkJCz8hetc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkA2zDRvEd1pXVvRsm7sBMbYUwX3OBb5VdUswS54NbTJLRSzW9
	A+orvmDfuTQzFyvEEeqF72Egd7wjcnb4C4uV02+YogM6ypBW9raITdPS
X-Gm-Gg: AZFdTZcI7GxqWDa27L7YHUuOmLhFftwYn3bhui7VkBe2726waJJq8PHpkhZlDNI/ZX1
	Y92jvQDctKrtrFiYOEKyQKTIvWvE0wizIwbMblLa2/HIbppYdeBhHinNM3Qob5KHdBKLgpQWyu8
	UjnWrkERkXIFumSbyQCygn5bzRUFGFPKo76zZLWnMbzlTnViK6XULvy4DtF1oeS2dDZBydY8bV3
	GHKj2qteyMU2tRrd6oPDFw6IzqBkTb7rHDzduZcUAr5Oih4PWkrqwtKzNza8TnrHjKrUT8SZzhO
	fdtdOxtaeqDHRLV6Uj/qlNAh22KRDi8oG8b45NJeQ02FsbH9Q0lF9l4efiZsPOnw+SacKkFRRfs
	B7Bs/eOdaPYT3csFhIkS+hFxhn0F++AA/ymvJWlCodvnrFoDWLBAvJXEmzk228v2eYGiaZaZoE8
	dr6GnD1Ai0biVcMd5dzYCWmlRlGGfYIs+5lGB3hcMmAsvtbjrqcrzHPYugSdeCxJzVquEw+Cu0a
	V+SD+STU0FbabI7+mnHdD0uzM03iaK0QkvvjxU46W8j51nryTY9Pr1SNEdfnMPOjfuIV95RSXi4
	1DVm2fRpsY130WsfBuEEyT1poxaaHa96rVC5zwLQyKsz6EoCVVazfJcPtyCOy/A+pp0Ew9N04a6
	NjrZFvoR3Jr79JzleoZbOlnoAHYk2Sl5iqGuScRbo+v1JiJ2j/HM=
X-Received: by 2002:a17:90b:4a49:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b9701cd626mr3793998a91.15.1797576743026;
        Thu, 17 Dec 2026 22:52:23 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm1275137a91.3.2026.12.17.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:22 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: kuba@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: kvalo@kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] wifi: mt7601u: remove unused trace events
Date: Fri, 18 Dec 2026 12:21:56 +0530
Message-ID: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
and mt_tx_status trace events, but no callers were added for them.
Remove both events.

With the tested x86-64 configuration and CONFIG_MT7601U=m, size
reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
and 1360 bytes in data.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/trace.h | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/trace.h b/drivers/net/wireless/mediatek/mt7601u/trace.h
index 07696b672161..615f300efc1f 100644
--- a/drivers/net/wireless/mediatek/mt7601u/trace.h
+++ b/drivers/net/wireless/mediatek/mt7601u/trace.h
@@ -123,20 +123,6 @@ TRACE_EVENT(mt_vend_req,
 		  !!__entry->buf, __entry->buflen)
 );
 
-TRACE_EVENT(ee_read,
-	TP_PROTO(struct mt7601u_dev *dev, int offset, u16 val),
-	TP_ARGS(dev, offset, val),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(int, o) __field(u16, v)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->o = offset;
-		__entry->v = val;
-	),
-	TP_printk(DEV_PR_FMT "%04x=%04x", DEV_PR_ARG, __entry->o, __entry->v)
-);
 
 DECLARE_EVENT_CLASS(dev_rf_reg_evt,
 	TP_PROTO(struct mt7601u_dev *dev, u8 bank, u8 reg, u8 val),
@@ -327,21 +313,6 @@ TRACE_EVENT(mt_tx_status_cleaned,
 	TP_printk(DEV_PR_FMT "%d", DEV_PR_ARG, __entry->cleaned)
 );
 
-TRACE_EVENT(mt_tx_status,
-	TP_PROTO(struct mt7601u_dev *dev, u32 stat1, u32 stat2),
-	TP_ARGS(dev, stat1, stat2),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(u32, stat1)	__field(u32, stat2)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->stat1 = stat1;
-		__entry->stat2 = stat2;
-	),
-	TP_printk(DEV_PR_FMT "%08x %08x",
-		  DEV_PR_ARG, __entry->stat1, __entry->stat2)
-);
 
 TRACE_EVENT(mt_rx_dma_aggr,
 	TP_PROTO(struct mt7601u_dev *dev, int cnt, bool paged),
-- 
2.47.3

