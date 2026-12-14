Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244997;
	b=duy0s2LbBj4U/ZHaCa17Dwoh6ldaYdVnc5pdTaDyU/zf0o58Xo3J98Q4+86V37xl8n9f
	 NuCNLbHKUe3oKFwnS2o8AjOkvi2u3aYvBkW+lY9O6KZ3bbcILPBoMdvE6mjwcMyGSvZWe
	 E1+yvPJb7pU6VPJqIHklI3LE51qYOZZ3vXalCUbVEP/mVCt8VQmdosCzxFW5pkvm2RBxh
	 K33NAWP1VX6dhAR9Dg3OoQlTJKqFcA0uTEXOZywg0gGtCxnxwR22b906r4Wd6Lw7BG95C
	 UkouC63OBufJbOAkjGrgAn60/QCNmCDNFtPoH990xlUzaxH/a3wp7+oizjU7pro3bTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244997;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGs1sPeJMBDQSVKs5NvAhsj6nQjDmXCAggUxOrG3lw=;
	b=p8hq3fTXctgq9woe+1a9730mcCo/xmsORuPHW9gixof9ZeEXywzHK6dxSmsZnzdVSZE5
	 92qVobqIA5RSdAeW3ce0cLlNa3cogWzfYquKx/+bEhUZwI0a4lTxxIhvoDvcogLJ8vYKk
	 8xVmIbE24BNWzID1EGNT4CIlG11KchPozK3HDFdeTOxBeIyJgLM8GfTWF3cfyRqaaZOEp
	 DyWNT6/dodxKiTK9z/gsUikT6k9zNNtU9hUSrcwa47qLfnC0WCuk0PDtKrv68ujuIhoZ9
	 IRmABLJPadXMygI9rQ11LymeLajUd8qOKWy2DmMdLYA8oOMT96YJ3uv7/mDprlJNvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lnMb6gRo;
	arc=none smtp.remote-ip=91.218.175.190
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298F4606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298F4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lnMb6gRo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eCAaedC68y0eg84T75+oO5HU1eiAAVywQlddZdkF7+4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244994; v=1; x=1797849794;
 b=lnMb6gRon5GNLl1i6dp4jYUqgvjtqULTSg+iyJeJnJFf34XSWjMC1ko6i9iDInlVJqKdQoBd
 xgppkIY319YKE5SrMfHP/dd+EkoYtoLH2qt+OQoiAxn1jnzpGQSPOLGoBrKCgm5qN3Jioq3DiB0
 0jUJ5aQXAmnSlyFO8uAzC1XM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 2c9a850e2f39a90c;
	Mon, 14 Dec 2026 10:43:14 +0000
X-Mizu-Trace-ID: 2c9a850e2f39a90c
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 6/6] selftests/ksm: add test for only_merge_zero_pages
Date: Mon, 14 Dec 2026 18:43:06 +0800
Message-Id: <20261214104306.403988-1-xu.xin@linux.dev>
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

Add a test that enables only_merge_zero_pages (with use_zero_pages) and
verifies that ksmd merges only the zeroed pages with the kernel zero
page, leaving the data-bearing pages untouched.

The test maps 2 MiB, zeroes the whole range, then overwrites the first
half so that only the second half is a merge candidate. After a scan it
checks that ksm_zero_pages equals the number of zeroed pages while
ksm_merging_pages and ksm_rmap_items both stay at zero, confirming that
no rmap_item is allocated and no data page is merged.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 .../selftests/mm/ksm_functional_tests.c       | 77 ++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 1a4489972ce9..104405b369fd 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -816,6 +816,80 @@ static void test_merge_aged_pairs(void)
 		ksft_print_msg("Restoring smart_scan failed\n");
 }
 
+static void test_only_merge_zero_pages(void)
+{
+	const unsigned int size = 2 * MiB;
+	char *map;
+	long zero_pages, merging_pages, rmap_items;
+
+	ksft_print_msg("[RUN] %s\n", __func__);
+
+	if (ksm_get_self_stat("ksm_zero_pages") < 0) {
+		ksft_test_result_skip("accessing \"/proc/self/ksm_stat\" failed\n");
+		return;
+	}
+
+	if (ksm_use_zero_pages() < 0) {
+		ksft_test_result_skip("write \"/sys/kernel/mm/ksm/use_zero_pages\" failed\n");
+		return;
+	}
+	if (write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 1)) {
+		ksft_test_result_skip("write \"/sys/kernel/mm/ksm/only_merge_zero_pages\" failed\n");
+		return;
+	}
+
+	/* Stabilize accounting by disabling KSM completely. */
+	if (ksm_stop() < 0) {
+		ksft_test_result_fail("Disabling (unmerging) KSM failed\n");
+		goto restore;
+	}
+
+	map = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANON, -1, 0);
+	if (map == MAP_FAILED) {
+		ksft_test_result_fail("mmap() failed\n");
+		goto restore;
+	}
+
+	/* Don't use THP. Ignore if THP are not around on a kernel. */
+	if (madvise(map, size, MADV_NOHUGEPAGE) && errno != EINVAL) {
+		ksft_test_result_fail("MADV_NOHUGEPAGE failed\n");
+		goto unmap;
+	}
+
+	/*
+	 * Fault in all pages, then make the first half non-zero so that only
+	 * the second (zeroed) half is a merge candidate.
+	 */
+	memset(map, 0, size);
+	memset(map, 0xcf, size / 2);
+
+	if (madvise(map, size, MADV_MERGEABLE)) {
+		ksft_test_result_fail("MADV_MERGEABLE failed\n");
+		goto unmap;
+	}
+
+	if (ksm_start() < 0) {
+		ksft_test_result_fail("Running KSM failed\n");
+		goto unmap;
+	}
+
+	zero_pages = ksm_get_self_stat("ksm_zero_pages");
+	merging_pages = ksm_get_self_stat("ksm_merging_pages");
+	rmap_items = ksm_get_self_stat("ksm_rmap_items");
+
+	ksft_test_result(zero_pages == size / 2 / pagesize &&
+			 merging_pages == 0 &&
+			 rmap_items == 0,
+			 "only_merge_zero_pages merges only zero pages\n");
+
+unmap:
+	ksm_stop();
+	munmap(map, size);
+restore:
+	write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 0);
+}
+
 static void init_global_file_handles(void)
 {
 	mem_fd = open("/proc/self/mem", O_RDWR);
@@ -841,7 +915,7 @@ static void init_global_file_handles(void)
 
 int main(int argc, char **argv)
 {
-	unsigned int tests = 10;
+	unsigned int tests = 11;
 	int err;
 
 	if (argc > 1 && !strcmp(argv[1], FORK_EXEC_CHILD_PRG_NAME)) {
@@ -875,6 +949,7 @@ int main(int argc, char **argv)
 	test_prctl_unmerge();
 	test_fork_ksm_counters();
 	test_merge_aged_pairs();
+	test_only_merge_zero_pages();
 
 	err = ksft_get_fail_cnt();
 	if (err)
-- 
2.34.1

