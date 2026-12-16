Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442184;
	b=gioFzYe8Ecsv3z1976YprJ1CVj8L1w5kZrq0vbst1Z4nmfvl3RI2cbug7uIqhLLUFs66
	 rs61aIRJQuiKO50dJglh1SuQfpB+c2LCEcrh1fpDVR4AGEtbGsAq1MsKEjerEkrd5l9rr
	 sgIynUThPVnGZO7RwtbjbOaycVZKcxy7fteIGDIK6m9GBCHVTIviwhrdyf/VvK9rQDgvR
	 CDs3tNU8ysaBQeF0uthopN2UdgNn+mJ/RJzLRisyiVSykt4cDLgHQNdVTRAI1KpK8tINW
	 A5gHoHLkUUukGllxlgGXxaVeLhsZp62OgHnqgpxP9yQOFkOui51sbiVK1my7hdDIYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
	b=K/90TLn5osw3VHkIlpdzbN7032vqEOtJqhsNtIgRp5d1/5jSFcbRPvoklJrNVzy3GgL5
	 tAPKjLg9oFmWKrriXhJDe7P1B4fDtB1TsNolTN4ZdzR5gduOKEOSyl/wIxX3FSEZmVdrQ
	 YlZ7wDYVzXEh1XsTSIXO0+EJ0th1BYIdTCWzeFsUA64gXmHGYPPTAeO+hd/Zgug8PDbgB
	 XqQbUSSXAeRoUTZR0Zz1njf2m8u96NiE5sr8xMKH0REqWHvtCWR8YPnHU5aS6E1uUZDS8
	 22fjOYpBxy74AK5fUKYxE6N1UitZQddZ8kKxjp3xqqVcgCsY5CXtNpI/8QH3MgDikyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIiuW2FJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BF0606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIiuW2FJ
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db8985419so2421009d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442183; cv=none;
        d=google.com; s=arc-20260327;
        b=NbVQWV6BX76Pw9XoAPVL6AWZBzdvVdZCdg9+ysbZMk+AGggSi9bd9Vay8iWbu2OPtj
         MhgH5GA0tUOtIUS7WYqA4bh+ozmG6SLMUWPkcOBHDHyolDUag8xFAc/rQagisI0/ag9F
         y3jvypbSumqmGGRILplTrBusHAqDBTGX7V3tPFkVbXkmPhBt0V7rl9QLEXvKGE1S+GGi
         qU0bDROD16zfIpStOV0Gecke/YkwqT6gqPnNnmOsFxYO+TC4m9ZLhhQtUkJH29VEsj6p
         OpP9aLpLAwj1pGTzqTEy1KPZ4/f+ATkjQlmjiSNeXEcC2IQRVfsx9dRPfBrsj4tsQqFd
         j8OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        fh=oZHc5HQdRHYD6rjQ4XE1btSSBgkRJqxomf8YoTvAsPU=;
        b=qDK01frlnwsa9DMIXjg8emnEKVntbxIjMV+arGY+hykcusqVpIEVsRocLar7ScLT84
         +Oq5TgAdiwPavjdgoOVqzBBzsZPbGEzUQ7GAD3XMjgqgnhRXdAxA1NkMpKsL4ElMcraS
         hIfOUJSk1/W3G+x+H6b/JVP+wxgOl/cXMch7CSnZts4z+a6c4+mpLagFT/RReG3w+BI3
         0VrRDFB/SYcEXI4+bDLOm1Oh4v0wh77+Ims/WLPNB6h0p4FWJJ3PU2TBSaFkUKQhJjuH
         AGvt3Rb3nI0bCWWSsCwRpOFLu9YS4b1cYUMKTWLLal8RkVh1U5Id/BsnjkWmp3c2y/Re
         ui7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442183; x=1798046983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=DIiuW2FJk6DCS7PdmhLh9DS70vmrjgOU0gIuEmavj91n7kxdE/cmlnWOv/5tl0vyDI
         lNn1WTpvnf4t2uZDK8hc/HiupTWNDqTvVShnDcFZfZb+fkmn7skKB5JhF3sMxT879Zi1
         QmiNUGZHbKIY3FMXvbTpt/98jX8ltnllpbdeigk7xFPqa1UmOSKheySd0uDGlvbBu0sK
         uxskKqw7bHmgZHUaRWdFIUXZJAtDpcjztP0ziSQfnefnoTMeJMy7k1WIYuauXmWgUfBz
         b4hv4CX4+Wn8df3Am97ntPl0rI+daWNFWLg4PLZYzmqPW099CCH6L2s7KAGWEIaohSSO
         7CMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442183; x=1798046983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=FfnYTxf3tlfWBhM4X/ziq++jY6M8wCQuKLROEqrMB1VbRjeObTZs5dD1hFx0CzUZEX
         5A3sFP3RlxmfUX8Z7XCrNysYE9wFPQBt2/iG/7yJWHgasQJ7EzZS+M7OkHaENGnoYg9j
         sqG5sppI4Naqf6KinKaKRYE8s8Dpg9z3yyUiXkDm78ZkzOliyz06YzN7ZbbnqDjIv9Pc
         iG3sENHDnOyP26ynALnahI33J2cOE3A+LRo39mFmpGReUaptCDZXr6wO8hLmA9hgQ11u
         MV2CEvRTMn2895KJoiNNFSOHzXGQKT0UacihbYDl6kaJR9VsG/LxfBo/hcQGSfZEw87c
         ArQA==
X-Forwarded-Encrypted: i=1; AL+hErEKsL53F9YkD/8elLuqYIMHCzEmKgr/WTmCVCpcazsobCftwbtO/zpnwdDMGW/bM7z40pytGByWbHf0Xsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2PjmioNGNLkmLWp9aSiHUbJDpxo2JA71fw02UyXsTfowKD21B
	VMuBYSLbdd4L2Eo3CVH2cX6yCDXKPYdnb+qWfTCX/EcaX3L3QJ1+7VfExHCGC1A2ltNXNysg5EG
	ecYe1unl38l6QwJT3P7EvGGwpcVcjNN8=
X-Gm-Gg: AZFdTZf53VDNwvs3B/5njgeL1qW17FaDaLyve7F0lzeEQKyO9zc6d3mWJ7Z6bUO4qa7
	a/YrPJTpSNqlLY2oLcXRuYwKNmusfmV51sz3DB+LfRLPuB770ckeDzJa2ga4lG5w2brPMUfdGvF
	OgC4LQr9izSN3GVF/txe/jDPI9UGuZL3SN4rxJHJIw9+jsDNUNZFsz4fZRtH2ygp+HG3cAcMsbs
	6YbGzBo1uKOgNCCeV/nrmDweP5nMHaUIgqnrl/Mbp7nhkSLrSXsdfW94o+QepJum8/lk8+RAEOT
	pOnc7mU5LKkj7BtUO+4z8i3CFgTtS++uzy3XzWcTZRB946CKa3Xkj9bEP1J3KR6t7ARoOWZJyMw
	i5W4ZA7/oEOD7HvVA4aanaKcVSIVikAgBG6hAdLhOI+nvSFiNgRHZEB3IchE=
X-Received: by 2002:a05:690e:1448:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-680a445d9famr1393572d50.16.1797442182740; Wed, 16 Dec 2026
 09:29:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com> <179740248271.3136.3932309798674942786@kernel.org>
In-Reply-To: <179740248271.3136.3932309798674942786@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:29:29 -0500
X-Gm-Features: Aa3M54qgBXEZSv18-dWgnv9-1Nh2XKY3b761OqHMcxDDfi0L6S62D1mPnACjMe0
Message-ID: <CAMpyy8qSN3Nyy=O8vrA6CPpzRQ9gg-B82SijyPbSiJBc5xoS=Q@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> Could the MT7629 paragraph be dropped or reworded?

Yes: mt7629_data has no offload_version or ppe_num, so no PPE is set up
there and this patch never reaches it. v2 drops the paragraph and names
the SoCs the patch does reach: MT7622, MT7981, MT7986 and MT7988, all
of which MediaTek's SDK driver runs with this cache on.

> Would it make sense to flush with MTK_PPE_MIB_CACHE_CTL_FLUSH and clear
> MTK_PPE_MIB_CACHE_CTL_EN in mtk_ppe_stop(), the same way the FOE cache is
> handled? At least, the cache could be flushed or cleared before it is
> re-enabled in mtk_ppe_start().

Yes. MediaTek's SDK driver never turns this cache off, but with it
running, counts still held in it would outlive a stop, mtk_ppe_start()
would set the enable bit over a cache that is still on, and on unbind it
would stay on over a counter table that is then freed.

Turning the cache off writes it back: switched off at run time,
MIB_CACHE_CTL reads 0x6, bit 2 (MTK_PPE_MIB_CACHE_CTL_FLUSH) set by the
hardware, and then 0. The write-back finishes only while the PPE is
enabled, so v2 clears the enable bit in mtk_ppe_stop() once the PPE is
idle and before it is disabled, and waits for bit 2 to clear. That
leaves mtk_ppe_start() a cache that is off and empty, and no count in
it when unbind frees the counter table.

Tested on MT7986, with every frame engine interface taken down and
brought back up (stop and start with no reset): MIB_CACHE_CTL read 0 on
both PPEs while down, with no timeout, and 0x3 after. Turned off after
the PPE instead, it stayed at 0x6 and the wait timed out on each PPE.
It read 0x3 again after an FE reset too.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com
