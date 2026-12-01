Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141947;
	b=STa6BzhNHKtHo8iQ8XDz3CmfZZ4RyYoMDf81pfkKZN6qeUb8vHzrFFoO6HD79h1dZu6d
	 b5G/kojb1QLE2RfwDTf9PMUaA8YBE9ZZpHxoAlVdybm76QnQdKxDIJNkjCj3E2nlxKL93
	 8b3s5EZHM9Gvlkl7iUGSXWQwBQM8pLtHSaxP50v7tIm1Y+U525IxaM6yfWA8WdbgAr1vO
	 ZM4APVhC5aS6MAYQdqXEm53Y55ATxHHAww4ZpyUD7fnTBAKXiBVeidG4YU4uW+YqS+UaW
	 oQf+5Q8dn4GI1sTqbnTdTxYWjsAZ8CYpZnVFzhsiUlDsYbg1d/tstyHdM8fRzIA7prQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141947;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xActMcUK+vgX9lGoLc0fNz6rqh8qgDopThv/759/1Ms=;
	b=RY1rtoNJNdW8MY2paLXxqehAYWQA+exQKHR/DNQ61A0Wx59GLpJJP0Vcv+SYKMASKcnh
	 3eUQMQOcxk+s9DShl5zFi3+67uJ9kkV3aZ+eqX8Zg8VzhUWKgs1cBzIoE7A67FDV1jJ1V
	 /QaV0HX04zDD/poa3sxw4J2XSn0A3FMBkLFqlJMc8D6g09apxjG7Hu/3Z5TcNP92nufMj
	 bsq4PH217/s8XLevAsp7i7SNQaKKIgazOg1H/HUYTDctuI4kqsfhbbQuIa4DZm8S6ZfAH
	 R1VRaUOMb2Y3/9bZ+l8fOP3ulgnmctadme2ojN2HihC8MMgCk298tzZDn6ZXmCEGtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZFydnHMH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71ED606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71ED606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZFydnHMH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141940;
	bh=xActMcUK+vgX9lGoLc0fNz6rqh8qgDopThv/759/1Ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZFydnHMHudzhxvDFJz1cET8uObsw7XNrZsiqO31bLYi3NqzDRarNDtYhuT8Jg7ZJ3
	 UuwI1X2LkpRXPzw/tnpai2+R77z0dNqrRRek3T32cvJKOzFz8ypcbxfDTR9nMoocfC
	 SBrAJxb/tQgtIyC2sq86pKLm6ANKg8m4HqeS0x04pyUKR+EaZbj5v1aZG/Y44mvFcU
	 rJ0yK6IflBjgOTWfoThEZiC6C2zEX6RpwU2yK7iJI4wwPYqVYIhjSWV7qQi/0BXPoj
	 11wHitAk/VysvoGla5tHBNOOS4AVIw7Cnl3I2NcDsB7Gc2I5mdNMmjfO5Y3iAvr3RD
	 nGUbPB6UcRmiA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g84vtnzYnS;
	Tue, 01 Dec 2026 11:19:00 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 18/43] selftests/sched: Test the root domain of a task in deadline_bw_test
Date: Tue,  1 Dec 2026 11:18:49 -0500
Message-ID: <20261201161900.284450-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237842@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <bd056b300844440d73b5b27b5d36d1b9491fa0e3.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237842@kernel.org>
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

> Will set_deadline() fail with EPERM here when more than two CPUs are
> isolated with isolcpus=domain (nisol > 2)?

Yes. Admission control needs the affinity of the task to hold every CPU
of def_root_domain. hotplug_user_mask_refused() allows only two of the
isolated CPUs. With three or more isolated CPUs, set_deadline() fails,
and so does the case. In v13, the task will allow every isolated CPU at
first. The case then passes with three and four isolated CPUs.

Thanks,

Mathieu
