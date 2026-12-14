Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=ldkq0DIl+2Epn2igvJQw47pCl156KVdK7t5SvQ6YdvjKPde7M2l551wX4kKCwln2Hf6W
	 mK09epFMYL/EtVSBZm3XSz6KZKASQRO4Xlhz5cpDQXitjRD1ey8x8N0vDrZJS7jsTcR0a
	 I/FWPSkxY1MH3BBzdR+D9Qzw8HbtrYuc64M0xXGJQfXCUocFv3DkNEOJ68orBTwY58mDj
	 ozLKbwDcrAq1/Nc0t6ptqDxBWDkJLImhZISqScK9G11GOKrGJ/D17ac6vbChkxynY2Qhm
	 M/AgrgI+ZuHeCwePKYJpjCC8wtJkebmk1Tu0ws1c6lBPGzIup9fWOcig8a3apk+HShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dZ+FMRUAaCu721a0ApYyXK34eXzG4GAgi8iF3sdEMdQ=;
	b=WVVSaFACloYhAPqimMEIrB7SQwfGz8B8kD81J5IoUBamqctiulN5e1m9NGVd983UKUZD
	 RQE+3Gjal6X2zrkMo+oiE3Rd8QfZYKQQ8A85PS5iikSKJaeGZT2G+9qsNnYH8aLdw4Zf8
	 3e6CCKwlperkmwEG/oJU17WlKQfaaxWfoO5TLjPLkTP8xFqj5xkGacVBozR2/ClhCjN0p
	 aEX1PLuFPTk+iFluP2aJP8xs+boPREFonc6NO3qUnQAWtwltddlcIv/tx6T8O11yfq+X3
	 qsXlga77LIR+GEYzCDATAhWrS9uNZdT1yhw2VUdI43ccTEVaxeTkqPnBtK8eNeas+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QMa75fkj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FEB606A6BE
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FEB606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QMa75fkj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=dZ+FMRUAaCu721a0ApYyXK34eXzG4GAgi8iF3sdEMdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QMa75fkjcjYINcqMkHdS5fIPs6NDpQISyOuB3AUxLlyx0Jk05hWen/l8dH1MI6RW2
	 pVZq41l3kBppb8fNnijQ459m0fKBl9+zHHDrx1JO7jXAAhqjFjHnbBGw5WoF+gP/y0
	 Atbb+jTX7J+u2bXLsUWFlqTwtDEj4qkNMwoC32nRvEKRr8KBGxaORDmgEAIYnq3tLy
	 feMVGO5lDagJov/BrZ/4k0wQXnaYxTqNtBKy9UfqhhUGDwzNdvcMUgL6P/eozf/N38
	 YGMSo7WTTIomb69OHpxbonm0c4iauUk94glQToMzXlEvg7vQmVJb3MGNAz+c4jimiz
	 UVRtWSjilkiDQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP4X9TzgLX;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 45/58] sched/deadline: Throttle a task enqueued with no runtime
Date: Mon, 14 Dec 2026 09:38:27 -0500
Message-ID: <20261214143837.763930-26-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264213@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <206c296305a9d677675ec9bb8fb0b8f0b5cc967c.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264213@kernel.org>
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

> Should this path emit trace_sched_dl_throttle_tp() when throttling
> dl_se, as dl_check_constrained_dl() and update_curr_dl_se() do?

Yes, by reading. Without it, a tracer or an RV monitor misses the
throttle. The nomiss monitor would then report a deadline miss for a
task that is throttled. In v16, this throttle will emit
trace_sched_dl_throttle_tp() before it sets dl_throttled. So will the
throttle that patch 48 adds in dl_setattr_period().

Thanks,

Mathieu
