Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992085;
	b=fQya52k8qYk9j4lBQE2GlnOC2OolWCXXiR3Wdng9IETHFF/n1kDfOBBo5psmDFrqNUwQ
	 vkBEGbs9MuE27+q23LSTic/J3av6qmyGQnGV2W/IbWU2RykOSW4I8uQdK00q8J5jbvwhb
	 WwT2EBBsw4lhGJSzeCFOT1AtGpMbejmww/RDgDpW+CgtBXOghCd2SHPn75ri4EX9howBz
	 n9YjZZbhot7YX/6BOjhk36/vdf9PY/HXq/ydsy7hXeXPrBInq8kUimg3pe/5Sl8CErnQp
	 VvDIi1BG9RCxfK2wCfrGvwgEj8O66uBGkjhE1wobRmUGCqP2M3v2nQx5aujNP6bhpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
	b=iy3cgRBJJX0JUH8rdJAg9YttINhZ+mvaSarxFDpm53iJorC4fgodAjtfe5+XD46jDvQb
	 kO7ym22ka/zewAffhXbqoExlTWGZ/YJk94K698RzGmnfHkGc/uqYwbtAs62vyn9tmq15I
	 GnHOzdu4N8wspbDP9no8OrESGy8qOX5yyn55MNVwImjGNDJWp235eifVnFc2n9q2qPDqg
	 dcJnkaEcwIQJLthmTtzQoyhASfnTqyr6veDmp2AwltNBY2lE+UiMiRGy6lBHr7iOYNglj
	 jNo61c1Ip5zKZ/TAWZ+Qe9WzLOwGN1j6MuL8musouc6PMmjtv8QDPINZOGLD3WX2K0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZg+0l40;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0464C606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0464C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZg+0l40
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5430f70c827so8915041cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992084; x=1797596884; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
        b=gZg+0l40dWnfBwwF3Uv6YZC8GOnZF0lc4um/DG0wuspzrg2GWV+Nn+zSL9NcMff+LB
         xuIRo3sC3n8yXMxQOQaabb71Tv/CYMWK0rq8vV9lsnp7Z4ReWZJrtUcFoQl1OMlTEU7/
         nD8uYJbVBeGyCtSczh66TLgmpLl2X97coozf2FRkPHx4ck0f5AiKIbtn+FlpyTIpJb+a
         kPxo4kT517bEIWK3Umg4sYxoDZjshNPZzmBIOEppcjvShT4Ik0gRwP0xYvkQFvFBeOJ4
         mTpr5gNriJaUkBD9rhnbQEEvP1YhvHOkTuUCJLEpPrJuoQmB33nUFWKrx/nTFA22vvuA
         dDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992084; x=1797596884;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
        b=0UIvqRqTncDnNpWLHURMau3fjaLyLHi1qdR8d6CUjej4FU7RYvu0o4whgYZlPEb/gU
         PG7zihvjy+DUefXUMaytTExZkDYUxv4WLxTZLMhhplSNSHjAuv9MNLmCi4FSTc9fNzkk
         KkHtOjLulY0+MFLOo8bbfrvJnhrxf9PdQCsCoMimZDhqzylRi+d3ylH/AvLH37XPmuof
         wMPR2043nyM/XqhWkN6bpWu0zusrNYglbSUhgaLwlA3qeAMiYk+T1EC1KF1f6YX8F99q
         uhY9od7NWcbtSIIrf4pMWtrao0tXuNUlA1ddZd7vyihRUs9GQaBxh/zQhqyDlG2Bn4xl
         KdYA==
X-Forwarded-Encrypted: i=1; AL+hErHhw0wDf2iG/qoDwDYgHUSA2bei1Svy/1DWUMpbWmBLvbh6XGPbRRaWywIgXr5sDmZ/Hiha1tFObw/rL3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6omXP8wuqTwQf+MyQ/LSn+Hf+GqfVwg5gDZOOLV9LlZkQLt0f
	MFjS7fowA6n62x/piJrv8aBTsSwWRNe/qsugcmr1PAXGGcUctt7IFWQA
X-Gm-Gg: AZFdTZetaRWp4YBHUeo+gJwiyH4lcrInf76X3ZbOW/Ky8w2uustBmxDtZPpyknPn2j3
	Xpyfk2CnRRd95Qt5o4kcef4k0VG3u1K2jnJYiJG5SvTqs3zPa9x7F0CYelCT6Mey6jixiihztXz
	CkHEetXOcaSvUkC8qygd6DZ49yC46C6zbneu5G1CADtU1kxkavyHptASVEXgSgaUF/L2Rr1VhWa
	n5ohqmHpMJ3S+4eO5hkb7zQSdXknXnXQaP38y7+tV6hN2FnX5i2T+wdry6hPe6cEVUNHWmgoyHq
	G0/Ceo040xiIchqIsUPJ0LMAt/cBMeVRxQcrMK3N6XsCF+CyzRoUl8izLhfsxAo5dWTSsMIzK5O
	ZF7juS5dl9wg8db9CVnVQT/CbKJSTPIeZKLZCXaWaC2suTuNynnuhrxGDTk4DcZRFxfbehY0YGZ
	rn3d5otOJuj6pkfFi2MFtHMKD51iJ2/8BTEzXMWdIJCNVoiLc87+USRHe4aLwIGVqwqxDOaPUin
	JABV33eOIGBYPkSc9ia9iWMivt/W4Irmn/ZuXYDzlgu57J8NWM5KDo9txo4IhGqGct47neSVMWB
	JI4PtO1guz5MajndI+DMuYMrV9fcjWougA==
X-Received: by 2002:a05:622a:1ba8:b0:55d:3201:308f with SMTP id d75a77b69052e-55e990a4487mr43965551cf.9.1796992083924;
        Fri, 11 Dec 2026 04:28:03 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f19e72sm20161046d6.43.2026.12.11.04.28.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:28:03 -0800 (PST)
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
Date: Fri, 11 Dec 2026 07:28:02 -0500
Message-Id: <DNHWJ27LE8HW.3P2D42WC5XEZB@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS
 key and indirection table
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
 <179698941452.3148.17148695991827861403@kernel.org>
In-Reply-To: <179698941452.3148.17148695991827861403@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The ethtool RSS key interface added by this patch reports and
>   accepts a key longer than what the driver programs into the hardware.
>
> --
>
> eth: mpnic: support configuring the RSS key and indirection table
>
> This patch adds ethtool ops to the mpnic driver so the RSS key and
> indirection table can be read and replaced with ethtool -x / -X. Only the
> Toeplitz hash function is accepted. It also makes mpnic_rss_indir_size()
> non-static so the ethtool code can use it.
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/n=
et/ethernet/meta/mpnic/mpnic_ethtool.c
>> new file mode 100644
>> index 0000000000000..a299dd785f128
>> --- /dev/null
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
>
> [ ... ]
>
>> +static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
>> +{
>> +	return MPNIC_RSS_KEY_BYTES;
>> +}
>
> [ ... ]
>
>> +static int mpnic_get_rxfh(struct net_device *netdev,
>> +			  struct ethtool_rxfh_param *rxfh)
>> +{
>> +	struct mpnic_net *mpn =3D netdev_priv(netdev);
>> +	u32 size =3D mpnic_rss_indir_size(mpn->num_rx_queues);
>> +
>> +	rxfh->hfunc =3D ETH_RSS_HASH_TOP;
>> +
>> +	if (rxfh->key)
>> +		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));
>
> [ ... ]
>
>> +static int mpnic_set_rxfh(struct net_device *netdev,
>> +			  struct ethtool_rxfh_param *rxfh,
>> +			  struct netlink_ext_ack *extack)
>> +{
>> +	struct mpnic_net *mpn =3D netdev_priv(netdev);
>> +
>> +	if (rxfh->hfunc !=3D ETH_RSS_HASH_NO_CHANGE &&
>> +	    rxfh->hfunc !=3D ETH_RSS_HASH_TOP) {
>> +		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	if (rxfh->key)
>> +		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));
>
> [Severity: Low]
> Does the key size reported to userspace match what the hardware is
> actually programmed with?
>
> mpnic_get_rxfh_key_size() returns MPNIC_RSS_KEY_BYTES, which is
> MPNIC_RSS_KEY_QWORDS * 8 =3D 56 bytes (448 bits). This memcpy() stores al=
l 56
> user bytes in mpn->rss_key. However, mpnic_rss_write() masks the last qwo=
rd
> before it writes it:
>
> drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_write() {
>     ...
> 	for (int i =3D 0; i < MPNIC_RSS_KEY_QWORDS; i++) {
> 		key =3D get_unaligned_le64(&mpn->rss_key[i * 8]);
> 		if (i =3D=3D MPNIC_RSS_KEY_QWORDS - 1)
> 			key &=3D MPNIC_RSS_KEY_LAST_MASK;
> 		mpnic_wr64(mpd, MPNIC_RSS_KEYS(0, i), key);
> 	}
> }
>
> MPNIC_RSS_KEY_LAST_MASK is CSR_GENMASK(41, 0), so the device receives
> 6 * 64 + 42 =3D 426 key bits. Bits 2-7 of byte 53 and all of bytes 54-55 =
are
> dropped without any error.
>
> mpnic_get_rxfh() returns the cached mpn->rss_key, so after
> ethtool -X <dev> hkey ... the output of ethtool -x includes those bits in
> the active key, even though the hardware never got them.
>
> Hashing itself is not affected. The largest input hashed here is the IPv6
> 4-tuple (36 bytes), and a Toeplitz hash over it reads at most 320 key bit=
s,
> so the dropped bits are never used. The only effect is that the readback
> does not match the device. The later patch "eth: mpnic: support configuri=
ng
> the RSS hash fields" does not change this code.
>
> Could the driver advertise the real key width, mask the cached copy in
> mpnic_set_rxfh() so the readback matches the hardware, or reject keys tha=
t
> set bits in the unsupported range with an extack message?
>

The real key width is 426b, so it won't be divisible by 8b anyway. At
that point, we thought it was easier to just store the 8B aligned size
which makes writing to the hw a bit simpler.

>> +	if (rxfh->indir) {
>> +		for (int i =3D 0; i < rxfh->indir_size; i++)
>> +			mpn->rss_indir[i] =3D rxfh->indir[i];
>> +	}
>
> [ ... ]

