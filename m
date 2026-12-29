Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563265;
	b=jY+JNxM+VkoFiLMaNFIef+lt0Rs1R2+4E27IwgS3HEO5UcYWjOp7n09O8VIjSHehdgAs
	 FF/qsAfoUq1bka/0HwaqXegJhlRA7L/7rLoY86Lf+GeNE/YlFJeiVkR2sdHqoVt/EZOug
	 YQZGHWodiMRgQR7x05apS+1PyvV1WGmknWD6k8JLAfjNX7uDQBmveUuH8n2ezvm9ncE6p
	 l5djZ0zJUedQEIoaDoCug4l8Gxf+oloOIEy4ZR7JOh4YT0X7COcARnL9zKFDmWKsH3cC+
	 0gP/sYHwn6vtKYFacBToFHCQOwXhm0H9eAH/DQTwBRk+15/cml/r6QqjU6Up3U8fj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563265;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mfIFGnQchNkLqs+WZ/zbK1Kuixm9txRKTdRlCcXGjQw=;
	b=MC0cSmYWrVNeo+z775fUSfWWVYY8/AFrdzjJ+MLHcG2Wizzi8UGODLcN1CQyBUpzNvtV
	 /p34wnT/0CsTDE3084x8A6JYhdFVoU1p/8H0rqt0tZaKnVa9xRafrv8hk6UwnHsLnNbpO
	 is23yQuh5cyZY/9dzYZBqHo3l3aY6/23SMzJIWhwcwMIp0xYfwPyZh2MNi9minTEikL+c
	 MMYbZSqLI58n0MD57Aked+McF/X+oDhutdnockbu9HYh6SSAknZMAwEA4oLuXQHCx+WGF
	 LaCWfIFOCLATxRPuBJ8cDa+wfPRTtEInuO75q/7Gj87csByeyQowPSkb1AT0mYu0UOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwAAWoPg;
	arc=none smtp.remote-ip=91.218.175.108
Received: from out-108.mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE20606A691
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE20606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VwAAWoPg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ChVdY24mukUbdPipcIjbyHMtKZ9Xxo9hkwxr5F1OY9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798563261; v=1; x=1799168061;
 b=VwAAWoPgB0aYKVzUfdQB4AtAic/BnFlzFU1p+FSwAEHVGqUKIBCWiCeAYfcPtMHDIu5aLHv5
 oMbbWAA985pPffguEIhNtqqdWCE7mRFl9KAAvm3eK2rfqnB25u0lFv5/5ho/xS/TQ8UiPyU2vGh
 NhmQCpeT7RNs1wijQqsweOCM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c27e0399e6e5029;
	Tue, 29 Dec 2026 16:54:21 +0000
X-Mizu-Trace-ID: 9c27e0399e6e5029
X-Migadu-Flow: FLOW_OUT
Message-ID: <c31c9569-0d85-4715-a4e9-03be160f2ae7@linux.dev>
Date: Wed, 30 Dec 2026 00:54:11 +0800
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
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during
 XDP reload
To: Jakub Kicinski <kuba@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261222053801.145181-1-wen.yang@linux.dev>
 <20261228153013.36f2f2ae@kernel.org>
Content-Language: en-US
From: Wen Yang <wen.yang@linux.dev>
In-Reply-To: <20261228153013.36f2f2ae@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 07:30, Jakub Kicinski wrote:
> On Tue, 22 Dec 2026 13:38:01 +0800 wen.yang@linux.dev wrote:
>> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
>> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
>> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
>> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
>> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
>> dwmac4_setr_addr()/dwxgmac2_set_addr().
> 
> Sashiko reports seems to warrant a v2 (or whatever version this is if
> we count previous attempts).

Thanks.

I'll send v2 shortly, addressing the Sashiko findings: DMA IRQ masking
before free_irq, TX quiesce before hrtimer_cancel, and the same ordering 
in __stmmac_relsease().


--
Best wishes,
Wen
