Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924848;
	b=VDqmy4FRscwbuqpi0iH7ElBzqaRx7ecvfXrQ3NIPyNvGm9HjgYqETT/PLQsxd0rbr1ed
	 DShNNx6JU7Pf+i4Mehth0moJ/r5SvqnhEkXnzVywEE/uTrycHidJxCeKBlfhZ8NzmrKVY
	 PvarG46vTjW4pf3qbkD34RLjH7ojLn2jYQm0igWq3CZlVGLbAwMBegwCV0s4UH2W6DsKW
	 F3lMlw07iEV1cboDsGuFhXNSHbPVEKhg2/ixR0Gg5mNZbC9tlDp/H0FfPOvX3E+gBBPjX
	 2fgpkaIoPtbxAbEB1FZKiTsyjQPuaxjBSq8+2Q34dIo93Ny3XMiZPUAAKZ8qNETumQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
	b=taDea/UdO4yV+6vmEf89cERjL1W2svwcEIdo1X28JyIS2/p/YE/+I2DSec4qv1QIqzNZ
	 2Ghe11fEylIq8oOLv6uW9V+McwaJS6F/Xcy7ZMTPtjmWsYElAqYHchLHJIYrpvVhD0AzM
	 NmtqeXoQ/x0pO/Gt+y/sTlYtZS6BCu0JT3hk9D3+MUOgpmJIYice84Di2jQ2Pq9h7YYkF
	 TlH8gyrG496z61+v1SPtbi0wh3p9EgpcFk3ygUJ9ScbkFLJ+N9blZZeC2HBJ1boKW5civ
	 MiTsklPDfGA2apDXIdkQN5ymYqN06GWhMo5FkQiC5qh/W1S6wPV1y8HcR6v+Gu6h7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZ1BBkL;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F19606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F19606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZ1BBkL
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso74875151cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924847; x=1796529647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=joZ1BBkLIxRAm4V6jCIuhKXd8FSu9M38fLYQS4F2Msoe/JW5/TeUEqS6h4WgErJZRu
         lPuHDfOuedy+0KubQUKkM1rgRdzeyH5SVQ/kS25YJeSNefYr6zx7dF1Bwmw72Zf2TbtI
         4ngeXBxOIRIpNRtuL1l/UME6Vw8w8C/ppbOoSrsGRYRJiKajAY/tZKUHS0PVoQkWrzi8
         tgMLyLE4B+42+S87iNdHxKu2Qn5q4cZ5FNI3taA7jmR1lHf+SUeNxl5hNN2GV9gaGH3a
         yC9o96+gWLpHxTAUIrPGszPcJlhITXewVnSg1A89hnTRHcaJJYa09zFc+l4vohBi8Jc0
         U6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924847; x=1796529647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=brQTfeAzvTx4irn1w2Y/UQ+1PpRixcgNI194wvEeFZUdMeH1dJlleRCty0y9t/43Uu
         LCJiJqSK8u3ofMnoaqB8Xa+7ObS/xjfNeZXFIVfzXyWE0UZ8pnuBCmBqHkA3DCRHjWdJ
         YdXU6WCBU7/O2mlgfZ5CgeBoHx7ki426Q2LX1l7+tb4UnzB/O0jANqMoXPJIgemYap1G
         aXciAOUA14ihe7cI79ou7kWFpkPTOUAz3O5xMq8EH+Mt8kt6+NOJKbrPP0P7j09mmoAe
         Sy9JHiSM9rrw1NHSNStM0/KVeLE7Ukln23hZupNNx1VW8T6uC3t7ipDGYuyHXOruxP5B
         VXGg==
X-Forwarded-Encrypted: i=1; AL+hErFILG2ND/GdbT/bQLrcrIr4m1nh+yGuMaC0DZDkAKeVONjATb5xeqmK3mb3u9pFUJlmiBsdM5kndAmgC2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z89NYA9nzRAIiFDMdTYWIk8n+8qTXJFNxdNU+1SJOMCj0cbSmPM
	wBZ7f3Owp1dXteLkT/YStd4GIt3hbel1q1EW/w/7HyejcWFH1YCN078t
X-Gm-Gg: AZFdTZctmd4rN4O/kpAbirlxK4mlUKA46ioZOnffVGEIjj/EYJr7FLU+LLS5IQElVoQ
	z0gmJp53pxhUis/W/MiYKF2aAXUobCAsnR7E5pfpzxKvBWQfIlgtQAFUwvg4NTfXt8kwDVTanL/
	+WaWP+v6QVdcp3pXuVnLnTJtCDQ0Vg0qF4L/EKEs////nrYQXvtXw0zaRPfHlk/1poYVPrRHjWx
	TlXq5YdNmTTxWJZu+LQ4aCVcCHjVft+MxjxS5rryZE+bEe3012sXifkZ4qdroLV+lZwbaFjRv9o
	/iHQTfavR/xjHA8rmDK5KoneYzfHD0zQjOf+XZpHbpu2vaFJjHdB7H+K6SMMlsLKJZhU6/+dDR4
	0IlGCK5xr9pjSYwtRNFJpwqIbcy3xVS4nZLl6PAejfwtF8CQFn/nMURfZFFo9JOFcqO32PnQQI/
	q3KVUR0dFi4qwiND/pGmGRjA/kXFr665eNK2a+cJ9Nua1rjwYFcG2K/v/gC1zmBGUlMfqQGvUMr
	U9Xl6gOGEmeSQVaS4bKA3UDxnSMUCnXwGcD7wFHPRbM6kP9x1T9GgrRTCl4frxeuRnnpwJNo4tN
	JRa5YlKnulpBrZm0i7N8rVYBBpbnvsGs4UsmrM6v4Sq8Vu74SP3U6YbRKKFOi1xv5WOCeNO58P7
	sBlVN4sMvyM7BjnCL0zRd2+boAA==
X-Received: by 2002:a05:622a:8ca:b0:55c:303f:622b with SMTP id d75a77b69052e-55d76740464mr559125311cf.0.1795924846612;
        Sat, 28 Nov 2026 20:00:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm259537606d6.32.2026.11.28.20.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:46 -0800 (PST)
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
Date: Sun, 29 Nov 2026 07:00:39 +0300
Message-ID: <20261129040041.37139-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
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

