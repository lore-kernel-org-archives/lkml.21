Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366761;
	b=K+fumlj10WBhrEqe3wLqhzsHWuP3AXD/uHRrGp32CGf5c7aXwx+K35bym6oVCACIIVtV
	 HzmY7HltE9etj7exYUxRO3Aoa+1QbaExkNtl6rneHDhojgu3Um6WQXnZgJhR9Q34cJB7V
	 HVjrbt9t8djW3Buq6+a415rXYfigRJeHyH4kDYzYp2Bmmn3zqwxveE/M9PM1b5+ZbVslN
	 HjuTDUA78P0JRSrG5Vbs+Cg6qTW+G/6D7BizoEkfmOJu+wjXE13/5Uod9QAoc6hXRjZKW
	 Pr4kZw6UK8ZAVBSiJ5hYXc9fl+382D4tUxdUtspT1922trs6K+MHyJ32zS2IiJP+66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366761;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	b=yHvNbnRxKqUK9ytX6P1hllHVUiYcjNZAsDvxt2mfSt/lRCem/tkejCRsrC7O4/HkRWjY
	 Du/Zh1/+/rmpblKrWGgibGj2aMOko1vxvJm2nZx87RCxCjvDp213UljC8As16ockKUtqC
	 UgjGG0wj6NeQuo1uvfrIbAYc/jC/A0EEeNCA57mFNI6n/Wik3CuD/SXpHN5OFd4eIWV4C
	 9opM34IolByX2cetDtmKqGDUtu83gA17zzWOSrdPa2WPzrI9h4MVTlLGOOTbycTtC5VaS
	 UkoXu/QTTuXJpsWsvL5+EsBVnViiHsYGZZaXFJyfZ5LQ60HiSr07pNGwoiwBN4Vnldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fw8ayig3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D88606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fw8ayig3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3808A1F00936;
	Tue, 15 Dec 2026 20:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366761;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Fw8ayig3zL5Ax2skL1fy2gZyJqhSiMIxxFxMSPU/6KF2j6ShocKCu7W7pRQgTEfAR
	 EbMSwzAOdT2+H6VB4A/nv8SzcjO1ZxF4/KHF2ijYUBy52xMXImi4l6mNXqlv16j5g1
	 DU+2qAOyO3/yO4DtC1BbkNmcbbPvR2Kq/r4uwl6pOFWjTZZfrdQ03EP4qlUWEPLmcA
	 IREzPfN2c6GvJA2AOSqUO90WHIQQ9E5fP3RIfTvXv8JYZMmwuNGnvAvoIVEYMC6AUa
	 O3JJnJCIRjPX+W8my6j9Yxjikz7bF6krWsh+QxZXA4ZjgT3Dn1UVPHcFgfb7vVK1+q
	 ql7qE8csmnPjw==
Date: Tue, 15 Dec 2026 10:32:40 -1000
Message-ID: <e832098e25e50f19771ab4e378ba92cc@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/workqueue: emit valid JSON from wq_monitor.py
In-Reply-To: <20261213095053.30104-1-enjoyyourlife615@gmail.com>
References: <20261213095053.30104-1-enjoyyourlife615@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.5.

Thanks.

--
tejun
