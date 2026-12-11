Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991909;
	b=C6kEOUUC3tH0+IyCObq+QeLayGECxiAWgra7JbtdVui59FnUQYNSvNwYxgaGXkSxBOz5
	 OkPEIqaza6WpD6b9j4YhXUap+M3TgU1DGS6/ApW3Itb32IOF1ztjXBLjDxKGrqaUpzSks
	 5GxU7K4E0louNOcJyaAWNq2CiMX9DDAc6JBQi5FVkXjpL/+Q4JDJRhTwG1dTwyO96O0m+
	 Asa/KdGG0Jx/cxavfDJL3q6So/l0JXDbS4DCLI8+ZH3H4VqY8mGrr5e4dbFKD4SO07xX5
	 17Mumzd7tcAmfQkOqXMvQIexDeN3jnLfjDw6Kwc+4Nr6h4kpaEqZeNKp2mu4LrMpySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
	b=2E0dSW21s3VhoCrUyiQKR6ypt/SetuifEyZC6iYj6t2XgWnot1QWw4JlTk2QyTbbAsao
	 hV4x3VDcEMOfOnP+QXmct7vfdMqqBpAyOrxBSGh/BCaR9JL5ghCU1CrhmqKmrUIlOPVFH
	 1pQxNecUBNgAb0bfHDu55r0LjUoYl1eaLYGyZL0fLosQS27+Va/EQWPWcIgmFNQLlvlyY
	 xtWOsmJoG94+AzFWNq0R7kBqcZFZqNsnzy2UrkJ9SdYK1VOwHsATNzminhqBY+LwMTJI1
	 Kztcvh2qI8+w+2UXmtt8XjRRB7f5C+2VSEqT41lG0iSquOixSHhARHosX29UUSRLCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26478606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26478606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9496317b730so108749185a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991908; x=1797596708; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=V6L+Cm5Gnup9gnfY6ajfJk9ak1dy/Bx24mhf1cHyST4vf3lEAvy3p1/f+RpjWEoFB8
         sn3eTAx8jQF0CMDLfug40r7FNSfh4OxXxS9kXTsEbIGEet1+Gf6xXfvrH1EANEwszvMg
         oQ++IYmK47d02ajuRwyMRpRE7+6G5VUqRve/rWVo4zSSp+Ycx/Pwuh1MgvWamymhbO2F
         jNi0U2vCvE9R7TZFDuEEtCPpYqBSU3B2lbCqVWo2QQK0LqiM9aNoVjJ2TK7wBtawfmPX
         Ceeq5ZRGS0Q2bZRyob1KtcWiChkAbj3jolQe2JedF8xvgRSVM+s5DcCGNwwes2yUSCa9
         C8fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991908; x=1797596708;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=S9cMCEb+JpXaA358pG+9DG0rsSZtRpPWe1oNehpI6z0oyswcoNaLGRCrGVz6pOyOB/
         iDK6vC94tvA8Rl/tOqUhYtvV4Y9KbbGu+p6V63GiF6D7o0GArYukqEWeUrup1GmpsbuO
         JcbmbPTrzHbjxRwUMRsxskF6kv3mSbidqVTeue/YxVahjsj4ZC4tp4BxqLTSzQUd7/YU
         VBSt+oo5HEkxYKf8EdFI4ylblG4YaxIiqVp1yVYwOsyjWRgMWDBTyYQN2uR12kTk6n22
         Z0tDAB/JMlEpeF2uF5lScSd8zIpO1g4Pi6iEeRHPwpkIi4oBLk1zWhrwXpRC47Qfbpc0
         X+dA==
X-Forwarded-Encrypted: i=1; AL+hErEiRqUgciFfT845KhDxX5tLs160UgHD990Y3zTJh0dRudQwjfuxNY/4ODYzDVJWNi+x6gYBuFKA6Wq4wYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kCwhYXswGUB6rRyVP5RoDO2KUQ12kVPIHApegXiHNVcONZffi
	0R61con44s9wrAWxpBzuPjXCUG+wNUB1KW7jdY5ygkby2o+uDxqBC1kc
X-Gm-Gg: AZFdTZdNdS1C5b3PmARdQpkk2F7w1ucOABDmiHJgFHHSZck7HHDY0gp6XNdj0YWxedd
	mwFKv+URM5QpW+GdKZF92iKW026lyqagYuQNopoBrepDQkMtulBRJRIstex89TM0AGXTzOXls3q
	TyC96KNqYddWd6Axqcf2W5tLyy5Q3pvCPTvOOygVwnEmjSbxJhXkm6R8M2RvUryRz58qMT9pcFo
	495EK62lWBIV+EFpSCGbz8BuUgH6twcpk1v2TeHn7rZCOx7/isnhIzLAv9WfTNTbSWkiQwWDWZP
	45ytdQ9E+iFObnL/bEvrvgPQNWwyhiBp8k2Wb5Yy2T0jqxwLDeabDCpkjamLZXhS36EiIhwjFbn
	F4yT/JAgM2/46SVtXvZzmFP1ZwKsGlCgEZ25FwYewwuhnCeqMZaCD4V6oi5c07JMJbKNIoecoW2
	9ysr5vLq5Fp+Yk5UjZLBq543RSygW3nTWM3j/IrFOiAcxJ9cXC7v6wQ9YY8xeV9R2ss7Nq+Rg/C
	u3WiM0bzz+OP1doKR/ElLzIfX9tkd8Kqnc2pWDBW3295goVLavT9Oigcl4B8bl6nSCscy1hiGis
	oBEor0QAK9+U/Z4V2XHFCoSxyUa9IQZbHg==
X-Received: by 2002:a05:620a:1729:b0:93e:bcbf:4ad with SMTP id af79cd13be357-94ae6e5ac4amr316029585a.33.1796991907966;
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f6394sm221869285a.39.2026.12.11.04.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 07:25:06 -0500
Message-Id: <DNHWGTD06MPP.TSWQ79XENVBI@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 2/4] eth: mpnic: report per-skb Rx hashes
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
 <179698941267.3148.15430380908599657479@kernel.org>
In-Reply-To: <179698941267.3148.15430380908599657479@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] mpnic_rx_hash() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>   only ever reports PKT_HASH_TYPE_L4 or PKT_HASH_TYPE_NONE.
>
> --
>
> eth: mpnic: report per-skb Rx hashes
>
> This commit turns on NETIF_F_RXHASH for mpnic. It fills in the skb hash
> from the 32b RSS hash in the Rx metadata completion descriptor.
> mpnic_rss_write() builds a bitmap of RCD packet types that are hashed on
> the full 4-tuple, and mpnic_rx_hash() uses it to decide when to report
> PKT_HASH_TYPE_L4.
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/=
ethernet/meta/mpnic/mpnic_txrx.c
>> index 90bb37fab8cad..c5b606e390901 100644
>> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> @@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *=
skb,
>>  	}
>>  }
>> =20
>> +static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
>> +{
>> +	unsigned int pkt_type =3D FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
>> +	struct mpnic_net *mpn =3D netdev_priv(skb->dev);
>> +	enum pkt_hash_types type =3D PKT_HASH_TYPE_NONE;
>> +
>> +	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
>> +		return;
>> +
>> +	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
>> +		type =3D PKT_HASH_TYPE_L4;
>> +
>> +	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);
>
> [Severity: Low]
> When the driver already knows the hash layer, should this also report
> PKT_HASH_TYPE_L3 (and PKT_HASH_TYPE_L2)?
>
> As written, mpnic_rx_hash() only ever picks PKT_HASH_TYPE_L4 or
> PKT_HASH_TYPE_NONE.
>
> mpnic_pkt_hash_opt[] maps the IPV4, IPV6, V6V4 and V6V6 packet types to
> MPNIC_IPV4_HASH_OPT and MPNIC_IPV6_HASH_OPT. mpnic_rss_init() sets both
> of those to an L3 hash:
>
> drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_init() {
>     ...
> 	u32 l3 =3D RXH_IP_SRC | RXH_IP_DST;
>     ...
> 	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] =3D RXH_L2DA;
> 	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] =3D l3;
> 	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] =3D l3;
>     ...
> }
>
> So those frames get PKT_HASH_TYPE_NONE, which skbuff.h describes as
> "Undefined type". The same is true for OTHER frames, which are hashed on
> RXH_L2DA.
>
> The comment above enum pkt_hash_types says "A driver should set the most
> specific hash possible". It only allows a less specific type if the
> driver "can't unambiguously determine" the layer.
>
> mpnic_rss_write() already walks rss_flow_hash[] to build
> rss_l4_hash_mask. Could it build L3 and L2 masks the same way? For
> comparison, fbnic_skb_hash_type() in the fbnic driver reports L4, L3 and
> L2.
>
> skb_set_hash() only checks for type =3D=3D PKT_HASH_TYPE_L4, and mpnic do=
es
> not implement xmo_rx_hash. That means the resulting skb hash fields are
> the same either way. The only effect is that the reported type is less
> specific than it could be.
>
> The later patches in the series don't change mpnic_rx_hash(), so this is
> still the case at the end of the series.
>

The idea is that this is more work than is necessary, considering the
stack distills the type down into l4 or not anyway.

>> +}
>> +
>
> [ ... ]

