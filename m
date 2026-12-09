Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813320;
	b=Us6Q9XDJOSGlJcE/UpIyyaxWXSvWoQyYbig6STYBa+9KqaXIvN9MzUoR8N+T9i8B/DW2
	 +yaz73mYDRiA5uvTYYbt8JuiXiB0zCRLhULikuq7r5FotVIDym68Uw7lL7WQl+Tllt2m+
	 BB1rXS6t+MB8q+aROuofZP0RZdu1P42Hzgtha7l9vg4zMEYOd5Zg+U6pB926ZhMvmkiDN
	 SxHXqp+3Fys5sloPxhDdaLrSCkRToZaIYP1zB9+ro3yBS6JGacLTiNKafqwrrMuuvuI+z
	 WGTDh/3v+7SBtlbDy3C86XfwVtPcQnxTUQCuBDXlSEtbLW6mKszfZLnb2zcix4HIpSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813320;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
	b=hCJ/VzKrVZQWU9ImS9G1vw5z3uZyZODxZvbUb+NJ1//2zYOKVEK/4WoD9Z9VATiWvFPc
	 59Sa8rooJ7CyyLsDTW6wDdBhtE0oPiJ1FxLS+hMLbv9HDiBXQSB2JblPE9QcZUSQ2P979
	 lMzcrqhsTIWnJeKI/vMXeixgUgiwBt/MdY3E4O19bNq1u4mzNbQVrylnf5qclHR96CPs7
	 +bth3np2jAqvBBivpwbl+1DxE0tVw13H3gp/JR9bvdN/D6lwiEd/2ET8b/WNEFdiNBg9a
	 M0rdN2jYOTj4MQqmayxkshP3Aa3WzrMl+yi2ZSZZcEVoiyQ2C/kO+SGgse46A2UXu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aMXA+Vfs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cOEx8ozk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720BB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aMXA+Vfs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cOEx8ozk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
	b=aMXA+VfsmJM+LQsx5FF+LYp9W5t6KWc62n3Xhyz41QO0OLQbLBgGPrn13rRtBVotqSD2sj
	D90Bvt5frvU8kS8pU7x/qUMolx6Sv/O0yD80fFcaFNBkIS9FGGDXNVto/nH95tGXFjN6CL
	JmsDbSo727xtYAtugKOrdzbFdEr9zek=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-216-Kx_RhaefN2yQUNSdmNRTAQ-1; Wed, 9 Dec 2026 10:48:37 +0000
X-MC-Unique: Kx_RhaefN2yQUNSdmNRTAQ-1
X-Mimecast-MFC-AGG-ID: Kx_RhaefN2yQUNSdmNRTAQ_1796813316
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so6014595e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796813316; x=1797418116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
        b=cOEx8ozka6Ye3O+5kIiWZxo+7IYWStGOKc+IVkq3e3wPufLV7Ce3J1ecPyINBMIk6I
         gtSOSVpJPjPDoIn75txrp6Pgjx+LNRpxuh+sHAuVsgBhaXACT1ITUCsos7zuicgBMjT6
         ukOFKKbOHsoUW0qRtK8PUStdNNHuhj9Jf2zcT5GjhHr3jaeiTdxSUHPqzWye69/Rxidr
         G2I2NMypHPQYXc64f0m1BJDvCPnZZx2WqV1vjgmTfmV3a3wUf/bJu4+2u1ssV+nOO2qE
         SSFn7N17IKygIjcbxRiU1t4rs1cnOHUItASOpMjVJBeNWpRIcqxjbB1XKXb5opQfisuD
         FHmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813316; x=1797418116;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
        b=x+eZvZud+sGgDhrUOUmO7e8A2wtAeL8AmnR9nbN6Omteq8Htx/JWj3Cqhtst/Hqwx5
         kpM56lqRss2HB6OCxRBl8JcivqOHj/twxL6Q/7SpPc0agEfDVDoJFUh9mkRA3mJPXKEP
         J8gus29bZF5MlPx8gOi6uEIJ8qo0Ugd/KfcRKKtMMQN77nRgLgHceSwiupWBsD/hj6Qy
         h1EUwDX7ja9PlLQVF+BfnjRlc6poBQp34WSpilgeT5zm1EnVax8dtKTrk5dCVJGIONq6
         CSJKLmYhf1mdpldEaKMUR46k2R9GFbOIrz7NQI85HHsSfeZ1qhjZtvateD2nWAw0Q+6J
         WDPQ==
X-Forwarded-Encrypted: i=1; AL+hErF7o/tVPgSCRHMjCkmrjoPk/C13HuBa9H3qoRIeE0KnYNmfALSdHgeLX37jI7jz92rV9AXUJsMfr8QeTMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wrIPWMACet5/S+ykCzGBR1BvgdcPmyn5BEa+yBlCFkoZhPqqe
	BfM32CrC1i8RDZyZDFYZlJki+yvsS4twb9WCEfcnRVNu5yR/RwfklaarDpdcj7kOLaWZefX/MwY
	/84McQ22FRTOBBNUPkhIdA9jqsbAXBnKX/Cp6ZZ6M/B6s0cdrS0fVDGnhggvcLmGBVA==
X-Gm-Gg: AZFdTZcjLB+vhEWikWOFEvFPg9YNv/8RhykQlYksq64gEYuu5UJ4/u9R6qblv1k99VI
	BXy57jJyGAcG7zdx5K4DqGFXQphpJof6VqBpuIKTz7ueuUhER9MxJXOdG/RvlV5ocxakJ3pnCWZ
	JmHHsfvrnIjDP264qC0HI0Zu9WuVyHA9A2cN7/dYtKmNGcXC3XZI4S/F9pjKUFP5H6qa+mo4caM
	kO2MlF1aMigYPX899TlCU7XbmOGCnSXunbAtChwSEeEbO23HoHGFM1EyY5gengHeUmQHsq6ideL
	Y2iymwuLDqJWEUM0Eyn63lkTSTGDt2nt3giKp9EkxYYO2IY/MJoBjK9S6Eivns6WunJcYkQL6Oh
	Bio9yMqRWl1C9968btm2KXPKpr2abEHpPxmKqVXc2WTcByxnArfTYNeM3XyjnGAC3Dyn56gvlkF
	xCVvsdgwPiFFzR6sQHhVxcS2/lzr9uxWe5+oWbXDeOomE=
X-Received: by 2002:a05:600c:a49:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bc0ed410eemr42838225e9.20.1796813315584;
        Wed, 09 Dec 2026 02:48:35 -0800 (PST)
X-Received: by 2002:a05:600c:a49:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bc0ed410eemr42837805e9.20.1796813315178;
        Wed, 09 Dec 2026 02:48:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm23094675e9.14.2026.12.09.02.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:48:34 -0800 (PST)
Message-ID: <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
Date: Wed, 9 Dec 2026 11:48:33 +0100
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
Subject: Re: [PATCH net-next v5 2/3] amt: bound the source-state work of one
 Membership Update
To: Omar Ramadan <omar@blockcast.net>, Taehee Yoo <ap420073@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
References: <20261130095059.1301582-1-omar@blockcast.net>
 <20261130095059.1301582-3-omar@blockcast.net>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130095059.1301582-3-omar@blockcast.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 10:50, Omar Ramadan wrote:
> The relay applies every group record in a Membership Update under
> tunnel->lock in softirq, and ip_mc_may_pull() is the only bound on how
> many records it applies.  Each record walks its group's hash buckets and
> sources several times, so a report that names the same full group in
> many short records costs far more than one that refreshes the whole
> tunnel.  At the current defaults a 1.5 KB Update of about 180 empty
> records against one group already walks the group's 256 buckets some
> nine hundred times.
> 
> Charge each record for the passes the mode handlers and
> amt_cleanup_srcs() make over its group and for its per-source lookups,
> and stop applying records once the total exceeds twice what refreshing
> every group the tunnel may hold, with every source, would cost. A report
> that refreshes the tunnel's whole state uses half the budget; one that
> exceeds it is truncated, as a lost report would be, and the next
> periodic report restores the state. A record for a group the tunnel has
> no room for does no walk of the group and is charged only for the lookup
> that found no group, at most max_groups chain entries. Records the relay
> refuses therefore cannot use up the budget and truncate the same records
> from every report, and a report of them cannot repeat that lookup
> thousands of times uncharged.
> 
> Found by review (Sashiko, on the limits patch), not seen at runtime. A
> gateway that completes the Request and Query exchange can send such an
> Update, so the cost is reachable from the network.
> 
> Assisted-by: LLM
> Signed-off-by: Omar Ramadan <omar@blockcast.net>
> ---
>   drivers/net/amt.c | 70 +++++++++++++++++++++++++++++++++++++++++++++++
>   include/net/amt.h | 10 +++++++
>   2 files changed, 80 insertions(+)
> 
> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 79d68bcc7..125db76e0 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c
> @@ -2157,6 +2157,30 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
>   		amt_del_group(amt, gnode);
>   }
>   
> +/* The source-state work one group record can cause: AMT_REC_WALKS passes
> + * over the group's buckets and sources, which add_srcs may grow by nsrcs,
> + * plus AMT_REC_LOOKUPS hash lookups per record source.
> + */
> +static u64 amt_rec_cost(const struct amt_dev *amt, u32 nr_sources, u16 nsrcs)
> +{
> +	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
> +	       (u64)AMT_REC_LOOKUPS * nsrcs;
> +}
> +
> +/* The most work one Membership Update may cause: twice what refreshing
> + * every group the tunnel may hold, with every source, costs.  The packet
> + * length used to be the only bound, and a report that names one full
> + * group many times costs far more than one that refreshes the whole
> + * tunnel.
> + */
> +static u64 amt_report_budget(const struct amt_dev *amt)
> +{
> +	return 2 * ((u64)AMT_REC_WALKS *
> +		    ((u64)amt->max_groups * amt->hash_buckets +
> +		     2 * amt->max_sources) +
> +		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
> +}
> +
>   static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   				      struct amt_tunnel_list *tunnel)
>   {
> @@ -2167,8 +2191,10 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   	union amt_addr group, host;
>   	struct igmpv3_grec *grec;
>   	__be32 saddr;
> +	u64 budget = amt_report_budget(amt), work = 0;

Minor nit: respect the reverse christmas tree order above.

>   	u16 nsrcs;
>   	u16 ngrec;
> +	bool full;
>   	int i;
>   
>   	saddr = ip_hdr(skb)->saddr;
> @@ -2194,6 +2220,27 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   		memset(&host, 0, sizeof(union amt_addr));
>   		host.ip4 = saddr;
>   		gnode = amt_lookup_group(tunnel, &group, &host, false);
> +		/* A record for a group the tunnel has no room for does no
> +		 * walk of the group, so it is charged only for the lookup
> +		 * above, which visits at most max_groups entries of a
> +		 * chain.  Charging it a walk would let a host joined to more
> +		 * than max_groups groups lose the same tail records from
> +		 * every report; charging it nothing would let one report of
> +		 * such records, all naming one group, repeat that lookup
> +		 * thousands of times.
> +		 */
> +		full = !gnode && tunnel->nr_groups >= amt->max_groups;
> +		work += full ? amt->max_groups :
> +			       amt_rec_cost(amt, gnode ? gnode->nr_sources : 0,
> +					    nsrcs);

This is duplicated verbatim a few lines below. Please move to a shared
helper and shrink the comment to human readable size.

/P


