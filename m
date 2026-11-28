Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890468;
	b=a4od8v5KThR16Q2aXfO6koVFYR+FPNzdZB4UlMPRQxWgjs3d4lENtXzsuS9tWUtOtBDr
	 tYggfoLMkfi7A7QDoU9p6xMSkVR373GQr4YrXOY7mw52TcOFNaOQpJHYLK8MkLsVxuxGY
	 CDGU9FOSWtcjKlH8DI2U2LfEDzzs/jv0FE0gLboxgLr1Sd70biz4snIu7JOSROOJCeQ7Q
	 qcyAV8wslZhdpTyiIiQ2UgFOBLWo8RiOpI443VzfI2w2CM5pzd1JkOHvqm7GKemkX2cZl
	 jZ/IXJh/c5b/91jJIM1rIc0uXyNOnVScYFE8GeBuh3UB6RaNcw9Ybip+ZdUKGMU4ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
	b=hZT15HQePPlWQZZhPb8NkG/JbEddy37DGSHvWgp48X9frMCrfayL1wsFeqZIYNGSXDSF
	 yy3Ap0mSeKirDm0au2ent7/dKD2WCNMp3zM5woKdpif9R9ugTnkyR9fBKL6uRADEIy402
	 QNo0q6sTS0aOjuvLOkEWpfIMcjcPFN6bxSxdw/c8H0hSUPcr5i1XDs2+TWDi5ngc+WKow
	 cORliaeLqRQdtYjXxn9PZex1wg7kr5DhIs/Enpo6QHxZ313+cus9c8krXClF8s54Idsfp
	 iad4JL2R/oWOQzUGh8VgmPehIbQUH1nxjx1ExkEPDDWEFRHwPXPxgYNIvdj74c07RKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ShlV13Dm;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57301606A693
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57301606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ShlV13Dm
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4cc793704so71967737b3.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890467; x=1796495267; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=ShlV13DmPp3DKPxGhrVn1KjSRjBTW4Fpa+vT7u5yW0lWaEnd/PF+7BXy+jctqm6uxe
         M7vlRXdga8hN8wwJ9T503nqrvzwfH9O5FMtuFKXNS92rcH6IhL9mrgY3WVJw2DCKrWK+
         /sy0UCInsbIx9W5LMLxWCE7Jkalp1DRgs//og=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890467; x=1796495267;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=ri226wBCQxrNIy9ATRlW0cp8iqucmdqN0oOj4kWmj43QMmzFCdwLD+zUzjlV1dFPc7
         jUlOxY32MfHk3QqR8UCVUZYSJ0Cf9AUjUzIB1BRkQQgXXxZ2scw/rr+V6kLdOOcQ9Xms
         pACnV1s0vHA3CexDNhTeAFSPVCY3XSdj4vvz7xNqjymcB5hFLKqrKoLBj8DQuT7O2fS4
         ZQJE0fZJCnd9Cfd2bh2qs8+5k2NuUbQ6qVTGmLsyeT4/dJHy9z9c9rmwUxlJjE9atlA+
         QtxtjT/7/qfXECPh2jj5JAKCbVdRT00HC3wr73nk/hsM+fmXesT+d8Bdjy1D+Uq9O54I
         KVOA==
X-Forwarded-Encrypted: i=1; AL+hErEJKQ6NBApteiYbh0vUzLJCVSe9/T6epk45rt5JCQLjGflsyYHdiFxuX3rLTBgqSL+5/cKpBWX+2xXqzlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F+aPqoYa6t2IuqmLs8rXoVZaYirm3tiY6LqL/w9sr79d501tF
	mFO8wtqWkoo6TY2CPyG+mX7A8SH/eqwqO+2faeTU9RnXytTAnkGK3LKlCC7wzenPjog=
X-Gm-Gg: AZFdTZfDbIxV1wfg24Kv6IvkPMI8OBjFpz60kG6mRMpSVC2ZkFYX7bonlvKyu4A9JDg
	H3OQKQIPLUD7Ru/UTrw/lYhuDqe0Dpuli4TpVlDhuMlemHtLtgUkFzZ95B2QGXaGOeO1tyX9ZwD
	hp9vLFKohIwbpQunm72W/J2a/ltYZ/SO4Ex7WGy98GhWhwaedR49J1jfJ9ga+T9ATcIKebPuO75
	mlFV7Gshfds7n0B4NfKIL/wBp79G/pBrhyIMuafscOnB1PUIiZ0tDGP9r8cHxF0KvPS3WuhDEaQ
	z4tFaJBC449lKqkKZdCSW3ZcemQB7vUYAGHEtd4HL6Vk4szyz0/aJCRr1s6RaOrV1bDJhxC4zM2
	Darle0RKH+thgf23jSNNpVsLGVWsBJy+JAGciiMr/u6R8URry6qc+h/LHkZKKHjczwZqeqLgWhc
	GKshmP8SOnYfnE31yRmPvG7K1I91Nqphw9zNkzoXhyGwoNiPEEtCQr67BXRkOIfZSiCQgm6IwRz
	sDNm0nvtm+sKRVCHtFI5ldq5NdjLh9l4HRAcvcTU8YYqLHQKYx8mOzUqFvNo95OIjtzOmK7G0ov
	0baAnCQfTf+DXb4xq8GRX0WWg88kDjtR+kOWqfokD9Az3/qZSZqWktYJK/1TodNBkr/KxcGh6KV
	3AVBcJpgvO+HLYntPdXtksn8reGgIPM4EBrLVys7fgJmJPb6+6Yn7kscp+Vri13mHUVB2rOWpng
	uREYBRP+NA1mcwlGSL5H0ZIVYBovAdMtwSLpJzpemTgyGWIhJ9JxFAnBELSfm1MAVLM4ZuKy430
	jB8UuFiTAm/U9FGrkwHwfA=
X-Received: by 2002:a05:690e:151c:b0:67d:b34c:9f06 with SMTP id 956f58d0204a3-67df449f814mr8018760d50.96.1795890467464;
        Sat, 28 Nov 2026 10:27:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519526d50.3.2026.11.28.10.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:46 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:44 -0800
Message-ID: <768ef2de1ebf9cea6f1e43027dddaf09d901c2cf.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 7/7] selftests/liveupdate: Check handover revival, sequence
 and memory stats
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index f18df79dda55..850d2fbb1dcd 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define INCOMING_DIR "/sys/class/misc/liveupdate/incoming/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_incoming(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), INCOMING_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_incoming(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_incoming(const char *name, char *buf, size_t len)
+{
+	read_sysfs(INCOMING_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_incoming(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   INCOMING_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(INCOMING_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("sessions", 0);
 	expect_count("files", 0);
+	expect_count("liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.56.1

