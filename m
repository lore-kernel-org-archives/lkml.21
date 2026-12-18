Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587622;
	b=O951rscVc5rfWKL1fRqmES5UYGMvVI/gtx3Ts/PPesgH9WNhU4H7DjUk61dN8qgc5jsX
	 5eLNxa5Pk6e3Tt8of6Jt9PKW9m9vtL3odFwv9tJAY1JSTn4rLkC/8G/Ij3XrY4iSwMOtj
	 HDTcKTg78IweIQ1PjajlsEgoxKdlc7Kefmn9YdLEixu/gLpgmXTmxhAJn7o9rxVw6t+5N
	 xxL5UE+kpa8/ZALkDFisSCCi4N1AQhKlo3YI7yDoLwjUO5k4SHP+ctKGxEmmDCcKMm/AJ
	 eE/yMMWldHYnanJG8uNE3zyLmZtugl/wW0WMXyAU7IPEQK1K5wvP1zsTsGkC6TEifDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587622;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OKhWVbqqqByrHfgEh99L23pFWj4GP63T5x1lNpD0OwQ=;
	b=yDyOxv08a3QqHjFzsKnRNOKYSJ53IKMMBfURjL1E0wvo78EJ+6fY+CSjb2OxlVCisxF5
	 VOKPptN8IJtyrGEWBPR0JFboTFicxU4qelpViTTmt+is4twdI2tofJwCxjEDjvnqsk2dr
	 Q1aJNWj49+mzbFWcpa+7lanx88ESVag472n7FlMxgdS+uQPwNuJlmiFIjybyeR2gTULFa
	 UM1xIDHpmUYFCG0MC9S6zMfEIsGAtr1D+FpIyMpcxFhrqJXEdX6CSVdPGRch/0kHLDCpN
	 na09yTsfIzuTHRWIiMY/0cel3hJSgq0PS0qiwBIt/jZf8yf357l1iZ/BAbbmS80nJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E0606A32D;
	Fri, 18 Dec 2026 09:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1049071|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00550949-0.0014171-0.993073;FP=14007191364111672345|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kR155UP_1797587605;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kR155UP_1797587605 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 17:53:29 +0800
Message-ID: <0b17e0b0-343a-4027-95b0-15e9c5d9747d@motor-comm.com>
Date: Fri, 18 Dec 2026 17:53:24 +0800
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
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Mattheus Happe <mail@tioan.org>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, david.laight.linux@gmail.com,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, sijia.huang@gl-inet.com,
 robh@kernel.org, willemb@google.com
References: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
 <6dfca8b263e042cf85f444bbbe3c0a13@tioan.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <6dfca8b263e042cf85f444bbbe3c0a13@tioan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/18/26 11:23, Mattheus Happe wrote:
> Hi Kyle,
>
> thank you for adding the MTU ops in v19. I tried them on a GL.iNet
> GL-BE14000 (YT9224): the MTU part of this patch (.port_max_mtu,
> yt922x_dsa_port_change_mtu and the register defines), applied verbatim
> on top of the older YT922x driver that OpenWrt carries (Linux 6.18.64).
> I did not test the rest of v19.
>
> .port_max_mtu works: lan2 to lan5 and sfp report maxmtu 9190.
>
> yt922x_dsa_port_change_mtu() rejects almost every value, though:
> - It returns -EINVAL unless frame_size is a multiple of 1024 and at
>    least 2048. For a user port frame_size is mtu + 18, so 1500 (1518) and
>    1508 (1526) are both refused. Only 2030, 3054, ... would pass; the CPU
>    port (+8) would need 2022, 3046, ..., so the two never agree.
> - dsa_user_create() calls change_mtu(ETH_DATA_LEN) for every port, so
>    each boot logs "nonfatal error -22 setting MTU to 1500 on port N" for
>    all ports, the CPU port included.
> - "ip link set lan2 mtu 1508" fails with "Invalid argument". That rules
>    out PPPoE with an MTU of 1500 (RFC 4638), which needs 1508 on the
>    port.
>
> The limit is also shared (JUMBO_CTRL, the GMAC global field), so writing
> it from one port changes it for all GMAC ports.
>
> Could change_mtu behave like yt921x, where the limit stays at the reset
> default (9216 here, which is what I read back after boot) and the
> callback only validates the value? If the 1024 granularity is real
> hardware behaviour, rounding frame_size up and never lowering the shared
> limit would also work.

Thanks for your review.

1. you are right, locally, we have already modified the configuration

to support non-1024-integer-multiple values, rounding up as you suggested.

2. Yes, it is global. Even though the two SDS can be configured

separately, the MAC corresponding to the built-in UTP is global,

so making it unified would be better.


In my next commit, if there are any issues, we can continue the discussion.

> Thanks,
> Mattheus
