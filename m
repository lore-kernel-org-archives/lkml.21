Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831810;
	b=1knMzLWZ6k7fzUlpObjIUkaCSS7DNhiHcsr8Md4nYG4EQLpcpo3OM4SBjY7v/mzzk/bm
	 pIMWY2UkuXswMqbl4Cf4nxX+3QFO5ZRyXB8q81U5kJ2cKMKmOlTAZpauhFULBzLUq+RBU
	 Er0ACHTZHL/1Cq0TGW+8sgfvJSTsScqopFiwDrCNRvLy7IrdBraJEHnaD8kHbHsre4JjD
	 RIeqB26sTWEUqh8IwpthUeuXx9nvRZ9bdgRBhwBo+7zPAFgcQfBTbFVt7fj3HL5kiYzNn
	 VrTJ5nthBFt+Ie7+pGYCeNbs/BifaR0QNxSS5wc+d0RcZlwL1Er6ddwHFepaeh9S8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831810;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ox+M7ABTbqRzgaNA3nDaQjWTUNJbEFYIdQNTWh4gboQ=;
	b=LnySII9bIsYA7EivTharPxNL1o/5wBqJhr5R2s8zI3UXH2tm6gaHOjXmNSa6CPyDlZBw
	 adXcOUaaRLvP1aZ4B8m6cLItRO7Mrmzl3Pxbrs0AZdJSTC5pwPjCYzIRtXErYCsBjb5TS
	 MdY1rEYRm1z9yfboIPkBsDCRZ1S3kiUxxajeII+JVEd3xhaTAVllOUirzlirYbw9Dtx9a
	 LfTf1LU5F0YcBT74jdoHbNADi7wg+f7DF+qN8p2taiLRGALV/DJkowiP0dyaiN2ceXNPF
	 +CDlX3hPVYYKez5SgQBliBj7LXC7JgskQSZfdd9ROpN1xTG1DpUyji+3K5nTBUKotLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPG5nnXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCFF606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPG5nnXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126D61F0092B;
	Wed,  9 Dec 2026 15:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831810;
	bh=Ox+M7ABTbqRzgaNA3nDaQjWTUNJbEFYIdQNTWh4gboQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lPG5nnXlA0vwK7/G9KROr6J7k1liJIt4PxgdXBvksg6N3cAW9W0cicRTo1zvmTXVI
	 DnbDnlNuZO2Vos4MVPEOzbd5UoxaS87hRg8knD+nVnMjvfar5/2HBYdv4Clv8bC4Nt
	 lO5kSMSbyJ4e+aB9nM/EzRCgaWT8be7E7gmba+xxLetcCxZrp0UjkKLK6H0efVvDgw
	 NxItOYmlQbSR4s7vmByCfPP652SBNskwb7Ty4zE3j3Gce/iXu2l5bD/3MUg0qAarrP
	 kf+YYEnmN8XnBieNJR5qxL+OgjbDRftKFjRZ2RrpyNi3HcoYBCICxCnRgBfWpm7qNr
	 pU4UbFjIm32XA==
Message-ID: <1181a137-d19a-459f-9293-1c935e9ab68c@kernel.org>
Date: Wed, 9 Dec 2026 16:56:47 +0100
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
Subject: Re: [PATCH] mailmap: add entry for Tianyi Gao
To: Tianyi Gao <tianyi.gao@linux.dev>, akpm@linux-foundation.org
Cc: kuba@kernel.org, linux-kernel@vger.kernel.org
References: <20261209144620.23733-1-tianyi.gao@linux.dev>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <20261209144620.23733-1-tianyi.gao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/9/26 15:46, Tianyi Gao wrote:
> Map my employer address to my linux.dev address. I am leaving my
> current employer and will use the linux.dev address for kernel work
> from 18 December 2026, so get_maintainer.pl should pick it instead of
> the employer one.
> 
> Signed-off-by: Tianyi Gao <tianyi.gao@linux.dev>

Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>

I will continue to collaborate with Tianyi, so we can land the netdev 
patchsets that we are currently collaborating on.

> ---
>   .mailmap | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/.mailmap b/.mailmap
> index eea09e36f852..faba958a9cc9 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -968,6 +968,7 @@ Thomas Körper <socketcan@esd.eu> <thomas.koerper@esd.eu>
>   Thomas Pedersen <twp@codeaurora.org>
>   Thorsten Blum <blum@kernel.org> <thorsten.blum@toblux.com>
>   Thorsten Blum <blum@kernel.org> <thorsten.blum@linux.dev>
> +Tianyi Gao <tianyi.gao@linux.dev> <tianyi@cloudflare.com>
>   Tiezhu Yang <yangtiezhu@loongson.cn> <kernelpatch@126.com>
>   Tingwei Zhang <quic_tingwei@quicinc.com> <tingwei@codeaurora.org>
>   Tirupathi Reddy <quic_tirupath@quicinc.com> <tirupath@codeaurora.org>
> 
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7

