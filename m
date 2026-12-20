Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757955;
	b=IuuhGu042OC0g5n6UiOBIQEZL/Hc1DtXr8XMR97/xkLuFJXbx66LjJDZmBTsHpf+ohQg
	 RKlPDLoLVD73i5V4tz3BFPMClPbzEpc70DbrhbJu0Akm8Mii03gj6HXiLlv5hHiMtn3Ga
	 xmX6kufyE+q6zoWcqnPB1Qq1KLV8NVExiKl1I2vBkCKnWZ8+XLT9dow+yJjfxBhfHYi5K
	 +eMP5RjqXz8USalup+yDBxPgetcAoANHjBdeCb4NekhBtf7dmrF23SPDChGbobF6uWynK
	 zv3HqgwFIpgUdwHGXgAg5GNQVPXcA+pxYtYD+A7Na8m/p6Ix1WVc/OWnKnr27bM41Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757955;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
	b=WqEG1oRCawGd3o7JA6QJa6sNP0S0MP1S4uXeQOb5e4RrwlcaaDheW3mg5Jtj8iSdVoZR
	 q3dbUC3vWzmN0WFaCH0145jIEl/N+n8E6pcxMR4RLx5B5WKqQGfeF+uN1MeX97Xhu2Hia
	 GVhRvVoJos704j/N7PSxmw+KYmkX+PZ0s+kRZ+P1iHX9m4SlA/7mVbjjfBm4+ALBWnAKJ
	 6swFZ2cU6MpOHmOrUovQO+wa+STDsllI6BFM8eQ6GOMOEA8b/vBW/tWFPf8GNk60R9bP2
	 GKjkQAGC5WL/nK3gOfmSPVkayMcbgfOzdgAsqAr7XDruuyQ4ZNyhdEnu+paJ5PLyVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cT6d0ZiU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="kntE/fwF";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EC8606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cT6d0ZiU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kntE/fwF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797757954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
	b=cT6d0ZiUFq8htIGBhwuPcStZto7PJOKsUP2QoY3sN6PChdYrQ7jQB7rQUtN5q5gBSImKDZ
	EpCTf3kFsmc0NJPAv/glBU2k+3xu1a6WZnnN/SxX6sIl+ZL+gMnKYL3ic4dl8pvxhL8xK4
	owu5OcpRyUjSG6WPR7FgVKarySmLdNY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-ysAFm45bMrmGGtpKJWzHbQ-1; Sun, 20 Dec 2026 09:12:31 +0000
X-MC-Unique: ysAFm45bMrmGGtpKJWzHbQ-1
X-Mimecast-MFC-AGG-ID: ysAFm45bMrmGGtpKJWzHbQ_1797757950
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ef11d3747bso372718f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797757950; x=1798362750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
        b=kntE/fwFZ0dcu2iUcaY6jOfRqi3EhhkFJmClOEuS5zs917s8yX4ew2JZviQAU2p3LT
         ltklCnrm8XnIr83DJQwN/ynK2D9jUGhdyUGXMXTd37+WK3lm/IBSxqg9EnuumVYaWpa/
         5Ow0Jue9owIcMPPEmab3QMHmuaR6WHYaO0LlAVMnA+XFnZjhC+Nmt6WtQGtqgfgpNfEb
         B1SUdv/1uTTdbn+DtORe6VHeYW1gQ7EYKZEP6dnVw+6yyZNkBy2I9goSCdb2SLPO9W9U
         36eaBUGlN3pP7Zryo/lHo7cqJNW8uZbMQi/kiWvQ+jS8/CZusKOxcCx8qiRllFfr8ewb
         gmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757950; x=1798362750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
        b=oKZ+JdVB7CQyZwQuT/bgHLbNc7djJbR4PWUDat8Em4JH9daZ11RA4ePiimU+uH9VyJ
         07ZZOyo1+2RFbyC3sYlD+qd2qt3qCUBX4iN6mWQvDrhtPo8fe6D42DHhOctrpurhRQt7
         Xmlfp+097pL0ZxVpP+Sci2Na0oOVugAWJzywZo+c6vyoAwswqjgDobrGfXBtVBkxXSl5
         1E7TIo8b5HJTAD8XRPT+oM+Jw5JyWCms8dBt8W3HsSfoM07Rkgx+e0gKy+jB4S1HftMN
         laX6xl2X7LiiIXTP6EHxrqk6VzEksNUa3tAuehFTiJEyXNurZ4fTpp034vtk81upzxvT
         Gg8w==
X-Forwarded-Encrypted: i=1; AL+hErEuPc2bEARrFOMan1g5UHN2NzYsN1+K2Ghj2XTMVwfEe1ullb22jaSHoRwaG987fSDbJShmRA3C36eUwmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPBydaafBfVXy/NrNoHBrZaompcmdTrbUSLVmgO+0b/M4H2pJ
	6jzNnhiCTIbFO4U/PgmhxYN/RQrsbkGv5UyOtrqiFvzbMvVPBqlP4HEdo6jUCEo6qilfOaNNxyg
	oouTRmalhOIK6kUMMnXqtXG4TsOL34ruD7WD5RPjx6kLD7v8BeHHYfD4OjuSNYiHKgA==
X-Gm-Gg: AZFdTZeSNfsho7kwc8LZPihOkrxKVV3+4+CC2VqchlpoK1OepyU1iDOmEssOsXpYEfM
	pErgFZf97/pFrMPjnBcO7Gvz63KdvDuRDPWVedxJ+gKt9hzls6WR6wxq3DoH9vnm8pV7Y+GW7uA
	fAiaPWlWNWQ4VZL6muWQOj19y9P1j2p8r5c6wC6D19vjduAPJjGaAsRZnIIXxVAKC22LJCLdSU3
	2dYYB5suoVT8NCoPlFr3oh274X55SZFHBxEsDfdJ1GC6hi9iMZ4rV4THglowvo19hma00pfurlr
	0UzDpMuTPTrekxV+w32ykLyVii5gkrXhiLbPFi4mafyZMN4OSw8KmeG9GbC4cYsPG0p2t7R8KGV
	VuouY8qOT26izJQFhSuZahVH6ndqRB3/gm5nU9rSBQSpJu6B4jkW5Gvxg4CeOHRf/k8mNkXQ2dC
	FENoMiT61eLCL+3K/5Uu1O8DlM7/2pwt8PLUepmUl9TrshMjOv+J0hMHA=
X-Received: by 2002:a05:600c:46ce:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdb273405bmr66080155e9.3.1797757950276;
        Sun, 20 Dec 2026 01:12:30 -0800 (PST)
X-Received: by 2002:a05:600c:46ce:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdb273405bmr66079675e9.3.1797757949872;
        Sun, 20 Dec 2026 01:12:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm126497085e9.11.2026.12.20.01.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:12:28 -0800 (PST)
Message-ID: <d34ada91-f96b-47e5-9513-d92933b41d18@redhat.com>
Date: Sun, 20 Dec 2026 10:12:27 +0100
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
Subject: Re: [PATCH net-next 1/5] net: add dev_scrub_upper_xnet() helper
To: Zhenchen Wang <zhenchenwang@foxmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 andrew+netdev@lunn.ch, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
 <tencent_C40532DD94BF73342ED820879C326A26A606@qq.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <tencent_C40532DD94BF73342ED820879C326A26A606@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:11, Zhenchen Wang wrote:
> A tool-assisted review found that VLAN, macvlan and ipvlan pass an
> skb to an upper device in another network namespace without scrubbing
> it; in UML, an nftables rule in the receiving namespace matched a
> mark set by tc on the lower device.
> 
> Add dev_scrub_upper_xnet() to scrub the skb before skb->dev changes
> to the upper device. When the namespaces differ, it calls
> skb_scrub_packet(skb, true) and clears skb->priority, matching
> ____dev_forward_skb().
> 
> The receive path can resume at another_round in
> __netif_receive_skb_core() after the software timestamp check, so
> the helper keeps skb->tstamp. It also keeps skb->pkt_type for the
> VLAN PACKET_OTHERHOST check.
> 
> Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>
> 
> ---
>   include/linux/netdevice.h | 26 ++++++++++++++++++++++++++
>   1 file changed, 26 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index d2d1371abe31..40b4b0427bd5 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -4545,6 +4545,32 @@ static __always_inline int ____dev_forward_skb(struct net_device *dev,
>   	return 0;
>   }
>   
> +/**
> + * dev_scrub_upper_xnet - scrub an skb before delivery to an upper device
> + * @upper: destination device
> + * @skb: packet received on the lower device
> + *
> + * Call before changing skb->dev to @upper. If the devices are in
> + * different network namespaces, scrub the skb and clear its priority.
> + * Preserve the packet type and software receive timestamp.
> + */
> +static inline void dev_scrub_upper_xnet(const struct net_device *upper,
> +					struct sk_buff *skb)
> +{
> +	ktime_t tstamp;
> +	u8 pkt_type;
> +
> +	if (net_eq(dev_net(upper), dev_net(skb->dev)))
> +		return;
> +
> +	pkt_type = skb->pkt_type;
> +	tstamp = skb->tstamp;
> +	skb_scrub_packet(skb, true);
> +	skb->pkt_type = pkt_type;
> +	skb->tstamp = tstamp;
> +	skb->priority = 0;

This can potentially causes regressions to existing setup; I clear
justification (relevant use-case) would help.

AFAICS every caller sets skb->dev to upper, such assignement should
be moved here.

I'm not good at picking names, but this is rx path only so possibly
some variation of __skb_tunnel_rx() would be a better name.

/P
