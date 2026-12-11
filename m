Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996378;
	b=uS9TlQL5QnJXVqs39bhxgJ7Lc9YEOTgJlrxCHsyyRp+2tat+dqCPVba0S+SYD2RCOPFB
	 HfabGmQqUhFsaoTxJwjhG9eZdff3/PPXkbjV17Zp+TYdq1ZmyoIj3aEOZpaz9U62EZahp
	 mhd3QJUm690gvwlghYhMao3O7I2vw1oQnQ+nNsNgN2KFCaDYx0QH8JkE8/0dJEtR8ZMLP
	 +hEoHdPaHJKZB/f2ouJyarDOiP1OCrxNMRL2GFzZbXzb+muguInA31aYxAavuIrSsBdSu
	 YzTyCSgKkSIvH4+2khSR8p6qqcRidhllcOfxqXnqq8UhL9dr00m+jq3MU7tgpTrTNsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996378;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=dZUqdHInvaHct3PK3y9vBLiW/lMnd3UDVqVk2ed0BPg=;
	b=jb8p66O4gFu3j7jArJkQr+fyTyP8nnyb/Jm3FcM7jHNUEQxG2ZzzmGKoKx1fIoeaWdzu
	 bSIEEL5wJDMMyERc2Ldj85pfjgTcQsM1eAGwN/2u67y1IcCPpOOd0wINBIOnPnlMqBVhq
	 XrUa0dZ91QtwfTv332dwrZi/UN7c2IpMKXgm6YK0XrBY5oTATqUdZMh51VOXfGxN3nndG
	 rGUnOfcqu7b9JxuV40BGmtXPk9rxNVNGGgcgN64K0h4gVqTGLkp+8dpqvrvYQzH+6yN3T
	 mTa1G+Lecug0Gp92GfvSs6KFaVWRGDLazChTDPl70H5xgMYRNJkniB3JrQ/YUCcaO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBXCoWf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723BB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBXCoWf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1301F0093B;
	Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996378;
	bh=dZUqdHInvaHct3PK3y9vBLiW/lMnd3UDVqVk2ed0BPg=;
	h=Date:From:To:Cc:Subject;
	b=SBXCoWf6e7NEjiPvoZz5m9RbSH/U4d8tINqf9gLpC8tXdGjqeDgfgZJBSwPIEpzCZ
	 gZEM4rCZRIyBN+gYN4ys14VklgnX+JSUMYsbc0auQE6kSk0sTYX51NXeCo1aDhQ7Bo
	 D/+UZP333c/EM5+8B8jhFnnA0e50kn0PP5bN4oFvxg1zcSxUCTHMZL4W4ENuRpH25J
	 X8WvnAETHGVXf/sKq/Mu4jWDHgXIPAzaRyo8YiDTd1eAdMelPuRUFwy9MfmP2LfV4l
	 PpmC7iMAghs6V3NtGWP/BTiK0MmN77VWV9W3e3SCJmD62/UnI/GMYlwG7fS8CYyeT1
	 DE4BiazyvzRQQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xc0qX-00000006idX-1uOn;
	Fri, 11 Dec 2026 08:39:37 -0500
Message-ID: <20261211133918.315084579@kernel.org>
User-Agent: quilt/0.69
Date: Fri, 11 Dec 2026 08:39:18 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-next][PATCH 0/2] ring-buffer: Updates for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
ring-buffer/for-next

Head SHA1: 6a3fca9a87b3d4249d3be7f92fceeb65b6a45a49


Vincent Donnefort (2):
      ring-buffer: Remove unused absolute timestamp mode
      tracing/histograms: Drop stale absolute timestamp note from docs

----
 Documentation/trace/ftrace.rst    | 24 ------------
 Documentation/trace/histogram.rst | 11 +++---
 include/linux/ring_buffer.h       |  2 -
 kernel/trace/ring_buffer.c        | 77 +++++++++++----------------------------
 kernel/trace/trace.c              | 43 ----------------------
 5 files changed, 26 insertions(+), 131 deletions(-)
