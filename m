Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796071;
	b=GledyA2at7e7Q4Wfi+pMinnUAAojuQPXvCP/JXOevIE1RkPRFNp/0BLb+ksINsGMEp31
	 zRzsdqROUnVfGclYzbqxnnh6xZs9R1VnI4dSmo9891DOWxg6qg80avAZffIu7S3uiBttZ
	 v4k2e+R+n0C58yybfKTqIR1OS6WHbXcYnJ96HW6l8ZYm9zsK8oMwpt5+F852PNRrB4fUR
	 rH9luyeOWXCmSduB3/gBeN009mZiNNdQ7B8QAIfAyjbaLvc1nELLB0+PAL5fDKGQiM4Jn
	 63AxoLlLvHhTtzFt9dQO9olhpG0nscBN8vyJyvnmBBqt2ISlNmdoMyZBs8rnjyXQOfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
	b=hpCl3h5fDCj45JRI42RNS7xFPPF1CAxPUrojewwEDZJqMJkOqkVUqwekwqMjkYxAKGp4
	 6CCYZ92CZQzCDZHvroAj9O6+aJyu2qLTTJ/3KM444p5tihgcltqgDnVh6Tu/wDvtFygCv
	 KjQqVGndXXQQpll+lD6aAZY/VNr06zU6c9DLc5GgQ9kcOigDlo0jK2JuLZL7RZKDlVf54
	 vywpb/b6IuZ9tZfHc1GcevNRvuUQGZsJu5FHzjijCmb8KACDJAO86G1ENZG0RUK9C3tZk
	 z239/kkR0L0/Q7/23PIxb6FShJ+m57EZZEAa8yIl99UnX/7ByMB0FciQsqnSlS6877w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKINTNG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3194606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3194606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKINTNG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so14616514eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796070; x=1799400870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
        b=lpKINTNGY2eemAf7Sg0bN58VE5wUSLFwpd+sQUrAs1+DT/f//X7D4EoQlq76Od2Yuw
         ptiu12mClciIQFQ2Qf53CZKhheO14Gtl3uJJxNWiehbl2uOOsqtgKL0FAVDbkOs9KkhT
         5YAlRJLjxBBf1QVh7J1kWDNTcnXGhfjeYweUe9Vx0b9gl2Po+HLFSWw1XwoLtJn1gDzR
         37Pwk61ML09wDKiBkRrndngKCIoa38kDuBWjaoyc7XM2wZXrW5GnZCWb5bwyQWrHgpFK
         UAuxVsKC5ZLf3/T8IuSJ5tsMrWFyKHEX25dPL7cyasU74Wq6xsqPz/U3dWtfLmSEh6cI
         sLvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796070; x=1799400870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
        b=vCxEGezN60ArlC4KfGbgFef1EbVjGhUjzT80INvOu9foVvtmIy5NoF0HqBIJcnPvK5
         bbJ1vROIKOXTB5vF+bcYoxeuQg4F9F2zC8m4tOah59kd/LZKjZ+DrWN3+Wk37mrCYaUW
         7+rqxDkt4LX6D68qfnejPZx4mxtdwHhnOl5cTPfHhJnvLUuQ9SYBuFqGjL2fuIdR7nl7
         ZbRQ+5oBQrr0ZHN5OcFlUZeVeSEixpCVx4De8JmZNXUIzGVXyLqOIiWAzuvCWTmld7Ao
         Z0gB3cM2rnnDGBFzHKFud7cxPk+tSqg6SQ95uYYwMelmpgjO1ETLcpcK4Bcx1COtVPI7
         VhOg==
X-Forwarded-Encrypted: i=1; AL+hErEgTiqMbC69//FRgGvvngeQ1DM80XV6v5qMzSc23yzEsuQY/RCi/NudxfFtvXNgbuwu6zUg25MLUlIWecM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3kGrLMlrzbie8/hb9Q2WmBPOHblfwbvoCE5gCM9KkdW9fSP0H
	FMEyy5TFTlW/NPYL6YO++sM3RRa+kmEOGwAU5XFLoGR8HYvHtqQ/UAui
X-Gm-Gg: AZFdTZcjKEewAKljFLhPjJ7J213mb59NxBAA4lsWTSaL/+yShoWUcfEa9OOjKzUU1wj
	OZyMGb+f558YzPyMylFfaX/wXp5FHfzIOu02z9+Z+aXtSH91zLg547a/8vCne3nWd/Qy2j3ilCl
	eHEAEIxGFOIb/6c/VvPuspQ/j3IicTNHp3Cm9x/UA1S5g0cZKiz3IoZShe61WWMMUXo1HheO/lx
	qFPN7yNNwI09jFld3YcURbIPgzRsAGEX5o0bvWy6rRKeNPgRBKlALBE+YbeANUXnEIF2XzhtvZQ
	8XMz4fcwTFXKVbqtndNioWveOMbXtz43ShJuKvQyvt4mQ5OEOLKgPkCPE8n3dEW3GjTgUT/xi+4
	U9/Sa12yKGpRs/JH5AUAHBawfWFsL6ijv/mPh0g06bJXjhT0wdgZQaB/YnuvCdHWKkTSSL86rc3
	uqG4B8KmCtRbgBX9Um84bu5h3Pt9gU72W567PGQHT6w4t6du+ObCrBB+NQxQ3qb9ii2EfjBNMt3
	0i0FxqAyc8/zsTBU6Yj1a6sINhx5xrrYXdunslkhNBojKwTFabeduyxkZKKt18pPihSiy2Pd0ut
	gNT0czzkV+GwLIX9g1CzwmbQWbJoWho+sYg8QjkWyrzAiin9CvmnDFNG4DFpLfziCF4=
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr47221387eec.13.1798796069576;
        Fri, 01 Jan 2027 01:34:29 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:29 -0800 (PST)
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
Subject: [PATCH v7 0/5] tracing/fprobe: Support comma-separated symbol lists and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:17 +0700
Message-Id: <20270101093422.1854878-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Take over Seokwoo Chung's fprobe list-syntax series [1] per Masami's
suggestion, rebased onto probes/for-next and updated to address all v6
review comments.

Extend the fprobe event interface to accept comma-separated symbol lists
and wildcard patterns with ! exclusion prefix, and :entry/:exit suffixes
as an alternative to %return. Single-symbol probes retain full backward
compatibility with %return.

Example usage:
  f:mygroup/myevent vfs_read,!vfs_write,vfs_open:entry
  f:mygroup/myexit  vfs_read,vfs_open:exit
  f:mygroup/mywild  vfs_read*,!vfs_read

Changes since v6:
  - Reorder "fprobe: Support comma-separated filters in register_fprobe()"
    to [1/5] and drop the forward-reference paragraph from its commit log.
  - Add [2/5] loosening the README requires string in existing fprobe
    selftests before the README update so bisect stays clean.
  - In [3/5] (trace_fprobe.c):
    * Place filter right before nofilter and keep struct trace_probe tp
      as the last field of struct trace_fprobe.
    * Remove list_mode (use filter || nofilter instead).
    * Rename parsed_filter/parsed_nofilter to filter/nofilter.
    * Move the $retval check back inside parse_fprobe_spec().
    * Report NO_EVENT_NAME (instead of NO_GROUP_NAME) when event name is
      omitted for a list or wildcard.
    * Pass filter/nofilter ownership into alloc_trace_fprobe() without
      extra kstrdup().
    * Preserve full symbol string in parse_fprobe_list() (parse on a copy
      so dynamic_events shows the full list), reject exclusion-only lists
      and empty tokens after !, fix error offset on trailing commas, and
      preserve BAD_ADDR_SUFFIX error reporting for invalid %/: suffixes.
    * Remove stray trailing whitespace.
  - In [4/5] (fprobetrace.rst):
    * Document (SYM|PATTERN)[%return] for single target, require EVENT1
      for multiple-function syntax, clarify EVENT1/SYM, and add PATTERN.
  - In [5/5] (fprobe_list.tc):
    * Add wildcard pattern with exclusion test (Test 4) and drop the
      obsolete UNSUPPORTED note now that [2/5] fixes existing tests.

Testing:
  - Compiled kernel/trace/{fprobe,trace_fprobe,trace}.o with W=1
    (0 warnings).
  - Booted an x86_64 kernel with CONFIG_FPROBE_EVENTS=y and CONFIG_KASAN=y
    in QEMU and verified all 25 test assertions (list entry/exit,
    explicit :entry/:exit, wildcard with exclusion, legacy %return,
    dynamic_events output, and all negative/error_log cases) pass with
    0 KASAN splats.

[1] https://lore.kernel.org/all/20260205135842.20517-1-seokwoo.chung130@gmail.com/

Cong Nguyen (1):
  selftests/ftrace: Loosen fprobe README requires checks

Seokwoo Chung (Ryan) (4):
  fprobe: Support comma-separated filters in register_fprobe()
  tracing/fprobe: Support comma-separated symbols and :entry/:exit
  docs: tracing/fprobe: Document list filters and :entry/:exit
  selftests/ftrace: Add accept cases for fprobe list syntax

 Documentation/trace/fprobetrace.rst           |  17 +-
 kernel/trace/fprobe.c                         |  30 ++-
 kernel/trace/trace.c                          |   3 +-
 kernel/trace/trace_fprobe.c                   | 209 ++++++++++++++----
 .../test.d/dynevent/add_remove_btfarg.tc      |   2 +-
 .../test.d/dynevent/add_remove_fprobe.tc      |   2 +-
 .../dynevent/add_remove_fprobe_module.tc      |   2 +-
 .../dynevent/add_remove_fprobe_repeat.tc      |   2 +-
 .../dynevent/add_remove_multiple_fprobe.tc    |   2 +-
 .../test.d/dynevent/btf_typecast_accepted.tc  |   2 +-
 .../test.d/dynevent/dynevent_limitations.tc   |   2 +-
 .../ftrace/test.d/dynevent/fprobe_args_vfs.tc |   2 +-
 .../ftrace/test.d/dynevent/fprobe_list.tc     | 116 ++++++++++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |   2 +-
 14 files changed, 332 insertions(+), 61 deletions(-)
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc

-- 
2.25.1

