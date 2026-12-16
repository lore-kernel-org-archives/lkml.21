Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385335;
	b=BL4OW8fmF/ngjzHGKbDehf9sdUkkDSTg4t0aOx2OR9B8KkyhsvskfqsYC4eiNex7XiLK
	 0ZUaWA31kTwx/9scy53HpRuMyfbd6WdiBKpS9BiO4nfzpbavBElzHW8dlhXV3PhxARGlw
	 Ma6q5cbxSGRlYC96/V1KZySAvnI+k2abBuW42/4VGSXrEu/65H/QK0m9wtwQCq6NKZDuN
	 AAIc2knsokFt5PNtccunfg4X8A+bE7fbmdTII2UYDYoQES7kn354N50MWIbTUGjkhpXj6
	 yWNON94qu/ZhFwswkbrhFZ6mBcSADKHwP7WBz8p1yKz3WlajYE8gxn8hk7qAJ74gdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385335;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
	b=SRILeYEjrIqnhL39gqEJjmw7vr57sO0pGdDatFrIIFRTdSVaeFosND595ZeyGAw2sr1W
	 gooeQx9bnskfQlB5M9RaYTWob+HNrWJAYYUdq317LocScgx3osamXdnTYkvS7PB4HyHqA
	 sj4dIVAx5vVJc85FCPUDF+tclZQ/wp5lmsPmNzQ+NnV3rQmXwt2ivzz9iUqC1ylN0LMwG
	 MxVIfFm7I0uw9uYnaGf5zrNptvkhcBWLXjghRkbJcF/lS/Mnxj/xvMhSWexT9xnaKZutR
	 ECnPBdOgF/pOBorUx8fd4EqxT56r3trpjN4KFVZ2KaAuOcdY65sa3u2TXUmiAIKe6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE73606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE73606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so12627011cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:42:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385326; x=1797990126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
        b=JAHn4DVi+yCwHkN0qT0dAvpviJdEGq7MwgPgfr1tvr2oOm+SAKk9fVCNAXwinEFZfG
         XPWHh3seaNDTVi46vS08Wdqa4TMtOF6hJA3pAesF8hGlYb6hmhFHNswWt0/GQToZPgm3
         9tuSfgZhJPr7+nSpf4R7kMqyFN35BJQeELo2jFMNcWRFLP6icun1PsJS6W+XSw0JaCM3
         ZznZ8jxxtHUZMy2HPsPRAR9NlfgkSWQyskEQXe3sBwctg9rAV/647uU2Xu7vfRWmI6yZ
         OKNTLEpu6WoPA1MXUwUSM14uElBGSjwb50QBQC7/5Ak98f7j0OA7cJ7B46HBt6s1EDxp
         6TNA==
X-Forwarded-Encrypted: i=1; AL+hErF470OZhtb9Bx+5dBF3PH3WmxaVwUAVkCcUgI7xiPbb7kvG1xYVMZJU2s1Derfjk5mmiadsvpyfCCgavvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMzImefNNSh1xQrxgP8vqsPaEZ8ywLGRnxDrDl/ji2N7wzHsy1
	9jHxqazlil9OEb5PSqOlDJ4SMRLwmwAA1+XUA9x/gW/kNWNbja+qdLDu
X-Gm-Gg: AZFdTZerjy7X4pWClfVoxEviqHpDlt/JBTTXufWOeF2sx7TN5ujF4figXRjrKc1sEAY
	6oF4Fxap0NhAe9+2li6OhM/RZPguV8ZmxMbidrbm4kuH437yi9IHJ3R1xoOma646WqSJY5Dxsk5
	c8NPuQ/OE4ajhrSzHkvK6rS8TIkPe6/4oxytK+tHpAPyIzrLA5yJiUcKDcTueKbGNAO8xyNjoBz
	hL0jPZCzoLgsKtZNUBDnsa88sFyjPflyypujh7FlaPLQ/ufSauBwjM4+rL8itGEC34kElEmd9Fu
	B8JVEaMMTYFuR+Fi8H52i8q4VEXLe8t3KkmLACpHaHf/P/PH+KaGopvduSRyeq/dnZ8a9N3k5bj
	n2BB0eeXNyuHqaMPtgjsQBuhKqArw5VO6SMgTFwPuTHXJ0t52aTpmK1Q8mkfSFeMH5bMMHyW7mT
	2eO2xay36PfD/MvOdTSt5dKZHzF7gJHsYIprY14RXrqtDxZ3OtTdCPqc8K1GtUTRFyheuieA07M
	d9zHLRex3ijmRlIqSt08rTeEE9E7ZiVlof1MkNMkeGBLFS+ODpoumFZ68T6PSNtuYWr2BGM8bBR
	l288TbcnCOkpupjr654InWRFa/QuUz/HiSuI7F2uvOmHeaT01ErISP1BocCTagAPZHWTHbzPu+7
	vn/OIqr5V+QjafzvrcQjpa4PKheqUmh0l7er5AdegctiIM3HV/SnkBkQPNckt/mZeuvTHtJPrew
	==
X-Received: by 2002:a05:622a:4c1a:b0:535:a5fb:6459 with SMTP id d75a77b69052e-5603ffb7dd1mr9979221cf.68.1797385325483;
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm8127881cf.15.2026.12.15.17.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:12 -0500
Subject: [PATCH bpf-next v4 5/5] selftests/bpf: Verify ringbuf callback
 semantics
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
Message-Id: <20261215-bpf-ringbuf-fixes-v4-5-4cf8b13d31ed@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=tamird@kernel.org;
 h=from:subject:message-id; bh=fM+AtHHMVF3vlz89cUHYr8aGbQi82HHju3rByrUhDfk=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKennsndetf7XW7Z1O4FhWffCBekPnNxKGjK+hix
 JT8MrmWjoksDGJcDJZiiiyJoof2pqfe3iOb+e44zBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjoGPMwMUpAFNtKcHI8GznUivjMIEDcVtf3LujlvWL66wx391JBj4h15ecL33VeJLhf2yqXeQ
 k+Zl79gj4dT/MzJX9PXfJv5bpATccP+/SKUrjZQAA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Callback consumption ignores positive return values and publishes each
record's consumer position before invoking the next callback. Both
behaviors must survive changes to the consumption core.

Record these behaviors in ringbuf_n. Use an explicitly padded userspace
sample and a fixed-width BPF global value to match the BPF target's
64-bit layout on 32-bit systems.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c   | 34 +++++++++++++++++++---
 tools/testing/selftests/bpf/progs/test_ringbuf_n.c |  2 +-
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 2d5f03674df8..6a513037123f 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -472,13 +472,35 @@ static void ringbuf_subtest(void)
 /* Sample value to verify the callback validity */
 #define SAMPLE_VALUE	42L
 
+/* Match the BPF target's 64-bit long and padding. */
+struct sample_n {
+	int pid;
+	int pad;
+	__s64 value;
+	char comm[16];
+};
+
+struct process_n_ctx {
+	struct ring *ring;
+	unsigned long consumer_pos;
+	int callback_count;
+};
+
 static int process_n_sample(void *ctx, void *data, size_t len)
 {
-	struct sample *s = data;
+	struct process_n_ctx *callback_ctx = ctx;
+	struct sample_n *s = data;
+	unsigned long consumer_pos;
 
 	ASSERT_EQ(s->value, SAMPLE_VALUE, "sample_value");
-
-	return 0;
+	consumer_pos = ring__consumer_pos(callback_ctx->ring);
+	if (callback_ctx->callback_count)
+		ASSERT_GT(consumer_pos, callback_ctx->consumer_pos,
+			  "callback_consumer_pos");
+	callback_ctx->consumer_pos = consumer_pos;
+	callback_ctx->callback_count++;
+
+	return 1;
 }
 
 static int process_noop_sample(void *ctx, void *data, size_t len)
@@ -675,8 +697,9 @@ static void ringbuf_n_subtest(void)
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
 		return;
 
+	struct process_n_ctx callback_ctx = {};
 	ringbuf = ring_buffer__new(skel_n->maps.ringbuf.map_fd,
-				   process_n_sample, NULL, NULL);
+				   process_n_sample, &callback_ctx, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
 		return;
 
@@ -693,6 +716,7 @@ static void ringbuf_n_subtest(void)
 
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
 		return;
+	callback_ctx.ring = ring;
 
 	err = ring_buffer__consume_n(ringbuf, 0);
 	if (!ASSERT_EQ(err, 0, "ringbuf_consume_zero"))
@@ -708,6 +732,8 @@ static void ringbuf_n_subtest(void)
 		if (!ASSERT_EQ(err, N_SAMPLES, "rb_consume"))
 			return;
 	}
+	ASSERT_EQ(callback_ctx.callback_count, N_TOT_SAMPLES,
+		  "positive_callback");
 }
 
 static int process_map_key_sample(void *ctx, void *data, size_t len)
diff --git a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
index 8669eb42dbe0..a95d4f597175 100644
--- a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
+++ b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
@@ -22,7 +22,7 @@ struct {
 } ringbuf SEC(".maps");
 
 int pid = 0;
-long value = 0;
+__s64 value = 0;
 
 SEC("fentry/" SYS_PREFIX "sys_getpgid")
 int test_ringbuf_n(void *ctx)

-- 
2.56.1

