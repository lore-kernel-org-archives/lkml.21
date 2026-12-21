Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878468;
	b=YbyD7O7RG9VIHpILA3wlktDsJSkA7yetP+saVdsoP6TZQxEDmu3i9IvXVB3lCrqYBHl3
	 CqgVFLIGMGS3+rNhF4jMxqh5rFd+aqc4VITAkKrlhYeyK9OC0qtHD5z0SHG5lKeKDwYXI
	 TLetMxPHbi2ge7sVOkKc6rty4zocDX68N7pkTViJx759a/JOggqWkKDmUIauehhX6cdhE
	 DCtqT+k5SBfk6Tor5QNKOufY8kyUcIPcPwe7j5CkP8+gnD1k+2mtSsJHer9KF5szVOCf0
	 LTIYkRgDokxp2DQzMvHONR/hHFJVrL2wY/C5i3ArXC8shTUYWrSQlx8z/nPWrAIbibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878468;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1dcesug1dbpylurya/4ZHUJwhW/ynnpRCcWhwes/pLI=;
	b=Qg8D3nng5Wtlzin2ezYv+UP3Bu8ounV/OV08aEjGI5aNzJRpjaRHqvv5pIb0eeZNJn+C
	 kaOeaHKHVk+fKouavLq28vzBLyjzpcOeVLv4CLJ4ywzTbXQLVs/PzBOXwWvAOx6sQxQ6q
	 16LaxZROtBoPoh+xcwtv+EXCipBIko+w4Sp06YOz23HnjxAu3iUZ2/qImNXiC6pxxzmW0
	 CpSprKhu895lyhtT8RnBLLOde+x2ezoCb7Q46/ApEx+NpfCkgFOqnaWnzKJ/HY4GNbweX
	 WXkkRxjddYSQI0j2wPNI1PWHDxA7Z/qIcgwap3Iohev2VGg6glbLEN2gIMSiaQyENDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kunsQOyG;
	arc=none smtp.remote-ip=95.215.58.178
Received: from mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B5B60730F8
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B5B60730F8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kunsQOyG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1lI64ZG3Sre7xCxsIuWigLXjPqdatpg0bJrLf/LufQk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797878464; v=1; x=1798483264;
 b=kunsQOyG1SfygCXcOOmjAPOxNKW8+2jGWHkjknoHkhZEhGxM11SZkitnMWoQ4Cm+/McyKAQ3
 Rg/dXaM3+GFEYLk6LxjceoQh0R7aeZNb2UYNPLTQdjbR4AUmKGnVGVs5J3Ob9Iu2ZtN2A3wLlqM
 mFU1E35L/I//o++48WWc5Tgo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3a9d6701a7c58aa;
	Mon, 21 Dec 2026 18:41:04 +0000
X-Mizu-Trace-ID: e3a9d6701a7c58aa
X-Migadu-Flow: FLOW_OUT
Message-ID: <5103b715-19e7-4746-a9fd-2b242cf9f296@linux.dev>
Date: Tue, 22 Dec 2026 02:40:56 +0800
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
Subject: Re: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Kurt Kanzenbach <kurt@linutronix.de>,
 "Nazle Asmade, Muhammad Nazim Amirul"
 <muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261220194515.141565-1-wen.yang@linux.dev>
 <4b41a35a-adbd-44a0-91af-45807bd401c9@bootlin.com>
Content-Language: en-US
From: Wen Yang <wen.yang@linux.dev>
In-Reply-To: <4b41a35a-adbd-44a0-91af-45807bd401c9@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/21/26 06:17, Maxime Chevallier wrote:
> Hi,
> 
> On 12/20/26 20:45, wen.yang@linux.dev wrote:
>> From: Wen Yang <wen.yang@linux.dev>
>>
>> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
>> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
>> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
>> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
>> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
>> dwmac4_setr_addr()/dwxgmac2_set_addr().
>>
>> Move netif_tx_disable() after NAPI, tx timers and IRQs are stopped,
>> and wait for in-flignt XDP redirects before freeing the rings.
>>
>> Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
>> Signed-off-by: Wen Yang <wen.yang@linux.dev>
> 
> Interestingly, this is the third time someone tries to fix this, hopefully this time
> is the one :)
> 
> Adding Nazim [1] and Kurt [2] in CC, please look at the sashiko reports from the
> previous submissions too, see if this version with synchronize_net() makes the bot
> happy. This looks OK to me.
> 

Hi Maxime,

Thanks for the review and for looping in Kurt and Nazim.

> You're missing the target tree (net) too, and I'm not convinced this is the right
> Fixes tag, Kurt and Nazim had:
> 
> 77711683a504 net: stmmac: ensure tx function is not running in stmmac_xdp_release()
> 

Agreed on the target tree, sorry for missing that. The patch content is
unchanged, I'll resend with the [PATCH net] prefix unless you'd rather
apply it from this thread.

On the Fixes tag, I looked through the history again and I think
ac746c8520d9 is the more accurate one.  My understanding is that
77711683a504 was an incomplete fix for the missing TX quiesce in
stmmac_xdp_release() (it added netif_tx_disable() back, but at the top
of the function).  The regression came from ac746c8520d9, which switched
stmmac_xdp_set_prog() to the new stmmac_xdp_release()/stmmac_xdp_open()
without keeping the netif_tx_disable() that the reload path had in v5.16
(added to stmmac_release() by b270bfe69736 for this same XDP reload
panic).  The bug has been present since v5.17, while a Fixes on
77711683a504 would only cover v6.1+ for stable.

So I'd prefer to keep Fixes: ac746c8520d9, unless I'm missing something.

There are no new sashiko reports or bug reports for this patch so far.
For what it's worth, the synchronize_net() added after
netif_tx_disable() is there for the in-flight ndo_xdp_xmit()/redirect
flush path: stmmac_xdp_xmit() does not check the stopped TX queue, so
netif_tx_disable() alone does not wait for it.

To the netdev-bot questions: found in production stress testing, and 
also verified in this board that the patch fixes the issue.


--
Best wishes,
Wen


