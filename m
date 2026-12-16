Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=CoyiR1tuIGTKDXWaGiFNAvw0t0qHF9Oks61++WUlZmX/y1WLC6C2pEvj4a3St9U8nEQ3
	 NSaY8gXykUtIerLLK1ef/ZrmzRdbeLZlZDEZKjhakMzOywfLFWmC9fqMN4RD7ya4lNen8
	 QQfFHB3CQEhLuGwz1ciAcOTJusleT2OiKG31TijTZhFmyJxl1V/Ga/niCq+3Xth66o0NF
	 W9Bci4wZgserA6QTTLhVaWFquxlOEA8YCjvnmARM8/pxo5i5gsctC4N4knknDN0BHQ7iJ
	 ZIcq2zIsJ/hBHBUb9DT0VQOuXB/F/JVUqWZBnsQE7sHpRdt+1gRkW0gRUXI+N3wwy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EkuDvfpGgCqDuS3MYtKAD0Tm3rDyc909ZOSpOta3JAY=;
	b=hyaAGCyQvnHKnURqXQ/oluDfL5upeP0jnBdisWKhR2GhCdIMYTxuswMHpkKF9ZGjJaE0
	 TX/JYQSAsfkMua9YLKI4CIvRXNyFm1P4P9yDXkUNOhYkA+jxQ+bDN91Cxc65XCE7IpU1b
	 GbsjJbKo8KnFbTJekt+qOuCiNKoOQ3knH+ATR6a1Kxw+Y3Aw7MRjIZEoUm684M0GgB5DS
	 n1T194jHEGF15EAQPwkkJZziY88IiHhbgTLtg6dPV5NSq3BECGeKDQPnc66mmM3wtKnTJ
	 ycN6u1JGH9Mue7V2P+ZNEj9dqSSS8ScFHMX26XmnhBmYvRV8Say1ig2cs+HaT7PTpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wTjMWzmF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB02760A2615
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB02760A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wTjMWzmF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=EkuDvfpGgCqDuS3MYtKAD0Tm3rDyc909ZOSpOta3JAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wTjMWzmFDSfQNMsDSWjzHKDteri0h+4c/vJJxfExR/MsBHzZfFRU0m6l7oCL4TwYQ
	 O09K+T0LLXYl7LWwXoZ8ys/4e3Juqetv4b4+1Tq9BKlixDcxAK514+uGChwh2zxASV
	 TvhKPk2ZB/zSuiMk6HvIwEYW7pXWBs6G5PXiQeHR8/W07mxrN04ER4UTOzkZ5lMyqr
	 jn+QRj8/IFvKl7XILNyXV/Ee0XpMnEhS1BiCYV8Af308/lkyIdWB2XSflCppZVE13L
	 PsL6X9D4RbDmgAXJJ3Y6vdgDz8XB/wdW6ht5A1UkUPvS97su3Xn9NarWKO6cdr3uO7
	 94h2vJjRfCdQQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N6MrVzhhk;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Wed, 16 Dec 2026 17:26:23 -0500
Message-ID: <20261216222630.904622-29-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269128@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <4f9510cf338cce51a368ff5ac1ea2cc8998e07de.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269128@kernel.org>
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

> Will this trigger KCSAN data-race warnings on cs->effective_cpus and
> subpartitions_cpus?

The reply to this question on v15 still holds. The reads race with the
cpuset writers by design. The caller accepts a stale mask, and the cover
letter lists the stale mask under Known limits. The next version keeps
the plain reads.

Thanks,

Mathieu
