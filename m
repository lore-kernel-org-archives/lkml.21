Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957523;
	b=UnsybJecBLHS74rbNBL431WJD15KoYZzy2kujU6/I2f6S+WCQ9gnN19zZsZE2P3A3y6v
	 3X/ZivgXc+J4xYakS+KeSn/gN7VkwYhZsQtChe+H22atOfWnavqrn1rbzmiG1sSetNSVc
	 6aNA4ykHFMez2X9aMzLHvoDJ+CMn8SlWRJyGYTJq4mNRfqPn5CPQQd/Hlc0ty8PY4lW++
	 9U9iZQTby/BQUnUzqGiWaTIITPI9ZvxAbs42suM21KBlugEeEoNkYACHedOIj0haKBBXI
	 X/v1rN9mYc2rYBXqdyIW058Jp/ofwBCRt1HJA2KMy85ZKF2Vxd9wAx9zKiqHR3RdrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957523;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=Px/WIUNi67RwkBwoJTUIqfDjGX0ketOkw1eyjJtFLWU=;
	b=5m43MyCRWsJpRvOhCDE0cY03wDSlsih9wIoqgrleyUvYOX38qP4+PlJD20f5Oxl/vzhD
	 3oHRcj5JvnAJSVEqS+TRzzWaKsc9VpT2hkbYQ19Ld+8UdwfSpAwelJu+7VN8iZTlPKOqX
	 PhL/9j7hyjOk8TNauTMfpL9KOcYIFPDById6RXYgDdWi1t8v9svulRb7MLnqnTcLsDdI1
	 /TEaLuUiSQv0I8pQuQYn2Fm0sGvHz4oTUghSJh9TdbEkwlJEvFNJWAj6eLTbSKXL2J84j
	 hZryns23Y+FNdnwUB6hNcr0J+qJpVWXmhZJ9vs6lmEZjhSB2S2U1rQqgGMokh7dveWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMtP7JG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55300606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMtP7JG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD031F0093B;
	Fri, 11 Dec 2026 02:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957523;
	bh=Px/WIUNi67RwkBwoJTUIqfDjGX0ketOkw1eyjJtFLWU=;
	h=Date:From:To:Cc:Subject;
	b=nMtP7JG10T8wC4W/NrIEtS00S+KW8S1cgYa8p/lBVLvQAemjLKL/PXbebP4mAXBD8
	 2SsWJQvokKy1Hp/LziEjbS3Plj7fRX75C9EBhjdnh4cetPGR5wrpAxdTjYB1B4QkJx
	 Ij5FfODFmw5VNJy4OIMqqfQdw7yoNC8i7noF92YnIREP1drpyIZfy0vKdWdFGtYUYw
	 K7nxlrzTEYKZVFp0wFpIE5yd2SJyudZ6ao3EozaDho3UMX1PkZoLPzjaimRlQ4oYZf
	 zfP3iFLWxhwJZQTL8nplyyeC+D8hiv2oVAI1nkp2CabgSvH6VYkkHFOwLZ90H+d9sD
	 xsQwk8PG9tzOA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbqjq-000000051V6-0Sy3;
	Thu, 10 Dec 2026 21:52:02 -0500
Message-ID: <20261211025114.762063602@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 21:51:14 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-linus][PATCH 0/2] tracing: More fixes for v7.4
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tracing fixes for v7.4:

- Fix ring-buffer corruption from stale reader head pointer

  The way the writer moves the head page forward is to replace the head
  marker with an update pointer and then set the next head page with a new
  head pointer. When the reader needs to swap out the new head page, it
  starts at the page it last took and scans the buffer for the head page.
  When it finds it, it swaps it out with a blank page. The issue is where
  the reader starts. It starts at the last location is swapped out. If that
  location is after the update and before the new head page (caused by an
  interrupt preempting a current writer and fills the buffer many pages with
  new events). The reader may swap the new page out which will corrupt the
  ring buffer.

  Fix this by instead of setting the new head with the HEAD flag, set it
  with the UPDATE flag too. This will keep the reader from swapping it (and
  even skipping over it). The outer commit writer (the one that was
  interrupted) will update the HEAD|UPDATE to just HEAD.

- Mark TRACE_SYSTEM_STRING as __maybe_unused

  The trace events have a string created to represent their systems, but
  the DECLARE_TRACE() macro doesn't use it and only creates a tracepoint
  with no tracefs event. If a trace file only has DECLARE_TRACE() macros,
  the compiler will complain that the system string was created but not
  used.

  Mark it as __maybe_unused.

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/fixes

Head SHA1: a7d4471f85bf2a01dc6f1c21c6eef79014b7c75d


Vincent Donnefort (2):
      ring-buffer: Let the reader spin on head page update
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused

----
 include/trace/stages/init.h |  4 +--
 kernel/trace/ring_buffer.c  | 76 ++++++++++++++++++++++++++++++++++-----------
 2 files changed, 60 insertions(+), 20 deletions(-)
