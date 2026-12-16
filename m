Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385323;
	b=HssbsK3giPUR+yln1CGJFpyYpgNmYZ0stYJ/lRQguTpGBL1+slQ5a61ulmMx7XVpc52E
	 Lb9VDUEk7PshoSUAdTy8sPVSWyPxwvl88jWXwn1LGe19/ZHM5Hy/TfgrabqP3s8OFSCZw
	 zoS9njN78VKloPfQfg6Qday99SnyZdzmoNC2s9MT/KbsKpuQaVfU3lS333onRbFNORM3x
	 RhLMSshQA0jYhFkl9e3lQES4QnHPilYER85GMRU+yUY1Gn3Q67231ddwqQ3FHco8CFulU
	 uHDXcxXlNZAvV4Td/6rniGMkAqFEbPGnmZixAsqKw+P4pYaX0pWsSDxcbFehfSkU93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385323;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
	b=tjAcd5FbtYy8JpwYy9mp+e1IxDhIR0vMn6LdcVk4Szp7wze8BqnMfSY3zYAiVn3K1j1W
	 LEfKy5AXaI/QbB6DsXfJK4xtDeVtf8HfMHgFs9qf/mwlfIuK+o0f+kkCcrDNEEDgrivSW
	 8JUE5oa+V+Pyz7c4IBYII1lWJSP9qS4gkd+OCqzVQYllvQ1r9PPcl9i2rEpecTzW+fjJn
	 B2OaYmtyOMVDrFXNJaL+DC8XGsTgAOgZgzJ5DyQIzVQynxdh2hvBhPz/1X7x6tTOr6cAJ
	 SwAP8D0kbca3x/xX3RUxd25xxQLn3h/saKWmkaA9tQJziFztJ8P6Lnkls4eh5WpjoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5475606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5475606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560211b9935so13978631cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:42:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385321; x=1797990121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
        b=dmcihytFo7Nlcw7EYcenAx3aZdyV7VZg8g/2NLuAIWovlFDoTbmUMbr9qW7eJQVyCL
         we38wHGeCI6Z2Xw8CC4yNITA043/oedf1xb7p4Nz9BJDScWq93Nis6lYdW2FcjTe04CV
         HgFCu3nNlJLs+nFJ0x2KU46ohHRnDMQGSzU6moH1L7Ub6aq0hu+7dhnw0RWcxQZC7cwu
         c4a2pVjpYv84ANBqFgI0S6Q4sRebbkKgrKIQvejYS+RgobqDsJD9TVMpfMWFIY9vnD/D
         Fp8xR2W/koLqYY02mjAPO/ADzTMjFkhlmW+i2D+ozHwZMAqIdQ5t4PFADHqvooeDxM73
         X5qQ==
X-Forwarded-Encrypted: i=1; AL+hErEhIqD3WUFfYY58K9R8l8Qg2I4HJKmTLaPysFJRaX1EavYMfuJ0ToE7SDJoCfKAjO9+d7SJihgpFRehsho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz0i+ndFlv70TESOLAmsLuQkILwKkwG0qqynmM4/e4j7GinKAl
	keLasX0o8zq0BLIDmqP5ofND2CKEGOm5jvkhkfVoYF4esig2g39P/+0z
X-Gm-Gg: AZFdTZcI2m5+S1fM5scZe7rfx4VYPpAoL0qBgwVKD6/Ljo0SdOpLMW66HdXkiYuiyjC
	bt/JUpIIUYnwnKbw5mPCoJjHRS5S87b62UCU0fUztl0a/CTo2/oQHoq/Uows3P/LaaUdwohRwQJ
	hjWBgsv1qXIkJs85pPWJf+0hvA9O1q31Q/B8sYV6Q3H4Ufem7V4+A2L6iWOYtYu4VmsVJr0nxUm
	MKuRMBUAGctbUzxllSUl/gMr9nDtGxzSgwq92ncUSSfsbh9XzVHkyzO4KT/fciKLZ0hKDgkDEhF
	+fvZOVOhveqzKMputxYQWMXInYx2Uou6h1EIuaV9U871mkfeX6AVxY8gkCmJpwukd1WmJsSTUro
	/n2X/0kbZWub+IhXqeNl+bvoiOR//cpjLG5aLT2OyNPS4qiV0Z3Lp4nlZ3TGqxLiO5DJF2Cd71x
	i4LMqxz12Wv3ry7uDbkjwvOnkxf3Lu0gvVEqArDPSKxkzQJiyYjDMx7YsKmA9f3MgoAHV2bJO4c
	jwXEMugw2vksBz76B4w5dYcoULCnh7SpZ1T8finvDf+CSW/GA4IXo/P42SpEXVhVOnDTH42jCvq
	RtvTuTn19fjThcX8Pb2uubRG4g3lw7+Re6LR/Y2+fHP4tUg74d9jI7EoRCSONR3uAcsoc9R9/LL
	WdRBzQzuQ6uTkoEax3IQ+CjABkcAd0zOppipxhjj7jE5XarsTyNHwfK1XFCfQAf445/l0+pPAO/
	25z8aqdnNdu/dBl3uW0wA=
X-Received: by 2002:a05:622a:7d8c:b0:560:248a:552b with SMTP id d75a77b69052e-5603da88991mr22398771cf.8.1797385320560;
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm8101641cf.10.2026.12.15.17.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:11 -0500
Subject: [PATCH bpf-next v4 4/5] selftests/bpf: Test bounded ringbuf
 wakeups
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
Message-Id: <20261215-bpf-ringbuf-fixes-v4-4-4cf8b13d31ed@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576; i=tamird@kernel.org;
 h=from:subject:message-id; bh=VAT4U6ZKlXoDSZHYqnieC9kJWWP0s9kNg67wDXwa1VE=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKcDuw9Y13G9GDKPG2Fg1WtB10czT2lT73ylPty5
 HnF512nOiayMIhxMViKKbIkih7am556e49s5rvjMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOgY4xAxenAEy17iJGhjts3RYbZNjLLRdZXMxezqT1IDOGL11V9fmpmX+OMV+onc7w30vs3PR
 HZozCnHNnTynSWFeQ9dO1ikVo85RvjP9mpS2ayQoA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Exercise edge-triggered readiness with a concurrent producer. Consume
one record per call and drain until no records remain before waiting
again, so the test covers the wakeup handshake across bounded returns.

Without StoreLoad ordering, the consumer can miss a producer update
while the producer misses the consumer update and skips notification.
The test detects the resulting timeout while the producer drops records
from a full ring.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 18c49f506c53..2d5f03674df8 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -574,6 +574,88 @@ static void ringbuf_null_cb_subtest(void)
 	}
 }
 
+#define N_WAKEUP_SAMPLES 20000
+
+struct wakeup_ctx {
+	bool stop;
+};
+
+static void *wakeup_producer(void *arg)
+{
+	struct wakeup_ctx *ctx = arg;
+
+	while (!__atomic_load_n(&ctx->stop, __ATOMIC_RELAXED))
+		syscall(__NR_getpgid);
+	return NULL;
+}
+
+static void ringbuf_wakeup_subtest(void)
+{
+	int err;
+	struct test_ringbuf_n_lskel *skel_n
+		__attribute__((cleanup(cleanup_test_ringbuf_n_lskel))) =
+			test_ringbuf_n_lskel__open();
+	if (!ASSERT_OK_PTR(skel_n, "test_ringbuf_n_lskel__open"))
+		return;
+
+	skel_n->maps.ringbuf.max_entries = getpagesize();
+	skel_n->bss->pid = getpid();
+	skel_n->bss->value = SAMPLE_VALUE;
+
+	err = test_ringbuf_n_lskel__load(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
+		return;
+
+	err = test_ringbuf_n_lskel__attach(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__attach"))
+		return;
+
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) =
+			ring_buffer__new(skel_n->maps.ringbuf.map_fd,
+					 process_noop_sample, NULL, NULL);
+	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
+		return;
+
+	struct epoll_event event = {
+		.events = EPOLLIN | EPOLLET,
+	};
+	int epoll_fd __attribute__((cleanup(cleanup_fd))) =
+		epoll_create1(EPOLL_CLOEXEC);
+	if (!ASSERT_OK_FD(epoll_fd, "epoll_create1"))
+		return;
+
+	err = epoll_ctl(epoll_fd, EPOLL_CTL_ADD, skel_n->maps.ringbuf.map_fd,
+			&event);
+	if (!ASSERT_OK(err, "epoll_ctl"))
+		return;
+
+	pthread_t producer;
+	struct wakeup_ctx ctx = {};
+
+	err = pthread_create(&producer, NULL, wakeup_producer, &ctx);
+	if (!ASSERT_OK(err, "pthread_create"))
+		return;
+	struct thread_guard producer_guard
+		__attribute__((cleanup(cleanup_thread))) = {
+			.thread = producer,
+			.stop = &ctx.stop,
+			.joined = false,
+		};
+
+	int total = 0;
+
+	while (total < N_WAKEUP_SAMPLES) {
+		err = epoll_wait(epoll_fd, &event, 1, 1000);
+		if (!ASSERT_EQ(err, 1, "epoll_wait"))
+			return;
+		while ((err = ring_buffer__consume_n(ringbuf, 1)) > 0)
+			total += err;
+		if (!ASSERT_OK(err, "ring_buffer__consume_n"))
+			return;
+	}
+}
+
 static void ringbuf_n_subtest(void)
 {
 	struct test_ringbuf_n_lskel *skel_n
@@ -783,6 +865,8 @@ void test_ringbuf(void)
 		ringbuf_n_subtest();
 	if (test__start_subtest("ringbuf_null_cb"))
 		ringbuf_null_cb_subtest();
+	if (test__start_subtest("ringbuf_wakeup"))
+		ringbuf_wakeup_subtest();
 	if (test__start_subtest("ringbuf_map_key"))
 		ringbuf_map_key_subtest();
 	if (test__start_subtest("ringbuf_write"))

-- 
2.56.1

