Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051516;
	b=CLmCAKK71osE5/iLqYLJr12Q7f+Q5ADBR0f3rJQ6HiHgxfr2/1EVpFbXscQgfrdOpePt
	 R5UBc1xG+5WQ/HI0AvxqnLxBn1u1QESxpOZsaL7evjOIBrfcitfdxXwBwm2BrMsNYNtVV
	 cG/drn9LxG++w9DK76lL2Mfilpf/H5Zavy0pYKzlVwNUWLl8JU5l6IIybqcEl+7xv2L1R
	 Mq5yX3OoWRozldEyvWp93bD6qHoLSTMwUef5uOsIq5x5IzdxKNwdtEpVsDBrnFTJx92Go
	 3QaDtmnVTIMrO2zsHbB0fGeUI7Aib7cIhXP0LfYuL4Pzy+25yNRlxSaqP0CT69y0Qcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
	b=H1Kl8ICxpdbNn6J8dzjl3nB5xqp8/gZpJOLfPlulQtE5qS/KO3lFE/MGl1Nee6pm0icX
	 ebGBD37b0TJKPhjoencXj5o4mnDUe9qBQqIutk0yaodXOTZbO948YMoOVYYjc7jyHIGo1
	 R/Mg0jYSojzTcPpnZyHXmUx9vacFiqMD6ALXTY9Wcsob36myqoos5VcfONDe2r8z1p8s3
	 q92G8ZbpDV094ogSLj2McqeZAq9qPFF6q1g6UxYYXTiwrfJ2m9SNqN8Ii0L67EUXihonr
	 MW97t/Pqk+NPI3mttgV2rk1G/B+QLS3tOyhsA0vDRlylzAqLL6OQl8pGuhfR8rVXETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=JQhw3ILr;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04AF606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=JQhw3ILr
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48df3912dd2so723927f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796051514; x=1796656314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
        b=JQhw3ILrRtlpPQSrJelecyVPlzx/D2gHlPmqRRKzhEdHODwhqJlmF/t5UDJwL1y+WQ
         feym1lynUhf7N+Zc3oTuwNdhoQAmmULLAsNQQSgeOjjfCWDbSMr0E/bT5gUa1Mk4AXBG
         Ho63ZWiaU4UeUCa6F2iGVeq9/q9nx/WDsooT0A8yXMZ4WgvHXYM5Zuy8db8P9tA7d8Ac
         XiMOdSTs+Ilz5IWLX0MBoiFtnnBednjz7laSj9TaPN5V/aGWgbr/GFNcDu+wvtkt75zq
         uqaazJjSeDIIe7qlKB9bfg0oFSukQmFhfhExq4Jr20SG+dFyEYaxJ3+iiujBVexcmEZR
         DoMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051514; x=1796656314;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
        b=0M4za6gXZKQfahXFF5D+it7wuWUh8bjCFtluKfTB25rdgXpMnJw1XV04fNdfNvSPW4
         CNbejMJwsCcXP2ML7/M9NPUjcVGzZNa5ZILAFiLVBQhWsGpKHbi+oB8Ei4V7VFsB3tJ/
         KzPlvLFvLO9z36fvo+tw8c0OZ6JcT0gvSxONIX3DEE7vTeqcemKr9vEDCptBl/d2QEqT
         +3PaMEOqJ25V/oM2wYXy2A3noPse1JSRfdkwIXMAb9gIfrVoMV8XZbb4jyuTPhw0EzoP
         rE/bhSiEtE4M3RT1py3Kpme501PFi1FTseBJKyBdcWy0wTRi4DtmP3ZbVK51K16KKTz7
         zRYg==
X-Forwarded-Encrypted: i=1; AL+hErHHkxzGxOr3moehb4SBKaqHT/QgcoJQGmSO3/7jWnmdI9qT45MJSARm/BL/d92qGH5o0py/cdVotDFQEsk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tshyNwRaUriICekdpjRSuhjSxcdGB6kibNhsPj+PrGUVcPBzW
	RBywa+bKWOZKw66gneRFJJzbG+UOIHOrP5j1w7QV1oaKzlloERdGMcK+5/AudHHTZIA=
X-Gm-Gg: AZFdTZdN+KSvjIGbPk/op8Oe2Huh31Pim/lGpflXPuG4EmX0XSBlbZJ7OUm38A42zJd
	AhvDIeqZ7NJWol+r+6bsbnwyi4C0yIYYRFgtwy/jIdoD/0463ofHt2zssjPb6+JaTIiwF7pB085
	O1enXc3DlZN+9eamY0+Qv+UHR1cGess9YDFTzz4ip8DH4/Uc8hWBxg008U/bEeVB07Q1svlOdtC
	jUxCzBo+rgeEj+gE7FVO/W3bABSYUBc4yxQ7HzXA73tEcSdKuMNT8pFRqLSRon3w2l04XMMAdBt
	ELSFjVCKi3EhzF78YkOCGpxvJDpdlYwzjnwmptpxucr3h+UzWZPqQg5LSEqWQtYxIGmJvyACm4q
	qBKHoJf9MSqnnZRX7JuQijfxEi1QZRQ2rBsj5rqfc0Slb2V2t9r24SFpg/SUAa1c2wv+j6GxHf7
	bAxM9IWfrmXKxBfEo5gi1tpf8NV3rBaseiQyqvUTVDAVVsPJcyzxgxwp86R7sbXiLQYAfkiBO7x
	XVJu7NHLLvM1axqEoPsLwY4VL+b+G1Lsmm6vs6SyCl3ly15dS4X7ywJ7mojfg/Db7txhRjJDzCU
	3pWzJ5WpIbxyYJxYNSo3wE1QzLAcI/W4hxz15FMwAVr7KRqmkHhh97VsNNnnB5fpLSoLYiOuvmc
	DRNkeuw==
X-Received: by 2002:a05:600c:154c:b0:4ad:5ec2:d3b3 with SMTP id 5b1f17b1804b1-4bb887f43d8mr654577105e9.1.1796051513701;
        Mon, 30 Nov 2026 07:11:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm67217317f8f.20.2026.11.30.07.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:11:53 -0800 (PST)
Message-ID: <32381389-f6ae-4a1e-b3ed-bcc445430a5a@6wind.com>
Date: Mon, 30 Nov 2026 16:11:52 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH net] vrf: pull the full IPv4 header on xmit
To: Xiang Mei <xmei5@asu.edu>, David Ahern <dsahern@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, co+bfd69dd4e073f1e9@bugs.sh
References: <20261129013404.3192386-1-xmei5@asu.edu>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261129013404.3192386-1-xmei5@asu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 29/11/2026 à 02:34, Xiang Mei a écrit :> A frame sent on a VRF device with
AF_PACKET carries an IPv4 header
> written by the user.  vrf_process_v4_outbound() makes sure the first 20
> bytes are there, but never checks that the packet is as long as the
> header says it is (ihl * 4).
> 
> With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
> bytes from the front of the packet.  If the packet is shorter than that,
> skb->len wraps around to ~4G and ESP walks off the end of the
> scatterlist.  An unprivileged user can do this inside a user + net
> namespace:
> 
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
>   Call Trace:
>    crypto_authenc_encrypt (crypto/authenc.c:201)
>    crypto_aead_encrypt (crypto/aead.c:91)
>    esp_output_tail (net/ipv4/esp4.c:600)
>    esp_output (net/ipv4/esp4.c:675)
>    xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:597)
>    xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
>    __xfrm4_output (net/ipv4/xfrm4_output.c:28)
>    xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:33)
>    vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
>    vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
>    dev_hard_start_xmit (net/core/dev.c:4084)
>    __dev_queue_xmit (net/core/dev.c:5101)
>    packet_xmit (net/packet/af_packet.c:274)
>    packet_sendmsg (net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Drop the frame unless all ihl * 4 header bytes are present, the same
> check ip_rcv_core() does for received packets.
ip_rcv_core() also rejects a header with ihl < 5. It would be nice to add the
same check here to ensure the IP header validity.

> 
> Cc: stable@vger.kernel.org
> Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
> Reported-by: co+bfd69dd4e073f1e9@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vrf.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f80..9453c26aca97 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -496,7 +496,8 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
>  	struct net *net = dev_net(vrf_dev);
>  	struct rtable *rt;
>  
> -	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
> +	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)) ||
> +	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
>  		goto err;
>  
>  	ip4h = ip_hdr(skb);

