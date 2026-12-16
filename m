Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=RqW8yVa2fW/a+QEI0+gEsij9KOqWo2OJvT+zjSMAtG4gyk3/MZKz+6UyYFfG34bh8mfq
	 AMuXftGU0q3KQHEVBps7vs3OuBPPj6d2W27EeT659U/Rkm/g97qGtbp49fyaO6yuOWFoU
	 FiTg+kPtrQ6WGSCk1mdec1H+zg1ZeCjWhM7mHDMTvAGVmmZ1n5SwZukdnlRzRG33esLrt
	 ODNhHwbRlrRZ8J0PT//dn3B0tsWZIJq0mwbLJJr0GKxjbxjZNU9v71gLKrD3+UA/rZ+qG
	 TUtHDeFGO3W9rEMyCN/jOIMd1H8Ghv55nMNpgZQ2UYR+BRwrpYhz2XGbmv1LzQGAP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kna5qX3MzRYXotjPrF7CJM2OGfu7/KJsTDUuyKHQB8g=;
	b=ViX4TufbUYduk4x7OXL4rX6T7i60sXL1LJ0/ZspLb9iDPr2zXpp2KabzGjwx7gFd691d
	 G92V7sb1EvL+amKtZEOV4Ny8TyQPTaAVlSWv7tRH5uHUCKZB7F9EieME4VsDWsJ/SQlXD
	 FA0b4+ROeHqGSAFr0JX/Jb2BWC1EmhGtgBqTOtempHLY//8PvgipFm/AV736gO4t21out
	 2+9HRg805RQWfV8wehmtczJrFixOon4scndj50QirgDzeqf73zJtpsfDoMhsaTUzVFtBC
	 +/y7mY+kWE/4/KgmNbDLh5Uw0uCuu7ZPXvXMl2DIh45S3/+6jC2T4kGPf/rAe/Cnwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZGTrv4UV;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB43606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB43606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZGTrv4UV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=kna5qX3MzRYXotjPrF7CJM2OGfu7/KJsTDUuyKHQB8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZGTrv4UVAOnyKYAUUlZnu6AKTlZriXkcuPDsD2zmWmiDIYsUm449COsW1JO6oh7oG
	 aKJ1Mq+pX5piP199H1dWMy2QPGsBtxd0xSyLlYiltYbVmZVscJ08KDyBrF+Tuiv8b3
	 oKz2xbNAsvdn9o/utTxrXQROiOIibOUqLB+n/6DTxeQJp5jvqthgwm5ueQs8Hy24M9
	 oxqYSlIPco9dQVjCYorrivtOnwKfGpBj1vU0ZjvTZscu3TZN1UvKqNX2wk5p255q8g
	 QAHpEotADWs/jQ8axKZAxO07G2Z8tz9YL9FrxsMADUgVRucCVvvL0YGtqq6v0Lu7E3
	 sLeQeLVuIK1ZA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L6yrXzhWv;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 23/58] sched: Make deadline policy changes wait for a cpuset attach
Date: Wed, 16 Dec 2026 17:26:06 -0500
Message-ID: <20261216222630.904622-12-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268935@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <65065a9b13bd7cb5fe89a117d354fc55a993b387.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268935@kernel.org>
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

> Does this wait_event_killable() condition introduce a data race on
> attach_ctx.in_progress?

The reply to this question on v15 still holds: it is the same unlocked
read as in wait_attach_done_lock() upstream. The value is only a hint,
and the loop tests it again under cpuset_mutex. KCSAN can report it, as
it can for wait_attach_done_lock(). The next version keeps it.

Thanks,

Mathieu
