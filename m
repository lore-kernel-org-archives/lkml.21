Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584921;
	b=H6SWxwEHETakTy6nPkrW/WypFIixpmYU2nSqmur9lUW/u5O6Zhq9f6+0HeDCELFagkQg
	 jG7LaJ1megvKNsjqiGjvGufrS36nCWFoUGSMokpo/aoWYQbK60p7QFllyqeOeLQk3n3tz
	 ytuHX+dWu3QjJoJrAjD2xaDXTtbQhTQfjPvPXEMUoMZZdxRU7LN53PxNn2Rov1MpQqHde
	 nfWdEajioyyRtxYYtXfq9+kpoCA2a9eqEt3rQknO0v272G/KsIvQdLcKhqqo34MD1Mgyz
	 rR2D1Wse2EaeCLpgfAvyvUDesKWY5HgTMlfyq2PLnF1c+at+xnK1WpcDZNglp//GrFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
	b=khXPqsnB+lY7INymP3ICtOwXgQH7us6XDDTp+PUC5TgDTQiQ17E+FVocdVlHnt9zXdOU
	 wiNriVh3pGWa86Hqb4IK9x+niFYOL4WsJpFrmQP/5CdDBf+LQ7e5f5LQavHgHkBiaqt6z
	 2FvIyM/2igY7HA6SfdA8AgZ9KA/HWEC3aWzV1v4x8CQKPRRnXvOjy2NKZE1v3j7GBe1/4
	 PbQOgSFQ+52G7Z44HG+k32kbmJU/BIBWhhnI9NMU2ZL9t8OzHKuVRhgsJdVRkQUrpgE66
	 RpZsxrgxRhHIfXiEpTlOH1sNnBsdjnufgjURFaxQyD6MKzvdHklfZb5fH3hcbZVLqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJuoLBrV;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF64C606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF64C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJuoLBrV
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2657982c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584920; x=1797189720; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=XJuoLBrVdPwwtGE28XMerxmsr7pWm4zcPZg1klR0F0PBYoEa7/oaJmS0VrNE6BaOdv
         xUngHu2WTfis+iE5y3eX41Jg90l96rStaK/TNDPzsTJ9U2+hN/BuIc/AaWRji4XH7ktB
         azFmUjozDyHcrMlj5ptW6gw/xi4Jj92kuT76cqllRC1wLJi/1ivTsIlpmCAVuppyrTto
         cHTK+fEms7bHbT+YAnTNqPc2UPvRpEFyrztS7dUkaLh1pIv0QV6K0wtJw3eUxKeLcLiW
         qGphzGfCm7ZyV7khb+Or0OCFH51+FD0KppN54L6/5IycMGn9u3YqVybTgG64CkKhfpIP
         qkWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584920; x=1797189720;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=wm3WnFExH+ZRBVxCaSey0IyJ2YY5bN7pWexb/TYSL4gsxt44Nk9JWEASqtTF1cj7Q2
         R7SNR2snWWNlUy1JWfaae1Z5+VFsOy5ehQ/b+Xul3+v5WUHAbslIIpsOSXv+vfC4ovCz
         aYutbeOEY88eoeL+Xg+MrwbrUlzUP8d/gMafKb09quxogIoy1WF+R0CmZBMjEoHqswdh
         FHbQyE6ess35XeLQNaeBN+UeEkLMFnyVOU0RfHup9nozS65ZP2NJufYqN3fl1r4FnKUy
         eWWU7PC2vYFErQVMjrXeZaZMZsnnx4fYqgEyGr1bjEBXdx7yH0+ThGRe+a3wnB1YayQ4
         CzzQ==
X-Forwarded-Encrypted: i=1; AL+hErFNGZFGU+pujciqQea6rTIw7aep19zXEJIRxqO7PwFXJ7fas0i2D0egBdvvnEG1p63m/j9YYVK8m04cIZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DVjhA9SM/U4kZeOBJlLONJ1cqigjEUPNgryD+3jXcq2XQsUI5
	3+LMjDyMkr+sd9VnhAscIKxFnkaTkeDkeqQ/mHlMX9pGuemzN+RyBiTibTqmQ7nhVUTeJXiBua1
	vAX3YYLN+RQ==
X-Received: from dlfz29-n2.prod.google.com ([2002:a05:701a:845d:20b0:1a1:7dc7:2c24])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1c4:20b0:14f:4b01:40a1
 with SMTP id a92af1059eb24-1b5d6fd495fmr8264612c88.0.1796584919703; Sun, 06
 Dec 2026 11:21:59 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:13 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-12-irogers@google.com>
Subject: [PATCH 11/13] perf test: Check root privileges in base_probe test scripts
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perftool-testsuite_probe.sh currently skips the base_probe suite when
not run as root via "[ $(id -u) = 0 ] || exit 2".

Add a require_root() helper to common/init.sh and invoke it in each
base_probe test script so every probe test skips cleanly when run
directly by perf test (or standalone) without needing a wrapper driver
or setup script.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/tests/shell/base_probe/test_adding_denylisted.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_adding_kernel.sh   | 2 ++
 tools/perf/tests/shell/base_probe/test_basic.sh           | 2 ++
 tools/perf/tests/shell/base_probe/test_invalid_options.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_line_semantics.sh  | 2 ++
 tools/perf/tests/shell/common/init.sh                     | 8 ++++++++
 6 files changed, 18 insertions(+)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
index b73e8ace5f80..28b3284ea22a 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 # skip if not supported
 DENYFUNC_LIST=`head -n 5 /sys/kernel/debug/kprobes/blacklist 2> /dev/null | cut -f2`
 if [ -z "$DENYFUNC_LIST" ]; then
diff --git a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
index 2b2ea6e83f7d..4d9b640f47f2 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 . "$DIR_PATH/../lib/probe_vfs_getname.sh"
 trap 'cleanup_probe_vfs_getname; _perftest_cleanup' EXIT
 
diff --git a/tools/perf/tests/shell/base_probe/test_basic.sh b/tools/perf/tests/shell/base_probe/test_basic.sh
index 162838ddc974..4b060614f17a 100755
--- a/tools/perf/tests/shell/base_probe/test_basic.sh
+++ b/tools/perf/tests/shell/base_probe/test_basic.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_invalid_options.sh b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
index 44a3ae014bfa..2f2d94e6dd4f 100755
--- a/tools/perf/tests/shell/base_probe/test_invalid_options.sh
+++ b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_line_semantics.sh b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
index 576442d87a44..ffeba693ee50 100755
--- a/tools/perf/tests/shell/base_probe/test_line_semantics.sh
+++ b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/common/init.sh b/tools/perf/tests/shell/common/init.sh
index 0a0b6b4073a1..cd63f1a58869 100644
--- a/tools/perf/tests/shell/common/init.sh
+++ b/tools/perf/tests/shell/common/init.sh
@@ -121,6 +121,14 @@ detect_amd()
 }
 
 # base probe utility
+require_root()
+{
+	if [ "$(id -u)" -ne 0 ]; then
+		print_overall_skipped
+		exit 2
+	fi
+}
+
 check_kprobes_available()
 {
 	test -e /sys/kernel/debug/tracing/kprobe_events
-- 
2.56.1.915.g69d5ec7298-goog

