Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=L9bWli4KdgIWQsZ7cOuHjl77XDjmkp/5AmXS8/0zOUWlXCZsDMEJVfSP+S5ADuDUSYVx
	 sm3ExPtf8Luk+mifXCzORfBSVbCecShGe56odhxgCtuGa2dVIRfUxG2D2k3Lc5Kt4ag+s
	 d7FihxJTcV+cstxQ12VMJrWS8K1GG6/iu+0197JkDWuhjz4dYI/ghKsykgN3nHijd5jnJ
	 J224XkS5ivc6Kifhnw7MiwYX3G8OQ9rVIyIYimE1W01QUsO+e04Njg3+WgLYDKqF2lrHI
	 KoyyqLstWzA6rz1V0HgzmKaPol6AZOlQV3V1VxtytKyOvyXcuLQ/wWzj7PyGUdEginA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NypAthREn0Ttx+rzM8vzwhMiXmCJunpb9Yk/4KEgWE4=;
	b=mPPLAqX3bWFPpoEPMiYDstAVu7n5Yk8V9RlWHiSv8E8Iq7v9Fq92LIMzaw6BSzT6eayV
	 dNJVoEnfFlcIHBg83SRIBPCTPRSzqDmpyPAtMtq27Ma+tu50DgnpunQj6wDFnRf4UOHJj
	 kEWAGf775w8GHBfjvmjsKfQyLK9W04I0S+OGgsMLLG2wxsCNxTSvM1Ah9uLgVuHK6Dbqo
	 39AazclBOCN9G6QqQlSGAizhRq+GpSnO/h9UN9LhIFeX55OWc84A+9ZuQ5qd0oSy13JVD
	 NH3FCbXrvgXQ7glGbOBWtu1eQjlXQ2172ORe7mupVFJRnLVfbtNuI18MpQG2IVlEkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DW4SZJhS;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7519A606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7519A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DW4SZJhS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=NypAthREn0Ttx+rzM8vzwhMiXmCJunpb9Yk/4KEgWE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DW4SZJhSYqTMITrX4y9J09/zcr5pqzsIXsYggQ52XVtrRgj+QD5XzSqkpdzZfNpv8
	 FaKrmFaA1cwIKIOOsRKm9zh6GeCIb1z+N1jaNkBKm+BlxCU2gVEHGO0ZekVDGYBThX
	 09eWkH2ySrTZBxRzN8QIhRfe2uxZqG1g0N0VkadzpSrtvLXNs09AT6Nt2xAGNDYXO+
	 CKf+sM2GSSbMA5zxdQt264f9b7/QaCyPdAq1SJcTpOlqg6zF8263macp42pq7qnXdx
	 lEm5E7ERR0jLymXcrkSSLWQV2F/MKcYcwn041JnI9c9oLMDAVXmGHKIXMgyQx6/l+X
	 rqjhAXvLVGcDg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM1zhpzfvN;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 15/58] sched/deadline: Record the root domain holding a task's bandwidth
Date: Mon, 14 Dec 2026 09:38:07 -0500
Message-ID: <20261214143837.763930-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264125@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <1c56881b365229a4c2f6ae9f92a3027db5231c9d.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264125@kernel.org>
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

> Should this comment also mention dl_se->dl_bw_cpu?

Yes. sched_dl_overflow() writes dl_bw_cpu without the lock too. In v16,
the comment will name it.

Thanks,

Mathieu
