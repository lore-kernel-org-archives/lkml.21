Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371924;
	b=Sf/Uprpn+n2r2nUijNlL50AZiVlrs1KUC9PiBJzds6WbSTecrZlG5OeCnSJ3h1mEWtxc
	 JeIORsXJbL4D7WT0kiFPF7Adae5XKoyu5C1bBafr0+Z+A3m5jwixZmSdlZU3h38HptHEB
	 34AJkuV4y1RVzVZgfmO66mR20mpnWHBoSqcyZ2xJdEoXr2Ejb6DOawhw36lr6pbdRKQbf
	 7eiOROiYR5+EfBpX3FST94O6c1npc4TIUFqJ5TcRl1Kzzajopvnh6yNhShOzQytKDQ8VB
	 wtNgbpCTXGQEf/NfNbLQlJzSjlyIZcdjrllQlg17JhWzlFv+qRcRxVUjQhUX3VjOBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
	b=bahe7qn7Kiodk3ducAg3daFCvs8gqO7lVTMOIbjW51kqCNfCBgHtLA20q+JMSlhaX7qF
	 YOJO4OADH5x+z6yPiuHaHtPlGspye0orxHYroihYe40+2rMOisxomgc1wWYloHuXeDjBV
	 ua6P8YTbrPf2BOLizTFh6mk1RAQ/cbbrvzH0OyskA3lxgh+9sPVQfZkAKP8jnomHbRyCN
	 O/00ic7laXPXf80JtjnJrOWFEzf9bADZgBV/cL6BrwD529xlB7EqAv4LNra++7mV1Il7M
	 4A+BLUWKL2Aoec5KXQdgT4GudcMKOKjD7cndWmwV6TjJqNCI+yCTClraAx2R0y98IlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C81606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso11627061fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371922; x=1797976722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=gtIqNcoD2pXfpYtCL/6zoqTAC2iGyYIM3nmZ9FyBubKmepJjFa55Ioe9PUv1FKi9o2
         aEza0H2qsmx/+XIF1/BrUn63nVz/7o90EANFJwmuoB/9nTPS6UlWi1EEzdOni8V6uV1w
         k74t8tneGlTSEm2cMSdlf4nuGBeLJEJ1VAdiaU3NYn4DM/HU8vnWF6b57L54q3B/NgWQ
         Qq4ORKwsdc5j7OwWT8TWmFsNyH5KjnMrmZ7AdmBEoRa7Uz5PMjlIyo60Wn/Nt4TxigcR
         m/bn0+LlHvvIfm/CZ5L88hLEKBX9e7ebBu4sOYOkV6Ffi552PXxHEIWb4LlWMwVsK/yw
         9dWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371922; x=1797976722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=XtYtT/RTy9rU7ScoOiUsY4N9symfwN9Z8my4esIV8HWqFuJ+U0tBG89bA7+pgZfCEH
         NIH5u4cHp/E5+qqC0EIsTQv1/Tv9apyJRzgl72PVh0uI4iMpOKfzL+j5Ls77JFOHUoJx
         7eb0ZwhnIaSS8bMi2RVvJkMhS5FcAUTpLmTughTIq3QU01DNomLp+SxacFSVyXANLLFr
         xaGQIZ00VIbLIUmV8N4xamv4Ii0Lv05CTCH8Re1XoB5DNMaQMzY4GJQKZt3PTyjeSBO1
         KIJGTlDUBqa32nkvL7L/3FUbLQQaQLLdWWqlh9BpLdj33HKehRRbkz6vbdG8PdUZvZGD
         /V+w==
X-Forwarded-Encrypted: i=1; AL+hErEkxSyld8+uJrd1e9JlA1TKWmjpj8MvFJtxIYb0oa+piuB7UBHcYloJaHYgXAkN0B9MWx/1ZEKMwnqneIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6fDbRwjOYw9K2vc32AauAsNbhyjQvs8HHjrzK/l5phsQI4wWS
	zW8Oas2WgIN/1w0OynXTcy2kcgdmQ4UgTdEh+/EXP9E/0gkb6uCJfjQzNMOuPkm0
X-Gm-Gg: AZFdTZf7QccEBhLDttLoYmdFG00MlLn02uy3jVTC6nqptbue3yJKrPUGPG5xi+44LPK
	VWTXpvF+kZXxWYnbiZIieX7fFRy1BjBvF1jzoGJrmEmCZBVR0LBQFX7EvlkpNccJpg30i2VZxt/
	GgNqPu6zSyC9tBub3ktbfB3dL/pDc0pKdeNgXlJUttmuZ/c0jLiNeaKEisaq6+RA0UnrSone4b0
	Ejair7xsqlGYHzTBuhroO1FSabojDqdMNzOToit6Lxb1siIba7SblqEGM2bLg3Vj+Y8L44djLKy
	4xm7qTj5Vp7abYqePES9VeKZthyE9Jzjeqpq56QR8jdDRsrMqQbf8WTudfRtzIIqJrNQzTLLJSk
	Mzs7w5V5U8DzNXklDm9mpfBJr91ARHLDF44FA9ZI2QkfIgMcrurJJa3oWJVtgSGKWH8/xsevAy/
	QCUYfU5An7syFdDcvdSz3JX+Z4FiFPH1CCUQGDWjFJ0xa4TFlOYrPo8ymUxm1zOiOs6Y+4Trsu7
	B2ubEnvZOOScQ6hkZb7YzB1FvSN3A3t75h/iuAjc/gjpk3a65QvE9GmbpnuIlvgNhzQ9HvUDkiC
	zXWTzcRh3YoojjBkXl7a2NtuZIYcaFLUf14OndJBHSIRvRHRcQ5Icwt6YTjFRdrLtd/fTIgQsgN
	/TTKk7TofPAHUdySVxVVmGg==
X-Received: by 2002:a05:651c:2103:b0:3b0:3d29:b7d0 with SMTP id 38308e7fff4ca-3ba07bdb7f2mr220851fa.9.1797371921880;
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 0/3] bpf: Remove uprobe_multi breakpoints from forked children
Date: Tue, 15 Dec 2026 22:58:32 +0100
Message-ID: <20261215215837.43356-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A uprobe_multi link with a pid installs its breakpoints in the target,
and children the target forks inherit them. The program never runs in
those children, but every hit still traps. Patch 2 has the child remove
them at its first hit, as perf does. Jiri suggested this in [1].

That only works if the pid filter accepts the target's own mm, and it
doesn't once the thread group leader has exited. The target then gets no
new breakpoints, and with patch 2 alone it would also remove the ones it
has. Patch 1 fixes the filter, as Oleg suggested in [2]. It's a fix on
its own, and patch 2 depends on it.

Patch 3 adds a test for each. Both fail on bpf-next.

Links with only return probes still trap in forked children. They have
no entry handler to return UPROBE_HANDLER_REMOVE from, and giving them
one would make them sessions in handler_chain().

A forked child calling the probed function 100000 times, on an arm64 VM:

  bpf-next      75481 us
  this series     188 us

[1] https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
[2] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Odin Bjerke (3):
  bpf: Fix uprobe_multi pid filter once the thread group leader exits
  bpf: Remove inherited uprobe_multi breakpoints outside the target
  selftests/bpf: Add uprobe_multi pid filter tests for fork and leader
    exit

 kernel/trace/bpf_trace.c                      |  27 +++-
 .../bpf/prog_tests/uprobe_multi_test.c        | 145 ++++++++++++++++++
 2 files changed, 171 insertions(+), 1 deletion(-)


base-commit: cadbaaefcdbca2eaa437ea4b3b94bc821d146690
-- 
2.50.1 (Apple Git-155)

