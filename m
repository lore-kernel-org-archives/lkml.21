Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116046;
	b=us48u61uJ9qNXjtxspMquSdhCClxeof+tJEt/0qjmexbXO40kv1YuJKtW+8nAk/DQ8HV
	 zuhi1w0x6xSmhoUgEiGtOnQeXQa+ExBQlXWAX70wVLoM92j4U3TTP6psLjrozrAP7kz60
	 yS8T/E+AsAFxqIkEYz5Q2iDFf2n8kCzt3FUnpCQsXDrRndcy7p3udwoIO4O6fkS7xpxzr
	 gIiLFJRDYn9FD+0MVj3fQBx26EAmm2THmT2Z9NgMle/gs/mVsmPWDItoannbX2HwTLlGN
	 BXYutmrhJ5JJdmC4WfKP0/v4iHno3vZkvr9VuSNOuOJQF9lZTMEeVOc9/EXtR72WeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
	b=RfSAoFoOPJ5sM+C9S1N8CczErYb8LaG00ISUVHahzb5JfR9kHXNMFlfM4MC+EqZ543hU
	 hgCoVnRiU1jJsp+NeUUYinsLW1vdHmBPgDQ0vNmLe6MuHEw1aE96vcyswHn2K4baZEwgj
	 dB3ECWa8pqO5xr0TAJ/MWKYSvawxcHvtOk7h/lRbZn8ZWa+gUiuNCeRMqDL7qjldZS00U
	 S7wAkhXsxepy8RKIXq5g4ArJFsIR97/rbGMoGS36q2KKMQEJfg5K8ewNzE0vloy436iyd
	 ouLkjpbn1DXfGVRp0Dt5pFmKyQ60Fwm69jRiRqNzbJBV0LsVA+T+Cz5M/RHtHCuKfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gOh+JfPY;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826C9606A692
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826C9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gOh+JfPY
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b413997581so7932502a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116046; x=1796720846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=gOh+JfPYSUJBqulSUJQDDYjaI47ciAvPMd3TpC5w7ADJrz5ZXZ6/lOctmUo5dBLiI5
         wtHsccqhoPATc+rYWAYtYKW05kDNVahpiPQhWkY4ww9tt7T7lqbbwFof8qlyJgocnLhR
         SIfNgxDRKc8qxAp1Y/H0E4/BJcUaReYvKRZ9I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116046; x=1796720846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=Ui0vxcihWuTQJasvN7zJHejfXmCGz9lFVPqwLGGWbNHbyKPcDHxhEEbiMmOy2/Xpbm
         NFHq7pvD1XnuNGYECNGSQchxByGyAQYA5eahKGGyQfZFx+bTIHiG1T1JjaZOtiVyOGe4
         DywhYZiZmAfNvBjVILmtUu3j9Kt9B6Zn+vfZ3EV2yknYXjVLR8uwC97ANGpRiovZ/ivR
         cPrJVSipGCRWUTY4McbF1Z2u1Ln/CRkztB2uBbI4nwtq23QEZlbY3xq5yckIs2fB6IGD
         u0paqFkhsf6wsTo5t+5LzwPq6NGPpW+fhGGf2J/4xDemQBHZlJqZP20tgUdAUSmWo+Y8
         RHjQ==
X-Forwarded-Encrypted: i=1; AL+hErFO7mpup8fiTTrKLzl/sAn+JAAdDQuxZVQ2VxESf4RXCxf/VmVec7VA6YdmwGuMeBRpcuWNt/02xlG05nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z93g1UdAvzT3aXWIt1wLKwK/IPWC6iOeXubeQAUeYKIeAxRh5yP
	rpwMqkkc0Z8Bqzl4DQH9HKesSDC4UsQxLKqF+HASC4c01lnmSLEePlHTgNchv2TUfg==
X-Gm-Gg: AZFdTZcRP5/5zsHYNHy/dvi15j18uPGSCzqQBwJDEjzEjiiDqFVO6+2q91JLF9HVxht
	KCkFretvjaV8WuH8WW1io9Ii+8pHbYTyMZmUcByXIYtXpFmvi4PdmX1STda7EZoawtx4FHV2HiB
	5634vhcq+5liYqE7YvQKGOU3Jf7+AzrP046L0i3OTzjoPEw7m+I5GJmkhMd5idyqOpCgjfGIFLv
	+IcfRjjshpA4CKSNUYDsKbtp2PVp/qZS0DE18Scv3yHyLvzl0Uo8WVIYKq1c0xIZ4GDGyTy32l3
	YFs2Uhfdc6Bmp2nSl8aDvZO3vu+bgxyBOkGNZnpe0vOfarxwfuU9Tq/bxDjKqT33pkztdoAR9TN
	9Zt/fALGDI69gsCrr3EedIehQ/CaorHWjhRUsn18RXQOSHC9ARtlQxLqmofrckWLo82DTjukBVm
	VhhS3gr+dVE/kJtW+oW4UOpE0r94q+ab35bTV00V9IOqvWtLz8WXVcDFKh2lQdvu/liUB5K50K+
	kBXoL57fMiFUF7k3z+mbb8LobqZMWJb48UnJr65r3Aaawghj1iliSzluaNNxkWmyL/iH6J+DN5y
	S5PZtepM3IrfM8Z/dcJDFkXjTeMj6pk2rq7D3220btN6VPxLFaRd6DiZ/uL6O7lceRO/JI6VV4A
	f3OIzUc36z6iOJB8a/FJktpSPeQCdcPExPo1E9L4=
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr15214870a91.22.1796116045483;
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 6/7] zram: respect 80-cols limit in zram_meta_alloc()
Date: Tue,  1 Dec 2026 18:06:39 +0900
Message-ID: <20261201090703.1040645-7-senozhatsky@chromium.org>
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

Make lockdep_init_map() call follow the 80-cols limit.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3a6360e1a5a0..6a48f11b26c0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2069,7 +2069,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
 
 	lockdep_register_key(&zram->table_lock_key);
-	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock", &zram->table_lock_key, 0);
+	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
+			 &zram->table_lock_key, 0);
 
 	return true;
 }
-- 
2.56.1.839.g22a8290db9-goog

