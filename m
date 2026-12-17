Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534776;
	b=EYR6RDSL1XEWSFDCqTqmK37YH6DHuILKYhiPHKOI+RAOQ63rCpkxMmLvpc2TjI2DxFgh
	 4nQ/rpSIMEMNUymSSx0leUpM610CBIQPs3Ja37TLmTy3kL39JCjCzdx4Ae+rha6WqiasK
	 R91l6xefz83oCU6fec/EEvMfLvGxx85z0tZKSB4pA89dvsuYqI0P/ytZLzwPIokz1cVgU
	 dybD8E4nwibN8+9ifoBewUidT8Zy9aY4M41741N1n0dfJBkMZdGHpLxtrE9PCHH8k8Ae/
	 Dlyh09RyaH06eNuht3U1w+Yt9ijDhtTLhcQ3q3hyTbnlIV6uYW3wqagQckvNACvU3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
	b=nFzwJZMh9EVKcjsfZEKWArq88sye3UtXOMnsKLvpjudikU6XpGICrKnyTzAJtM7qHHHA
	 c500TpNFJAd9nOsBeHtJobICRnpedslE2asIA8ErPWbyL0stdHGlyDjuvQGrZwUSsaIn7
	 OccbLOMz8YPBm0TZoEb/SJnF7C66SbW8USjJQLTeUElhIPM/5dtJSIdPH2m56aHw46bRz
	 tRICutKQZ0cAIVx/SKTTJ8ctS0+rhUuz3Cx8UCSWFKbpq120grvlXXjaboHpR7r+9ctNB
	 3nSoqwd3TLYMFIQzlcRKAtjibsyRm85jWGRj5rKRmVpp4NzvqqdAOh9K/pyW+BDXb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E44B606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E44B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so1628310c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534776; x=1798139576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=QqW7NeLHFHnwgIvbROXxrH3iSIAlrAtoDPukF+AfRVt7pNYGYOp/af6925mF5HEN9U
         ooEPWwCrkDxvxjCLKPFWdn/ST7iq9+t7sjC28cbvMpC8EHKIVQO/Ekh072MQsAUCTaJg
         292PM4JZpy/2R/7oEGccmvNhiwR+9rBFz3XNe/c+NRxfGwnzubquvYT+e6KSJ6BDBhW2
         iw/x9KH3GefFequUAwbZ6A0sAyJe0d7HgPbIYEuQDB//GJyigYOFyALW8Y6aZ/Ee4rVG
         KppWEI58Wrjwx2smJp64n8O+WT8ewPL/7NUF6twIZQbZsH1yypoCK+oxEjD0nSWBv+Wd
         csMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534776; x=1798139576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=ENZNbzKDBm/I7P7rY98QCkVtLHIEPjgmfp2N16cGwvl3+eE/pLttJuTLgKQlcEbhX0
         3C8Mq52NryRD7TYw1IswVZwQOV7hOZzliy1MJ0xGv4w40nfvv1jo6zwkYsqiVMyh3lHb
         XP964w26ww1DGezZcNjISy3mMx7wSv/W9Rc5/99r1cXi1y8p7YaErymYjODyYcG3uKKz
         tCoDO/a3z/3tlr8rdx1BLaZV5LlFaVu7lV2SUl12NYNklpEMsX5OqkDmSPLASvdB5/Z3
         iGmowaplOCJuAgZ8o/1QencH/evfB3Ul8NM5jIY1jRWZLSesNjX/TAL6pYxfhMtNm5OL
         5AXg==
X-Forwarded-Encrypted: i=1; AL+hErEf761uCoOboqntllbEOcK9n628KslkHW78tlNscCsC8l5w9EvW4TuWLUAiDplMHCNXoX9LGqZa9jGygLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj3i/8IpLuMIcNcdiczkJiuVAOB3zdTbf5KevW5ujQuqZBClPS
	1ZMVEuT5D5qasSTJqHMEgIhgsvU/FdqmHFUQVR+YLRp1OjzwagfZEl8a
X-Gm-Gg: AZFdTZfw/loosuwG6DoH6wfH6C7IQw/7lyAatOm4O2aeixbDjowaqSRSAugWLVsvVx+
	PUrSq3MOFRYWXhJdIAqasou374lbm59uVPV6MLPQaxxRGMZauNj/kkSkqdBStkGefuI3tAf4zZv
	a+t/7PjjlhhMnk3fBXksY0bZem6baJogPkoRyObXI/460T+0YZh4sKbuiuJA3p9qw0gkcp6NBvb
	Wgue+yxG6cTc67m2kjQuu7lhN7IlmsFWi72OTXgEhtGpOwxCYgoohuIxeFJ/VWz4RhXG51PMQrq
	CDlKx15Ei465EZzrEu4U7RQpCO+LdH+WI7Oa2vjdfbNwk1TXU0s+yiA0FzY4LtMzHLN1/WSDIRc
	LHy9yOK9FxHuJVRmwVbZdsrLyyJCmTSFNBMU+acc6t6lgWHdUmcKx5MoOWwJMsKO2HJLmOk527i
	SC0ljzqyHlFABLMfdMmBsrjP4jPg+EO5haKWlwco8MAwucmqbbR81hRq0rvGg1QNDwTYjMch5Nc
	9wM5RqiCqxq9rrmeJ1q17BkfgtV5J9J7kIwNCZauPBix4QoYBF6zyN5LWUYI1Oy+ozwXeCqymZD
	92zBDxVAh43tLG/Mywx/EYWFnwSFwdG7gc09enkhuvOatHfxl+FyYtZDlGcvW008b1VatA0RuNt
	Er6vqJL7Nl4Bre77SetlDZGvrMYZo7d/v5Q3N2iBUXz0=
X-Received: by 2002:a05:701a:cb9c:10b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1bc0c200d7emr2421855c88.28.1797534775403;
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm19616040c88.1.2026.12.17.11.12.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Message-ID: <0e4fa3b5-34b2-4bcf-b872-8ca2c6a5dcc0@gmail.com>
Date: Thu, 17 Dec 2026 11:12:53 -0800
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
Subject: Re: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police:
 Test policing across reconfiguration
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-10-mohsin.bashr@gmail.com>
 <179751861251.3147.4921095422360279164@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751861251.3147.4921095422360279164@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> [Severity: Medium]
> Will this ksft_eq() give a false failure on drivers that round the
> requested ring size up to a descriptor multiple?
> 
> The cur // 2 fallback ignores any step the hardware needs. Some drivers
> accept a request that isn't aligned, round it up, and return success, so
> the KsftXfailEx path above never runs. For example:
> 
> drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
>      ...
> 	new_rx_count = ALIGN(ring->rx_pending, I40E_REQ_DESCRIPTOR_MULTIPLE);
>      ...
> }
> 
> drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_ringparam() {
>      ...
> 	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
> 	if (new_rx_cnt != ring->rx_pending)
> 		netdev_info(netdev, "Requested Rx descriptor count rounded up to %d\n",
>      ...
> }
> 
> Both multiples are 32.
> 
> Take an XL710 or E810 port with the RX ring set to the maximum of 8160.
> Doubling would go over rx-max, so the test asks for 4080. The driver
> programs 4096 and returns 0. rings_get() then reports 4096, and
> ksft_eq(4096, 4080) fails before any policing traffic is sent. E830 does
> the same thing: its max is 8096, the test asks for 4048, and the driver
> programs 4064.
> 
> In general, any ring size above rx-max / 2 that is an odd multiple of 32
> hits this. The result is a FAIL unrelated to police offload, and the check
> that the policer survives the resize never runs.
> 
> Could the test compare against the size the device reports after the set,
> or pick a new size that is still aligned?
> 
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, RATE_MBIT, "after ring resize")
> 
> [ ... ]
> 

As replied on v1, this follows ring_reconfig.py, which also checks the 
exact ring size it set.

Furthermore, the halving path is only taken when the ring is already 
above half of rx-max. For i40e and ice, the default sizes are powers of 
two, so doubling them stays aligned.
