Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385317;
	b=M/cpnAVQDoy2l/vIXhnhFAcN50Rdx18K3R3ausSVhSHVv0hZM6daZmsawt4wAh6GpAyW
	 93qTGHrz74Ftd8VbrU/rLzpak5SeEacq/WGInfqgAcuQi3io2aN6cEdnITK1vZpCKzYsd
	 Ra/mPoWgZcFy97vELM/+3IIkyj/zbBVDPX8DGYV9k7tBKHOzW1owb6v6Er2bUGgNZ85Ul
	 1CSCdIOwBQbGZE9nS6ZZHkxAaUNk0zfc6uAN9HzYnmKwtn8jrHnNZUqBK/CqiNGEZliiE
	 Ka9jz7xi0Mxm03iOed25Ic9hhDKyGLM+SaI89SlhKAnD3hwimCeO1b+5dl2wr+HIAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385317;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=r7d1C5wWienlOu/f/jkhsDPCc8mtnJWOnNrO0sJFf44=;
	b=ZDyNyDNfcRYyoQztwE54OZSy1f12SvVTMrFIQ6X1U+Pd/EOJVxGNtTdjeUnBW9fAeGdy
	 Q0lc4san3cOXq4NQQGbMKeSACt1knqGYY8lqrGTIHELOF4/cbVin/TSrPVCM33y2CULRI
	 ZstXmAxK8cUKP44ect9dzDLmD5VLvqVS+GqxdJcX8y2ZhS3ZwemKn2oH8qsTw4s+2vFsE
	 X8HZXSRX+Fn3wldU0vuYT0lo7dNqH6JNapDnlgrAbk+yifzwxtN9GmWsxeawTrlR/Eugf
	 2AUps3uM2npRRBVbktrRn2rVFt94BuI4KvZv31FGCQl8x47V0ge2rYEW/imbrkrRKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD4C606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD4C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5569551d19dso17332921cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:41:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385316; x=1797990116;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7d1C5wWienlOu/f/jkhsDPCc8mtnJWOnNrO0sJFf44=;
        b=XkGfTATi3OtZh87YTu/NCwbIOgenYdWYHMXIF9942pvjd8Bp6tvmobjY/muk9So/fe
         PAumZGKiA1Q0kl99+bJARgmvB5+n/WJqBpQY+JaEM/l2bmEl06B0J4rRGWARhjAMeqrg
         xsu+Yc5FCoR4jtxWu6IQSTVfqu4F/wcCt/Ut+bM4Age+hzZqvW8TcyyaJqfh0ZMhB27c
         M3HsYb1rByRlSxPi7n0CuHRarsGFvztF9NT81qtRjIO0/UTRwt1nf/aPTCnpk3zk2MNa
         oMrYev0JYrNe4ndyuiF2ymufNZD24h6BfdtDGKWQownkkiyWfI++nRZjiDbLPH2EqW+J
         OL9A==
X-Forwarded-Encrypted: i=1; AL+hErFIXeWkIFV0dNKdYDlC024KA/1QCB08AZd+MZP9jrQuNB8HhAcEHxH9OVDP7es26EKpNyp3wZSleoIV1NY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF48v2oxPrf1PFIn+aMPU1Jd3888c6VvztOC7Z8hzrm9sr9q2c0
	GlROjA61ds/9Cade4GSYJkGBHnkDJ3T4Or9KeuQTF3xGwvPHnDju1DSK
X-Gm-Gg: AZFdTZcwg2v4DxD+OZ0K0nliJa2dckZriHpwVpgX+c2bbci2MU/nsrryDR6Ek8bDdzd
	NBVFpnV6up3fHft3UCRkfsvtRPshuOkbjy93kN8yxx6QK4vXG8mjIPoZCwyP8G0xi+4lGJHo1iz
	oSZLxFqMpgunihfLt0/RFps81lA+QER8LrF/G9viRvV5J6CYkp4cV6T6bqLYi6eNDQ6+7fFTzkq
	x8CyPbW5bXEzYidPfuBgV9e/CUlyfjxGqVAJrE38uhG+7veMK1+2iQlvR0JbH5VNfNl5CQiNCW0
	22IStocYEd+X6JXyA52LNN7HhEZlSKCavGUpiQbmlliCcRJQnX18MklCwMVSv3eilFfGHfIGlde
	rRO0SO0uQ1FvYi23cAQp3VkpjgobLTeX8WkbL0XYeWZCvoVRHFpRGrVbRey69Hzdk3OJHIoGZIA
	iIadhUtbtIM7lzkysjpARDuRUIPNxvcra5i7FPonK2ztIT9D2G6R3+aWh/lOE17qSuINJxRBrB4
	aumhriEdteIJF/tsw+2Li0wbqNC0OjBfCQYGUPW7hLJkqss1Bj0fFLV7AWLtjwLa3SjptpWFAkV
	6sV1a32pcT6wDgI5yqVTezqCEDSg2zEd+KbLHRsFZDo3RNWhMk64ZRf4/KWdLZxaEpLwsiZuCmG
	sZZDONjoInlfEZyQXOqKoJ0GWg63iOAbs2ei4CAuGSAp8xtyyj3sJFsUbHO7Mlm+AHH7C+2fgzg
	==
X-Received: by 2002:a05:622a:4d1:b0:55d:3347:813a with SMTP id d75a77b69052e-560404ae29fmr7794761cf.27.1797385315971;
        Tue, 15 Dec 2026 17:41:55 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dffdsm8123721cf.14.2026.12.15.17.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:55 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:10 -0500
Subject: [PATCH bpf-next v4 3/5] selftests/bpf: Fix ringbuf worker
 lifetimes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-3-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=23810; i=tamird@kernel.org;
 h=from:subject:message-id; bh=dNpIxeieK3qKszN8hhd3W15ZX1dg8PHi+ddlnIkce7Q=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/zfNmvlr7nVJHn2/Syr+qPHL8Y8umLK/JI/62nRz
 3Tm+A0rOiayMIhxMViKKbIkih7am556e49s5rvjMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOgY4xAxenAEy153aG/3HHjy2ULNZ412TX/1Fu1ve4bX2hrsfXSC2O4tOymLxq4W2Gfwpa5tn
 h//dmcq7/fmP9Z63K1MhtYVf8v0ooHs7yCN2xlAUA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

After starting the polling thread, ringbuf_subtest() could jump to
cleanup on an error without joining it. In particular, a final try-join
that returned EBUSY freed the ring buffer while the worker could still
be polling it.

Stop or cancel workers and join them before releasing their ring buffer
managers and skeletons. Keep successful try-joins and the ownership
state update together in one helper, so cleanup cannot join a thread
that has already been joined.

Use cleanup attributes for skeletons, managers, and file descriptors,
and pass callback state explicitly instead of through globals. Preserve
the existing zero-bound, NULL-callback, and overwrite-map cases.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c | 402 ++++++++++++++---------
 1 file changed, 238 insertions(+), 164 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 29be2476c478..18c49f506c53 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -30,8 +30,6 @@ struct sample {
 	char comm[16];
 };
 
-static int sample_cnt;
-
 static void atomic_inc(int *cnt)
 {
 	__atomic_add_fetch(cnt, 1, __ATOMIC_SEQ_CST);
@@ -44,9 +42,10 @@ static int atomic_xchg(int *cnt, int val)
 
 static int process_sample(void *ctx, void *data, size_t len)
 {
+	int *sample_cnt = ctx;
 	struct sample *s = data;
 
-	atomic_inc(&sample_cnt);
+	atomic_inc(sample_cnt);
 
 	switch (s->seq) {
 	case 0:
@@ -63,11 +62,85 @@ static int process_sample(void *ctx, void *data, size_t len)
 	}
 }
 
-static struct test_ringbuf_map_key_lskel *skel_map_key;
-static struct test_ringbuf_lskel *skel;
-static struct ring_buffer *ringbuf;
+static void cleanup_ring_buffer(struct ring_buffer **rb)
+{
+	if (*rb)
+		ring_buffer__free(*rb);
+}
+
+static void cleanup_test_ringbuf_lskel(struct test_ringbuf_lskel **skel)
+{
+	if (*skel)
+		test_ringbuf_lskel__destroy(*skel);
+}
+
+static void cleanup_fd(int *fd)
+{
+	if (*fd >= 0)
+		close(*fd);
+}
+
+static void cleanup_test_ringbuf_n_lskel(struct test_ringbuf_n_lskel **skel)
+{
+	if (*skel)
+		test_ringbuf_n_lskel__destroy(*skel);
+}
+
+static void
+cleanup_test_ringbuf_map_key_lskel(struct test_ringbuf_map_key_lskel **skel)
+{
+	if (*skel)
+		test_ringbuf_map_key_lskel__destroy(*skel);
+}
+
+static void
+cleanup_test_ringbuf_write_lskel(struct test_ringbuf_write_lskel **skel)
+{
+	if (*skel)
+		test_ringbuf_write_lskel__destroy(*skel);
+}
+
+static void
+cleanup_test_ringbuf_overwrite_lskel(struct test_ringbuf_overwrite_lskel **skel)
+{
+	if (*skel)
+		test_ringbuf_overwrite_lskel__destroy(*skel);
+}
+
+struct poll_ctx {
+	struct ring_buffer *ringbuf;
+	long timeout;
+};
+
+struct thread_guard {
+	pthread_t thread;
+	bool *stop;
+	bool joined;
+};
+
+static int try_join_thread(struct thread_guard *thread, void **result)
+{
+	int err = pthread_tryjoin_np(thread->thread, result);
+
+	if (!err)
+		thread->joined = true;
+	return err;
+}
+
+static void cleanup_thread(struct thread_guard *thread)
+{
+	if (thread->joined)
+		return;
+
+	if (thread->stop)
+		__atomic_store_n(thread->stop, true, __ATOMIC_RELAXED);
+	else
+		pthread_cancel(thread->thread);
+	pthread_join(thread->thread, NULL);
+	thread->joined = true;
+}
 
-static void trigger_samples()
+static void trigger_samples(struct test_ringbuf_lskel *skel)
 {
 	skel->bss->dropped = 0;
 	skel->bss->total = 0;
@@ -80,21 +153,25 @@ static void trigger_samples()
 	syscall(__NR_getpgid);
 }
 
-static void *poll_thread(void *input)
+static void *poll_thread(void *arg)
 {
-	long timeout = (long)input;
+	struct poll_ctx *ctx = arg;
 
-	return (void *)(long)ring_buffer__poll(ringbuf, timeout);
+	return (void *)(long)ring_buffer__poll(ctx->ringbuf, ctx->timeout);
 }
 
 static void ringbuf_write_subtest(void)
 {
-	struct test_ringbuf_write_lskel *skel;
+	struct test_ringbuf_write_lskel *skel
+		__attribute__((cleanup(cleanup_test_ringbuf_write_lskel))) =
+			test_ringbuf_write_lskel__open();
 	int page_size = getpagesize();
 	size_t *mmap_ptr;
 	int err, rb_fd;
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) = NULL;
+	int sample_cnt = 0;
 
-	skel = test_ringbuf_write_lskel__open();
 	if (!ASSERT_OK_PTR(skel, "skel_open"))
 		return;
 
@@ -102,25 +179,25 @@ static void ringbuf_write_subtest(void)
 
 	err = test_ringbuf_write_lskel__load(skel);
 	if (!ASSERT_OK(err, "skel_load"))
-		goto cleanup;
+		return;
 
 	rb_fd = skel->maps.ringbuf.map_fd;
 
 	mmap_ptr = mmap(NULL, page_size, PROT_READ | PROT_WRITE, MAP_SHARED, rb_fd, 0);
 	if (!ASSERT_OK_PTR(mmap_ptr, "rw_cons_pos"))
-		goto cleanup;
+		return;
 	*mmap_ptr = 0x30000;
 	ASSERT_OK(munmap(mmap_ptr, page_size), "unmap_rw");
 
 	skel->bss->pid = getpid();
 
-	ringbuf = ring_buffer__new(rb_fd, process_sample, NULL, NULL);
+	ringbuf = ring_buffer__new(rb_fd, process_sample, &sample_cnt, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ringbuf_new"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_write_lskel__attach(skel);
 	if (!ASSERT_OK(err, "skel_attach"))
-		goto cleanup_ringbuf;
+		return;
 
 	skel->bss->discarded = 0;
 	skel->bss->passed = 0;
@@ -131,12 +208,6 @@ static void ringbuf_write_subtest(void)
 
 	ASSERT_EQ(skel->bss->discarded, 2, "discarded");
 	ASSERT_EQ(skel->bss->passed, 0, "passed");
-
-	test_ringbuf_write_lskel__detach(skel);
-cleanup_ringbuf:
-	ring_buffer__free(ringbuf);
-cleanup:
-	test_ringbuf_write_lskel__destroy(skel);
 }
 
 static void ringbuf_subtest(void)
@@ -150,8 +221,13 @@ static void ringbuf_subtest(void)
 	struct ring *ring;
 	int map_fd;
 	unsigned long avail_data, ring_size, cons_pos, prod_pos;
+	struct test_ringbuf_lskel *skel
+		__attribute__((cleanup(cleanup_test_ringbuf_lskel))) =
+			test_ringbuf_lskel__open();
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) = NULL;
+	int sample_cnt = 0;
 
-	skel = test_ringbuf_lskel__open();
 	if (CHECK(!skel, "skel_open", "skeleton open failed\n"))
 		return;
 
@@ -159,7 +235,7 @@ static void ringbuf_subtest(void)
 
 	err = test_ringbuf_lskel__load(skel);
 	if (CHECK(err != 0, "skel_load", "skeleton load failed\n"))
-		goto cleanup;
+		return;
 
 	rb_fd = skel->maps.ringbuf.map_fd;
 	/* good read/write cons_pos */
@@ -167,7 +243,7 @@ static void ringbuf_subtest(void)
 	ASSERT_OK_PTR(mmap_ptr, "rw_cons_pos");
 	tmp_ptr = mremap(mmap_ptr, page_size, 2 * page_size, MREMAP_MAYMOVE);
 	if (!ASSERT_ERR_PTR(tmp_ptr, "rw_extend"))
-		goto cleanup;
+		return;
 	ASSERT_ERR(mprotect(mmap_ptr, page_size, PROT_EXEC), "exec_cons_pos_protect");
 	ASSERT_OK(munmap(mmap_ptr, page_size), "unmap_rw");
 
@@ -190,7 +266,7 @@ static void ringbuf_subtest(void)
 	/* good read-only pages */
 	mmap_ptr = mmap(NULL, 4 * page_size, PROT_READ, MAP_SHARED, rb_fd, 0);
 	if (!ASSERT_OK_PTR(mmap_ptr, "ro_prod_pos"))
-		goto cleanup;
+		return;
 
 	ASSERT_ERR(mprotect(mmap_ptr, 4 * page_size, PROT_WRITE), "write_protect");
 	ASSERT_ERR(mprotect(mmap_ptr, 4 * page_size, PROT_EXEC), "exec_protect");
@@ -200,7 +276,7 @@ static void ringbuf_subtest(void)
 	/* good read-only pages with initial offset */
 	mmap_ptr = mmap(NULL, page_size, PROT_READ, MAP_SHARED, rb_fd, page_size);
 	if (!ASSERT_OK_PTR(mmap_ptr, "ro_prod_pos"))
-		goto cleanup;
+		return;
 
 	ASSERT_ERR(mprotect(mmap_ptr, page_size, PROT_WRITE), "write_protect");
 	ASSERT_ERR(mprotect(mmap_ptr, page_size, PROT_EXEC), "exec_protect");
@@ -210,20 +286,20 @@ static void ringbuf_subtest(void)
 	/* only trigger BPF program for current process */
 	skel->bss->pid = getpid();
 
-	ringbuf = ring_buffer__new(skel->maps.ringbuf.map_fd,
-				   process_sample, NULL, NULL);
+	ringbuf = ring_buffer__new(skel->maps.ringbuf.map_fd, process_sample,
+				   &sample_cnt, NULL);
 	if (CHECK(!ringbuf, "ringbuf_create", "failed to create ringbuf\n"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_lskel__attach(skel);
 	if (CHECK(err, "skel_attach", "skeleton attachment failed: %d\n", err))
-		goto cleanup;
+		return;
 
-	trigger_samples();
+	trigger_samples(skel);
 
 	ring = ring_buffer__ring(ringbuf, 0);
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring_idx_0"))
-		goto cleanup;
+		return;
 
 	map_fd = ring__map_fd(ring);
 	ASSERT_EQ(map_fd, skel->maps.ringbuf.map_fd, "ring_map_fd");
@@ -259,14 +335,14 @@ static void ringbuf_subtest(void)
 
 	/* -EDONE is used as an indicator that we are done */
 	if (CHECK(err != -EDONE, "err_done", "done err: %d\n", err))
-		goto cleanup;
+		return;
 	cnt = atomic_xchg(&sample_cnt, 0);
 	CHECK(cnt != 2, "cnt", "exp %d samples, got %d\n", 2, cnt);
 
 	/* we expect extra polling to return nothing */
 	err = ring_buffer__poll(ringbuf, 0);
 	if (CHECK(err != 0, "extra_samples", "poll result: %d\n", err))
-		goto cleanup;
+		return;
 	cnt = atomic_xchg(&sample_cnt, 0);
 	CHECK(cnt != 0, "cnt", "exp %d samples, got %d\n", 0, cnt);
 
@@ -278,7 +354,7 @@ static void ringbuf_subtest(void)
 	      1L, skel->bss->discarded);
 
 	/* now validate consumer position is updated and returned */
-	trigger_samples();
+	trigger_samples(skel);
 	CHECK(skel->bss->cons_pos != 3 * rec_sz,
 	      "err_cons_pos", "exp %ld, got %ld\n",
 	      3L * rec_sz, skel->bss->cons_pos);
@@ -288,24 +364,33 @@ static void ringbuf_subtest(void)
 	CHECK(cnt != 2, "cnt", "exp %d samples, got %d\n", 2, cnt);
 
 	/* start poll in background w/ long timeout */
-	err = pthread_create(&thread, NULL, poll_thread, (void *)(long)10000);
+	struct poll_ctx poll_ctx = {
+		.ringbuf = ringbuf,
+		.timeout = 10000,
+	};
+	err = pthread_create(&thread, NULL, poll_thread, &poll_ctx);
 	if (CHECK(err, "bg_poll", "pthread_create failed: %d\n", err))
-		goto cleanup;
+		return;
+	struct thread_guard thread_guard
+		__attribute__((cleanup(cleanup_thread))) = {
+			.thread = thread,
+			.joined = false,
+		};
 
 	/* turn off notifications now */
 	skel->bss->flags = BPF_RB_NO_WAKEUP;
 
 	/* give background thread a bit of a time */
 	usleep(50000);
-	trigger_samples();
+	trigger_samples(skel);
 	/* sleeping arbitrarily is bad, but no better way to know that
 	 * epoll_wait() **DID NOT** unblock in background thread
 	 */
 	usleep(50000);
 	/* background poll should still be blocked */
-	err = pthread_tryjoin_np(thread, (void **)&bg_ret);
+	err = try_join_thread(&thread_guard, (void **)&bg_ret);
 	if (CHECK(err != EBUSY, "try_join", "err %d\n", err))
-		goto cleanup;
+		return;
 
 	/* BPF side did everything right */
 	CHECK(skel->bss->dropped != 0, "err_dropped", "exp %ld, got %ld\n",
@@ -323,12 +408,12 @@ static void ringbuf_subtest(void)
 	/* produce new samples, no notification should be triggered, because
 	 * consumer is now behind
 	 */
-	trigger_samples();
+	trigger_samples(skel);
 
 	/* background poll should still be blocked */
-	err = pthread_tryjoin_np(thread, (void **)&bg_ret);
+	err = try_join_thread(&thread_guard, (void **)&bg_ret);
 	if (CHECK(err != EBUSY, "try_join", "err %d\n", err))
-		goto cleanup;
+		return;
 
 	/* still no samples, because consumer is behind */
 	cnt = atomic_xchg(&sample_cnt, 0);
@@ -347,12 +432,12 @@ static void ringbuf_subtest(void)
 
 	/* now we should get a pending notification */
 	usleep(50000);
-	err = pthread_tryjoin_np(thread, (void **)&bg_ret);
+	err = try_join_thread(&thread_guard, (void **)&bg_ret);
 	if (CHECK(err, "join_bg", "err %d\n", err))
-		goto cleanup;
+		return;
 
 	if (CHECK(bg_ret <= 0, "bg_ret", "epoll_wait result: %ld", bg_ret))
-		goto cleanup;
+		return;
 
 	/* due to timing variations, there could still be non-notified
 	 * samples, so consume them here to collect all the samples
@@ -375,11 +460,6 @@ static void ringbuf_subtest(void)
 	      2L, skel->bss->total);
 	CHECK(skel->bss->discarded != 1, "err_discarded", "exp %ld, got %ld\n",
 	      1L, skel->bss->discarded);
-
-	test_ringbuf_lskel__detach(skel);
-cleanup:
-	ring_buffer__free(ringbuf);
-	test_ringbuf_lskel__destroy(skel);
 }
 
 /*
@@ -408,14 +488,10 @@ static int process_noop_sample(void *ctx, void *data, size_t len)
 
 static void ringbuf_null_cb_subtest(void)
 {
-	struct test_ringbuf_n_lskel *skel_n;
-	struct ring_buffer *ringbuf = NULL;
-	struct ring *ring;
-	unsigned long consumer_pos;
-	int no_cb_map_fd = -1;
 	int err;
-
-	skel_n = test_ringbuf_n_lskel__open();
+	struct test_ringbuf_n_lskel *skel_n
+		__attribute__((cleanup(cleanup_test_ringbuf_n_lskel))) =
+			test_ringbuf_n_lskel__open();
 	if (!ASSERT_OK_PTR(skel_n, "test_ringbuf_n_lskel__open"))
 		return;
 
@@ -425,80 +501,88 @@ static void ringbuf_null_cb_subtest(void)
 
 	err = test_ringbuf_n_lskel__load(skel_n);
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_n_lskel__attach(skel_n);
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__attach"))
-		goto cleanup;
+		return;
 
 	syscall(__NR_getpgid);
 
-	no_cb_map_fd = bpf_map_create(BPF_MAP_TYPE_RINGBUF, NULL, 0, 0,
-				      getpagesize(), NULL);
+	__attribute__((cleanup(cleanup_fd))) int no_cb_map_fd = bpf_map_create(
+		BPF_MAP_TYPE_RINGBUF, NULL, 0, 0, getpagesize(), NULL);
 	if (!ASSERT_OK_FD(no_cb_map_fd, "bpf_map_create"))
-		goto cleanup;
+		return;
 
 	/* Manager APIs must validate all rings before consuming any of them. */
-	ringbuf = ring_buffer__new(skel_n->maps.ringbuf.map_fd,
-				   process_noop_sample, NULL, NULL);
-	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
-		goto cleanup_fd;
-
-	ring = ring_buffer__ring(ringbuf, 0);
-	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
-		goto cleanup_ringbuf;
-
-	err = ring_buffer__add(ringbuf, no_cb_map_fd, NULL, NULL);
-	if (!ASSERT_OK(err, "ring_buffer__add_no_cb"))
-		goto cleanup_ringbuf;
-
-	consumer_pos = ring__consumer_pos(ring);
-	ASSERT_GT(ring__producer_pos(ring), consumer_pos,
-		  "producer_pos_mixed_cb");
-
-	err = ring_buffer__consume_n(ringbuf, 0);
-	ASSERT_EQ(err, -EINVAL, "ringbuf_consume_zero_mixed_cb");
-	err = ring_buffer__consume(ringbuf);
-	ASSERT_EQ(err, -EINVAL, "ringbuf_consume_mixed_cb");
-	err = ring_buffer__poll(ringbuf, 0);
-	ASSERT_EQ(err, -EINVAL, "ringbuf_poll_mixed_cb");
-	ASSERT_EQ(ring__consumer_pos(ring), consumer_pos,
-		  "consumer_pos_mixed_cb");
-
-	ring_buffer__free(ringbuf);
-	ringbuf =
-		ring_buffer__new(skel_n->maps.ringbuf.map_fd, NULL, NULL, NULL);
-	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new_no_cb"))
-		goto cleanup_fd;
-
-	ring = ring_buffer__ring(ringbuf, 0);
-	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring_no_cb"))
-		goto cleanup_ringbuf;
-	consumer_pos = ring__consumer_pos(ring);
+	{
+		struct ring_buffer *ringbuf
+			__attribute__((cleanup(cleanup_ring_buffer))) =
+				ring_buffer__new(skel_n->maps.ringbuf.map_fd,
+						 process_noop_sample, NULL,
+						 NULL);
+		if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
+			return;
+
+		struct ring *ring = ring_buffer__ring(ringbuf, 0);
+
+		if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
+			return;
+
+		err = ring_buffer__add(ringbuf, no_cb_map_fd, NULL, NULL);
+		if (!ASSERT_OK(err, "ring_buffer__add_no_cb"))
+			return;
+
+		unsigned long consumer_pos = ring__consumer_pos(ring);
+
+		ASSERT_GT(ring__producer_pos(ring), consumer_pos,
+			  "producer_pos_mixed_cb");
+
+		err = ring_buffer__consume_n(ringbuf, 0);
+		ASSERT_EQ(err, -EINVAL, "ringbuf_consume_zero_mixed_cb");
+		err = ring_buffer__consume(ringbuf);
+		ASSERT_EQ(err, -EINVAL, "ringbuf_consume_mixed_cb");
+		err = ring_buffer__poll(ringbuf, 0);
+		ASSERT_EQ(err, -EINVAL, "ringbuf_poll_mixed_cb");
+		ASSERT_EQ(ring__consumer_pos(ring), consumer_pos,
+			  "consumer_pos_mixed_cb");
+	}
 
-	err = ring_buffer__consume_n(ringbuf, 0);
-	ASSERT_EQ(err, -EINVAL, "ringbuf_consume_zero_no_cb");
-	err = ring__consume_n(ring, 0);
-	ASSERT_EQ(err, -EINVAL, "ring_consume_zero_no_cb");
-	err = ring__consume(ring);
-	ASSERT_EQ(err, -EINVAL, "ring_consume_no_cb");
-	ASSERT_EQ(ring__consumer_pos(ring), consumer_pos, "consumer_pos_no_cb");
-
-cleanup_ringbuf:
-	ring_buffer__free(ringbuf);
-cleanup_fd:
-	close(no_cb_map_fd);
-cleanup:
-	test_ringbuf_n_lskel__destroy(skel_n);
+	/* Direct consumption must reject a ring without a callback. */
+	{
+		struct ring_buffer *ringbuf
+			__attribute__((cleanup(cleanup_ring_buffer))) =
+				ring_buffer__new(skel_n->maps.ringbuf.map_fd,
+						 NULL, NULL, NULL);
+		if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new_no_cb"))
+			return;
+
+		struct ring *ring = ring_buffer__ring(ringbuf, 0);
+
+		if (!ASSERT_OK_PTR(ring, "ring_buffer__ring_no_cb"))
+			return;
+		unsigned long consumer_pos = ring__consumer_pos(ring);
+
+		err = ring_buffer__consume_n(ringbuf, 0);
+		ASSERT_EQ(err, -EINVAL, "ringbuf_consume_zero_no_cb");
+		err = ring__consume_n(ring, 0);
+		ASSERT_EQ(err, -EINVAL, "ring_consume_zero_no_cb");
+		err = ring__consume(ring);
+		ASSERT_EQ(err, -EINVAL, "ring_consume_no_cb");
+		ASSERT_EQ(ring__consumer_pos(ring), consumer_pos,
+			  "consumer_pos_no_cb");
+	}
 }
 
 static void ringbuf_n_subtest(void)
 {
-	struct test_ringbuf_n_lskel *skel_n;
-	struct ring *ring;
+	struct test_ringbuf_n_lskel *skel_n
+		__attribute__((cleanup(cleanup_test_ringbuf_n_lskel))) =
+			test_ringbuf_n_lskel__open();
 	int err, i;
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) = NULL;
 
-	skel_n = test_ringbuf_n_lskel__open();
 	if (!ASSERT_OK_PTR(skel_n, "test_ringbuf_n_lskel__open"))
 		return;
 
@@ -507,49 +591,46 @@ static void ringbuf_n_subtest(void)
 
 	err = test_ringbuf_n_lskel__load(skel_n);
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
-		goto cleanup;
+		return;
 
 	ringbuf = ring_buffer__new(skel_n->maps.ringbuf.map_fd,
 				   process_n_sample, NULL, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_n_lskel__attach(skel_n);
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__attach"))
-		goto cleanup_ringbuf;
+		return;
 
 	/* Produce N_TOT_SAMPLES samples in the ring buffer by calling getpid() */
 	skel_n->bss->value = SAMPLE_VALUE;
 	for (i = 0; i < N_TOT_SAMPLES; i++)
 		syscall(__NR_getpgid);
 
-	ring = ring_buffer__ring(ringbuf, 0);
+	struct ring *ring = ring_buffer__ring(ringbuf, 0);
+
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
-		goto cleanup_ringbuf;
+		return;
 
 	err = ring_buffer__consume_n(ringbuf, 0);
 	if (!ASSERT_EQ(err, 0, "ringbuf_consume_zero"))
-		goto cleanup_ringbuf;
+		return;
 
 	err = ring__consume_n(ring, 0);
 	if (!ASSERT_EQ(err, 0, "ring_consume_zero"))
-		goto cleanup_ringbuf;
+		return;
 
 	/* Consume all samples from the ring buffer in batches of N_SAMPLES */
 	for (i = 0; i < N_TOT_SAMPLES; i += err) {
 		err = ring_buffer__consume_n(ringbuf, N_SAMPLES);
 		if (!ASSERT_EQ(err, N_SAMPLES, "rb_consume"))
-			goto cleanup_ringbuf;
+			return;
 	}
-
-cleanup_ringbuf:
-	ring_buffer__free(ringbuf);
-cleanup:
-	test_ringbuf_n_lskel__destroy(skel_n);
 }
 
 static int process_map_key_sample(void *ctx, void *data, size_t len)
 {
+	struct test_ringbuf_map_key_lskel *skel_map_key = ctx;
 	struct sample *s;
 	int err, val;
 
@@ -570,8 +651,12 @@ static int process_map_key_sample(void *ctx, void *data, size_t len)
 static void ringbuf_map_key_subtest(void)
 {
 	int err;
+	struct test_ringbuf_map_key_lskel *skel_map_key
+		__attribute__((cleanup(cleanup_test_ringbuf_map_key_lskel))) =
+			test_ringbuf_map_key_lskel__open();
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) = NULL;
 
-	skel_map_key = test_ringbuf_map_key_lskel__open();
 	if (!ASSERT_OK_PTR(skel_map_key, "test_ringbuf_map_key_lskel__open"))
 		return;
 
@@ -580,47 +665,44 @@ static void ringbuf_map_key_subtest(void)
 
 	err = test_ringbuf_map_key_lskel__load(skel_map_key);
 	if (!ASSERT_OK(err, "test_ringbuf_map_key_lskel__load"))
-		goto cleanup;
+		return;
 
 	ringbuf = ring_buffer__new(skel_map_key->maps.ringbuf.map_fd,
-				   process_map_key_sample, NULL, NULL);
+				   process_map_key_sample, skel_map_key, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_map_key_lskel__attach(skel_map_key);
 	if (!ASSERT_OK(err, "test_ringbuf_map_key_lskel__attach"))
-		goto cleanup_ringbuf;
+		return;
 
 	syscall(__NR_getpgid);
 	ASSERT_EQ(skel_map_key->bss->seq, 1, "skel_map_key->bss->seq");
 	err = ring_buffer__poll(ringbuf, -1);
 	ASSERT_EQ(err, -EDONE, "ring_buffer__poll");
-
-cleanup_ringbuf:
-	ring_buffer__free(ringbuf);
-cleanup:
-	test_ringbuf_map_key_lskel__destroy(skel_map_key);
 }
 
 static void ringbuf_overwrite_callback_subtest(void)
 {
-	LIBBPF_OPTS(bpf_map_create_opts, opts, .map_flags = BPF_F_RB_OVERWRITE);
-	struct ring_buffer *ringbuf;
-	struct ring *ring;
-	int map_fd, err;
+	int err;
 
-	map_fd = bpf_map_create(BPF_MAP_TYPE_RINGBUF, NULL, 0, 0, getpagesize(),
-				&opts);
+	LIBBPF_OPTS(bpf_map_create_opts, opts, .map_flags = BPF_F_RB_OVERWRITE);
+	__attribute__((cleanup(cleanup_fd))) int map_fd = bpf_map_create(
+		BPF_MAP_TYPE_RINGBUF, NULL, 0, 0, getpagesize(), &opts);
 	if (!ASSERT_OK_FD(map_fd, "bpf_map_create"))
 		return;
 
-	ringbuf = ring_buffer__new(map_fd, process_noop_sample, NULL, NULL);
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) =
+			ring_buffer__new(map_fd, process_noop_sample, NULL,
+					 NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
-		goto cleanup_fd;
+		return;
+
+	struct ring *ring = ring_buffer__ring(ringbuf, 0);
 
-	ring = ring_buffer__ring(ringbuf, 0);
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
-		goto cleanup_ringbuf;
+		return;
 
 	err = ring_buffer__consume_n(ringbuf, 0);
 	ASSERT_EQ(err, -EOPNOTSUPP, "ringbuf_consume_zero");
@@ -632,22 +714,18 @@ static void ringbuf_overwrite_callback_subtest(void)
 	ASSERT_EQ(err, -EOPNOTSUPP, "ring_consume_zero");
 	err = ring__consume(ring);
 	ASSERT_EQ(err, -EOPNOTSUPP, "ring_consume");
-
-cleanup_ringbuf:
-	ring_buffer__free(ringbuf);
-cleanup_fd:
-	close(map_fd);
 }
 
 static void ringbuf_overwrite_mode_subtest(void)
 {
 	unsigned long size, len1, len2, len3, len4, len5;
 	unsigned long expect_avail_data, expect_prod_pos, expect_over_pos;
-	struct test_ringbuf_overwrite_lskel *skel;
+	struct test_ringbuf_overwrite_lskel *skel
+		__attribute__((cleanup(cleanup_test_ringbuf_overwrite_lskel))) =
+			test_ringbuf_overwrite_lskel__open();
 	int page_size = getpagesize();
 	int err;
 
-	skel = test_ringbuf_overwrite_lskel__open();
 	if (!ASSERT_OK_PTR(skel, "skel_open"))
 		return;
 
@@ -669,11 +747,11 @@ static void ringbuf_overwrite_mode_subtest(void)
 
 	err = test_ringbuf_overwrite_lskel__load(skel);
 	if (!ASSERT_OK(err, "skel_load"))
-		goto cleanup;
+		return;
 
 	err = test_ringbuf_overwrite_lskel__attach(skel);
 	if (!ASSERT_OK(err, "skel_attach"))
-		goto cleanup;
+		return;
 
 	syscall(__NR_getpgid);
 
@@ -695,10 +773,6 @@ static void ringbuf_overwrite_mode_subtest(void)
 
 	expect_over_pos = len1 + BPF_RINGBUF_HDR_SZ;
 	ASSERT_EQ(skel->bss->over_pos, expect_over_pos, "check_over_pos");
-
-	test_ringbuf_overwrite_lskel__detach(skel);
-cleanup:
-	test_ringbuf_overwrite_lskel__destroy(skel);
 }
 
 void test_ringbuf(void)

-- 
2.56.1

