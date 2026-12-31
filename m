Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686417;
	b=XEqyA//IOWXgvevSmHxf2qeoHFFt6HwPhQljDBpaUgLJvYAnk4vtegjKIaiW8Ddauh11
	 +EObNty/YdTzUU25l9E5akgum6CNmUA3NRTtea7dzhGsdNvHhISfnBKKo4PwPenB2ELBX
	 JXV6/IhpLLT3aAETYKcs4IHSt6puDohO7R30OgKOsLRIo/t6APQRKnfo0988ncx7fCK8c
	 QezExU0r0nZFgd7zsq5zQd7Fdx1IgioC2p/uHh1jB3yFeQnE81C9xZScGC6FiN6nh1Mkl
	 OO6QPirszdXX6VLJ37r8qpeQsJYSXDoKaJ6oTA5LkVCo/j8yREYpypcv+kYkBr/RDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
	b=lYfk3Pa/m4AjaKgcQougpP3X7bbTF4ax6eXnQLp8PnrGHhr7DF20Av5YdWQ36qh5gqi8
	 b/0XU+TzXWQsgDpiGQrYGNWqmVWo33DsIH5QTNIBupLvuURrsvGoQq6n+UMyzIWrH2X7/
	 Q+fxiyLfkTSySl4jhglAfder2+OkPF3ndYOpxefu7x4Tq2e953JOb2GzaRF3onimedhIm
	 muoEvs1Js6s1uz/3xZRocNMfYJqihi7046OI/Qbzh8TI2w3z1tpUHBvtlvX+lYqERPw2d
	 XHF2ISu+XfMvNv2pKI0lpnl5YSVduDRsL6Krtf4G40x+gg2w9KrhVPQp/Dap5Nbkb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AD3606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AD3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3489813b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686417; x=1799291217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=oK96kVrCUELgAXN+5Fb6pUBrolSDUqU6H7KSgFJf86QuKsXeBtDNzyp6IG107c+e/Q
         kPN3LxZUfrZHfXgqFsMzYvzldL2l4XIEswjG0v24oFiGUt8XXzfQnY7t+SjjsFbj5tID
         Og6fZ5wPHfiahAbv4cyn+WPN1E+h4j40AkaJ8/5qG3HeQ4JK0UkR2vv5NPvVnXKQeL/h
         +w45O6Aybiksfgg5J+MT2pzzXbGEmuSKSZ7ua36KFrFq5jwuLq7Ww8wRWWfhRREA0zbM
         iKALPv7WnzzuqGUTG0vn4HS029sVdDVIPHJaNwW6i4PgjYVYKTz1Hior+KqUYcPKS3LV
         MDnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686417; x=1799291217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=b/NYSNUduHE30LmkqULeTa9IFdJCtEA2G622+OixkQu9iNjIw7kHK/+PQoVYB0gXC2
         93jGUWYF/QArcpkXlvS3xTmRPVe3tl6xDVqPsPHQD1l/pE2U26uaUuJKMxbi/vlvtWuF
         6HoSHKnfNAWxSg0+cnvJFduZa+lCftP3j24wdUNITPOmeBYCNZmosqv3c/5FbZOESlNC
         HvTmhOkUPbffxtXOyMIYG7hgGVmSf6sqdHGpMgBCJ9bk56RONgLJyr5DejQ3MaqaSxh3
         Z5mI8L/sEVQb2T0ROMw19AMKK66DoG0wylY5xqIrikXOyF2/h7r4jNCxPkq3fJ/tcLbN
         C4sw==
X-Forwarded-Encrypted: i=1; AL+hErFGbm9xdECoQa7BdR7ZyYe28k6YkacpOcXEhI5fevmHi3w3ntD4q/RbaE0o6oFXdsZEyZxyLYqfTF3aOgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgNowkmzfcBSTG420oTUKhcoDw3skBbVvD/T40yAg6pi35yQQl
	Cf5rS7BpfV7swgunViy+WgAf42cUcCF1ysaFc7YicBt2Jmr/eU1mF2P0
X-Gm-Gg: AZFdTZdkztDMgNQI3iNLIMa/duCGPzZbV9nKQ0m//CkrFT/YpuazrDWR1HcnjryEO7L
	VrcFbPwQkNSqXujK7W4LaH7D5bE2YHz3/PbvzstiGJ+vC5V9t9UPYW9jKk8STPl7SgZRMxkrXPx
	t0TpbDW+Oq9IYmJ22JcxTCy97JAmbbtqEiOr1fHZLO1dfyCHehnJH5KA8SgQYDMqzjiGN+2ooJs
	S9ArIzIOTe0+kWjspK+Bg96Adjv0AS69n19CvfyoHtgdwChiWWL8rZag0+wYrpkiz6K+0YSRKhU
	cZo8kem9kZbVx27YFx1hXmJPmGxn/LCc95I9Jk6YcdaM9NyZ5pYidgRDS5Np75/WiWtmAnWqIZX
	c7n7UlCtDl7F0R8aylZPTDZB1MnLJJAzfMqqb/pMfAZBK+n/xFWfV4QPUioJrWlDi8mUhXWmRRg
	Ox6nDZc+9DSdLH4urGCuFNdhKmv41uYVRHmyVTkjr4kxbwg97FvpI+3kzx7x49tr0FOYSOXXFDH
	ssV82InnsYmE97QFuldYgSZLuI+Q/PBH6se3l8s97SQE+evrCtqlJihSvS0oIvdFcMjdXdnIyUq
	RPQSGTkz27dbmFAi3qQXjtbSnvVJSiZGQcel92t8E2lFbRNWH/q+ULViO+C3GqDc
X-Received: by 2002:a05:6a00:3d0b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f274c655e4mr24211482b3a.13.1798686416594;
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm25741952b3a.46.2026.12.30.19.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Support nohitcount in boot-time histograms
Date: Thu, 31 Dec 2026 03:06:51 +0000
Message-ID: <20261231030651.509145-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

A histogram that shows hitcount.percent also displays the raw hit
count by default. To hide that column at boot, users currently have
to write the entire trigger as an actions string instead of using
the structured histogram options.

Pass the nohitcount flag through to the histogram parser so that,
for example, the following reports just the percentage per PID:

  ftrace.event.sched.sched_switch.hist {
      keys = next_pid
      values = hitcount.percent
      nohitcount
  }

Let the histogram parser reject requests that would leave no value
to display. Emit the same flag in bconf2ftrace.sh when replaying the
configuration through tracefs.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 QEMU with sched_switch histograms. Compared structured
options with a raw trigger, checked numbered and paused histograms, and
replayed the command emitted by bconf2ftrace.sh through tracefs. A raw
hitcount alone with nohitcount was rejected as expected.

 Documentation/trace/boottime-trace.rst   | 4 ++++
 kernel/trace/trace_boot.c                | 5 +++++
 tools/bootconfig/scripts/bconf2ftrace.sh | 3 +++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..d91fa8e849 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -154,4 +154,8 @@ ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]values = VAL1[, VAL2[...]]
   Set histogram value parameters.
 
+ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]nohitcount
+  Hide the raw hitcount column. Specify at least one value other than
+  the raw hitcount, for example ``values = hitcount.percent``.
+
 ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]sort = SORT1[, SORT2[...]]
   Set histogram sort parameter options.
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..c65c236ddd 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -416,4 +416,5 @@ trace_boot_hist_add_handlers(struct xbc_node *hnode, char **bufp,
  *	keys = <KEY>[,...]
  *	values = <VAL>[,...]
+ *	nohitcount
  *	sort = <SORT-KEY>[,...]
  *	size = <ENTRIES>
@@ -451,4 +452,8 @@ trace_boot_compose_hist_cmd(struct xbc_node *hnode, char *buf, size_t size)
 	if (ret == -EINVAL)
 		return ret;
+
+	if (xbc_node_find_value(hnode, "nohitcount", NULL))
+		append_printf(&buf, end, ":nohitcount");
+
 	ret = trace_boot_hist_add_array(hnode, &buf, end, "sort");
 	if (ret == -EINVAL)
diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index c8fe37e205..1f4ef0f174 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -142,4 +142,7 @@ print_one_histogram() { # prefix
 	print_hist_array $1 "keys"
 	print_hist_array $1 "values"
+	if xbc_has_key "${1}.nohitcount"; then
+		echo -n ":nohitcount"
+	fi
 	print_hist_array $1 "sort"
 	if xbc_has_key "${1}.size"; then
