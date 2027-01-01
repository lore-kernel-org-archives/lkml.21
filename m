Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827241;
	b=5lSgDbkHL43U2X1MwlCOMZv1TsGHjFn3EtPNs2dbnT0H0Lwc5zG4LYZuzpIA3t9wxDis
	 zhSpAKzNupHeTFW1YblttodV9+bLRZyJTWoTkz9xFt10DqCHxLU6ZWKzp9HWCNVy9iGq/
	 cxQqLK4xxxT2nXPZDQTvb3R1bYiJWmA5Ciq+Dt8h2eOIHFNPdVS/jZuDhVxSdZugmXpL4
	 m0MRZRQuZMwOGv57t3hoYFXEt4gMdXNbfK/p13NqtQPH58QouSdchoxbIagepCXPslyd9
	 7wYjyRWY8HOmxfa7qxEPGuSL12P9rj5dTXBwU6MZXbnMq0MMUixgZi4kb7ivSjHY57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
	b=YUUOdUqkonsSnRDSSivRBANrp5WYOfqJFG5L/8xw6f8VY4ZPjEf8Rl1jU4sMMFfOyTAY
	 j5W4KGIWtqDPlGT5QzIeAqnv9am9XIc1qZkn2BRv2cK7dLxXbNKNJPDx8zwHz0CiIvnUH
	 4vnD0pJqyttefRSknk/b+5b8qflY7y0+Zm0GONrv1c75382GupANO4kwoHJ3xFuzM1ZEl
	 77kTBjDG224Y/iL5LvSuQmm9Kui6JanrMiwKR3KCRFkzeY22t7b/aJT1Aq+zP+0AOxFjB
	 LkpDQexUjL4JVifNlWqu5uXID+eCXXUsGx5WOsTNs66fEUUJlrR9WmP3a9btF+rnZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=evalinux.com;
	spf=pass smtp.mailfrom=evalinux.com;
	dkim=pass header.d=evalinux.com header.i=@evalinux.com header.a=rsa-sha256 header.s=google header.b=Eb3mDy+9;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43941606A69E
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43941606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=evalinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=evalinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=evalinux.com header.i=@evalinux.com header.a=rsa-sha256 header.s=google header.b=Eb3mDy+9
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716b58a4365so4743299eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=evalinux.com; s=google; t=1798827239; x=1799432039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
        b=Eb3mDy+9n7ZyJ2t+zIFcldS19aNOpV1ei5Tb3fGEEf3MxU/OKU93HFRl1kvCBwzmdW
         ESe0vMm6ngN+MJADXrmeBbuNBQeO1pbAnHpOFbrHiMKiW3/imWB3VXRP2qk+kP4+IklB
         C8HZ3xtTT8E2FDdyZzgNejjqQlIv/T6Zmw4uj4RJBcjJuaka4psU6XESOVq1/9Xzc/BA
         MR5X3cfVKHwzCMkVnXzsCMTF7mge9kddv9mU72ZPkGgcS3ETXuO6z9+j7fnSriY1KRFL
         oIpJ7VHOrxGQctYQvlGd8dDvpRP8uhG2hvUaZt7Op2fC46/TziKzQKj5JCa7/kdYED9O
         bRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827239; x=1799432039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
        b=plO7o4EVzIjKOS8EXoMFW/VljGAYNBfLjSL9xRG4OqseTGdopnEHo4E7giVNR4vR+O
         R5+Mggh44yUuckaRzQkN29UnmlOhgOY3j9P28kGPomdqMZ2DsQMT35wGb/n+PXQHTfNZ
         W1sipyzGfKJLylE80fyoA3ZnZAYpotBscF9TfGjBExk0QbuK4JfW4PCV1rwVOHC/b1v6
         QMHIfI8cYg2kcKBx71noMFOzZH9WaUT5nt+at5zZosZNxslytO+hXGiMGexTZE4iLDRb
         2EKIcIH71KpoajCgVbXolLt0O5J7aovKlvyTDN/9h6fbIti6lhGpEM3B6bgYAEvl4dvB
         LBDw==
X-Forwarded-Encrypted: i=1; AL+hErGFEgVTvuB8IfSym+raYghteoB8TRT4NcRNI7JaBaInLiBL8unvusAHFb0wg+/PS2/u2m4XjhBFT+BNAi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP4Q8Kp0cSyYc7sLylYwmyJmASuEG9IZxP2dpYGBOAWCPRfdzJ
	AKd6o/bS4ZQfyQGx8zfoMYyps60l+pcmbzuyd8cnP0UqSYHg9GX63iDbYL2jcJbALJiQKXDTKfe
	JpzSfuc0=
X-Gm-Gg: AZFdTZeOyfHEAzAUczmxbg9z14fkz95Wz9BnJAnBqjb0B3SX14k8c8ZmrtDGHYHyrcf
	c4GIJHediKY6Cv9RasABSWXszi9SgCrFeD0/jGh7MZpmbfgSsvaERqUms+7gwkopPDIaysKCcH5
	ikZkVvlD1lSswmu/DT33Y0o3nEqoPltRh9S5yazt0OjiTmFVS0DbXc6Gv3643+yO0VFCL2AU0Uh
	7EEApO6NMPi9ThzV4TqwyK69SZZ5hNxS42uvsyzpknmcMnJkdv3igq2JxfbkjiGUX/i6NNJRKRf
	R37qfiiYHH/kmMccwlVwbZYyN5A2YU7ba4a+qu9d8Nr4WA3z13RgVHNyW9SQNkfVKEMaDmlhlom
	GfZJHKEbUttsJFR84MAiDjbCPJVKh7AuJXr/S4FqrZshLKcTGtxu7owG0wUDMwrMU1MEPEe2fSx
	QjnYvLIdUANN7RAa68UWF3vLKGG7AMTZ28696RJyUUKDL90D0IJwjP261z+05hoP1CMR40TdO+8
	y8qE/S4QxCAaZ4KPb/e43uw6dQly8v++kdOf/CHqJdeVbtpUO4JTvUoAVFxnA+Y96zbcdewFWCH
	4WS5ssDbjO6IyIgr2G1Nx/AOhLhJ/M7C9Zbsxg2wDhj3PqlWa+ZYYt6kmwNUkxf85vBHaz7q5ba
	Cg9oNl44NLE2U1PbU1r6/JmW5BQdTtH6i7MfWog==
X-Received: by 2002:a05:6820:55da:10b0:721:6505:26dd with SMTP id 006d021491bc7-73ac8a16567mr19035900eaf.75.1798827238864;
        Fri, 01 Jan 2027 10:13:58 -0800 (PST)
Received: from desktop.casa.g02.org ([187.247.185.7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5290ea024a9sm16875637fac.13.2027.01.01.10.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:13:57 -0800 (PST)
From: =?UTF-8?q?R=C3=A9nich=20Bon=20=C4=86iri=C4=87?= <renich@evalinux.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Ibrahim Elshahed <lshahed@amazon.de>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?R=C3=A9nich=20Bon=20=C4=86iri=C4=87?= <renich@evalinux.com>
Subject: [PATCH] selftests/sched: Set cs_forceidle_test plan after setup checks
Date: Fri,  1 Jan 2027 12:13:40 -0600
Message-ID: <20270101181340.570582-1-renich@evalinux.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cs_forceidle_test calls ksft_set_plan(2) before verifying that it runs
as root, has an SMT core with two additional online CPUs, and has core
scheduling enabled. When any of those setup preconditions fail and the
test calls ksft_exit_skip(), kselftest.h falls back to emitting a single
skipped result against a two-test plan:

	TAP version 13
	1..2
	ok 1 # SKIP must be run as root
	# Planned tests != run tests (2 != 1)
	# Totals: pass:0 fail:0 xfail:0 xpass:0 skip:1 error:0

ksft_exit_skip() can only emit a valid "1..0 # SKIP" plan while no plan
has been printed, as noted in tools/testing/selftests/kselftest.h.

Move ksft_set_plan(2) below the three setup checks that call
ksft_exit_skip() so a skipped run reports:

	TAP version 13
	1..0 # SKIP must be run as root

Built with GCC and Clang with LLVM=1 on x86_64 with zero warnings, and
verified the unprivileged skip path locally. The privileged root
execution path was not run.

Fixes: a3130bcaad88 ("selftests/sched: Add a test for stuck forced idle under core scheduling")
Signed-off-by: Rénich Bon Ćirić <renich@evalinux.com>
---
 tools/testing/selftests/sched/cs_forceidle_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched/cs_forceidle_test.c b/tools/testing/selftests/sched/cs_forceidle_test.c
index ca89a4633a13..196f9df5c61f 100644
--- a/tools/testing/selftests/sched/cs_forceidle_test.c
+++ b/tools/testing/selftests/sched/cs_forceidle_test.c
@@ -407,7 +407,6 @@ int main(int argc, char **argv)
 	}
 
 	ksft_print_header();
-	ksft_set_plan(2);
 
 	if (geteuid())
 		ksft_exit_skip("must be run as root\n");
@@ -416,6 +415,8 @@ int main(int argc, char **argv)
 	if (!core_sched_available())
 		ksft_exit_skip("core scheduling unavailable\n");
 
+	ksft_set_plan(2);
+
 	progress = mmap(NULL, sizeof(*progress), PROT_READ | PROT_WRITE,
 			MAP_SHARED | MAP_ANONYMOUS, -1, 0);
 	if (progress == MAP_FAILED)
-- 
2.98.0

