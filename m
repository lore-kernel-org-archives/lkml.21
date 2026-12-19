Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696114;
	b=b2iGafwPKYdKQpJokeT222eixN0yQ7NhyBdseT2uPAxE5mRMqMPYGFTJrRZggnuNdNHo
	 UnJwAApiXQE1I3kaPJHIwWwzN/iIkibQs94Bve2D3EKnvYl/WjOB2EsA9wpu5wy5t+rnL
	 WhM10xMm4oxXmuOdsrHcvc1mc2b8pPPcagthV920QGMGpw/NX3i7BOiorSNcMErH1JdPT
	 5S83B2s8jWa1kUtxQ40KGdAnYUVa4XWk0ohgpQKZaFWT5Kzc5iFGzxQr+oSiZnpfsXpp1
	 wOeAyMErOcj/D1vuUFwuxOggWvzLCxen0sNxhqA3DfmicBpFr0qLsnlUxdcGcMm1/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	b=oOeWpV2inne8yMFxcWGiS1W41K+u3B0OacReZ4VOlMcqhb4vBcjbSKUw3HjQOGVysHKi
	 CKNAd+cPeUP5FbnuR7Hq9Hs+6oZTLXXngUwsl3iwCzICVZg2Y9cMoGd0iIzgEMC6f92X0
	 iqTbad+QZGZyplQBNE9MSokuDpIa9s1tAWXXkPDxzBNPFHFNUWIucpH3tGUh1FapFjpxC
	 w1negwDLGTU9qwJf7ZptKqR3xutCqaHBgg13nb2DGtjewgATXIC5g+20oDcWV6JH0Ew3x
	 qNksicibznA1UBKwoX8+LQl5O2BqH/WrZZXMJdJgliZEd0v/UnUV3UygzSW13FPyuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfbFyOLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7B1606A680
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfbFyOLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE611F000D9;
	Sat, 19 Dec 2026 16:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696113;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DfbFyOLvf56sA4luBGh/nMPFzLPqCqQMBKvzgzMIhK0C+sWWktKbvmdfcem7b771V
	 ++6enzhBdRd1Ai5DTWaX4LUfd20kjv1aXJjr3jg7lWaQUNNvT+44yeHWZSvU0089YE
	 0FvMpx1IsbIwaWFFG5BG1/LdnfDXMSFxdCyM5vGYP1mBwFzg4VjU2Qgvtpwnqp2HuY
	 UyiecqCI4JOI9DbJHUZVac+bbtfkxfm+qH6Tv4MVO455MfG5y/S/tu6/FVEoBINpia
	 kQHvRXcnnuxW7LCLtGPUKXIlwqAU6l2gefsW0xhPg+Bn53LvWdvVteCIHAYxV0PTZP
	 QngajeyH5zIcg==
From: Sasha Levin <sashal@kernel.org>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allocate the signal page at boot
Date: Sat, 19 Dec 2026 11:01:52 -0500
Message-ID: <20261219160152.4152524-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261116180458.3432038-1-sashal@kernel.org>
References: <20261116180458.3432038-1-sashal@kernel.org>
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

Ping?

-- 
Thanks,
Sasha
