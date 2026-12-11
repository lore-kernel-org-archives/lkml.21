Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953996;
	b=IQKX7duM4iGS2yDry/X+2xwvgTiF9vxP3gYYzqVlTJ+w1qL9KkRe93adHrwZ0qlifFTA
	 YzycsgpQAJkntTOYe9CNZvzWQR8OOx98mYhphwcEj2S5Kj/w50g6yVHsr49+2l+2GAOkN
	 NYA7OzV4EbcHVMlYm768P5jUxFDBHq9/VnqQkzKTbkOzIAusKE+Tf6puubrwbN3xL48Xc
	 +Y+WLWkDw7qhSNEd6MUp0wFF4pv2aJIA35pdtMGgddTxdVB2aPpfk5n/Y6DyGsetA7Yzu
	 c04BkhOSzqMWvCRZaKeLmfMAwtBktlWMQjE1BfYbRpBpAKOq40vp3IzJaugrl4jmGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
	b=vFqxnYupBlHRSk0dz1L1JdjaIGfv3HyDW7FcsX4K93NwedWN2z6V02hk9o5dybk6rOll
	 L7DE62c+6CtBgVkg/8WR394LgRP+H68PP1Y1zwOAvThqQkyooAxUpZJe2uNpvTQROBmHP
	 MOEVnJrfEOtrxxWlOVgFYHUu+KzqjEure2KkcLaXXMqow/YPVLkLGroriS4n9pHnpbUNF
	 CVPxfN2G9y3OWlnromYWBum0np3meZamuAn3HkdW01nByexPGgXe7/YlfnAHYa27ndlsL
	 5++idJlAwXd5D+k4BbNm3t3LmoNtRJPA0ysElNX4ngxVCn9BnKSx75QiKsya70w14Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+1LONtj;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E312C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E312C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+1LONtj
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so502559eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953995; x=1797558795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
        b=C+1LONtjO8b1MJsTwjtFfDMeEeRlPwAuny3F3PClMY+T2AUKeSvCGgAnMnkoGsJ6ee
         3PrV2t3fQqm8qxnzk+CCm4klaHcurCuVBCYM/cJ1NPEuwAvfNnneMcxYZURA0P+fZhEM
         hQsrDnDWMClAVkphg0K2rEOchrBraDzQc3itspyh9HttIVXEJ9RVlwDGhDjv3Z/Wg0sY
         5qrFxTq5HQ8br4wWWM+Q3pOa2wnwtESZAJQELGlc2LOM1wiTRZ9/KFUDfll6v8fzMSsG
         oMqX3slX6miPiJP/qzIc62H7dPB0Bvtyu5ulnjoo7g8Ly27CMeUhnj6502QFkceamrVZ
         UEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953995; x=1797558795;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
        b=0lO3X7IP88QOrM3JIWJ6euR0T2rfeRYVdDzWcvETb4VWBBOBWLlgyF7q5q1dslvHnn
         26FnAPJD8F6rmxUJFXzOkGyfaquxjPjiqHjycWge3/pwI98vhUEZXUd/NFAWSLBbDOo4
         mG+u0mSTwHbMfS77pkq8sPVk6cQu7HEC8raIP8heFzwG7NK71hQi0BTr2U8M2BQX74DK
         qptNYb5qiFO2wBI2jmF3kr9dXdEOJvLF/Ho35AKaeoTKWhmS+H5+ia1/mpHKiqoTFFvi
         eS3mf1dqsbGbuLypQs4JsQAif9PF5ZPO+em/xfti7sDMM+7uoZonSzTdiYQ+T8qaML4H
         HHFA==
X-Forwarded-Encrypted: i=1; AL+hErFTBcghOPmOxTmIhoxWG7M4NPcqEbAi+SajbSgrFEsNncBgJQWnza1+Qis142+Fc00Dfs42xbfaY+qyyn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtr4q/htRpR8VkDXeWZN8M/YCY0C4OAxRexQ6G/TgFxekt0v4h
	HhoUFr7+Uu7rXzO/02RTrEsNlJyKrlte4HLWxHG8zVAS65i/RX3w/mfQ
X-Gm-Gg: AZFdTZdwlSAaPUMyal1Ic1tiimhQ76dpOvVvlLadCXkvmSkx/8KlSbGuOgoXCBej8La
	+2dgP7RpeG8TT2dWjftmj7EN+K8y2wwgNeTv3wV7c87M5cNpSyFBGNyqYK8W0PcBEF7XYTczywq
	HjihFgmsP4a3Paml7XpT/kiBwSXQCfUc20IHSOPOarXChCz9/fK8nm2gkuBR6261s9U6ofCyWeI
	TB6F/fwXf2zjAXI/GQQhMQNuozrJt8JbQyzO6XERbfB4SGo7F+by58NBpAnM1hbZa5SzBaljfrT
	oX9qJk9XeHtsk96B6vaLZrU1G2ibsqxEXmFV1p1EackQBVjHPFok84ByVhiB83eiMTMaHzoGgdt
	yw8Ii0ODtoj0DpqzGi5MmoGg/JjP1IaJQzgPbM7QDackL+zrJHzcbBCO766aW/zRH54ggu2WT0n
	5xY3FXg5sOYw8yc6OWPzX4SC0MrlGrCr9jJCLtt9mgNq1IeWbwPVLathJjvSFI92Kdd6IxRgEKu
	RRFJgCUolqWoHaZJE8VlKp5husdkt+DW4vX8utNKhHK3k3k8hgqqXL5kF/uSbTnWAKNnJd+/FcD
	8qHEqVLZ0PXdj6p01UGmm93YDcXx1HVcZnSj4cwRA3AJIwv6+cLfXDK9dqTl0NcTv3KmObFcKaC
	WNeCBhMej
X-Received: by 2002:a05:7301:5f0a:b0:387:217d:98d with SMTP id 5a478bee46e88-389e3642b72mr1238890eec.32.1796953994933;
        Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38? ([2620:10d:c090:500::4:183f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm531944eec.5.2026.12.10.17.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Message-ID: <48a27e5a-829a-4a25-ad9c-9da165bbaaeb@gmail.com>
Date: Thu, 10 Dec 2026 17:53:13 -0800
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
Subject: Re: [PATCH net-next v5 5/6] e1000e: add XDP support
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 Matteo Croce <technoboy85@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
 <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 3:34 AM, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Matteo Croce <technoboy85@gmail.com>
>> Sent: Monday, December 7, 2026 10:50 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
>> David S. Miller <davem@davemloft.net>; Eric Dumazet
>> <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
>> <pabeni@redhat.com>; Alexei Starovoitov <ast@kernel.org>; Daniel
>> Borkmann <daniel@iogearbox.net>; Jesper Dangaard Brouer
>> <hawk@kernel.org>; John Fastabend <john.fastabend@gmail.com>; Mohsin
>> Bashir <mohsin.bashr@gmail.com>; Nemo D'ACREMONT
>> <nemo.dacremont@dacremont.xyz>
>> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; intel-wired-
>> lan@lists.osuosl.org; linux-kernel@vger.kernel.org
>> Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
>>
>> Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
>> XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
>> buffers.
>>
>> The XDP program runs on the xdp_buff built by the Rx routine. When an
>> XDP program is attached or detached, the interface is reset, so that the
>> Rx buffers are reallocated with the headroom needed by XDP and mapped
>> bidirectionally.
>>
>> As the hardware is always programmed for 2 KB buffers, with jumbo frames
>> enabled a frame can span multiple buffers, so XDP programs without frags
>> support are only allowed with an MTU up to 1500.
>>
>> The device has a single Tx queue, which is shared with the regular
>> transmit path: XDP_TX frames are placed on it with the Tx queue lock
>> held, and the tail is updated once at the end of the NAPI poll. The
>> buffers are already mapped by the page_pool, and are returned to it on
>> Tx completion, which is skipped for XDP frames when polling with a zero
>> budget, as page_pool APIs can't be used from netpoll.
>>
>> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
>>   2 files changed, 319 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
>> b/drivers/net/ethernet/intel/e1000e/e1000.h
>> index 41c96edf1a9c..b11b0bb38d5e 100644
>> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
>> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
>> @@ -126,18 +126,26 @@ enum e1000_boards {
>>   	board_pch_ptp
>>   };
>>
> 
> ...
> 
>>   static const struct net_device_ops e1000e_netdev_ops = {
>>   	.ndo_open		= e1000e_open,
>>   	.ndo_stop		= e1000e_close,
>> @@ -6593,6 +6893,7 @@ static const struct net_device_ops
>> e1000e_netdev_ops = {
>>   	.ndo_poll_controller	= e1000_netpoll,
>>   #endif
>>   	.ndo_set_features	= e1000_set_features,
>> +	.ndo_bpf		= e1000_xdp,
>>   	.ndo_fix_features	= e1000_fix_features,
>>   	.ndo_features_check	= passthru_features_check,
>>   	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
>> @@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev,
>> const struct pci_device_id *ent)
>>   	netdev->features |= NETIF_F_HIGHDMA;
>>   	netdev->vlan_features |= NETIF_F_HIGHDMA;
>>
>> +	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
>> +			      NETDEV_XDP_ACT_REDIRECT |
>> +			      NETDEV_XDP_ACT_RX_SG);
>> +
> Is NETDEV_XDP_ACT_TX is missing?

I believe NETDEV_XDP_ACT_BASIC already covers XDP_TX.

>>   	/* MTU range: 68 - max_hw_frame_size */
>>   	netdev->min_mtu = ETH_MIN_MTU;
>>   	netdev->max_mtu = adapter->max_hw_frame_size -
>> --
>> 2.56.1
> 

