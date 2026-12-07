Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681333;
	b=QOLzXhsIzk4dENuCpjzhLd2i1OsFm3292HuERDzyEI5ZByXvckaEtCRLYDdyRxkzcMBw
	 zy5Jpu+Te3FESMP5cAbFALR3Y18DE4Zat0igP9/xHRvB4Et+d7vBBBmaOunFjYzGEn8Tq
	 75NBp3F3fHT5l6D0du4L1U6J40wUGB4v8mtXTXCmGGqqUE817R4f6jkGP3Ial8OGdcPOB
	 j3a+dXWBnEK2dtVNs2nKFc6l2QfhrdAspHuUz1oDeKuEclX5kVFNQ4UiFp8Z6Fz8LvQ1X
	 u06ziP7bJcXGlN+yvp+UuuTflg+BXleb4owb5yO3WLbPFnbbMMMXhCI8IbuhZz/TNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pkzB96gKlLdvtboPx+GO4x2aLsWB7tFDvveahOPDJwM=;
	b=Pqyi2oxfOFcz76Ts5oNSXDDHc1WzygVeBVFUIl3gN1/1TpFGPtn1qKiEOUL7+tgY1Lx0
	 QTOeSGKWJrkv2onqN73OJNzabVZoE131JfasVkOiXHGMbylSX9XcWjD3nyEeg0RLNgQMJ
	 lYxByz5CP/X5ur+g2vR+wICdv1w8WNk9pV7FPpSX6qq+wDFmy36Q49NrJ/Yh0KFtd+Tjn
	 bYKdzZ69AZXLuqZ80MOYMTWkiOvQTmdqb+7iLaRE1TN6lZqzoivrrFkiuAZ8pcXXP/7yu
	 jHGN609JHWyL4nN8MMRNOSjMIx+S3tIRTyN6UYsCW82kjlPpg4UoyVd7S89rgDqu9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=X8wZateN;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1AB60A260D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1AB60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=X8wZateN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681326;
	bh=pkzB96gKlLdvtboPx+GO4x2aLsWB7tFDvveahOPDJwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X8wZateNGeqfaQwCWs6hqHjX69mKJC+vSkaI1+GWzqSLfh6IjItkPcgCyvDaNq7lJ
	 OdZ04neDO05LEa+b+3C3pLalTGVR/ft2seQ1lLSQgOlDFYjieOoXBSJgGtY+u2uQxX
	 hoDurpbJVvXq8VYlSjZGG/n6ZTn+TP09jGA64g9Puz6H+lhNpYVcKcbEM8TWvHrLAz
	 kTT0mKAsB9BgtXuNpadmGGQLP6OlPaH0NShN1Ate0lvp/3fOFN8hDWmR2/IJB6cMDM
	 uq7cSddqF8w6OAxxouN05zEGv8ghYAnO/901KJBbrv/hWOljMEUFwT8Psw9GWO7SXr
	 ORXcIWlTB0URQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x6xvhzbYS;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 35/39] sched/deadline: Count again a departed task that a boost brings back
Date: Mon,  7 Dec 2026 17:08:37 -0500
Message-ID: <20261207220841.513911-14-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248329@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <47cd9c920674eb112c1800ea6568370eaf4db6f0.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248329@kernel.org>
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

> Can the plain stores to dl_bw_gen and the lockless load order in
> dl_task_bw_elsewhere() and dl_task_bw_rd() race with concurrent writers?

The plain stores race with the READ_ONCE() reads: a data race. v15 will
mark them with WRITE_ONCE().

The counts stay exact. A task's bandwidth is added or removed only
under dl_departed_lock, in the section that writes the record. The
lockless reads only choose where to count.

The end state of the diagram needs no stale read. task_woken_dl() can
run before the walk reaches the task. It reads the old generation,
finds the move blocked by the rebuild, and skips it. The walk then
counts the task in rd1, while it runs in rd2. Acquire and release would
not remove this window. By reading, each pair of values that
dl_task_bw_elsewhere() can see also occurs with full ordering, in some
interleaving. The bandwidth stays in rd1 until the task next wakes up
or moves, or until the next rebuild. This window stays in v15. The v15
cover letter will ask whether it is acceptable.

dl_task_bw_rd() is the same. It returns a root domain or NULL. Its
callers only use the CPUs of that root domain, to choose where the task
can run. By reading, an old dl_bw_cpu with a new dl_bw_def gives NULL
or a right answer.

Thanks,

Mathieu
