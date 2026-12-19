Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704214;
	b=4logc/uo2Ze5z6UopxO/xPAsHFV5UTy69M3X0eUMNG7A6JmVktyP+dsIO2kMjTUtl4Re
	 +sozWD8Pxv/zc0qMk6YzeGQanfnAPKY5Lenyof0CHXjziWt9AHD3No9jbwCBFz3s9AyXn
	 Iw8oLBLM+J8190HBLQYZhGJTtZOKDg7BSJSsSE9dkSgGEQ35ADWl7RwQuwMbL8f7K0bWR
	 y8EvBb/3QebmyCnEiePuGRp11ByeJHmZILi7myDKEJyVtPQYr1HJTbGULrTahX5d0qTa+
	 CV2UdH33ElV8vRRKCuVAEAlfgO89yT6Trt0XO8B8bK1skMiBnpHjHD1GD4xQUxQsqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704214;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jySYd1983Fh4unuPP6qWAK+EupyBiMmvBD69WeFOBxU=;
	b=4OwY/5UXLE9epdWsZpBtHmu3rfNJTGKl7as91jMltqZknLpO1R9mPBhleH4tjUgVwY9L
	 f3OYPvqj1udkOxb6ryelK5da/Do3YU0Mpkld5KLeXp+EpAeRB6K59lNROltcTHNYWEzln
	 eHnVW+zwXCxy8VC9tRSU8sKFDW5jfsHdw6VXH114SEKqjAn05Eq10+CcykPkbIGABorFT
	 iK5eNvN23bZX1UO3uqxPijRynETV4voS5fpQp9rJTQ1MRPDDpZMygQAQNVIHaWQIwI5GQ
	 G67RlEthyfVY1t59ul6xdyNwU4IQtZx2gTYXysy3Bev6Sl7t1qBARDgMI3Exh8wd0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrv8NLkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67E9606A32F;
	Sat, 19 Dec 2026 18:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrv8NLkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D568D1F000D9;
	Sat, 19 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704213;
	bh=jySYd1983Fh4unuPP6qWAK+EupyBiMmvBD69WeFOBxU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nrv8NLkXyzjNSuTxwfyoTlzHc9LtuHQG+Z1piuSt4GGn8wWZWemlSbN+er86Z5i0z
	 ezPPU1kg0X4YyJXuXLr0cdx4cRw03Sj4LBHyKabNfZO0hvql4JQURDMqI2ZWM77jjY
	 RxXwfXiSlm0JOQji9nOCZqzwLaPtMDFZvbEwWmmoix6IeVs3TejwcNtntfN7fnSh2J
	 yaENcLRgpx1iOBqTHsOn+xa390Wmvg1bhXydHHzlPkGpIEvhEVkQQXxC6zt1AfPV1d
	 6D+bkNLcgmbiYtBJFq2LDcN6uvHEMCJ90kWbVqqF50WisPqqKNaP+6C/YtaVsjD+dF
	 WEoE2XGw7psFg==
Date: Sat, 19 Dec 2026 10:16:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Manivannan Sadhasivam via B4 Relay
 <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Cc: manivannan.sadhasivam@oss.qualcomm.com, Manivannan Sadhasivam
 <mani@kernel.org>, "David S. Miller" <davem@davemloft.net>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jeff Johnson
 <jjohnson@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org, Bjorn Andersson
 <andersson@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>,
 Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Raj Kumar Bhagat
 <raj.bhagat@oss.qualcomm.com>, Juha-Matti Tilli <juha-matti.tilli@iki.fi>,
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Jeff Johnson
 <jeff.johnson@oss.qualcomm.com>, Daizhuang Bai
 <daizhuang.bai@oss.qualcomm.com>
Subject: Re: [PATCH net-next v7 0/4] net: qrtr: Add support for using
 identical MHI endpoint devices
Message-ID: <20261219101652.525a28cc@kernel.org>
In-Reply-To: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
References: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 10:03:05 +0100 Manivannan Sadhasivam via B4 Relay
wrote:
> Merge Strategy
> ==============
> 
> Since both QRTR and ath drivers are falling under the networking tree, the whole
> series can be merged through netdev tree.


Doesn't apply, unfortunately, the ath12k patches need a rebase.
