Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047219;
	b=yBpKOlVpQaJT+tbV0uC3aeiHXOdNyJh1VcQKpGyqTdR0WMNAu5SLp5V4iYWEX1bC+wht
	 IyUZDntMj+qXLryiERfXTkkWZAOORT6rTHa6McAteaXaxUC9V3UCwblBWtq5IJFJueiYq
	 1+lQFsg54M9iqRPXdujCJ0xNgL4wqfZWvsX5Wdjr9VwMBXKXprkAFLGGePml4nGab7j6g
	 6Dz/pjTWUyqg/7khpegiVrx/bowKiJKE/ES4ab5Z1AigBL0pMrtKFOZ5W5zXKD9mwpkud
	 qb2cCR/Gt0Zd+Mjb23DQ0hcGshS/iDuW+A7t0GZzXMardIb8nQDyaFVs4jDTdE8nhFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047219;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=z/isWS5lPFqmiRE8Np5gmWGl76f4EwCkB+Q1fk8TFsE=;
	b=FQ1azAdskYlF+0UvIfuL3e08wygRO22spWXkuepLNnkvXdFescozE4mM9LEGhdcKSlue
	 05UnRmvSb4P/Ia31IqZV4P2d2iMaVDP/ESYsRG76KstXjB4R2M6j5dxK4O2iUXLQMinxO
	 Y5NYpCFKtiZ9pKFutKH+ksmq/bMDEwqYzc35PmlGg51mfsszeL14jRZ1Y010RSQm2PMLl
	 onmHAAr1OZFZCctzg91xoa7ggHaRRnO3XMJfNNfvOKsWDIwmxhKyS4luE5Mjp32zO3XD6
	 Ush4kMBQfATsZ6teMUwyCRWgFLgLk/2DCvLqM0DT7V8nmM2+AT/5/6rLsr3HlRYoOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVQBlekv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18602606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVQBlekv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954631F00929;
	Mon, 30 Nov 2026 14:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047218;
	bh=z/isWS5lPFqmiRE8Np5gmWGl76f4EwCkB+Q1fk8TFsE=;
	h=Date:From:To:Cc:Subject;
	b=cVQBlekvz3KAssV4AIMUlgKfSDBn5w/Gw+RgTtSbF4iOnL3Y06ACdCkalrXqKGgJe
	 POM4iBJS5uLwfy49kQ0D2zFGhuo72pVWxBv6jgNWR4Qe5+NX8iO+nvydinJF7K9HwP
	 MC29kQcb55Xmm79NtiD3rkR1Oe2QbSfbIR+UTMAxQCLVzJ7dSSPt/WWKuHDFCBWHIn
	 cPSn2aakoZpCgU0KENOf9YH95lyqXZg/vYC0mlYWiButAMRNGMRt2BfLPLUXg7JcMI
	 pQN6nQltK13p10+HJpAeJJz3Ovzxgv5NJBkpVTVhDbbKr8JBddj5dGxi4WmvbVeuCs
	 HmseJ5vda0LKQ==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xY1vV-00000009IaI-3KDu;
	Mon, 30 Nov 2026 09:00:17 -0500
Message-ID: <20261130135949.755499997@kernel.org>
User-Agent: quilt/0.69
Date: Mon, 30 Nov 2026 08:59:49 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Beau Belgrave <beaub@linux.microsoft.com>
Subject: [for-next][PATCH 0/5] tracing/user-events: Updates for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
user-events/for-next

Head SHA1: 05013ed26d926b7950fd44d06d1e0431891069e5


Danish Khateeb (2):
      tracing/user_events: Handle ioctls from 32-bit tasks
      selftests/user_events: Fix pointer casts for 32-bit builds

Jeff Barnes (3):
      tracing/user_events: Serialize duplicate enabler lookup with event removal
      tracing/user_events: Share event state with existing threads
      selftests/user_events: Test registration from existing threads

----
 kernel/trace/trace_events_user.c                  |  88 ++++++++++++--
 tools/testing/selftests/user_events/abi_test.c    | 135 +++++++++++++++++++++-
 tools/testing/selftests/user_events/dyn_test.c    |   6 +-
 tools/testing/selftests/user_events/ftrace_test.c |  32 ++---
 tools/testing/selftests/user_events/perf_test.c   |  10 +-
 5 files changed, 232 insertions(+), 39 deletions(-)
