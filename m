Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924832;
	b=XvHTIYAFMWbjBffb7qnj88INxu1sUc+jBOBix+vArmoP5DVJwdW+Crs8AmWoQLT6WHeq
	 n6D1EH1NxfzCq8oO90Ab/Grx/S4pV3oXixL240nxfEl6KJepAFCqfJzj6utANsG3vpIq/
	 GmcXb1s0Kqr85+SxgfTPQL6wwT4HnguPwid6CF0JOvK39yFicArKRmKDdwOD9jlyXoDkQ
	 4PTOmx/MO2Ia9qx0gOTk8g+laq6OUNyYxTamsQo4IBV8HWIRhsnLbOMM6ZFGNn2aiU0gG
	 2TPfEfIBTzoBTAR1fASXLl4wHo3pishSh3dSijWLbAFqgh2dfCrRKy1JiZJu4IoAijQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
	b=HQ9SptgR7bcZcmmJFcYQJ8k1liSXIJb+WHwnAamMnKdRtUdHT1LW/GErplc152kXYSB7
	 nZ3fV+O93Thy1hgdSucWQZ28QPj2t6bYKHTpL0KvpJHRO5w8+UHkRnHB1MGFEclYWv/F7
	 EydTrTULzpeOgYKXiGFe47Yt9YEiUlLaihVEcML+xpXc+3vP7saWH9nALG7un8v18xX2R
	 1o3sfdn6AQzgSPmhze63SzTx/cvQ8BWI5Jez2nsiA8NagvnxuboDVfFlwCw/cdDyveyVN
	 BhZYwDAOZP67gEUYEp1dtwEW+H/V20/6BVpS9GIKCLsB3oeFBaJ0AFg7pPwDmI4iJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i023jjI1;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ABF606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ABF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i023jjI1
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5366ae57896so95365981cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924831; x=1796529631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=i023jjI1ilP3PUIaMDY7PxGlQwhoMjbO+ofGrnx0T3VpxYWyE35tAfXtJWUGKi/Yv/
         njwfrXYqMoTD04CGoif3zMOVvrJrxSquTqdClxMA7PpSbyast25n3EfI99Its2SdwejU
         2grgA8dDW+VXEhguE6MgL3aWosw1zpUQaM00lUmEVTM/ipneMdqAFd6cw0Utqk8j7T3I
         xEtXEKbDnOq/tvPmmc6oIdyI1RZuTjLO4CjwhW878ymlydB/C3VJhBH8pTns8KlNL6OJ
         xcLRv20xoUeN36heN/WeJaSSYi7IUyPVensmmA398y4fv5yMHVSiFz1Uv0VFFvgzwayL
         hbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924831; x=1796529631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=KkDMUUskzxC+5JnYT3ZkSFVwyY3/JZ2tYjtuyW4J5sn+UVBoGLJy23KBMhXdZb1CZm
         yrztDwyGVZgabMQSsNb9Q3nKrawF1UXY7DDuoRZX2Etu589+93O3OWNCPPx3lC/DB6E8
         woht1H4avANHBiZqgt/WBZ8oQdUSV7Px2k7aLv4L5RmDe1FPMcVUivnvxhbMafbOajHW
         5rLiAMJ/Szhx+BnB2TifZWToubTfX0Z+YzU3nT8gWHibcXPmeeUVleQpTLvf9n0t+eX4
         5H/8UgcjfD+ggFyCFwS+BXz0T73NXUqmpevTqAyf/brG5M265U8iCJvIQJsWoyoXjhjD
         l7mw==
X-Forwarded-Encrypted: i=1; AL+hErEMM08r6+YnXWRcbNMHYEO197juy2ai3lT3YDmhtZYgmugMm7y+nMnbu667zsUO0DyG0GSns5MLyvj7MrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DCClxx+DMxAiq17hxad5ToFdWt9OuhR5pSreMxL+evGeA0/4x
	JolOocz22m16DX5EPfMiFTuokdkMAGKuYmLujsWDmm5rWocz7hLMWyIR
X-Gm-Gg: AZFdTZfd+5ZOTesAlXrJTCc1iCsYb0GWKEHOOWKDpsBR2kCYyCOh+4XfS7zz7n7J0t3
	YH3p6kWvt/m0DfXH6i8Y5UFvVa5uO/MvKsUv3GajNGrUtoxfFEbUPFQTcabsh6n48EyVJIWnJJO
	vBtaCmt+CZ9daYSxLLaoQl3jze4ySHyArK6rOZUo+zbqBGm0+0Smo3Be/QuysYz3lfGZ+QLeTiw
	UYGPtMO7+HtvNa/X+xZH2CVtSpYybelFcnJA5G5b483qnpnBg+mVVRbCTs+zzRJbkrs7bn2YtUn
	E/uayRHuIdZBfu4BofDhc2ac8Ddwj1tNETMObQ6OCY65F41AdmpREIhc+hMts41FJ36Swpvwqrz
	zDw8+MlwdNbLhV495lP6R9WKxHqiStwJGHcljnwpb8Y5sBlcPFIQqyKvZz1AJjzhhWqp9AbaT8Q
	DVIX2adO6G2oJRfQCAZ/4wKgmfh+XuqI0HW+YnXtKdjRCLvHUgAWi989+WvC/gh4g2FRThIRSD9
	r1ElZ1RaED+OoUdqkOdCzlHd9mr2+zMP8GyiaWlNL6hZIpTmfUDjsY+GF2W6wQwpHBasldxPI8L
	QtVmMcF1fRwZ/Ee+lA8nMuzV1n2Ztb6xeMEjZ/ipJ4zmrKvwJjgJ2jDUM+f4ytjtoHDFeYlFm99
	ae9eIdg==
X-Received: by 2002:a05:622a:428a:b0:535:f92d:5c00 with SMTP id d75a77b69052e-55d76af8921mr549310601cf.76.1795924830347;
        Sat, 28 Nov 2026 20:00:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm241489991cf.5.2026.11.28.20.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:30 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Sun, 29 Nov 2026 07:00:23 +0300
Message-ID: <20261129040025.37113-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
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

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused with -EIO unless the writing task is tracing the
target task, the kernel was built with
CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
so it is the common case on distribution kernels.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
for dedicated selftest builds.  That fragment is merged into the kernel
configuration only when it is requested, so it does not cover a test
binary run against a distribution kernel.

Add a helper that reports whether such a write is permitted.  A refused
forced write transfers zero bytes and mem_rw() reports it as -EIO; any
other zero-byte remote access reports the same.  The helper therefore
treats -EIO as a refusal, but keeps every other outcome separate, so a
caller skips only on that error and a real fault in the test below still
fails.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 42 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h | 16 +++++++++++
 2 files changed, 58 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..f80188f500a2 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,45 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+enum proc_mem_force_write proc_mem_force_write_probe(int prot)
+{
+	const size_t pagesize = getpagesize();
+	ssize_t ret;
+	char data = 1;
+	char *mem;
+	int fd;
+
+	mem = mmap(NULL, pagesize, prot, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+	}
+
+	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
+		close(fd);
+		munmap(mem, pagesize);
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+	}
+
+	ret = write(fd, &data, 1);
+	if (ret < 0)
+		ret = -errno;
+	close(fd);
+	munmap(mem, pagesize);
+
+	if (ret == 1)
+		return PROC_MEM_FORCE_WRITE_ALLOWED;
+	/*
+	 * A denied forced write transfers zero bytes and mem_rw() reports
+	 * that as -EIO.  So does any other zero-byte remote access, hence
+	 * the refusal is only recognized, not proven.
+	 */
+	if (ret == -EIO)
+		return PROC_MEM_FORCE_WRITE_DENIED;
+	return PROC_MEM_FORCE_WRITE_UNKNOWN;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..5b05763945da 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,22 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Result of probing a write through /proc/self/mem into a mapping that is
+ * not writable, which the kernel performs as a forced (FOLL_FORCE) write.
+ *
+ * proc_mem_force_write_probe() takes the protection of the mapping to try;
+ * it must not include PROT_WRITE, or the write succeeds without going
+ * through the forced path.
+ */
+enum proc_mem_force_write {
+	PROC_MEM_FORCE_WRITE_ALLOWED,
+	PROC_MEM_FORCE_WRITE_DENIED,
+	PROC_MEM_FORCE_WRITE_UNKNOWN,
+};
+
+enum proc_mem_force_write proc_mem_force_write_probe(int prot);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0

