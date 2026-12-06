Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586217;
	b=3IopjjBnSojmtkn7KF8N1xVj3mmVQnnjBd8/U7p0SZ9TmOrT9Pd6d9Ay1QbgXn//Fejh
	 TKqwMuSaxE951FL8SdZjJum25cIKOKXIT+gBx67qTuWDTu+AUithTzxlfGyzJzFO3+Rm8
	 HEReZabj4w7bLnwTD0olv4sLYRslx0F7GEocpG5ccpw1MMlGDjVer7u60cHJHBHjB/xd/
	 IF4FbEXpd7qI89bvHanDgEiYXpgTl/nk/9NwIY1IZ6p60HzNDisNkltGYE/xXWh8sFcw5
	 +pBi+RQuC4MCNCMBgAxLSk2/hLWCvlxoHaUbYgmAE1PZYGjmBsZEvvMi1FK8eoogPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586217;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=E5a8jOd9hE0ybRsSCeifQCLfU73swpsQL7Zn0VIXzSc=;
	b=xjH+VLn8rBR9lJPAymFnM33hBOpqmOJ7LoMF+K0QaYtvdZLwfAvZEe+oMiXLSkGHgnSQ
	 PfZOYSuednxi0sTDb5M4WlFJGe1PBlAFjJSLhtibmL5RMkv9fYBz/JPUujpUd961UesQ9
	 w82hoAyZXwWct2XKltw47rI9UPbUgyttEhvGRp3rNs+YMLeJiUMR5CLEDcGC/ClytT5oE
	 h4nrcw4SLJ7k6FvHVTZ4ECghoxlwQGKT/QrNnWIvfmVZiTSAITHQXnlLJlvEjRGN2q9LY
	 9nO0OvTVCmKEQiZihFenaOngvOyhWTdTeRip4yUwqT2YKqn+8cn9tiYBw2EG09Y87Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShER8ycX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7712B606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShER8ycX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534861F00A10;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=E5a8jOd9hE0ybRsSCeifQCLfU73swpsQL7Zn0VIXzSc=;
	h=Date:From:To:Cc:Subject;
	b=ShER8ycXURtLgmNg8RvK4GfVKL8IjcR8TfpSx7xQhmJwWhZsfxXQzr54yKlN4hR2s
	 WQY4IfrCskwzyih19VTWEu+5NsnEbeASZMjq6NoMitz5tD3idnuekK7mvwpiG1pEXu
	 MOsXV/irQaXoUvikMm1ccVi1Mjkp4B3/VeO8ry8X33ww3L73RfIv7BokM4wbijh64u
	 0t8ngQFt1egLNcU+K1jp6lp/Dw5ANi7lmTK2JySty7D2VLnZRSZtD2cKJnc6ggRkcG
	 AbH3qTqE+nBfwcLPw4R7lHnGytrZpVwwFKxGfJ+z33xJDoyHOfE6WSCWx+j2ZyzNzy
	 KGtktUJ1uQ6Jg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xaI92-000000009Sw-1Um7;
	Sun, 06 Dec 2026 14:43:36 -0500
Message-ID: <20261206194313.417562191@kernel.org>
User-Agent: quilt/0.69
Date: Sun, 06 Dec 2026 14:43:13 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 0/4] tracing: Fixes for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

More tracing fixes for v7.5:

- Fix MATCH_END_ONLY on dynamic character arrays

  The match function regex_match_end() assumes the passed in length is the
  length of the string including the 'nul' character. For dynamic character
  arrays, that may not be the case which causes the regex to fail when it
  should have matched. As all strings should end with a nul character
  anyway, replace the regex_match_end() with the regex_match_end_str() which
  always uses strlen() to determine the length of the string.

- Hold the file reference in trace_buffers_splice_read()

  The buffer_ref descriptor that references the buffer page passed through
  the tracing_buffer_splice_read(). When it finishes it frees the buffer
  page which requires access to the ring buffer that it came from. This is
  part of the trace_array, but the trace_array can be freed in the mean time
  (freeing the buffer associated to it). Have the trace_buffers_splice_read()
  take a reference to the file preventing it from closing (and allowing the
  trace_array to be freed) and releasing it when the buffer reference is
  released.

- Return EOF on empty readonly instances

  Reading from a trace buffer can block if it expects more data to come
  later. For readonly instances, new data will never come because readonly
  instances are always just copies of another buffer and when its data is
  depleted, no new data will arrive after that. But the wait pipe logic gets
  confused as it's not made for readonly buffers, and will see the buffer as
  empty and block indefinitely.

  Have the readonly instances always return EOF when the buffer is empty.

- Fix a deadlock and UAF in race between rmdir and autoremove

  The autoremove is a feature of readonly instances to delete the instance
  automatically when its data is all consumed. As readonly instances never
  receive new data, there's no reason keeping them around when they are
  empty.

  The rmdir calls trace_array_cancel_autoremove() to stop the autoremove
  from happening (because the rmdir will do it). This is done while holding
  both the event_mutex and the trace_types_lock. However the autoremove code
  takes those same locks.  This can cause a deadlock if the work has already
  started and are blocked on the locks.

  Instead, once the autoremove is started, have it do the removal even if
  rmdir is called manually. The rmdir will simply return -ENODEV as the
  instance is already about to be removed.

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/fixes

Head SHA1: f19be31878d4ad53a0ff709056a697109aec4bce


David Carlier (1):
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays

Masami Hiramatsu (Google) (3):
      tracing: Hold file reference in splice buffer_ref
      tracing: Return EOF on empty readonly instances
      tracing: Fix deadlock and UAF when rmdir races with backup autoremove

----
 kernel/trace/trace.c               | 111 ++++++++++++++++++++++++-------------
 kernel/trace/trace_events_filter.c |  24 ++------
 2 files changed, 78 insertions(+), 57 deletions(-)
