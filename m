Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434947;
	b=EhqLjQkljhKWrB/YLYLktCkXFIeafBVO10WNpgxg+j4S8iTiWuVuM8k8WNxpC4L1nLF1
	 uTdBC1CamVSqHRMcRSBFNK8NM4iHUm3SankVtEoMZg5+GiFnK2dSnu9BlziEMjcpT03iQ
	 VOJ1kV1knR2WNLbXUiHP1poO0i3yEVKhXqvpBI6cu3d5eEcUW8qnsPz5Mm3XEz9a1swyF
	 YK5pPIT0oiqqTCbE4ZISKpyjT6asUI0v7Zruh2tIuchTtS85HXIRoVSz87vdSAKHQSFrO
	 x4RMXHTl/jwt6p+VeWhR+L+K8Zi1hGhDxbLQKz542a1JYgiSk1YL5Z2xHUXODZ17CUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434947;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=N8S5zmO81aDopPfbCuCEF1XSNmuVyVp8wyuKUIQHiH0=;
	b=0YvOIHxR24sBOg7XMJHHdrWLjULKR8U84GpEe7SiVpP7mvlMmSV/vghr98XsTMvqJ5at
	 jxd9qxI1tjvDsR4tlxK2al6ubSBOLeaeZDmRnXJ1yS4x/Soo3SdFkoWZxL36D8wjXbwF3
	 5Gdpkfxhe46aQImrkRrAj8oR+xwpOqVYzI1d2Fkcu3rACHYkdfgmjAe1RTI1tb0sIf2GR
	 +1g2vrbUxG/bV6ejoGZBC4IFQObOMhpDfNlVBHdYb6YKS2dUKlWkr1KBRbRNNyA8eeQKF
	 nNTD1ooChQK9s5ahtV1by+5z3Uq5jaXoP3gcbB7KhB5qK3t6kIIYxdWoMKL33HA+oFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+3gp1d4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AD2606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+3gp1d4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671FB1F01567;
	Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434947;
	bh=N8S5zmO81aDopPfbCuCEF1XSNmuVyVp8wyuKUIQHiH0=;
	h=Date:From:To:Cc:Subject;
	b=A+3gp1d42SnEauAQHTVJhudCO/IvAZ8BDbXUFWAF4ejY7vudCqWIa3PUigaDUbPB5
	 pi4lJ6CgV0P9boV8qvdfwPVwOEPvNGEWRtuk2ifyW1Ykmo3/IAEXxpAdqUSOeUOWvh
	 7kKzptrRegMoga0pRihQibLJUxpOG7tIIAsFlugmMrtJkZihxHdTRxwenr3IEbG3Zl
	 8vLeWTPFNa8C5etGUmbYLXLmcLi5guX8IPpEzR93ZQcnVwZ4dh1UEbJKoh16OJK6mc
	 BAYWG1EV+PJN0Pb69R6ptQMWlrO9TVsTlc2YAznwC/M1A9Z0yNizoo0/D8kSaGaX0F
	 13uIAPNu1AosQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xdqwE-00000004fc7-2sJH;
	Wed, 16 Dec 2026 10:29:06 -0500
Message-ID: <20261216152836.355165230@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 16 Dec 2026 10:28:36 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Carlier <devnexen@gmail.com>,
 Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: [for-linus][PATCH 0/2] tracing: Last set of fixes for v7.4
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


tracing fixes for v7.4:

- Fix double free in event probe data failure

  When registering an "enable event" trigger to a function, the call to
  register_ftrace_function_probe() will call the probes initialization
  method, and if it fails after that, it will call the probes destructor
  method and return an error. Since that function can return an error before
  the initialization method is called, there's no knowing if the destructor
  was called too on error.

  The destructor method for the "event enable" trigger will free the probe
  data if it's reference count is zero. Since the caller still needs to free
  the data on error and it doesn't know if the destructor was called or not,
  initialize the reference counter to 1 to prevent the destructor from
  freeing the data. Then on success simply decrement the reference.

  Now on failure it can free the data without worrying if the destructor
  already freed it.

- Fix kexec_file_load system call trace event

  The system call trace events has code saved in the meta data to know if
  one of the system call parameters should be read from user space (to get a
  string pointer). The system call for kexec_file_load has a string for its
  4th parameter and the length of that string for its 3rd parameter.
  But since the code starts counting from zero, it needs to save the 3rd arg
  with the 2nd arg being the length (counting from zero that is).

  The current logic has an off-by-one, so fix it.
  

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/fixes

Head SHA1: 2429476f82af94bd460ffbd93d7ae92981125c13


David Carlier (1):
      tracing/syscalls: Fix the user string argument of kexec_file_load

Kyuwon Cho (1):
      tracing: Fix double free of event probe data on registration failure

----
 kernel/trace/trace_events.c   | 5 ++++-
 kernel/trace/trace_syscalls.c | 6 +++---
 2 files changed, 7 insertions(+), 4 deletions(-)
