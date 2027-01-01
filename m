Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796078;
	b=GysJrkbPgDbplATDQGZ185lCCqnZDcuBFa4CzYym60BlbO/ogQ3AGEE/jm9Vg98rIStu
	 ZZdWu4xjblYhNs9uOR62yCiMlDybAwC/kd149gnCL7yheVoOfAjl2j13AMGmQuUlTuBLF
	 VrdSbpSCoA+hrnK72r3excgniW7PKEFXQvcP1qYIrdB9kpLtcj6Jv4fNiY3+eTuZd7dze
	 aO+7nj6Vp4Mo2IBZTfig6pBjPAYHKdJf/ny8PHNzJo/2Rz3w1NB32yS0SKDbARKOzPcoJ
	 QhmVP3Ba63M4jL/YFly6YkT50PDlflOOr2RGSIPwcLizLoKE1HSkAaQNu/cFzd4RBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
	b=M3wif1IOzDf478G3lhKIhi9ozuHQnXFK7VJ/D59Na72maFdaxuatLfrFRxboDzLqpV+U
	 7RgB7zx6nSo4YhY7oLWyJ1aDp7rXjocGOK2n386MTwUeWtUMJsZ/uBODoQ0ctilqbfOIa
	 0qBIUf6a0tGVUJ+jB4s3ZFg6C3KEJmn2MU/ooYQ55BAqGFIW85wLR6fuiUbbJGYygSw8Y
	 K3SEpqnrgGh+cJ7IDlhuAjyAMZpG9aDS0LqnLodL4xrvZz3SQv7X42Uvc221yo+k/KuJP
	 /YUL8PLM9LRRETfy4aF1SdWYoAUwU1LpFCfTRtWQP3o0MGVErIn76BpUVEdQBFezvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3B7606A690
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3B7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so13851456eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796077; x=1799400877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=d7AZA870+vypmOFMxCMfiiUNT5YmY60KT49vT+IDsrLeqXkRJj2VwGp0WE4guZ4Esm
         owqW1CzRIHUeVxwx8nLC4Qbsp8IHNjQMBKeeu2vy8Rm92Pbg8DDMgwW0792l8Emv/asZ
         /iJtHSgDgknfEM3wLCIXPBZp654qwQRFek1WH8JOjtJFSyFPg74GseNYerwSube/aZj1
         onG2yfhMCV97AZT7mtB8TwUkEMC8m28Wsge0A+UGsLK5upgjxr/h5AIPRZTJlPoEY3nC
         Z7aDGbPzFuR6IwXkgxMTFpgy9ZWnGat3djeXPGvSIi6RWDSnK/qedxErYuNME9A+kx3B
         kKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796077; x=1799400877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=u0mGBzXxmpP7AZxs0Vnyfr6SJpdZp/DCCNlESvCMYG6QQY8d62kmlVkYZT2a2HhXQo
         iCwdyoTcnC1shjmO0FuhsaJ5tyP4NYNMdhJu1hJ9QJ9IqeULWWd2CZUfKhgH2lq0yOGJ
         DR9E4RwY8koWNOrbmOJLiIUiCiiRgnvRd4eLYzl/NmQpx+XUg+doWJKfgIszOFASUCBJ
         KbJDDNCwFpEVeuhg0+hvDZ9RApReHoyAGzDDxVZlzetFnGan/XTROsDJNRL/mNMGmAyY
         OxcSkoXZqjxDlNbmtHll/Tw1Fp/+uaqBu9TWlqme1pzikUP21h7FW7UMMsgOJO3StNrb
         gVLw==
X-Forwarded-Encrypted: i=1; AL+hErF00NVyj4sANcC+RoGUndS1A0FYDVqeZIUPoppvhYqI8k9yO0Glpfp+41kt3QKwzZyu7KcjgdZ6nK69SdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5Zy/EliVkPIh9liuqPfvxQ98toYfFeiPBRIzK/X9vYtpA3Sci
	pSA4EGWJLc6K8pNuCVsYylrED2hncgR+O5HCF2+VI5acM07PbE2bwHtp
X-Gm-Gg: AZFdTZfn1g0zn7YN5oOkIYxejo6aMM9plTDf1xIxfBk2/AtzxE2ympVH4+uSDuH9s7b
	yg84yJrFKwq4aA3ZAo6QbF7K/0atxAGuIRClf8aSOqwN0+nKItPCJlbwd/lBYMVwj6pQ3j5y79t
	aHQirYIgOh0MVLuAXEcDF4NwE+gQgBulF6pBmwPPZOO0YTCkIc2WxkS6DJsxoPmoLLnRWC4nE4U
	5ciIpsHaqYFxezhu9WewYERA88rFOd++EFhm9L6qNgaYypXmDhg9n8ltFwChNAlCxSqrmK1McfA
	bJLiJSdYQCNe61wmm7OeTRe5DWQ15yenQRsHtN9b5l4uX4Dm+HjZNlRk3oVSDdVZ0uYiv/f5Mde
	nXCviQn3+ENHbkoSwUJThNKE+HxUQUb/IQNQR23ErThhUHOy6uIoC1wNGNGc0bQVnfK8qkq/3h9
	CUYn5FXroY9PWS8kufbRDMMQYE3QMtEiBZcfRqU7UrFYO5UjhYQohe1dEiwBhYiB2fo0ZSwLZXZ
	ZSdZpTv4aRQPpQoeaASKeJ1l3Ew4T96PcETUKKra5BTpde9ZkOKldgc0fv6yFbPHE7mXHX3SPFv
	H5s8GJ1hXGHxQPq1lkx6vmap+4eUuoMrNdf3y4CMZUTtUw==
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr46139997eec.27.1798796077129;
        Fri, 01 Jan 2027 01:34:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/5] selftests/ftrace: Loosen fprobe README requires checks
Date: Fri,  1 Jan 2027 16:34:19 +0700
Message-Id: <20270101093422.1854878-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

Existing fprobe selftests check tracefs README for the exact string
"f[:[<group>/][<event>]] <func-name>[%return] [<args>]", which causes
them to report UNSUPPORTED once the README documents ":entry|:exit"
instead of "%return".

Match "f[:[<group>/][<event>]] <func-name>" instead, consistent with
fprobe_entry_arg.tc, so existing tests remain supported across the
README update.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc       | 2 +-
 .../selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc       | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_module.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc        | 2 +-
 .../selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc   | 2 +-
 .../selftests/ftrace/test.d/dynevent/dynevent_limitations.tc    | 2 +-
 .../testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc | 2 +-
 .../selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc    | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
index c0cdad4c400e..30bcd1ab8473 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
@@ -10,7 +10,7 @@ FIELDS=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 if grep -qF "<argname>[->field[->field|.field...]]" README ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
index 47067a5e3cb0..bed943fe337f 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
index 89660a9adf44..e6acedddb032 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events on module
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 rmmod trace-events-sample ||:
 if ! modprobe trace-events-sample ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
index b4ad09237e2a..a5f63c22588a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - Repeating add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
index f2cbf2ffd29b..51e8ba6bc27d 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove multiple fprobe events on the same function
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
index dd5552727054..741759a030da 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
@@ -9,7 +9,7 @@ FPROBES=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
index f656bccb1a14..46f4bdf1b998 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
@@ -48,7 +48,7 @@ if grep -q "kprobe_events" README; then
 fi
 
 # Fprobe max args limitation
-if grep -q "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README; then
+if grep -q "f[:[<group>/][<event>]] <func-name>" README; then
   check_max_args "f vfs_read"
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
index c6a9d2466a71..ceedc0099e72 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event VFS type argument
-# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>":README
 
 
 : "Test argument %pd with name for fprobe"
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
index 70751573e8de..2ca3280a883a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event parser error log check
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 check_error() { # command-with-error-pos-by-^
     ftrace_errlog_check 'trace_fprobe' "$1" 'dynamic_events'
-- 
2.25.1

