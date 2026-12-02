Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234084;
	b=EVyMxz0jZpwfN3dbo+litdY4CzvxuGvaU293pP3TtXaJSEbqxi5oH1mEg+bxzhf47BW8
	 t9jaUsM3lSdAV904U5xyGNBVh4LRhT70EEY2ixTe7Wwv0lhCTs9XIm6kciW20IWtTeB/c
	 db9mZ6dFNrW8pDHEa7lvNLIlVAGJXI4ALaBryd7iu784KeMp+5/iuxHxie8Kw2z+Pumw3
	 EXvuAwd8nwj8pLvmrIpZcjrUpuTItGCojlCqTXeHt6x3jZaUOWZuB+YKwXr7WvK680YxK
	 Lfpf/WTicb5zjGHadetzMbgDoG9mW8jnk8Ld2/4yoJeDh2pPH5jtLCjPTu88hT6ERRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uddVSSRcUYfpg5rBx8PmYMsyRinOnDtgs2k2L7s6sxU=;
	b=NuVOxugSa4P6RdyxyiR1iDilTe+4qjtx1JGZGCmx2lA7Qdbg5icvV5WOl3bB7UPcdFBv
	 fbMxH3hBlMt+roiGElBaYZFNE+UHYrJWuItkzQc/cVsiqBzfCdmJ32Iw310KzkGxpP4Hm
	 aSz56Ao4mbF8G1dro+cfY1YnV5NZNoXNv76xllWic7CsSGI5Mg3bCwXeY48UAG4+kQ2tv
	 lQykxEx/0zg3V3BjK/Uvny4mCYld/ndBlagVUPku1jpjQGESKliva55t4L7LHdgPLwTC/
	 uEfqoPBwJTkoBq+4hU/9ro8ho/yDkbIjKJmT+Nw1lacQqfXObOiN3hUuMQ81pusgtrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A1FJ3FBL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQEmhLdT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C09606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C09606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A1FJ3FBL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQEmhLdT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796234083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uddVSSRcUYfpg5rBx8PmYMsyRinOnDtgs2k2L7s6sxU=;
	b=A1FJ3FBLAhU2DWR/cleAjw23MPDE88oA4UaY5W+z6QYidzoD3xBiSkQoazULire4Bbdz0l
	t1z+xen77PmkUnbNjXJ2MJfTQfdSRblxcnh9urqTWXzq/LqDI7+W21ZWfXwLb/fJUbmEQC
	s5Skw8XIRFmNahjNgrTmfxSNPITUBrk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-0VZxGfCFP92D4KerzDleXw-1; Wed, 2 Dec 2026 17:54:40 +0000
X-MC-Unique: 0VZxGfCFP92D4KerzDleXw-1
X-Mimecast-MFC-AGG-ID: 0VZxGfCFP92D4KerzDleXw_1796234079
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e00f3929bso52779f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796234079; x=1796838879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uddVSSRcUYfpg5rBx8PmYMsyRinOnDtgs2k2L7s6sxU=;
        b=rQEmhLdTs9jVrbCvBujTakkZC3lrtejyM8Rgultd7BrODueSpqiyeGe1yTPZtEQhF3
         73D7oNTKrlTVkbSXOMRm7sVtxxgzhAgQkjs6e429nRVZtIyfWL0MYS4b1EV+/V+XU/x6
         Pqk3JgY92Q7qxnKu7wqJX5WwB1WPQI30xNvHgNqYQXi0Qiv4RJIC0jcUXuBQPJH83fd1
         QCWMo24zyoSfu7oFORihAsfwm1eJnew/87k3erkE237n36HlafORn5hldrmDnnq+rrGi
         jPQfMiuBhsLd3ZGFm4QZWaUnVxy5/WL3MgbJPr5HIFG0xB24zArElnI2oht7NW77rSUR
         YcQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234079; x=1796838879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uddVSSRcUYfpg5rBx8PmYMsyRinOnDtgs2k2L7s6sxU=;
        b=lOGo8fXcDhCWCtYgQpfxzi/GiBY5xnpKuz4HiS1F2P43DSuM0ZqqUKfqTc+6GC32tX
         F7z6IOafRSGD+Z/T/eJxOOutfoUFP0E13uBwZSkoToM9IlEoUtS8inlTul9tqX7Yi2fJ
         PzLIZuP/Zc+rosutkQ+mcMcjUzw8EbjgztEfCQ49L9bHQ4Xam6aiFqGW4mG275RAINem
         HdIYwpJloRqnfKTQ06OkWI4cSboADJf4+LL8sAxHtRPKImsdGe0J0hCMJxedsXcBoFz3
         NmBX7iawESn20t0cdFqC3oQram3CQ2SFn+c/zcAq4b/8UyDcvyAiDfi5PH4kD8etM9uW
         +K3g==
X-Forwarded-Encrypted: i=1; AL+hErFVs6FbGXm2WlH8MnADtSc0AiLkhvPFsqJui/KtSKekdPx2pcbdzH9LkKaNpySE9AOp+rJABv2J6Jfw94M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JzTNTsxPD1CXkSRCYlguzKKlm1v+kycMSYVAO0PEHOK0RIZzz
	YMeaCRxc2GBPlKtsefb3hM4aRxnsfb+IAgQvK/kA68aPBkylsTWBEWIUgZdLgCenja6Bve7m30v
	/oj3uNHILPmzzYXf5BP2GtF99cT8XPG49p+R0iL/ABi/ZKaENPtlXNmZlRjXla9ykTA==
X-Gm-Gg: AZFdTZduAXzKrq4c4XqVHoelO8EUtnkUYwVGNegzzHBWTxe4fu7xj4xEiCAER2X8g5h
	O8LLuFg+yV8xGBMtCqDxbx2hRAd1hhDi9m5tQRiYzyfka8pRT5w7LD+Jr88nsioM0txQAhR0iUE
	+S6v837rw9OZXo2SP3ltepJMF6Lep2uSEaFBM1ZJW5nLZD1+7KN+gb2w0TlF/bsuTeniR4gz2S2
	xIzAUKvMvDMSwiKE79Rd+gL5YoEz4CTxkTFEqRp2k9zsxxxDrp6xx8/VdsWsGlZAnjb8+WgF4+b
	C/ZwpDSA0bFgn8bLpCdvk4IYRkrA+4aEzyfl6Mb5922cfvynCI/PVe67HqkqItOE9HJR9B/uLOV
	tV4bRj7D5LX7mDfDbNV1lHIqJYyoQrGIBZibQxjf3OCmG46kJIg5I/Nc51rd1gQ8mw0Jh2AMsl7
	fdU932suWPRzkApqxorlD2/LgP/uLDM432JlSVBVgGA1g=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr822970935e9.3.1796234079351;
        Wed, 02 Dec 2026 09:54:39 -0800 (PST)
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr822970595e9.3.1796234078865;
        Wed, 02 Dec 2026 09:54:38 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm408017655e9.0.2026.12.02.09.54.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:54:38 -0800 (PST)
Message-ID: <677b5e17-01e1-4321-9c24-ad222ebe48bb@redhat.com>
Date: Wed, 2 Dec 2026 18:54:37 +0100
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
Subject: Re: [PATCH net] tcp: fix spurious RST when SYN_RECV race is lost
To: Jiayuan Chen <jiayuan.chen@linux.dev>, xxx@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261125124653.289409-1-jiayuan.chen@linux.dev>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125124653.289409-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 13:46, Jiayuan Chen wrote:
> When the last ACK of 3WHS and the first data packet are processed on
> different cpus, both can find the same req. The winner creates the
> child and adds it to the accept queue. If this makes the accept queue
> full, syn_recv_sock() fails for the loser and tcp_check_req() sends a
> RST when tcp_abort_on_overflow is set. Only after that it finds the
> req was stolen, and the packet is fed to the child.
> 
> The client gets a RST for a connection the server has accepted, and
> the server application can even read the data.
> 
> Drop the req first, and do not send the RST if another cpu already
> took it.
> 
> Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>   net/ipv4/tcp_minisocks.c | 14 +++++++-------
>   1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
> index a05bb02e204c..934012cdac27 100644
> --- a/net/ipv4/tcp_minisocks.c
> +++ b/net/ipv4/tcp_minisocks.c
> @@ -962,6 +962,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
>   	}
>   
>   embryonic_reset:
> +	if (!fastopen) {
> +		if (!inet_csk_reqsk_queue_drop(req->rsk_listener, req)) {
> +			*req_stolen = true;
> +			return NULL;
> +		}
> +		__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
> +	}
>   	if (!(flg & TCP_FLAG_RST)) {
>   		/* Received a bad SYN pkt - for TFO We try not to reset
>   		 * the local connection unless it's really necessary to
> @@ -973,13 +980,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
>   		reqsk_fastopen_remove(sk, req, true);
>   		tcp_reset(sk, skb);
>   	}
> -	if (!fastopen) {
> -		bool unlinked = inet_csk_reqsk_queue_drop(req->rsk_listener, req);
> -
> -		if (unlinked)
> -			__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
> -		*req_stolen = !unlinked;
> -	}
>   	return NULL;
>   }

@Kuniyuki, @Neal: could you please have a look here?

Thanks!

Paolo


