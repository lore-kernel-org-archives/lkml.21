Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199272;
	b=zxFJNHtHAX1OO4bJzkQcIjK58e2LqluMA7R3hjB2C9lbnpsCWrlZ5fdQUz1oWhClfG6R
	 Kf/PxJkguangRdDlQGRviAQXsfR8xyeHo9H7svshR/gQerrgxvGaRGy6m/nC6HbGLCuDQ
	 ZpFzM5xupoL3kHZ0ZNfl5vQsOaPnsgqJkb5AWJKvhB6JWmID7y3/jxvMV/YhyBZeztV/o
	 D3NPu1nPxqEILj3nIz4ONQ9TEn+PPa6RGAQEGY9Lb3fN/ATHvclBUTqER9ez5Q9CntDAY
	 pYPUi5MVbMm4w0Qi9+QJk01gaQX0MeiiMZ6zHQcKvsFhp6eFH6Wv3SCaG2+85zC6VPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
	b=UpqYe03/gldfgqx/FPuCLRCM2vIWQf87u3tNkBeNyAyXhXDd3AaW0U7Qy9gVw573cMfb
	 817Tvwg4LkyXuoBvPffqVtSmbl6Nfd2mqHvKpN7fSxwWgKoMqHUjrI2sAsoFJAALFggUs
	 HQsAQ/bCCbgFmcQdrBTB1fp3TZ75LrriYbTU5rCPzkV1XBixiUMbdDiwoHLy9e1giJWOf
	 5LVFKsOAonQqS6YNGMF+k4SXv7jqIkoCHl2nVxfqcP1L1mLsjk6WUhSU6Iyf7pdkQx7NO
	 nFcHamBmbQKtaXt8YNiREvR0Sewa/4RaOLJ2rc83NP/hS++EhsJmrlj8GB61jSXHI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rl020RSm;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D25606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D25606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rl020RSm
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so6374358a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199271; x=1796804071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
        b=Rl020RSmQZykterY9TnIm+Mg8eUmQCcMzO1y+HRHcTdPWvjNnV9J9gDb2IVreqxP0N
         FscpxDwp5XHeEW2EERoxpntls+bvYGNpWa4FPN5szAVFTJBOmJjiqixxDqm+UkuV50+f
         XYjZ2NA++xg6sBeGtKFEkwWDQ1wcUIvsjBPEX6g9c6SQ8/9Agqsm8W/uqZnHSrI23Q60
         L0wmUZNSlZyjpDnGvw8483SQAMO1xUcCQ53yUAg9BhtqBenocWsNj2ATSys1AH4trS/k
         nEx8/caRwHlwu28M2nGt7LBjDgZZCHoCFNpUrugVCX8IH860+ZBsPhcd8Heqn5wNWVui
         nsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199271; x=1796804071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
        b=2FxNkIt6Z/DymJrOBDFj5rWeyACQLMUeHMiQJ90weClK3Lmd50p/d3QrF08aGw2J/0
         h8kOac5f+SOCI+YfY2FanAsyyIv52crwTs3g16/ceC2QDdmxOThhSnQV3Gs45eG7OktO
         CYPje3jR3M2ISqH9DKD/2G+KKCTFA/ilAUrK8S1eDdgFfSCh9YZsK7zkDFzpPx+L/wwk
         R1BctBTuo5ny6AKm2JmQrlGTON4Vy/HlyQQaOpW5Sx4AnEFBayVk8I+j4JkJM4NXQkLo
         aiqt6WpW5Nl+0PEoCLHlcCbHvbEfPkDQA8AT+Zp2Ka+ZdpcLMoF0bPp6Rp/OR1M3UwjT
         24MQ==
X-Forwarded-Encrypted: i=1; AL+hErG65kfYcW8ra3EDHGt/QulL6871BziDMPL0IvEeNqe0NxdRGfSkrB7VhEV/DLbQj4SVt8UQMadLi1rWRDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yBF1RF9+EPhs+WPouBkWVwiMqDyYQ08eCIwGE+RZCYzfMcz0Y
	3/Hum35EyZBQ7lKIp30a+M+Onb9/gFa/xtihlVlT9jOpBgqPFBS3RNKe
X-Gm-Gg: AZFdTZfZBAsZl67aBBG6zN0lqbtqqpFloEsHn4PL36lQHk+sVpKC1yQVHcrenp3liVz
	ccfGuHbRfcas56TwSas5K4Y3NWQ+oQS//5QpC36Wm3DBG4ZP6RLmZjP/FePvfEuEYaMF+xnvE+w
	huirHA12TqnoQ79cieWiJYccmqoUO/bFZulbh+Bs714GPVzghEYIvGY/58xEvDd2UJgnUinSYKJ
	6TFAfo+NpHlREdkYeEJbdxFbFyCHBjJn/atw5UzJHdvcYjeqmgljgTkxqAxJU+mHANeU2/kySmO
	+pXakGQqulEvSdo6r12p1043sdI9HkSdqmpkjL2KujktXvnEPtuqlFhvdYRcAun13mXEs0IWIqm
	AUx95zy1tKaa6CP2oFoj3uvE7kEqEiA0sAkg1BQA7Jo+urhpzpm/0EbsyfykhDJ8faMtBfq/AP3
	lUbKFOMluFZJhKh5rA8uYCOa9CQCDQZ7PII0SJYiz5T5gR1rV8SG3/aEvBEmh1DUcWdG8Npkm57
	YV79PdYIvH6nRPFc58iGtPj1/N4qR3zSNyjEs4XVVyNsDnRltx4L3hG5n+du8qUzuLNqmsIhBCm
	Yz18SUUXFGk9x3/SV7RGOS0IsV4Nq3cEL+brD9iWiYNApurKDvtvUNjT8yHLTCw8BH3YJH7SkmF
	IMLSH/I7foJYKyWfmOA3/N24SExnNs7JD728tdCbNDRuJLXNmla8z+v1ATzhZdY/HENB9MWPfdO
	DH+JQf0icji1XMzDVacvpvmS4cAjQNF+Q9lOdw
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr37318164a91.43.1796199269640;
        Wed, 02 Dec 2026 00:14:29 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:29 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 2/2] selftests/seccomp: test filter reporting in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:43 +0000
Message-ID: <20261202081343.9325-3-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202081343.9325-1-gaberashawn@gmail.com>
References: <20261202081343.9325-1-gaberashawn@gmail.com>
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

/proc/PID/status reports the seccomp mode ("Seccomp:") and, since
commit c818c03b661c ("seccomp: Report number of loaded filters in
/proc/$pid/status"), the number of attached filters
("Seccomp_filters:"). Neither field is covered by the seccomp
selftests.

Add tests that check:

 - the mode reported in status matches PR_GET_SECCOMP, and the filter
   count goes up by one for each filter attached;
 - a forked child inherits the parent's filter count, and filters the
   child attaches afterwards do not affect the parent;
 - a filter attached without SECCOMP_FILTER_FLAG_TSYNC only changes
   the calling thread's count, while one attached with TSYNC brings a
   sibling thread's count in line with the caller's.

The counts are checked relative to a baseline, since the test runner
may already be running under seccomp (for example, inside a container
with a default seccomp profile). The tests are skipped if the kernel
does not report Seccomp_filters.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
---
 tools/testing/selftests/seccomp/seccomp_bpf.c | 178 ++++++++++++++++++
 1 file changed, 178 insertions(+)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 66bb53bad93b..a238a2701130 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -576,6 +576,184 @@ TEST(mode_filter_get_seccomp)
 }
 
 
+/*
+ * Return the value of a numeric field from /proc/self/task/<tid>/status,
+ * or -1 if the field is not present (e.g. CONFIG_SECCOMP_FILTER=n).
+ */
+static long read_status_field(pid_t tid, const char *field)
+{
+	char path[64], line[256];
+	size_t len = strlen(field);
+	long value = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/status", tid);
+	f = fopen(path, "r");
+	if (!f)
+		return -1;
+
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, field, len) && line[len] == ':') {
+			value = strtol(line + len + 1, NULL, 10);
+			break;
+		}
+	}
+	fclose(f);
+
+	return value;
+}
+
+static pid_t sys_gettid(void)
+{
+	return syscall(__NR_gettid);
+}
+
+TEST(status_filter_count)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	long base, ret;
+	int i;
+
+	/* The test runner may itself be confined, so count from a baseline. */
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	EXPECT_EQ(prctl(PR_GET_SECCOMP, 0, 0, 0, 0),
+		  read_status_field(sys_gettid(), "Seccomp"));
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	for (i = 1; i <= 3; i++) {
+		ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+		ASSERT_EQ(0, ret);
+
+		EXPECT_EQ(SECCOMP_MODE_FILTER,
+			  read_status_field(sys_gettid(), "Seccomp"));
+		EXPECT_EQ(base + i,
+			  read_status_field(sys_gettid(), "Seccomp_filters"));
+	}
+}
+
+TEST(status_filter_count_fork)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	long base, ret;
+	int status;
+	pid_t pid;
+
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+	ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+	ASSERT_EQ(0, ret);
+	ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		/* The child inherits the parent's filters... */
+		if (read_status_field(sys_gettid(), "Seccomp_filters") != base + 2)
+			_exit(1);
+		/* ...and filters it adds are its own. */
+		if (prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0))
+			_exit(2);
+		if (read_status_field(sys_gettid(), "Seccomp_filters") != base + 3)
+			_exit(3);
+		_exit(0);
+	}
+
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+
+	EXPECT_EQ(base + 2, read_status_field(sys_gettid(), "Seccomp_filters"));
+}
+
+struct status_sibling {
+	pid_t tid;
+	sem_t started;
+	int pipefd[2];
+};
+
+static void *status_sibling_wait(void *data)
+{
+	struct status_sibling *sib = data;
+	char c;
+
+	sib->tid = sys_gettid();
+	sem_post(&sib->started);
+	/* Block until the main thread closes the write end. */
+	while (read(sib->pipefd[0], &c, 1) > 0)
+		;
+	return NULL;
+}
+
+TEST(status_filter_count_tsync)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	struct status_sibling sib = { };
+	pthread_t thread;
+	long base, ret;
+
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	ASSERT_EQ(0, sem_init(&sib.started, 0, 0));
+	ASSERT_EQ(0, pipe(sib.pipefd));
+	ASSERT_EQ(0, pthread_create(&thread, NULL, status_sibling_wait, &sib));
+	ASSERT_EQ(0, sem_wait(&sib.started));
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	/* Without TSYNC, only the calling thread's count changes. */
+	ret = seccomp(SECCOMP_SET_MODE_FILTER, 0, &prog);
+	ASSERT_NE(ENOSYS, errno) {
+		TH_LOG("Kernel does not support seccomp syscall!");
+	}
+	ASSERT_EQ(0, ret);
+	EXPECT_EQ(base + 1, read_status_field(sys_gettid(), "Seccomp_filters"));
+	EXPECT_EQ(base, read_status_field(sib.tid, "Seccomp_filters"));
+
+	/* With TSYNC, the sibling picks up the caller's whole filter chain. */
+	ret = seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_TSYNC, &prog);
+	ASSERT_EQ(0, ret);
+	EXPECT_EQ(base + 2, read_status_field(sys_gettid(), "Seccomp_filters"));
+	EXPECT_EQ(base + 2, read_status_field(sib.tid, "Seccomp_filters"));
+	EXPECT_EQ(SECCOMP_MODE_FILTER, read_status_field(sib.tid, "Seccomp"));
+
+	close(sib.pipefd[1]);
+	EXPECT_EQ(0, pthread_join(thread, NULL));
+	close(sib.pipefd[0]);
+	sem_destroy(&sib.started);
+}
+
 TEST(ALLOW_all)
 {
 	struct sock_filter filter[] = {
-- 
2.47.3

