Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152611;
	b=AP9QwwwsRxjQcIqjHEccT4o5yR6V1rLCpDfhkkQzw1BYjw3ixxjgYP876VDbRbqpNp55
	 mQDFkp8foXY7QIL0tkOxJgoqLVrx6kzWEhgGb1MaC9cJIRjK3h+RC+o4NWhocoMs2DYYi
	 LcEWDZqejNo7plMq08/QNWlzUXGPuX9Ao6e+t42PNE20LowyKgtYxDlqkMje/MW0LtzDm
	 h8FLbzOsyGoVboEmZFjTE4Mojf6tqtOUe5p6ZnEcEXHbipuVcxcb7JeOV104W/S1xgSNZ
	 C0aYvjRcBaCPXkQcZ/JrJbGeOfHh+OAnCUl8aR1YYK/nu1GneweB1BJdwmC9l/JYjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
	b=iLtAUE0wewyVafoCl9AgAodztr40S8K32zqlZ+s2mVqVEFq1LlJpIyFrIQG+yD30IzRy
	 J7HfFN+uvjBDti8HzE9/EsMj9nmcvPYL1GvnCs3VOseHdN2ZsAoTvG3553ft3kpKDWxJB
	 Yusbmf+6uWGrtUxrP8mCInIBsRkg/KTM+u/x64SSIw6UB3mnHtYqrYCEvbIHGpRT583c/
	 r6kEPfx3OFV9Y4qF/nuADyc8xQ8FcrpqO0pz5Y/7D4JlcAnUGxc+kEob1lx7a4bgnBK0g
	 3YRGluZAXmRAiZ8ogoW0Lj7JwxPGY0nqc4KG8VMgd6jVOCSwgG9N4+U4vfXv9i37pZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n43/VmGg";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C63606A684
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C63606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n43/VmGg
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c24619b19so1836022d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152610; x=1796757410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=n43/VmGg6DIf5vmtWjP+HdwORQemJRNYgnozUjqVGeIcI6+krnNqBCV7OsBMnGei/g
         i0mb9URzJbpv9ZE37Ema3nBPyu3lR6mYL1ZwwUnXSsRxW0+LROpaf4TQ1FnCmeM+UQHS
         KzOzrqlZaK0T+PbtVTvAC6nFV1IGNFJzhk9EjohCUVIGE9ahop84doRD+WVCUojHCblD
         /0hoI3SCZgL0+cNoyTMMMyNylebTsVfEH05LQuTJ8PpMpXwJpSiT/+mgKliDUrsxHoLb
         88sL+ClNuCyNt/BrbnmYXf9A9W+ya0A9eq3mK+kcbpu3fTj6ZTlnzpbzIesuzk3cFfZf
         mfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152610; x=1796757410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=hEZZ591DHb00vx6kFLQbOlOcz0CfeI8cTXTwzl051R7Tz2RPVQ/VkuFOtr0hVLTaAO
         Qc5+OsFvOV/OMxD2ZZuMwh7fTCvcFx6kjuuq30VsZ3vQnQ6nFFVQfaMR/YPpsmJ+DxiA
         PsubKDk19Y00aQsfRScyBldWmqhrYpHMJR1rivk3J9dsNGFp58dd0BmkbbEPdvJMGqz1
         WayVkctYhngp2qKtnagakkFeniyzobCO5bTrf1xUFbpWUIjQVJ0AmwsN7RmV541bWQqL
         Uo+o7/TUVpr2wYSX9X/P3iUP3A3rONfmKsZD9OSNvypi2drKJhZncCz6gYGug9YHnyPZ
         +VMg==
X-Forwarded-Encrypted: i=1; AL+hErHuNnOpb//HSoftevtKj6nhLdmLDJRNjo3T3JvweMAgkFX8HezyBM+7i98Pr6n7xiSyxyuM3My9bsPiaV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+ykqV1S3GsJ/0eUVZIOwQZDwg7im3M6YH9hTZCmGT/cJIAgFz
	hmhK9m+N5QHT65d3Twcq8lDJnPLUGi1jQrPEdFfK+5nNMiuRS3VtdyvD
X-Gm-Gg: AZFdTZemFJLi2ByrhkSh25KE5V9oI/EMsS8O+WwK1JHPfwrBN7iaHqAhTQoC0p+wWjh
	dcmGDel9Xpu7dGVoJG4n3xJ9R3pgh3apOGT+gGohmWRU54IUkHepp1aCf2opZlFZMFpaw/9O64x
	Zp36rUuBGKJ1PqxrzhFOlAQl4VOfNLmCAtGs2aJkBkF4ghD7nunLtduBsPg0tPa9wgcv0lmSIff
	oEIcLw/aq9rcgyYWamDiHQYY/BSmJJWal2Tlp+T6CUbNiVQdPiiFRjkYy9l0+/2QCzKZNhtv6+7
	UsppMcUBKi/Ve63Xmxvj4i1I9Bs2Od0W/W0m3aO3xU725LF2NRYFqnoZvnYTPy/la4PAgKxXGvu
	48HbckTsGCA5p7xld3JYT+3chwzaaRMEW12E1q2Fu9v3ObrnRaqdSVUXdv+PqeHeP0MPqUuKcnF
	x4n5yBrsDg3EGtPx+ZmuPCJfgTIQpZN9CyfGTsSCELM/OcasMStk+Wnm2z4RqkL/9Hb2e550wHa
	B1VQmT0hN9/Ntky6AKHFtWUTaGTX+L2AdBEn3j/fVHzn1C5223H59gKgvEmcFIYRytOWScvenMZ
	69D+rZ6nerKeHEVmPceICQXxSIoXLqv9tfHj8HJpqw2g95mUonpIIyoUg0pm277vu/ApzdKXHsn
	b0P9FJgSvYlZc4UeX5aeoQauqcw==
X-Received: by 2002:a05:690e:479f:10b0:67d:c0d2:d1b1 with SMTP id 956f58d0204a3-67df4410894mr13133175d50.23.1796152609932;
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm330086676d6.38.2026.12.01.11.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 22:16:41 +0300
Message-ID: <20261201191644.44219-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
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

mkdirty and the ksm PROT_NONE test write through /proc/self/mem into a
mapping that is not writable.  With CONFIG_PROC_MEM_FORCE_PTRACE such a
write is only allowed for a caller that traces the target, so both tests
fail instead of skipping on a distribution kernel.

Add a helper that performs that write on a scratch mapping and caches the
result.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 29 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h |  8 ++++++++
 2 files changed, 37 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..c933e6c575a4 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,32 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+bool proc_mem_force_write_allowed(void)
+{
+	static int allowed = -1;
+	const size_t pagesize = getpagesize();
+	char data = 1;
+	char *mem;
+	int fd;
+
+	if (allowed >= 0)
+		return allowed;
+
+	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return false;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return false;
+	}
+
+	allowed = lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) != (off_t)-1 &&
+		  write(fd, &data, 1) == 1;
+
+	close(fd);
+	munmap(mem, pagesize);
+	return allowed;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..52acf1a6b725 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,14 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Whether a write through /proc/self/mem into a mapping that is not writable
+ * is permitted.  Probed once and cached; the permission depends on the kernel
+ * configuration and on whether the caller traces the target, not on the
+ * mapping.
+ */
+bool proc_mem_force_write_allowed(void);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0

