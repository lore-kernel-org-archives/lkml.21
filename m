Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=iI3RihPUnVDPj3lbmqDV5eoTcwwRAm67xX6/+JvkEC52251fmjxkHPJXE6MgE8zMfXor
	 v2cr41MZyDtunqORdBqmqjvqaep9U2FsR/NaJEuaPraqDYvY47h+OJEin+Temgp6L2u+G
	 lIxaTyJuhRFlc3Wl3oHZiBqzTJ0GyTjL2P4OKdXlniQWmKj03wHitRjg+c08aLvAu3057
	 2QCpZ1hHeE4f09H1pz0mDWrKEHlBBSqz8uipaH0cPXlGmpFehfEspcx3a5SqqLqEP121F
	 kv7wcpsi+3PeH5XYuFo3MEmD8lIGheaqm3OK/gXdoUY8JmMZa+7PnL17KLX8cJd1czA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQGuEwMuoszgczWaG54TFLrSq6WSUZe/nVyunGESFo4=;
	b=b54P1UhUFFqlwpHOUlLlczbPFaXbkmL58G3jZbFdnxfg1XG91tE7NYDPzCYSL7Hz4VMb
	 j7fLWMUuVZUVCKYZ1P6osXIf6pLgTtJ7ayJbP0DTwQXA1AXRyGJvyPp/2UXj3akkI67eC
	 GJ0JECUGwa5zcP0B0PJ99GroSRMoRQI0hJ2pCscl6wh5hIIhXrEI3YgoY2YM9Lk+/TxEL
	 d4VbS7HYtXzXKt2Gmw49OcRMIp+qSAJV90i9pdtqIcQwUEkK5PJfEpW7+/4VYPhKDyPW/
	 VX0i5b8L5hyjjBfd9IBzofkVfUd5crg7+40gk6peMXNyjbJ2a9Hm4IsTPe0Yr69D+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rgNgMIli;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F1460A2613
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F1460A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rgNgMIli
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=BQGuEwMuoszgczWaG54TFLrSq6WSUZe/nVyunGESFo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rgNgMIli9iL5Pw9orX5Bhd7oWfTcfNuWrx3VDBijI6YyPmi36O8k+/ZLPx/9U/lwG
	 tReP54LXM2UKCDWLunkepBk3dCF4lD1/eBPioznOWt7DRqR+/JcYvIFk7wbBiJ7xHP
	 B7bVd7KY/vPwK8985FJy85f74iEDnkkBnMb60197Vvpolhj9pE1+XXCwKU2B8kIYJh
	 EDV8ExioGcnW8JAZ1dguKCtqO/3thTHj7V+bK1R2AUzTxEW4I6EFbDGKJBPIy9Zsiw
	 qd/ZzIVnVIXMu5qVSFrahu0vXECYWbpiFSBlH5wmfC6h7kXaKEba8h/9EnEs7U5nU9
	 wJF4ugiZN/bNw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ1TSfzgNJ;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 51/58] sched/deadline: Count a task that departs while a rebuild walks the tasks
Date: Mon, 14 Dec 2026 09:38:32 -0500
Message-ID: <20261214143837.763930-31-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264257@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e694a0c00247ba389ecb9af233de0f58fd216fd6.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264257@kernel.org>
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

> Can dl_add_task_root_domain() reuse dl_task_count_bw() instead of
> open-coding the same sequence under dl_departed_lock?

It could. This would be a pure refactor, with no change of behavior. v16
keeps the code as it is.

Thanks,

Mathieu
