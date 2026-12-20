Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731998;
	b=0TVBln4EHmhac6EbbWgtVAo0R2D1/ANjzHUQDFvuymB2RM2denzdxTByR5S+zduE06F/
	 n66F6M4QU+6+BNVVN/cgAH4xD2S/vLi3U8+xaHhJokUii6BV/A7hbh9lraXq+Ro8kKZz4
	 8qaTUdeChrfqGtDXtVsGAfcGaPetqClJZl0x7klcnteaOglqjWJRYO1qEeKIef7bceeKv
	 xV27qMwXb0m4inyRX3GG5HXZ8CdkkcX6Ro9Mt9m3CDx+Ir98fbVF751d/OHpfXCgNkCAl
	 ZsfUvO6TyJbeXTAJHwfRtGqit5znB5YDin7FrCNbg5H8dceK+qN6OFvs3FEkjhHfMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731998;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AcCyQN4w3KRlAf00++kXMWZi4wACMel4il9p5tR/at8=;
	b=Qa4F1vU2E7qGbq8ItMZBL4loSuabUAjn14OLujq2KgQQ/WSvpXwT8sfNIVQSgT4Edq9J
	 LOlkxlUf6r8PonzipX25liDyfsxOZvUnx8COzaBXHcIrJKMLEMv+9eUu3lVIwkkQJu6JP
	 1Wcz4ZSp4QDSmMMSbYT+ETY0xUTERHfiPawRyJVlGrIJ4oFETBMqWb062DyFNAKgKfdrm
	 Q5PuWGCcMligxYZks3A7cqouwSBXEXTMyBqmGMHXuumL4hzyD57La5wM9Rf9QhMwHtReu
	 66PT/EQ+HPHpU+Sd0QOWIqmGowc7VivTRcSqpHt6A9YUxKAQeHLxBaSnNPsxDbij67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVBeGPUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5FF606A32F;
	Sun, 20 Dec 2026 01:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVBeGPUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2491F000D9;
	Sun, 20 Dec 2026 01:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731997;
	bh=AcCyQN4w3KRlAf00++kXMWZi4wACMel4il9p5tR/at8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cVBeGPUFRKTbdVc6pGmoEjV0RTcdfQCgTJcv+PLAnQQrftOB38yVKdCim5fQw4mVl
	 1749hitPH3i+Ql+B4RriWU/nAZszNq37YIhRpJleMmy9Q5qRKZkotQJxYCLYLSWATQ
	 SN76C7E2iQkjqwupKHJXTNeMYOTvPF7rapjsqbUKyGnomplzokMdFqWVDh6FcqmeHl
	 IKFs73kUwhUsDoOHWwez3Y9t+qNrXbck3gglQoiFBxh5fgeJYP27Q1QhaeV7rcGh8N
	 LyHO2PdVCCdTUrvoslWvlwrZcv1gwiJh9Qt+mudDadktwtK3qRwgxBfQJKpa41twQC
	 /YedkLXlh0dmQ==
Date: Sat, 19 Dec 2026 17:59:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Harshitha Ramamurthy <hramamurthy@google.com>
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 0/6] gve: add infrastructure for mailbox
 control plane
Message-ID: <20261219175956.4eccdffe@kernel.org>
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
References: <20261217222336.3587200-1-hramamurthy@google.com>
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

On Thu, 17 Dec 2026 22:23:30 +0000 Harshitha Ramamurthy wrote:
> Following up on the previous series[1], this series adds
> the infrastructure for a new control plane to the driver
> using the mailbox queue. The mailbox queue is a new type
> of control queue that newer versions of the device will
> support.

release is closing so no time to rebute sashiko even if it's 100% wrong
let's revisit after net-next reopens
-- 
pw-bot: cr
