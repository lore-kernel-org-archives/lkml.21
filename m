Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608870;
	b=bJ05KeWG+JR0uMcsPHR9kPx/QNAXGhWvz7FM/uLBojgMdfeILMK8hQm9xnW/3VyvvSs2
	 B3BldgrbPGOayQD1eAB1qe95FOTQQdcQWSY0QPMqo24kJNzWsTERR/bTZECthP7qlS8yM
	 aUHj8tM2wGNUUI0IhkCPArWRlbUPHRdOaQqq56nvt4AKqZz4ONUdopm4qmKJq4E5bVDTA
	 Ik6UJwadl0mVhzpd/g7Ru7ViadwEaWSLSspfocNhhkqmriKbMlxKPO8SPQDcpjcELVRcV
	 iPYMTn/D1sq5bf9D0RjpB+0NdSoJqtLBwcaicyvebG2/k/Vw4f/0CSZwCUnu9+f7+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608870;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3A+k0+QaSZbKnFcGcgyv3Su2k508fuoWCBXvJn48Fq4=;
	b=YS5bhAeIimVni2GpNqvlKpozSaePNrwO9y5DiY0yqlfdWXAWtU0aJLKVbjmjt5urtcXV
	 lunYksnkmoL8bfQCA75+N6MwaoUIK7QTPd53JJo862ighqBl98Fy9L0XN7l7fCHzzP7Ov
	 cdesMT0bGGMNaoTYaR2qH7Sf5OKuj6uW4deTfXWwt0i1BHShNWgmkAKQa/non/OB9iSWN
	 BixsxdcfBnUFua60cVNIH5O4c+D2B4xUYI0pFRaQk7WHVpsdao9A1TDQYnOxBoN3N3MvF
	 b3/He5DXoStGq4jBWooFMNW8P9pdH4d6D74zfenEUhC7oLVM+v1zpdybIGVVA7OSHSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZiuz4Cu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F54606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZiuz4Cu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489B81F00936;
	Mon,  7 Dec 2026 02:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608870;
	bh=3A+k0+QaSZbKnFcGcgyv3Su2k508fuoWCBXvJn48Fq4=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=WZiuz4Cua94TsBedunIZ1sLhZ87Fen7qWcKM+YUe/ODhb4/sPI+zTnPXenGeQyiwq
	 pgc9XCuVTqtv4VDjVp4wnoBMOn0F9byZINsiQXBsJ2dHY/lkU+7BygVQPbs9SvfhVh
	 D65fyZRCtXRv98UDUHBxVmW+OMbqnKKvIVGJhP2DDnp6g9CXxHHioAMRKnLzSvWsrn
	 EK2JIRkLv+3uL+kJr5nOuaAPr/61uy2AFqcp6YdqWvFwKAf0pJaRdC0f3iBvTx3Hth
	 +Znc6v2iwXArfxFd7jlflsktRraYhHWNLSOlfrk/v9yvvHthTpRMFGL9Kvcz9rfAEb
	 I9M2F4ZMgjreg==
Message-ID: <d50b0cb9-3e1e-4c72-be36-eb9ea70f3bfa@kernel.org>
Date: Sun, 6 Dec 2026 20:01:09 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] firmware: stratix10-svc: bound FPGA buffer claim polling
Content-Language: en-US
To: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
 linux-kernel@vger.kernel.org
References: <20261023075320.1881400-1-adrian.ho.yin.ng@altera.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261023075320.1881400-1-adrian.ho.yin.ng@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/23/26 02:53, Adrian Ng Ho Yin wrote:
> svc_thread_cmd_data_claim() polls INTEL_SIP_SMC_FPGA_CONFIG_COMPLETED_WRITE
> for as long as the secure world returns OK or BUSY. The secure world
> returns BUSY whenever submitted buffers are still outstanding and no
> completion has arrived from the SDM. When the SDM stops processing a
> corrupted bitstream, those completions never arrive, so the service
> thread spins on the SMC forever without sleeping or checking
> kthread_should_stop().
> 
> The FPGA manager then times out waiting for its buffers and calls
> stratix10_svc_done(), whose kthread_stop() never returns. The overlay
> apply that started the configuration blocks with the device tree
> mutex held, and other tasks that need it hang behind it.
> 
> FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS was meant to bound the claim, but it
> only took effect for statuses other than OK and BUSY, where it served as
> a two second sleep on a completion that is never signalled before
> returning without informing the client.
> 
> Fail the claim with SVC_STATUS_ERROR when no buffer has been returned
> for FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS or when the secure world returns
> any status other than OK or BUSY, and sleep between BUSY polls instead
> of spinning. Stop polling without a callback when the thread is asked to
> stop: the client has already given up on the request, and a late
> callback would leave stale status for its next one. Drop the now unused
> complete_status completion.
> 
> Signed-off-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
> ---
This patch is fixing a bug that could lead to an infinite spin loop in 
svc_thread_cmd_data_claim(). Should it have a Fixes: tag?

Dinh
