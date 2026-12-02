Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199301;
	b=gVAd9h9Yo9pNq6p8LlGCBN4FBhNt3fY3ldIT3n3LPe37zGP1pgoRr/F8P5nyR7Jku5JO
	 75NY0QMlUxKY0xih5hp5FCHF+SIoU5yGnti9Rw9qOjUBRoUoaA7Z+k02HjWUSiu+7BREO
	 TZGtWXf2axV552f68GM8qwutqebfd4QbI1X6YOfgpN69YQ0ybAq0jd2Ozi+3Cz6NjXSAO
	 EEl7sVwNa8MiyDpHnf5HE/TkQ7HYggDDNxzXtFKGnnKJu521KP7llzGelFdAK7/uWnpB7
	 wqbRRQzSE6pyOWUXOWFqwtTO+UM/G9i3qeXXTWpqDpI4FVxAxBDJUDqM0TQiTpL25cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199301;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=ugCNBvtdwImNsixzP1W1FQBsMw0Rj6hH3oCYAMZa6sg=;
	b=XYclSILTbjZpR1sAqMoMxc4e752sPorw2a2+iFR5quSOHDtEJsWP35KRFwDaA/GNwKdv
	 7qZvF5ePCmGKOOqo5ZM/4yE8XgxPvjwiINVTvb4iQT5VVzVHI9Ksb0CFFlt6wWlHm1sM1
	 4FSUK6V8uogNPhreC8lpC4T4QMcke6UX+9RpyolFK/77HsvPoFwpzaBmZgenMr8jKvrFi
	 0fZmXTsqeQmF13qXaRcMCTfEfHJ8q90u4SglGAN+p4VwgpSqhhX61UPnL4Yn+YxPf8YHj
	 +X+DyKAy5DeX2FtT33MJPO8j+/hkrDZFqOPPTQmofcCpU+xuvFRWOiB0D8eGUxuxFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsN7HIe1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC09606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsN7HIe1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BFC41F00896;
	Wed,  2 Dec 2026 08:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199300;
	bh=ugCNBvtdwImNsixzP1W1FQBsMw0Rj6hH3oCYAMZa6sg=;
	h=Date:From:To:Cc:Subject;
	b=HsN7HIe1qnNvjd3YEQH9ulijyYeZdvEU6+rpl6a0aJj6It5WIsW7eh6Fc5G86rjvQ
	 WwkEBGBSY8dPfuBOZlMCVmUV0cUVRUJQAzaqbpHHNVgj9TMNke7wS8dnkVNdazCTtQ
	 bJT2QVVn4AHbkYGFE3d9CSPXrTBoi9yunrCOkLH/9HGANeU0/E8DvbtcOi98sQKH3y
	 dncvWubMNGCKTmcx6WeJnAhJJVzj3MRt6dS2GV77aYKtzoc5FQiorXkREprH8mElf+
	 zhy/wnbfVLdsyw3s3LZPAjyP7L6wjP0v3HoIS9Z4jpoHgez6tt0shRrbrnAOYlcSpR
	 NnQVuHx6WiQOA==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUR-0000000AF9u-33oE;
	Wed, 02 Dec 2026 03:14:59 -0500
Message-ID: <20261202081436.100375310@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:36 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>
Subject: [for-next][PATCH 0/8] tracing: Updates for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/for-next

Head SHA1: 175e5f3eddc62c5ad286dc0cc0fb56e2d02d8fa4


Jaewon Jung (1):
      tracing: Use test_bit() in event_enable_count_probe()

Johannes Berg (3):
      tracing: Add __print_sym() to replace __print_symbolic()
      net: dropreason: use new __print_sym() in tracing
      net: drop_monitor: use drop_reason_lookup()

Karl Mehltretter (1):
      tracing: Don't use TRACE_BRANCH_BIT as a mask

Mingbing Zhai (1):
      tracing: Drop duplicated NO_CMDLINE_MAP check in saved_cmdlines_next()

Steven Rostedt (2):
      tracing: Rename __dynamic_array() to __dynamic_field() for ftrace events
      tracing: Do not bother getting user space stacktraces for kernel threads

----
 include/asm-generic/vmlinux.lds.h                  |   4 +
 include/linux/module.h                             |   2 +
 include/linux/trace_events.h                       |   7 ++
 include/linux/tracepoint.h                         |  20 ++++
 include/net/dropreason.h                           |   8 +-
 include/trace/events/skb.h                         |  13 +--
 include/trace/stages/init.h                        |  55 +++++++++++
 include/trace/stages/stage2_data_offsets.h         |   6 ++
 include/trace/stages/stage3_trace_output.h         |   9 ++
 include/trace/stages/stage7_class_define.h         |   3 +
 kernel/module/main.c                               |   3 +
 kernel/trace/trace.c                               |   4 +
 kernel/trace/trace.h                               |   4 +-
 kernel/trace/trace_branch.c                        |   6 +-
 kernel/trace/trace_entries.h                       |  12 +--
 kernel/trace/trace_events.c                        | 102 ++++++++++++++++++++-
 kernel/trace/trace_export.c                        |  12 +--
 kernel/trace/trace_output.c                        |  45 +++++++++
 kernel/trace/trace_sched_switch.c                  |   2 +-
 net/core/drop_monitor.c                            |  20 +---
 net/core/skbuff.c                                  |  47 +++++++++-
 samples/trace_events/trace-events-sample.c         |  30 ++++++
 samples/trace_events/trace-events-sample.h         |  47 +++++++++-
 .../selftests/net/openvswitch/openvswitch.sh       |  17 +---
 24 files changed, 413 insertions(+), 65 deletions(-)
