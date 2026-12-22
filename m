Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950259;
	b=GAUSIys6GCF6AOvEgDPN/McXfCMTw049gANwbpJR5mYypdmu5iM6q9Rylq76gCcmgwWJ
	 GGVUmnbvmhErz8wS5EFbnU1l8A2aihV9GjW49Yz3v3szdtN+miQFkemhRMKG+7BIBR+9t
	 l51PaxZy7WlvrpfnDYvAyIml4jHZ0geMHsaZAj3f0g4FZh59widLC0ma6pQMskLIj0f64
	 1Z5txpzqcRBvAGWTbwo+cHKZdLgWIknv238bM9On5VbdNVD+P5+qTxdrgulmvy+NhcjSq
	 Zor7EuJdgDnaRhq2+yF13lUwVp/K+i5zUqMHB7waKD7qff0HileygDf5PCVP3jFuZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
	b=tRuMDsE0pylpRQlgaHqFx+wKixa/3fYdDjnjUtPp6ufYNNG+WAfniWBfX4eNZT5/dSuq
	 cWwt3Pdp69azAf+ZXOqU6H/Se336LOQsozxNUeq6pms0f6vslTpOKFpAgE33xsOoEKn8m
	 l/q8izsh9P0+iveAiaTzcyBNfzCOWinfBAZ2mleZEaKB6V8Qi4trfbomuIeHICj6eVie5
	 +8HIq2bMfxwcjFD74LJ7BiX/S68s2LzMT8cOqMqxwYpEldml9LI+wsdtaIgxqPZK5O5rL
	 8HGlm0Vd31nybcdZoZq8UF94Oj5lGibqfe4O+X8G26YAjcFgTSOt5Wg2eqke95YqQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UpDiRX/5";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20922606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20922606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpDiRX/5
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso1411406eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950258; x=1798555058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=UpDiRX/5apf3CQ8p/f38qR+xLHuLVtlQkGkKiz5Hl9TFQEeIZDngmh4yU7RYmuYzCs
         6mwRiJCjqC3TAfrhItCjrW41oGGssTkClD4pFPnumHxIn9oVdN8mx/mU1V1AcBw/RbB9
         8xUDkH6v/lSGEjmMzufYgENK6uINad5ERAByegKqUvE3x4Qc2AuoQlNVv+ROzkwDmSeu
         RyFXuwVXnGse+nnyHIeXHqBEjuP6czxXmpltM6mjGcfg8NXsp+6l/bHVZUFis3DcnSKv
         F5P8AbmzUFScI4ExKGTW+aWLGtNpP9GQ9SHP2Ob10lvzENIrN/smGiKzryOLCNxWxVAz
         0DwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950258; x=1798555058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=OikzjxSlFXv9wokawHlwo+uFT6ey53xAvT0tj+IzxdVHjlK6NMEk0nhCjv/Xvq54jF
         5uYLT5tbpa2sri5u5CKdpLqJZY8XZkUAxwosqS0LYt58V6/fnUhu9TnvfeBmrdvYU9/+
         foJP4NT9EaV/e/h6huct+HhH2UvEDLAcJC3ABGul8ETMLrdtYfPUuECINsb7VI4LU/Ez
         R07+taxro3uhRIN1ghZevK2Jq2jqdpq9d5itlX1ndlnP9H8RXWn+6V3lMGcDhHnPZm3e
         YYnITTtwX+aFEE7NsEloxKgvYivpKAlfR9Vx06yRG+J7r9AU4jr9yxa/7yXTvA4SX4DB
         c5gA==
X-Forwarded-Encrypted: i=1; AL+hErFsW3HdmifvfnwdH4pbhLbkc5SKPHjeze0gYSkycrBdE1fFkAoh32/Ti6N6vJZtwJ+q2kxhh0Ak4sThArA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk/GStCrAA+ZQnZAYdNV2kGTNmUef8aTjYepupVj3HEk+gs+o1
	qXAsVgHgv7tpJwGeEWT5i0F/cw/ludLYfx05rz/0rHtGKMeT9MhwUJf+
X-Gm-Gg: AZFdTZetw4uNd6MPf5FvqcytHavvMalDKCGFEbGHzZXyX21frPkntTVKjaX2B3hC5HG
	qw+KSeiy+NgCr5Cy8lYtonk86VV5dkhFD5ZoaT1bz3f/vCdO82DSLDhLMwhjOcehDRtEMnjtoUW
	879T80kywXL/fY8XyfsZ2Yv4C5vR/bGgvpDh9it0DpairbaRoaFCgGK6ckS1tGTHMN/C/7ScwZP
	ZkDa+zBklxBFiVq+4mZ1973DwECS5rolrcEKwH+QEdg5/NRCB6Q3b86uM+/4Zfun4LG44GPe+8R
	IMNYLW3+aqlKxFfluSfhJ26MEs+rcOo1yPJn0aApH3SFAND1wlevpGnQNJ/63KzgFZPgWqZ2DFK
	nSlw/++9CBT3kGpUXyL9G/awrBZ8ga/58Zo/oPF2x1Xy+tF8OaAYFPAUor+2x2IyedfNwSkG6Vy
	tV/ISMUIo3oVicT66OGITsNLDBQh6np8rDQWBAXfvsFCP6t7xposHiiYqikbJADYMCYEMnf39qj
	9CBJzEcwIza+F2/uY5lu/4C812jMBvo4PQTea85BusZKHBdbw5e77KSjkevSyC99/HX+WB/ICxD
	VIFAfdw4unxbICHFLbeRD1K+wRdMiB3lGWVSTIB1tohkMOAaqA9Qqubq8A==
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr3417368eec.5.1797950258050;
        Tue, 22 Dec 2026 06:37:38 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:37 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 2/2] selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test
Date: Tue, 22 Dec 2026 22:36:48 +0800
Message-Id: <20261222143648.13115-3-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143648.13115-1-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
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

Add a reproducer for a race where a failing UFFDIO_COPY into a
MAP_SHARED | MAP_NORESERVE hugetlb mapping drops the reservation taken
by a concurrent mmap(MAP_SHARED) of the same file.

One thread issues UFFDIO_COPY from a PROT_NONE source, so both copy
attempts fail with -EFAULT. Another thread mmap()s the same file. If the
mmap()'s reservation is lost, HugePages_Rsvd stays at its starting value
instead of rising by one while the mapping exists and the page is
unpopulated. The test checks for that over many iterations.

It needs at least two free hugepages and skips if userfaultfd or
hugetlb support for it is missing.

Signed-off-by: tom <tom.fw8687@gmail.com>
---
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 3 files changed, 190 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..b44c8e738c1d 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -100,6 +100,7 @@ TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
+TEST_GEN_FILES += hugetlb_uffd_resv_race
 TEST_GEN_FILES += hugetlb_dio
 TEST_GEN_FILES += droppable
 TEST_GEN_FILES += guard-regions
diff --git a/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
new file mode 100644
index 000000000000..175d4cdfaa8b
--- /dev/null
+++ b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Reproducer for: mm/hugetlb: race with hugetlb_reserve_pages() drops
+ * reservation.
+ *
+ * Thread A: UFFDIO_COPY into a MAP_SHARED | MAP_NORESERVE hugetlbfs mapping
+ *           from a PROT_NONE source. copy_folio_from_user() fails under the
+ *           fault mutex, so alloc_hugetlb_folio() has already added idx 0 to
+ *           the inode's resv_map and restore_reserve_on_error() then calls
+ *           vma_del_reservation(). The slow-path copy fails as well, so the
+ *           ioctl returns -EFAULT and idx 0 is never populated.
+ * Thread B: mmap(MAP_SHARED) of the same file, which runs
+ *           hugetlb_reserve_pages() under inode_lock() only.
+ *
+ * Detection: if B's region_chg() sees A's temporary resv_map entry, B takes
+ * no reservation, and A then deletes the entry. B's mapping is left without a
+ * reservation for idx 0. So while B's mapping exists and idx 0 has no page,
+ * HugePages_Rsvd must be exactly one above its starting value.
+ *
+ * Needs: free hugepages (>= 2), and permission for userfaultfd
+ * (UFFD_USER_MODE_ONLY is used, so vm.unprivileged_userfaultfd=0 is fine).
+ *
+ * Run: ./hugetlb_uffd_resv_race [iterations]
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdatomic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "kselftest.h"
+
+#define TEST_NAME "hugetlb reservation kept across UFFDIO_COPY vs mmap race"
+
+#ifndef MFD_HUGETLB
+#define MFD_HUGETLB 0x0004U
+#endif
+#ifndef UFFD_USER_MODE_ONLY
+#define UFFD_USER_MODE_ONLY 1
+#endif
+
+static size_t hpsz;
+static int memfd;
+static atomic_int go;
+static atomic_int done;
+static void *map_b;
+static unsigned int spin_b;
+
+static long read_meminfo(const char *key)
+{
+	char line[256];
+	long val = -1;
+	size_t klen = strlen(key);
+	FILE *f = fopen("/proc/meminfo", "r");
+
+	if (!f)
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, key, klen) && line[klen] == ':') {
+			val = atol(line + klen + 1);
+			break;
+		}
+	}
+	fclose(f);
+	return val;
+}
+
+/* Thread B: the racing mmap(MAP_SHARED) that reserves idx 0. */
+static void *thread_b(void *arg)
+{
+	(void)arg;
+	while (!atomic_load_explicit(&go, memory_order_acquire))
+		;
+	for (unsigned int i = 0; i < spin_b; i++)
+		asm volatile("" ::: "memory");
+	map_b = mmap(NULL, hpsz, PROT_READ | PROT_WRITE, MAP_SHARED, memfd, 0);
+	atomic_store_explicit(&done, 1, memory_order_release);
+	return NULL;
+}
+
+/*
+ * Exits through ksft_exit_*() on setup errors. Returns false if B's
+ * mapping ended up without its reservation.
+ */
+static bool one_iteration(long base_rsvd, long *rsvd)
+{
+	struct uffdio_api api = { .api = UFFD_API };
+	struct uffdio_register reg = { .mode = UFFDIO_REGISTER_MODE_MISSING };
+	struct uffdio_copy copy = { 0 };
+	pthread_t tid;
+	bool ok = true;
+	void *dst, *src;
+	int uffd;
+
+	memfd = memfd_create("resv_race", MFD_HUGETLB);
+	if (memfd < 0)
+		ksft_exit_fail_perror("memfd_create(MFD_HUGETLB)");
+
+	dst = mmap(NULL, hpsz, PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_NORESERVE, memfd, 0);
+	/* PROT_NONE, so both copy_folio_from_user() attempts fail. */
+	src = mmap(NULL, hpsz, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (dst == MAP_FAILED || src == MAP_FAILED)
+		ksft_exit_fail_perror("mmap");
+
+	uffd = syscall(SYS_userfaultfd, O_CLOEXEC | UFFD_USER_MODE_ONLY);
+	if (uffd < 0)
+		ksft_exit_skip("userfaultfd not available: %s\n",
+			       strerror(errno));
+	if (ioctl(uffd, UFFDIO_API, &api))
+		ksft_exit_fail_perror("UFFDIO_API");
+	reg.range.start = (unsigned long)dst;
+	reg.range.len = hpsz;
+	if (ioctl(uffd, UFFDIO_REGISTER, &reg)) {
+		if (errno == EINVAL)
+			ksft_exit_skip("userfaultfd does not support hugetlb\n");
+		ksft_exit_fail_perror("UFFDIO_REGISTER");
+	}
+
+	atomic_store(&go, 0);
+	atomic_store(&done, 0);
+	map_b = MAP_FAILED;
+	spin_b = rand() % 4000;
+	if (pthread_create(&tid, NULL, thread_b, NULL))
+		ksft_exit_fail_msg("pthread_create failed\n");
+
+	copy.dst = (unsigned long)dst;
+	copy.src = (unsigned long)src;
+	copy.len = hpsz;
+	atomic_store_explicit(&go, 1, memory_order_release);
+	if (!ioctl(uffd, UFFDIO_COPY, &copy))
+		ksft_exit_fail_msg("UFFDIO_COPY from PROT_NONE source succeeded\n");
+	if (errno != EFAULT)
+		ksft_exit_fail_perror("UFFDIO_COPY");
+
+	pthread_join(tid, NULL);
+
+	if (map_b != MAP_FAILED) {
+		*rsvd = read_meminfo("HugePages_Rsvd");
+		ok = *rsvd == base_rsvd + 1;
+		munmap(map_b, hpsz);
+	}
+	close(uffd);
+	munmap(dst, hpsz);
+	munmap(src, hpsz);
+	close(memfd);
+	return ok;
+}
+
+int main(int argc, char **argv)
+{
+	long iters = argc > 1 ? atol(argv[1]) : 100000;
+	long base_rsvd, rsvd, free_pages;
+
+	ksft_print_header();
+
+	hpsz = read_meminfo("Hugepagesize") * 1024;
+	free_pages = read_meminfo("HugePages_Free");
+	base_rsvd = read_meminfo("HugePages_Rsvd");
+	if (!hpsz || free_pages < 2)
+		ksft_exit_skip("need >= 2 free hugepages (Hugepagesize=%zu, free=%ld)\n",
+			       hpsz, free_pages);
+
+	ksft_set_plan(1);
+	srand(getpid());
+
+	for (long i = 0; i < iters; i++) {
+		if (!one_iteration(base_rsvd, &rsvd)) {
+			ksft_print_msg("iteration %ld: HugePages_Rsvd %ld, expected %ld\n",
+				       i, rsvd, base_rsvd + 1);
+			ksft_test_result_fail("%s\n", TEST_NAME);
+			ksft_finished();
+		}
+	}
+
+	ksft_print_msg("reservation kept in all %ld iterations\n", iters);
+	ksft_test_result_pass("%s\n", TEST_NAME);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..e458b254e622 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -275,6 +275,7 @@ CATEGORY="hugetlb" run_test ./hugetlb-madvise
 CATEGORY="hugetlb" run_test ./hugetlb_dio
 CATEGORY="hugetlb" run_test ./hugetlb_fault_after_madv
 CATEGORY="hugetlb" run_test ./hugetlb_madv_vs_map
+CATEGORY="hugetlb" run_test ./hugetlb_uffd_resv_race
 
 if test_selected "hugetlb"; then
 	echo "NOTE: These hugetlb tests provide minimal coverage.  Use"	  | tap_prefix
-- 
2.34.1

