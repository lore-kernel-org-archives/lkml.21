Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468221;
	b=TMO/lfIwhlsU7RP9zEMnb9PSt0yTGLDNIvjPkxSMGPhHBqkAZ+81yi4iCdss50+B3htq
	 X7eLxbZBtwcYQQ5DsTxfRodGq/HNXKzi/RryzRwAuiYIqVbZkbztlWRex4/oQA+dqiixT
	 O7r8dZDxpBRhwFdmOUJRCAfZNBGwu8aWUv4ZV8yuKbA6gVW+/TKp3UT2tGneFuVUJghhj
	 Civg0DJHez5CzWPpVaJPs48nSdhXACMyaZNmSsIX7zr2cd1VSOgutC+Js7YY3OUy0HB55
	 Kh7mx4w5nMOuhUIw+7hZ8Qte1N7/GauBpln8Z2QMB3IbbB/WarAzpcy/7armz6rXqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
	b=asGDoKK6D9uLruAXdPN+wpzcOeqrQH2rrtP/cOiJSPT2wFXlpwySnNZrNe6Onbd6jy4t
	 NufuUB0Or2ptp2WtOOSyRvDrNrTZncXNqXH7i000gHZcgYmg4+n3H80e8vdGgIi3BvxlM
	 P1zyH4Pnik3xWnAs91fKcMdEPCFGwS9bhNFfvcNUfe8hP7Yr874fZ0EUdvveshNGZmZky
	 711wvD1G8Li0LRmIMhxTlyHla/HNATDliqAH0TwksiFtp2R6NChof1aj/GMJny6XPRETH
	 07F3os1qLpi/lBhG7v6YUBhCvLbCfuoF4+QU8RMdylvLK4EgMLRPxAoQl/zz20QTBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=f8iNRTKx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36783606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36783606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=f8iNRTKx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so49469305e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798468219; x=1799073019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=f8iNRTKxJRMs0sRXpaeojzY6kr2PUidqXIwWlDABBzcMjDwu5D+KZTNpySpR/vAhzP
         OL34gvFYClXP1su1sEqrj13uepjofFf/vKlxR44aO6IQX1yNygaNNgeJ4jlvKYOwBAYy
         ZZm59jYSuTI679dgCVVV+IbF23kE+KaTSLpcnQXyvT+MyuhQuJ1d+Kyuv7OsU2sluCpI
         ODoSLq3eXhMyCbT6vbRcoCb7T+xGw7/0Vgm6+Q0eom6zIgkNFtcr6gLVrbGTjY6eucg6
         UI2wnh9WTiKCjk95gkHSY5Hv4tdO8IqG/jHg4kBoD6LHQuHd4UySnX+A159o6+fQDgpF
         0koA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468219; x=1799073019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=qlfuXrnfueft4UWM+qIQo6vErpif3JYVS4XWauEfVFkUoSbvLpWmJSxWY0HsJ78M9S
         mwBKwJT8ZOF12YFUN1yDM8yAuz1Gu48qTVp0Jk6wZJtcR+jsGvmQt+nYVDj6PdN6IHdb
         kFiJg/XDujYgsQ+Ak1qhb9ZLVNcjUO6HV38lNrqM2+rvhecNjDhnusglUnc/I8C0r6xi
         hE/xFug7qdsW1Cp1QFM83KR1aMWL832tHHXB4tS8ntlr6D3BFF0Klmj7Qp5XSRiz0efs
         RQWdl88qnhzKXl8Fr3A9wvV9I5U2iC65ll+zP08z5pOZjDlT7iON/u5ABKiF6V0uNTmW
         pJdA==
X-Forwarded-Encrypted: i=1; AL+hErFWYtk/tlMTrn4dGo/jixaquk587+EtVaAkX7rqoMASmWjqOWzoAZT0M9N4GbwD9RaSaAo7W6j1IQ6XXU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/uAjKvU5hBpDoogtdgcp7uwJMt0FIAsOc1BfGwxkUpPZ8ff3N
	ospEQYf0vhJruYITUltE3uDd20lRnIZ++uVJCPi/QGL1Lr4aqvHUKoUnP6Id+GiE9zb9ZsfywQw
	Jg6Vn
X-Gm-Gg: AZFdTZdkLUpETW/jH3Rhke8lf8zdFIV3SVZA+pbU/GTBsowSY3Exz1mEQgrvek0QA4A
	pOiKbVCAXltHeBAPYYymuBsPeKSW3r3I8GRhZO1ngM/ZryIvW0pMAPvym+b7Q5wF2Df0pJMQg3Q
	OL77S4YpXhBPswpQP48pcSPyHF3UE+7jEQRHmHqqe7fsZM/LDmxBAyNR2lM5YAOt1U3C3U/jNsY
	6uUSQph2V4/G4F/1zxuM6GZKV+bwgOyXVPma66BktdAs+wiQkv8/LALlhqXxmVUaDACa3sFqluv
	VfccbaH6YZRumnGYHhdkfpZPLKALZcUUsK/RzYLBm1srVe1v34DZEacGqG0oZz5aMG9+SLFsDwD
	ZLYafm4RJpzIKCeKwdNCLUrkhnVvLPMg+dG+6Sjk12cZcjLVuYXnDlqc+FGUA2AsggINBB2zE09
	TMTYt9s1y0bKvcMz3ucX8jfxcqU5Ep9nKymnG2UEmeqL60YfWIAqp8DqZn8mbhkVxotnMEPHi+q
	uYszgDmLs29126K2ACqTSZMimPGY5BHc6vS1VarNIQ6C+RIGOtwUDInMEo05j+wqhStXezFIZwF
	0mdXHWqls0B8emYnITZijaiQthQupL9bLfxdE4zlWmxipTlgg/jBi/Q=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr343096445e9.13.1798468219524;
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm414332835e9.10.2026.12.28.06.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Message-ID: <dc473b35-f96f-42dc-aa66-f58a16cda055@blackwall.org>
Date: Mon, 28 Dec 2026 16:30:17 +0200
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
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Weiming Shi <bestswngs@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Ido Schimmel <idosch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
References: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:28, Weiming Shi wrote:
> IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
> U16_MAX and store it directly in dev->needed_headroom and
> dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
> tailroom reservation on every locally generated skb, and when
> LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset and leaves skb_network_offset(skb) negative (-65536). In
> neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
> moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
> the link-layer header out of bounds:
> 
>   BUG: unable to handle page fault for address: ffffed1040930001
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:eth_header (net/ethernet/eth.c:86)
>   Call Trace:
>    neigh_resolve_output (net/core/neighbour.c:1632)
>    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
>    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
>    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
>    udp_send_skb (net/ipv4/udp.c:1212)
>    udp_sendmsg (net/ipv4/udp.c:1494)
>    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
>    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception
> 
> Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> encryption encapsulation while rejecting excessive reservations at
> device creation. Found with LLM-assisted review, reproduced on an
> unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> reproducers and tools/testing/selftests/net selftests.
> 
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
> Cc: stable@vger.kernel.org
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
>     skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
>   - Update Fixes tag to commit b9ed315d3c4c
> v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/
> 
>  drivers/net/netkit.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 0753c0b531c6..edc07d646e1e 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -25,6 +25,9 @@
>  #define NETKIT_NUM_RX_QUEUES_REAL 1
>  #define NETKIT_NUM_TX_QUEUES_REAL 1
>  
> +#define NETKIT_HEADROOM_MAX       1024
> +#define NETKIT_TAILROOM_MAX       1024
> +
>  struct netkit {
>  	__cacheline_group_begin(netkit_fastpath);
>  	struct net_device __rcu *peer;
> @@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
>  	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
>  	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
>  	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
> -	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
> -	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
> +	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
> +	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
>  	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3

I think 1024 bytes are more than enough, I don't think we even have a valid use case even beyond 256
at the moment so it should fit all comfortably with plenty of room.

Ido thank you for the nice suggestion, this is indeed much better.

Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
 Nik 
