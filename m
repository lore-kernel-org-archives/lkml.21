Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460005;
	b=2VdCO5ZVCw88AIKLgOCeEB0plxqtnUOjIFCH6eKp7PvwHIylJHpSL2xzrLF1X2jXtIhN
	 tBqfQKaDE1T4gx+J7yWyTPJ6YFzQYYiWgFGghsbvJ6rbM/0dU7yyTSduV/4fwvTqdVXIX
	 0/mxOlPVfl0lyb93N8OHg9eLP2bkuDdHsXhpfEnzrxZfaPrRbUXl8uMX4Kp+TyY+IGUud
	 EYvl+ii2mOwYIWcePACSCf+E6Julw9GeoWq662t+kIAI0aN/8vW+LA8rrc6auFiR6NsRa
	 y4HrIPuE/HBD2tmuJpFnatFtKq31C8IpFXBIJ/qXTGqslZaWKS+VfwlRKIj6NS6oTqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4w3guvq+lauB4QvSKJxQtuBWykCPnLm3XHTl0B1xQ1I=;
	b=JL1DjGJrP8+lCBz0wD0Shxb7E0ldLcCmeRtcFwmYvDqcCjNQX2M/6+VtIBwxn53S7cd0
	 1xIQU2MWDxOB0I4voBSKQ+Lsw8wNC++ANMUrubaBozaMluB7nVueY5FQkLUU2GRBrHVul
	 bAXjvqELKdhC9qpQTuWUF/l0+2+R64IO4Q863NmHxpFDvOinu+5OCLCK38f/R54qb8XU5
	 Af5DulqLao6ZdwpRanEWGYrjPcALwcpDLaUUt3kmMOXILIqKZbqwG7IT+2KRTv75e/VRC
	 HMqjLo4G5kPZCmf26EUzm/8Q0QwwvlVQ8Y92sFtKzTVcUoXI0zxliKTOLayatXARJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EIG32tZ4;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC59A60A2629
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC59A60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=EIG32tZ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=4w3guvq+lauB4QvSKJxQtuBWykCPnLm3XHTl0B1xQ1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EIG32tZ46c/kSiMsqjSn755WYj8BvqcsdiqUeOtdBequmcGXVakbwhgnh6i45Yie1
	 zBmlbtMAZ+EY3WPQuowLSoO4jeq68FQsoW4A3fb4ua5wFN85tlAaVUe+4Uou76x7uZ
	 BEzBgSZtBFA+ki4bYUkny4r9hcg2XGUCOMuvt0S7XmAZzyswzoPb/UsnT+ens8JHyD
	 zPT2gZvwOMAjvR8LxChRQ4Z9XA2ne5gpKcLZ3fKKb5CjnUjomrr7+skNTjxd6Nhpud
	 PlOIldB6FKdw1PAomCfclatlFN62dLCfVAHrtFyrIr4rTa/0ycav5v2Odkvi/bJA1q
	 7txSjgUE5s6bg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P1hH6zh7S;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 54/58] sched/deadline: Count a task that departs as its CPU goes offline
Date: Wed, 16 Dec 2026 17:26:26 -0500
Message-ID: <20261216222630.904622-32-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269153@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c16a2707cd7d1ca048663264b1896fd46eed2b28.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269153@kernel.org>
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

> Can an exiting deadline task that was unhashed before the rebuild
> still be counted in the wrong root domain here?

Yes, by reading. The window is from set_special_state(TASK_DEAD) to the
dequeue in __schedule(), a few instructions. The outcome is that of a
task that departed before the rebuild: the clear counts it on its
recorded CPU, which the rebuild moved to a new partition root. The
message of this patch says that the clear keeps such a task on its
recorded CPU. The cover letter asks Juri about this outcome. The next
version does not change this.

Thanks,

Mathieu
