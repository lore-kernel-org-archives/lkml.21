Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=DH8U8/KUMgpGcFdWFWfeKpoDWT9WkHMxDXdqvS//Ba0IuPs1HY8+tHSL/4DfLen5IHwW
	 9fwyUJ8DRiq9xEWUC8O2AH/T2tMFlBWxG87TPHQLPDH666lVsdbtEmxxH14XJzkCF4U66
	 JeSbypbK9C6weA85WKeA/mtg8iryuDQWxbhnl46GuE/1KQEUZ1cmeONkH0s8ZNg8F5fmT
	 FHd2u7fp7ieqKjC780fdB/8kDoVDgB4WGo4LzokXhVHKT1BVEw/8/yhLoD/PR61/RnJJc
	 hf99YyEtcSuFkge9H9fLqv3DFBwCoNlI1eC3S8cyJ3MWLIwa8dRHmMNNgIrzovyHcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cs88t/BMrZowcuXpLJMinXMAWOb90V8no6Wrvl8yaAk=;
	b=HqgATYHQeJRjShUxphtz0CZXT70Z+ADWSczBr4AC6pj2z7zFZml8/6hMoWsPQJiNVq0k
	 wC9z24fZChCOOFt+jmxwlItRSzv9KyEhgova14KtxCe70lzbw8zqIT9keUQa4VVXhCv/g
	 pPKpnVVmJub8TBXsemFCatSlYkrBEx+Co6/6vUaJmUt6FdULdSX2JqGCJk/AS4uyJWX5D
	 v2ItilXXfKFtMvoTcn1MurmUd7LsnixUDIH/oHRaYJ/Ou/LbRMoum7lNSK8LmwRXLIYKZ
	 Btd8SZ+PIPk4do8nXv3wz8GLbBF0mooGpSeK/7hDPhMwlmHhdDdEXN7UB03O9YCj2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QGi5Yie5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5615606A6A3
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5615606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QGi5Yie5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=Cs88t/BMrZowcuXpLJMinXMAWOb90V8no6Wrvl8yaAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QGi5Yie5NbOVYmPFML9mmP3qXQU3fsEil8PrHVv3vipbRXMs60DGRULAHH3WaAo/o
	 b5NEnHifo7O69kBBaYSlnKYIFjDEfjG4BxRD/aNq5IEu2n5/9aROC6Tv2Yh4G3WYmP
	 5ZnebMUkvdAY9Uo6iIL+NQLe6pxqttMKZAmnhGQNfiOt3lx4YafonuRxfLukKFX+V9
	 ECbP/WDc7SEajBsHr1tJcSvJiTWC/wcTGv4fzEo1CHQXpHhlNo2HQY/uqPZJ8/1Y+Z
	 hkrReK1vI2N6pMdX2bGZZras0nBrRwYI4FieBvsPY5IL/GcskKgNfIHKg/XldTlUlJ
	 59dzf3cdsHGaQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x4B6tzbYQ;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 31/39] sched/deadline: Record the start of the period
Date: Mon,  7 Dec 2026 17:08:35 -0500
Message-ID: <20261207220841.513911-12-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248294@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <6b1869882be16d6d09413804a673ebb3d97aaddb.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248294@kernel.org>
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

> Can this block wipe the deadline and period_start that dl_release_params()
> just preserved for a constrained-deadline task?

Yes. The block resets a task boosted into the class, and tests
dl_runtime, which the release has just set to 0. In v15,
switched_from_dl() will test dl_runtime before task_non_contending(). A
new case, reenter_yielded_in_gap, will test it.

> Is dl_release_params() safe if it runs twice for a departing
> constrained-deadline task?

No. The second run sees dl_deadline at 0, treats the task as one with
an implicit deadline, and clears the deadline. In v15,
dl_release_params() will return when dl_runtime is 0: the task was
released already.

Thanks,

Mathieu
