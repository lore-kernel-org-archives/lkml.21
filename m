Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852044;
	b=wbk3tGGBPUrA/HBurjYMnAGje/9/JjmaMA6M/H1vndBpkVrUIAy4eP3uKZIoR6IAnN+w
	 d2f1jDnNYaslOkzETtsWHR/Ts6/xQS4wFOi5MD/4/lGc3nzkAQQ1Pq+55a+PuTl0KrOJw
	 UaQIh0Iun1XC5DB74ylb965FuwaP6msViPKJtT8Kzd7B8FJvf4dsPPYH1p8Q5u9epOq9S
	 o3MwxA3r6wa21FcMrWnKkEqNunRO60PDL1Vfa/x4UqBUSm4zK5occcWPFtyKF0ox2MkiD
	 agpnVtEtWSWRr5qliWkA3hiUJ1QlZcgTKLbBFjiX7ZoINIyhzTTW8NVqyXBTbSdeGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852044;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3JiTejg+bIqjqUgnMhTsQz018QGX8p3B+W1by4umfcI=;
	b=gGHZPjadZNvx1yqBfTrWkyMJhtMwyIHBAxMMHtNVfFgqwy+QkNky19xVgmD8TpWLhZ/P
	 GMN1ZMTj8V8cm9Ns6/0TTMgQzJJgmKxJZhCZ85VgXnEzBtFbiMYyO5sQdLiqCAmFzzoSk
	 r0w/gR+8VSWTPXXAV8MHxBYAfim0cKelCwbTJnDSoBEgyZ1Yg/uzxhREqRXdaLxHH1/88
	 KLsMoxgOVzvOlUzjQzomGhg4MCn1L4hZqMZX/zou61uAO6NmLM9D/j1GhyAwTqDxQYYvy
	 c1cbOloDR1tqvEdaCNQwdjpZXSmklOHjSlNLLjMgu19X9uVUqG9WJHKoSIkkSTLSoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sGUkYyS7;
	arc=none smtp.remote-ip=95.215.58.110
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD8F606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD8F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sGUkYyS7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j1pb3NPfP+9Y4bnNIhX9Abv3yzP8/PA/RmxahkNbVUM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797852041; v=1; x=1798456841;
 b=sGUkYyS7vZ8MuInuxZedn3AmF2LNcpW8LnT9ZggucbmQSfvMPNVHkUMLoV2Py5R+qAZPivji
 +hHI4B2svlCie57gEPmcnSYmpkkdvtF6l8DY37BM0ig0b0q5bCrvO01OuWDf74mIB3ePEXhs4PU
 Aipd9XvyxCWF4FyMjHjOq7Gw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa737b23582dca31;
	Mon, 21 Dec 2026 11:20:40 +0000
X-Mizu-Trace-ID: aa737b23582dca31
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: kees@kernel.org
Cc: seccomp@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	shuah@kernel.org,
	luto@amacapital.net,
	wad@chromium.org,
	xiyou.wangcong@gmail.com,
	sargun@sargun.me,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2] selftests/seccomp: Cover missing filter flags and return actions
Date: Mon, 21 Dec 2026 19:20:33 +0800
Message-ID: <20261221112033.923800-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218065913.623033-1-cui.tao@linux.dev>
References: <20261218065913.623033-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

detect_seccomp_filter_flags() is missing
SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV and
SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV.

The test derives an unknown flag by shifting the last known flag
left by one bit. This currently yields WAIT_KILLABLE_RECV, which
returns EINVAL without NEW_LISTENER, so the test passes even though
it is probing a known flag.

Add both wait flags to the list and set NEW_LISTENER when probing
each of them. Omit the wait flags from the combined test when
NEW_LISTENER is absent. Also set NEW_LISTENER when probing the
next unknown flag so that future flags requiring a listener do not
go unnoticed.

Add SECCOMP_RET_KILL_PROCESS and SECCOMP_RET_USER_NOTIF to
get_action_avail().

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Changes in v2:
- Set NEW_LISTENER when probing the next unknown flag (Kees Cook).

Tested on next-20261217.  All 142 seccomp_bpf tests pass.

 tools/testing/selftests/seccomp/seccomp_bpf.c | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 5d3f1cf00830..922909acd96c 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -2507,10 +2507,15 @@ TEST(detect_seccomp_filter_flags)
 				 SECCOMP_FILTER_FLAG_LOG,
 				 SECCOMP_FILTER_FLAG_SPEC_ALLOW,
 				 SECCOMP_FILTER_FLAG_NEW_LISTENER,
-				 SECCOMP_FILTER_FLAG_TSYNC_ESRCH };
+				 SECCOMP_FILTER_FLAG_TSYNC_ESRCH,
+				 SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV,
+				 SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV };
 	unsigned int exclusive[] = {
 				SECCOMP_FILTER_FLAG_TSYNC,
 				SECCOMP_FILTER_FLAG_NEW_LISTENER };
+	const unsigned int wait_mask =
+				SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV |
+				SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV;
 	unsigned int flag, all_flags, exclusive_mask;
 	int i;
 	long ret;
@@ -2529,6 +2534,10 @@ TEST(detect_seccomp_filter_flags)
 		ASSERT_EQ(1, bits);
 		flag = flags[i];
 
+		/* Notification wait flags require a listener. */
+		if (flag & wait_mask)
+			flag |= SECCOMP_FILTER_FLAG_NEW_LISTENER;
+
 		ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 		ASSERT_NE(ENOSYS, errno) {
 			TH_LOG("Kernel does not support seccomp syscall!");
@@ -2539,7 +2548,7 @@ TEST(detect_seccomp_filter_flags)
 			       flag);
 		}
 
-		all_flags |= flag;
+		all_flags |= flags[i];
 	}
 
 	/*
@@ -2554,6 +2563,10 @@ TEST(detect_seccomp_filter_flags)
 		flag = all_flags & ~exclusive_mask;
 		flag |= exclusive[i];
 
+		/* Skip the wait flags when testing without a listener. */
+		if (!(flag & SECCOMP_FILTER_FLAG_NEW_LISTENER))
+			flag &= ~wait_mask;
+
 		ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 		EXPECT_EQ(-1, ret);
 		EXPECT_EQ(EFAULT, errno) {
@@ -2577,6 +2590,7 @@ TEST(detect_seccomp_filter_flags)
 	 * added to this test
 	 */
 	flag = flags[ARRAY_SIZE(flags) - 1] << 1;
+	flag |= SECCOMP_FILTER_FLAG_NEW_LISTENER;
 	ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 	EXPECT_EQ(-1, ret);
 	EXPECT_EQ(EINVAL, errno) {
@@ -3346,9 +3360,11 @@ TEST_SIGNAL(filter_flag_log, SIGSYS)
 
 TEST(get_action_avail)
 {
-	__u32 actions[] = { SECCOMP_RET_KILL_THREAD, SECCOMP_RET_TRAP,
-			    SECCOMP_RET_ERRNO, SECCOMP_RET_TRACE,
-			    SECCOMP_RET_LOG,   SECCOMP_RET_ALLOW };
+	__u32 actions[] = { SECCOMP_RET_KILL_PROCESS,
+			    SECCOMP_RET_KILL_THREAD, SECCOMP_RET_TRAP,
+			    SECCOMP_RET_ERRNO, SECCOMP_RET_USER_NOTIF,
+			    SECCOMP_RET_TRACE, SECCOMP_RET_LOG,
+			    SECCOMP_RET_ALLOW };
 	__u32 unknown_action = 0x10000000U;
 	int i;
 	long ret;
-- 
2.43.0

