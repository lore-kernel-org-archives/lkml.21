Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199071;
	b=m0SPdenRqRTqACfD35eOG5Pm58lcv6htI+2SpBrStzp77JM3wfqvzf1SocAUZyN0Peh9
	 bCRsz42IH9ujYSjQVJEf2La63/PZSMnpaa7FjkY0TvrFTm1zRt7zCnEDuIjiPP62K0lOG
	 W1X9AMNlUzQPoJfOseTUQCJRb19be46qWP3jeqIVxZY43JwGZ/wS5UsPAogRCxomKorc8
	 1RaUaLKBQ7FRFdE/EnXhO5COVGKD3WQBOph7xkXr67664Q7t79jLaBMxeYXdpZj3ZVJCb
	 DgyRr13xUDvfJ/c2MnwR+NI2TCeBIUNj+eeMO455WqTzsA6iDKebmuKG/C81R2HPlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199071;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=0drfokN0x1SMWdKWAGAccPy7iaIfaDwGsn0BpJMMffQ=;
	b=mSvWmse1Mvc1+6Dx2p4OaZFLDkVPSK52/t0hvqkImF8gsFxMxNjAxYwfOn0jScz5Gp2A
	 e1OtjHSfbP5aAOcPq6LC4D+tPbtKY96PhLRVVXNC4hhJyf8K+11cUq9lz3mct6vvuncA+
	 Jqy7Bv8dUn2R7iOeGQKKfT4FAO9dRYVzilb7qKivmswOZOj3DOLJKy6Q08B6pRpvlDo2v
	 726ZZ/NkynHMlNU16T4HVJK3CgMZcjxQ340fYWp/zth69NFW6oPtqdLBJ/norPR+MFzOx
	 +pG1CJBt9jfz8CuQhaoHOQDP8KDCH+IOWBeCMCFNX/K8V3w6B1SAIDIiotXYgnjesfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cViT28D2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40D1606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cViT28D2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200D71F00923;
	Wed,  2 Dec 2026 08:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199071;
	bh=0drfokN0x1SMWdKWAGAccPy7iaIfaDwGsn0BpJMMffQ=;
	h=Date:From:To:Cc:Subject;
	b=cViT28D2yCDCV/qi/yYVc+6tRIVjQDV0+zcNH7xACjiMH9d4gnQnFTS7uOEtOH6vn
	 90sFnredkP0SL/A6+b+4uaUz1xs5vT4PTG+GC3A+Dfre9AX01mdm7B4R2cQcCLnM8J
	 D8ySeetET/QY9+bS/SMnKxuycprXR99bv6aEm4EPjxG1LRUuVPtol7i4PVey/wCZrD
	 S9PtNiQX+73ZpsjurC1wDHQuK6hbnL+Yk6hHk3Wzs5MMQP8D0jmlikSmbcSFCT5n5u
	 zwG1e0kD66KG5kNSb0SbfnJ3Bz5EoxePHzXeTUzQWlOiQ9hXog/ZWk5sA1lXj5atjD
	 pHHkqZf2kcW0g==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfQk-0000000AEvp-1Q0W;
	Wed, 02 Dec 2026 03:11:10 -0500
Message-ID: <20261202081038.604861818@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:10:38 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-next][PATCH 0/3] ring-buffer: Updates for v7.5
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

Head SHA1: bd9a57b57a8b3efedfa19449f3f42b15bda896dd


Vincent Donnefort (1):
      ring-buffer: Use is_user_task() in __rb_allocate_pages()

Zhu Jun (2):
      ring-buffer: Mark concurrent accesses to waiter flags
      ring-buffer: Annotate the speculative iterator event copy

----
 kernel/trace/ring_buffer.c | 33 +++++++++++++++++----------------
 1 file changed, 17 insertions(+), 16 deletions(-)
