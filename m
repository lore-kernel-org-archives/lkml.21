Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698242;
	b=edEqjenIlxv/4uDUZgf84HLhDwpQ9rMZCQpd4b9gKx+yrPy587bLo0qGkrpSJ3g+dojI
	 v6v7DO2EU9+eTfGm0wU7RRD/lvy6miuev9ufoG2QAsTs4Gvn9sOOfz2TPC7GYA9foh2b9
	 tPzOJjKyUN5TTSs3aN1fRBdTRuN4rRS+eXc3/WvgkXETvJr4TQfB4zXZBQDvun/wKIa4G
	 b4VpkgP16NtXrMYlfg3spU52NvHX1mOh7v7Je+eDIRNx+wteZhcuOqrSbScOBiOa/he/R
	 q3Hkp/QYtxMRT4DPSpKG4bEU8OtMMiYFYAHAdw855kUZ7e2Pv9xj4XhqVUOC0NhEyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
	b=aYcZu5bPuGCisvfVQtTGXfDjGdkXkpkTiEx1bE/Lk6fD0xgw/O7vwdL5wDC1cOxy1yje
	 1jVebbU/IQTdoS9wKeCZRqNuNBabgFXAUKN1A33hAAW0XTmq/VcILQyyUuXKlIem4wGji
	 QOwVD1wEK6t3qM0rUYmC5wmVJ757odIYvu9Q/iL5SaeHPMzDF0XsH2Q86iJ03C5rhRV5O
	 qxzA5HQJ2xAWHVZJOghSpbcaaaCKbS2zXwaIlQZGwi6/AvmlvBpK704vz3wg4Jon0K4wF
	 tNlMX6nHUV6RsE7J3S1OOEZvAe4HkTMtu75mS4qFk0LZ+YA8hR3UC+gikQBGhdukvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOnKfLLA;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6391B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6391B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOnKfLLA
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647526a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=EOnKfLLAjpZB3JyXoM79FqeSpiTd5HJA7243jfSfdDRhGWmZzD9MR6dP8gMcFFQqbV
         6yUqinAPn0pv3GedHau6WOqSwzGFe01PoCy9RxBM4aW6Bv7xoa5U/Pdp527sM4dZr467
         r9pQhxxfFCtpMcPVkEf6e+39WaCtjmhttSPKuxlKsWkVYEXrU1Ry+ea/Ewk3trLnzqq9
         W6L60EDFQa/TEfOgEN21ySR1awIWnJ1FThOVmB67Gph44CenfJ9ld/FbLUR/AMn42O44
         T2+Ek/u0cm73D5YoDhQ4VvSAZ1csvGWjRCLKneAWM/JVFr4OfagXaNBEURuoKZ8E9wbj
         +/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=U/oi9q7aBcSzCuTXDHhJdKiku1YXNevtF1DRi+I2yma/OZZlEHZa1YmSC6APwlpHRM
         hPQgr/3ZhPM7UncycBpIHKAd8WlrXeouEnvNN5svHcj2CALq5BXQJNDl3p/3ad5jhWwa
         +2WIBWA56vnw+Yly2PAeYEFcbfUKfJcb7mTHAWs6t4nc9EltNz4oM/V7LC6UKnX/jb1g
         FtifDC0ehINJfU5VA/mh0ZNSX1UNnZT8qzX24h947DnyrqNCGotqu9jqww7v9ha1TW3r
         YJgUBliftux1Dqio/sSxh3+q08MW/qITE64Ej2oIvdyOZ3H3Tts6M0clVGiSj3RQXbRl
         jrwQ==
X-Forwarded-Encrypted: i=1; AL+hErFnvg4GklE4WOXtxV1+Q49dwjBqCuf/iyT6TJmMvwKfVXIcUCmGHzqJcci3T5EHkwJ25LRtBWTlcS1SE5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZOJjrmg+5ncgTM9FXaLYmD1GE9M4A7AZHbHlDwmVOXEfF5AkP
	IsWVKBZXoryWBe3usEN8RTUJqcOt5nSAnVzj223xDiNyKKEywsXe7sA5
X-Gm-Gg: AZFdTZclz756pD7Vl/kK3iksRHfsv8SZFQ/dvi+CwpwVnVeZ+o8HHLFOtUratFYJv4+
	wseJjXSPAa1BUGh2q7iUWGN853n/GLbuj1/TToFAMbCvGb3EOkJP9uz3RnYIlKhVhDf4AV29wZB
	OJHgMuMl8QGYLQ4nMnxmnWAwMDZZTK9R24uoraqygdRp1WYptDIUVzn2fqT4MspjHOQIj08y1KI
	9XikyRnvhx0apxTq6IsKrZMKyKQb4PGiiGT0byWalj4kZsar38pzSm+kjKeH4ndTTj4CDZYw1YR
	kU7BzFnTFcQUgiFq9W5PNqQMKZlZUPotlj6MLXihtxQ53vBgFvZcYw7QJ1KDiBkP36VukGzLiUW
	BccZk4lY50Ii1g8DRZle3ptS+lw+a/2Am3aL3tIYfQrcDfHfbEM0Geuuy28y4Rs9EKm+1yflUyZ
	6o2fqEhRCoE3wd4HlF1TQz53RuyIzsbDTtrD4IkhzP0Rof24Bwt4ObSICRIvVDOjbyQGdVrjTh0
	VpKQDkFa6W3g3ZWfeAXU2R7xuEf6lZc1uEfoEIxBytJWnf+mUAZ98h6lWUCJs7RbE9epMcohHQM
	9KNDZn4sh8rm8puSojS20q5STN3Kttlsm5bCpoqPiQ==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0

