Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244983;
	b=b5nyU+f53Ub8oCtqIws/5bkB0vg0Svpr9TOEdXcF8cycGVaJBiJNXWeJe38wsjNEdHk3
	 ZobohzvYt+09r2JBFYnBYeYaKbz27nyWg/CJp9IwGt3Sny5nnZ4y5RwnIM5sjp6/bW7aH
	 Wu5PN0yj+/HCUo8B1hb3vskVtMCH1qD2FB86UwhnzKC06H+nYEeQ2x4eBcw7fDFRVxV5a
	 Sgt6a0NrySM1yKBF6MIf12M9jXKjVQ+ZCrry0Gyr4st5W8yBVTDxrdWTYhlyJ4r+rx6v2
	 3nOUOtQOMBBVoNs7h+CKRHbp4gBmg2IFaVi36DYQ5L1rNWkIyVXzQMU0Q0c50B28Ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244983;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jyvVS2z1BDBXw3vwEGSHhly6/5M8m2x++WMQmsPc0rI=;
	b=WiG3JyVZqFoMyUktwg9SQSyTZuLOwdfjMWpZkOmQQ+To8cP82AFCqWYwJDrZuksmTK2D
	 3rUVfsivEFoLu/166C+bEpA0WtTzdb7jI+FhPTuhlUKXtco/R4Blt6y8ppXvDVvqr5mND
	 Z9ErdQMeYcwDn0JPtcXSYxyzfqx7DfmY9tjXz43VexJiDf+/FGligofwaITg/nSJ8ljxr
	 YkN9X6PsMY4zwWxvZzYujC5z0FW9sRFjjccF6nkBAOBgntVvRExY4Hci9hDwcjCzKtzmA
	 WXpiMY++Ka4BOf2DSmFkjTRxZV8cWsOzzkWV/XvbKH4vY6ocExlx8dRgAU38JcEH2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oCA5RbGv;
	arc=none smtp.remote-ip=95.215.58.219
Received: from mta1.migadu.com (out-219.mta1.migadu.com [95.215.58.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00284606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00284606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oCA5RbGv
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pGojXbyrUtF+uNgbWJP2VTmEr/E4HlOrcaTAYxCbUOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244980; v=1; x=1797849779;
 b=oCA5RbGvXxFneEaiK2k+h9Bx8A75wYjkxhnCxLcUaKNymT11CDp3D2pA8GoIQFzyiL41/vY4
 ZQf2n7KErKjG2JDiqExrxM3RyWnQ20Cz4yOthpw8k/PHVP9Dt+HY6/EuDdIMrSvWGcdZiHNIXKa
 8mi63fD5OvcVn0dP/kCHJjpQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id eb39892432482547;
	Mon, 14 Dec 2026 10:42:59 +0000
X-Mizu-Trace-ID: eb39892432482547
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 5/6] selftests/ksm: consolidate ksm_stat readers into ksm_get_self_stat()
Date: Mon, 14 Dec 2026 18:42:49 +0800
Message-Id: <20261214104249.403873-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

ksm_get_self_zero_pages() and ksm_get_self_merging_pages() both read
per-mm KSM counters, but from two different places: the former parses
/proc/self/ksm_stat while the latter reads the separate
/proc/self/ksm_merging_pages file. All three counters (ksm_zero_pages,
ksm_merging_pages and ksm_rmap_items) are already reported together in
/proc/self/ksm_stat, so consolidate the two readers into a single
ksm_get_self_stat(key) that parses that one file.

The key is validated against the set of counters the selftest actually
uses, so a typo cannot silently read the wrong line.

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 .../selftests/mm/ksm_functional_tests.c       | 26 +++++-----
 tools/testing/selftests/mm/vm_util.c          | 48 ++++++++-----------
 tools/testing/selftests/mm/vm_util.h          |  3 +-
 3 files changed, 34 insertions(+), 43 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index b60b9af82959..1a4489972ce9 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -85,7 +85,7 @@ static char *__mmap_and_merge_range(char val, unsigned long size, int prot,
 		return err_map;
 	}
 
-	if (ksm_get_self_merging_pages() > 0) {
+	if (ksm_get_self_stat("ksm_merging_pages") > 0) {
 		ksft_print_msg("Still pages merged\n");
 		return err_map;
 	}
@@ -144,7 +144,7 @@ static char *__mmap_and_merge_range(char val, unsigned long size, int prot,
 	 * Check if anything was merged at all. Ignore the zero page that is
 	 * accounted differently (depending on kernel support).
 	 */
-	if (val && !ksm_get_self_merging_pages()) {
+	if (val && !ksm_get_self_stat("ksm_merging_pages")) {
 		ksft_print_msg("No pages got merged\n");
 		goto unmap;
 	}
@@ -204,7 +204,7 @@ static void test_unmerge_zero_pages(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
-	if (ksm_get_self_zero_pages() < 0) {
+	if (ksm_get_self_stat("ksm_zero_pages") < 0) {
 		ksft_test_result_skip("accessing \"/proc/self/ksm_stat\" failed\n");
 		return;
 	}
@@ -221,7 +221,7 @@ static void test_unmerge_zero_pages(void)
 
 	/* Check if ksm_zero_pages is updated correctly after KSM merging */
 	pages_expected = size / pagesize;
-	if (pages_expected != ksm_get_self_zero_pages()) {
+	if (pages_expected != ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after merging\n");
 		goto unmap;
 	}
@@ -234,7 +234,7 @@ static void test_unmerge_zero_pages(void)
 
 	/* Check if ksm_zero_pages is updated correctly after unmerging */
 	pages_expected /= 2;
-	if (pages_expected != ksm_get_self_zero_pages()) {
+	if (pages_expected != ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after unmerging\n");
 		goto unmap;
 	}
@@ -244,7 +244,7 @@ static void test_unmerge_zero_pages(void)
 		*((unsigned int *)&map[offs]) = offs;
 
 	/* Now we should have no zeropages remaining. */
-	if (ksm_get_self_zero_pages()) {
+	if (ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after write fault\n");
 		goto unmap;
 	}
@@ -683,8 +683,8 @@ static void test_fork_ksm_counters(void)
 	if (zero_map == MAP_FAILED)
 		goto unmap;
 
-	merging_pages = ksm_get_self_merging_pages();
-	zero_pages = ksm_get_self_zero_pages();
+	merging_pages = ksm_get_self_stat("ksm_merging_pages");
+	zero_pages = ksm_get_self_stat("ksm_zero_pages");
 	if (merging_pages < 0 || zero_pages < 0) {
 		ksft_test_result_skip("Reading KSM counters failed\n");
 		goto unmap;
@@ -702,8 +702,8 @@ static void test_fork_ksm_counters(void)
 
 	child_pid = fork();
 	if (!child_pid) {
-		merging_pages = ksm_get_self_merging_pages();
-		zero_pages = ksm_get_self_zero_pages();
+		merging_pages = ksm_get_self_stat("ksm_merging_pages");
+		zero_pages = ksm_get_self_stat("ksm_zero_pages");
 		exit(merging_pages != 0 || zero_pages != 0);
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
@@ -806,7 +806,7 @@ static void test_merge_aged_pairs(void)
 		goto unmap;
 	}
 
-	ksft_test_result(ksm_get_self_merging_pages() == 2 * pairs,
+	ksft_test_result(ksm_get_self_stat("ksm_merging_pages") == 2 * pairs,
 			 "Pages aged by smart scan got merged\n");
 unmap:
 	ksm_stop();
@@ -828,8 +828,8 @@ static void init_global_file_handles(void)
 	pagemap_fd = open("/proc/self/pagemap", O_RDONLY);
 	if (pagemap_fd < 0)
 		ksft_exit_skip("open(\"/proc/self/pagemap\") failed\n");
-	if (ksm_get_self_merging_pages() < 0)
-		ksft_exit_skip("accessing \"/proc/self/ksm_merging_pages\") failed\n");
+	if (ksm_get_self_stat("ksm_merging_pages") < 0)
+		ksft_exit_skip("accessing \"/proc/self/ksm_stat\" failed\n");
 
 	pages_to_scan_fd = open("/sys/kernel/mm/ksm/pages_to_scan", O_RDWR);
 	if (pages_to_scan_fd < 0)
diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 8b245fb65780..daf831e3b75f 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -961,13 +961,27 @@ bool detect_huge_zeropage(void)
 	return enabled;
 }
 
-long ksm_get_self_zero_pages(void)
+static const char * const ksm_stat_keys[] = {
+	"ksm_zero_pages",
+	"ksm_merging_pages",
+	"ksm_rmap_items",
+};
+
+long ksm_get_self_stat(const char *key)
 {
 	int proc_self_ksm_stat_fd;
 	char buf[200];
-	char *substr_ksm_zero;
+	char *substr;
 	size_t value_pos;
 	ssize_t read_size;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(ksm_stat_keys); i++) {
+		if (!strcmp(key, ksm_stat_keys[i]))
+			break;
+	}
+	if (i == ARRAY_SIZE(ksm_stat_keys))
+		return -EINVAL;
 
 	proc_self_ksm_stat_fd = open("/proc/self/ksm_stat", O_RDONLY);
 	if (proc_self_ksm_stat_fd < 0)
@@ -982,34 +996,12 @@ long ksm_get_self_zero_pages(void)
 
 	buf[read_size] = 0;
 
-	substr_ksm_zero = strstr(buf, "ksm_zero_pages");
-	if (!substr_ksm_zero)
+	substr = strstr(buf, key);
+	if (!substr)
 		return 0;
 
-	value_pos = strcspn(substr_ksm_zero, "0123456789");
-	return strtol(substr_ksm_zero + value_pos, NULL, 10);
-}
-
-long ksm_get_self_merging_pages(void)
-{
-	int proc_self_ksm_merging_pages_fd;
-	char buf[10];
-	ssize_t ret;
-
-	proc_self_ksm_merging_pages_fd = open("/proc/self/ksm_merging_pages",
-						O_RDONLY);
-	if (proc_self_ksm_merging_pages_fd < 0)
-		return -errno;
-
-	ret = pread(proc_self_ksm_merging_pages_fd, buf, sizeof(buf) - 1, 0);
-	close(proc_self_ksm_merging_pages_fd);
-	if (ret < 0)
-		return -errno;
-	if (!ret)
-		return -EIO;
-	buf[ret] = 0;
-
-	return strtol(buf, NULL, 10);
+	value_pos = strcspn(substr, "0123456789");
+	return strtol(substr + value_pos, NULL, 10);
 }
 
 long ksm_get_full_scans(void)
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index 3c30188fccc4..8cd78a8cc7c1 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -195,8 +195,7 @@ static inline uint64_t size_to_shift(uint64_t size)
 void *sys_mremap(void *old_address, unsigned long old_size,
 		 unsigned long new_size, int flags, void *new_address);
 
-long ksm_get_self_zero_pages(void);
-long ksm_get_self_merging_pages(void);
+long ksm_get_self_stat(const char *key);
 long ksm_get_full_scans(void);
 int ksm_wait_full_scans(long nr);
 int ksm_get_smart_scan(void);
-- 
2.34.1

