Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356611;
	b=U5211IXHDRj7GfVaj4lyy/Y517TUDsKU3OWfHjkvGmuJxEFpiR8AtgmApvkEUmsuw8mK
	 i400iqHDRsLJfSl51YOhRx+Mado+2SiJ1VwZb2azoRE8AO338tURTeqpQDT201QcAGF95
	 iPrrkRi4wsofO7zBQGzC6828Zqpx5qJJm7opgE2Ht5BSJ/2qc8bms6tuQcySyBPG7ItR3
	 Xsi4Ia5vGDLxIyl+YILGHayURmhpfqDiwavYzX6F2vkO0BnoXFrPFUFeS8fCNFWibIJq+
	 535HzVQMMAo3fWsGohN2pqFe4tOJ1aD2aUF4Cg9DoOJZ4Fks/aRFqWXqq1svZ1kUOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
	b=e93P+aCOVuYhhQudCS+2RDd8MU0k6MhQiDAnM6Jg5eUrs3zUDXicfhC9z77oQenegluB
	 YKHZk/ErtSfjGu6Y9E0wzmpa+Xa9IJjgjJ/31qNlgS2wcpi0BU8lENcOkrAA5RtsMOxPx
	 Zb7vky2WfiihjsajhaFYouHWwKD1vBIa5Sb2cpKBiPXAIuCjwILNg6KNNCMIPTxH8xKHH
	 Otn/rkBkJwYV86wr0qOu9O29l8tH7PgI+Nm3ZvlIpv07Y82uu3KDs6pyKPDbj5lsX4chm
	 oGHybS5a7/haHyck0y+dX8pOegBUPbc5vCQatxg7KIjASCwcKX9yGwYq3iVLMX1yTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTF7ZkjJ;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559B6606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTF7ZkjJ
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb9f760337so946905a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356610; x=1796961410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=MTF7ZkjJqSItjAqvqqM8FQ5yfCTjYlWFQGq2M6TvGKbEAJaVE0knGjqY9VzXl4Xo4p
         MZMPzRb/EWCJLTNGQFxpp4m5Xpp9GdU657sR/qy9b0dryXm4Fz6vkQyQvxzwJeGbIoQG
         ZhXsqOgvVUwDdBYzJ4z0mggoURrW1RdTyoeeOIHfDBe7sKqlF4JDMYGWqir0tZUqeu4n
         IikfmlU3z32XvseNaXRmKUsw6zMM9mFEqs7/H9mgktimI509OoX3DSymhj04iWC7oZ3G
         2DzGVElwFJkHHzLzvhm4kHLGgKf/rngZybNLN2tIngV0Jht/8PFMTROYN7cS2cUYDMdz
         qcPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356610; x=1796961410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=WdQZ5gmQdf4wrY3Gb2TI0AlmbVouweSDtEjNqyeTU2Qekmq925WfCE9v9ffDtlqjmS
         OgpV7jKTL5z5DHExPVTPb8e83bkEaejuEbsJk2uU7nhWLWVHbo7/BDTRp5DbpV0BGV2I
         TBzRIHC8zPsibcZFoGEM1BbZEcrxMgMpujnWaSqVadAO1o3puHkEBJCrcvdiNQxH/BP3
         2BGYpTes+/RtZKCfg2yjDmfm1DP28TXNJHKpTs2Y2wLmGxvuTNjGnpe1f3kEfzq8cg5o
         BKyUsCOqao8xrfAHFwRutMA9UYmlZyxdFkR4x69N1tU7p8LBSkEuhM42OvXq5kcTF1Od
         ykWA==
X-Forwarded-Encrypted: i=1; AL+hErHVwRal8rNV2Tpmw/BFRtjd+l2u68KmM0Qjzs/bjHt5BE2ucOuZKK/JR0+6VI2f2rwnWxno5cRCI6rm0MI=@vger.kernel.org
X-Gm-Message-State: APuU4Z83jR++GWJd1MLO1Pv8S0G3v2KLKxLSq+giOHXihcofMy/VMv0F
	mkT79tNqYOYed4SYSSBI00Oozn2gnbVnh055qYrqaIIjLvZLGVSI4pMO
X-Gm-Gg: AZFdTZdAhNeCqapHUE1GR5/NEHQOIeaT1FXKhv7RiBVi+/lY8SWq+ML2IcHYj165eld
	YPYIf1cObaH5nRUY2Lhh0ryZBAkfGqGKnN3L+6jlv8NAOjfTuAs1uIctBnEYX7gWRdjYKfdnXYh
	MNKwrc23emGYrHCH2HwM+qZ8EZmcC/KHtxRx+zo4/v241q/FgCzE4SlcMnv2NxkF127J9QMVUCj
	mcPb3p4NO60Q/0d7I0a0HD/A5GqJdsrJKyPRjfiyWS6r7ggnXCdB4fbNlNhAMIFh2J4Wk6+mLDM
	XRV6P3jIVafoRsnzzT3fWHx1HzulyO/MS1R+6Lx0rqsTumGjoYDMZbi0avJLG5/2c1lW3p8J9Ft
	NW19Ih/g2oNNzkFHWpexGPoDfdLmBIISyRTWHW0Y3X3d+BlsRS9bJ8PEH62Fdnfeyfw/RvA4NKI
	amIzSabq9FnczLLDLzxAMfP0NcvoXtuZbZpUGC9XHjEF6YQd1hzydxGZgQugHGWafV8qyjlSiJK
	tQ7k2A70JU1TauwIEb5Q+imbFF5VxJGuEjojoaqrm4o3+Kqcd/MsUFXBLIr43BqiR5RXH5x8jQE
	Rpf0FME1kJm1SMc6ywtRAThX8bJmgn76oUPB7znLDdNmtsMP/w==
X-Received: by 2002:a05:6a21:3293:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4156232223cmr575690637.33.1796356610513;
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm499481a12.2.2026.12.03.19.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Barry Song <baohua@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Fri,  4 Dec 2026 11:56:39 +0800
Message-ID: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123054746.2579253-3-senozhatsky@chromium.org>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
[..]
> +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> +			  s64 amount)
> +{
> +	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> +
> +	local64_add(amount, &stats->stat[item]);
> +	put_cpu_ptr(zram->pcpu_stats);
> +}

On x86 local64_add() is an add without the LOCK prefix, but on arm64,
which has no asm/local.h, it is a full atomic64_add(), and this patch
makes munmap() slower there.

munmap() of 256MB of swapped out memory per process (ms), mm-new and
mm-new with the diff below:

                       mm-new   patched   speed-up
  RK3588 A76  1 proc    23.23     19.94     1.165x
  RK3588 A76  4 procs   40.00     37.86     1.057x
  RK3588 A55  1 proc    47.98     45.84     1.047x
  RK3588 A55  4 procs   95.97     94.73     1.013x
  i7-14700HX  1 proc    10.24     10.22     1.002x
  i7-14700HX  4 procs   30.26     29.89     1.012x

Could you fold something like this in?

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..ca4d38cadf77 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -127,7 +127,7 @@ static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		sum += READ_ONCE(stats->stat[item]);
 	}
 
 	return sum < 0 ? 0 : sum;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..fe6ab482b280 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -16,7 +16,6 @@
 #define _ZRAM_DRV_H_
 
 #include <asm/byteorder.h>
-#include <asm/local64.h>
 #include <linux/rwsem.h>
 #include <linux/zsmalloc.h>
 
@@ -110,7 +109,7 @@ enum zram_pcpu_stat {
 };
 
 struct zram_pcpu_stats {
-	local64_t stat[NR_ZRAM_PCPU_STATS];
+	s64 stat[NR_ZRAM_PCPU_STATS];
 };
 
 struct zram_stats {
