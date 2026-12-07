Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681333;
	b=ECuaLkJradW8WI6wDtVUiDjGxDnC2koF32X6+tc5gjs/OAfVzs4zrsNCKZMtS4C0UPsh
	 4fgRPkNH6f0QNRodd0GO7QE2ZDhHqLAoxjqOoX2B8xTsJRKquJK56KYu5qfZtbw6XsG8B
	 rDBBvLkZI/pTfId0zwCjRSLPKqFjnSxFjTq+lpcO5RkIb3K/rdA7a6/ZzG04Yq7jL1r22
	 H8eOdZAoLAOLBLH3Vi8opDuGQsyvLjojOBIedk/zSHGiH1+N5fiF9NREDSlWzl9qbozc4
	 cuzf5oqvEnVfvqtV0tpgGFlOxMhVfEe5jMYbbftPFP2aVAWXnTcHyK1tGMVsxspOuYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WKDhTdWTCgjHbxgptl1HQujsLIO9mx4tsr8S1Tfu+Tc=;
	b=ght5MFa93tBL8ZvWG/xrw4X1pjSMIA8P8Hl34nQ8G0+8btLDFXGOtxasU6uq2YVy84KR
	 c/2hONM+mGiRY0w6ABsi0XRk9mgm421biBchG16pOuIUn2gzsNM0jDEDJPlS83Fu5njCp
	 KkkoryKqFxzndGgfjp9PpaBRLKPL3OCU0ozSumEr55EjSm2iGbGV0LQOhjqmKipEQZCxA
	 48gMhRCLKs7srJLY7CsVO0QL0RMiwqireZ8FyKehfqL5+dgGSQVnYFeohDl7hBHGvNQ5m
	 T79a7gG50qwYxc5yCYMizgLfd3+/WmnYEYACxRgPZHH/fuWNJ0gMgLBWwtBo6i2fHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sNjG4rdH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D662A60A2609
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D662A60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sNjG4rdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681326;
	bh=WKDhTdWTCgjHbxgptl1HQujsLIO9mx4tsr8S1Tfu+Tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sNjG4rdHGce/KWV5QBFnNz6WLqD3amknl+0gOYPu49XK0//Eqn47DbFKyJKKI2Hvv
	 sTaNrc6E8Rl7DWIIBqaIDPljItmonJPzFt90N9HI6qjw35PItTIG+KbdqX3s8cI17w
	 j970PsstYstq0IRa/qhLLhWErV1wDS+MmQxWSVOLpHYCeHvlNXQn5Z62gtfaR1QUoj
	 12fuNo23e1vo+8W7Mv0PFlmG9snO1y85xpiMoDECIRQy89NWvspu36ju9hO4vFAELK
	 uvvEw4+94iqkXyn9yTE+tMVvcA5bFK+8TYtoPXboO/STd6W8OHfrFR4hghlhWl2h+X
	 kVGRfVqyh2VdA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7y2NHyzcGs;
	Mon, 07 Dec 2026 17:08:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 37/39] sched/deadline: Warn when a runqueue keeps the bandwidth of a task
Date: Mon,  7 Dec 2026 17:08:39 -0500
Message-ID: <20261207220841.513911-16-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248334@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <971ed46848b9e82355ccaf53bd20f0736ec885c3.1796296314.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248334@kernel.org>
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

> Both task_non_contending() and inactive_task_timer() actually call
> dl_release_params(), which invokes __dl_clear_params() internally and
> preserves period_start and deadline for constrained-deadline tasks.
> Should the changelog refer to dl_release_params() instead?

Yes. The v15 message will name dl_release_params().

> Does this unconditionally load a cold cacheline in p->dl on every
> non-deadline task migration?

It can, once per migration. In v15, the check will run only with
CONFIG_PROVE_LOCKING.

Thanks,

Mathieu
