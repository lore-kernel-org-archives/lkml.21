Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591418;
	b=rSTooqBKNWtacW1nLwox9/AThY0wFto+lypGRllFU0ayDOL/1THIY95hsSCbXAsgB1er
	 gq2A4qxAEg5UV87b6ZLi4qZJkfHchb1HY4fOw1rrtQB8/PMdvY9EbO05chigrIT+bSB3b
	 JHihKJAj42bc8HEDoZ3qo+PuWxLFZ65xDOI76sj3ujSPTCiSWfa9+uDG7YySYXVvLXpBN
	 Ruif/hCiuSe4TuT0uykKkLrfSL7cNADkKqVvLsbCVQGGchNupWnSIemDS98rPcJ7dpvPJ
	 L1Vmo/OaMOVXtyTMa8+VD69vmlk1USDn1M1DEJRYUb/rSVQtftKvX1vwL4CL2QPGgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591418;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qJYKwlaRmRhzskxCNQl1Wnqms7qCBtn9W64ACE2ZW84=;
	b=f8+nDCQPOx11SpUUpl0X4vBDF7WRrs7MiIFy5oUpydT/h5k6+dQOESvrllcAmP3jb/Qb
	 g8UR1WiSEtgkut3ZARgzwhLklZ60AeDpxvuBfmI/NLammRbECHEAZ2NZACb2B0sijCnwS
	 MaY8Hfzc6sEUGGiXOZXsPuoe6z6ziECsYvM3DjL09VOMHso/nwxKyNcczcPuiccU994Ib
	 Zxm3bQPBEqKHGeooTF6hgLetS+VlXuXnn/9KNsCN1Xbz+Mt6yoZhr1l3eGMpOimTELOl7
	 Qa5PQyiw8J2FG464hoLqwu1B7AkBTsgXVY/31876PkFNYsl+lN04i5UfoUjbqM/J85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2860D606A32D;
	Fri, 18 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2860D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07627706|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0379539-0.00131248-0.960734;FP=13935133530360884241|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kQx.bbB_1797591400;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kQx.bbB_1797591400 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 18:56:44 +0800
Message-ID: <64690681-6e6c-4038-be25-f24f563cc0ed@motor-comm.com>
Date: Fri, 18 Dec 2026 18:56:40 +0800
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
From: Kyle Switch <kyle.switch@motor-comm.com>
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
 <0b17e0b0-343a-4027-95b0-15e9c5d9747d@motor-comm.com>
Content-Language: en-US
In-Reply-To: <0b17e0b0-343a-4027-95b0-15e9c5d9747d@motor-comm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/18/26 17:53, Kyle Switch wrote:
>
> On 12/18/26 11:23, Mattheus Happe wrote:
>> Hi Kyle,
>>
>> thank you for adding the MTU ops in v19. I tried them on a GL.iNet
>> GL-BE14000 (YT9224): the MTU part of this patch (.port_max_mtu,
>> yt922x_dsa_port_change_mtu and the register defines), applied verbatim
>> on top of the older YT922x driver that OpenWrt carries (Linux 6.18.64).
>> I did not test the rest of v19.
>>
>> .port_max_mtu works: lan2 to lan5 and sfp report maxmtu 9190.
>>
>> yt922x_dsa_port_change_mtu() rejects almost every value, though:
>> - It returns -EINVAL unless frame_size is a multiple of 1024 and at
>>    least 2048. For a user port frame_size is mtu + 18, so 1500 (1518) 
>> and
>>    1508 (1526) are both refused. Only 2030, 3054, ... would pass; the 
>> CPU
>>    port (+8) would need 2022, 3046, ..., so the two never agree.
>> - dsa_user_create() calls change_mtu(ETH_DATA_LEN) for every port, so
>>    each boot logs "nonfatal error -22 setting MTU to 1500 on port N" for
>>    all ports, the CPU port included.
>> - "ip link set lan2 mtu 1508" fails with "Invalid argument". That rules
>>    out PPPoE with an MTU of 1500 (RFC 4638), which needs 1508 on the
>>    port.
>>
>> The limit is also shared (JUMBO_CTRL, the GMAC global field), so writing
>> it from one port changes it for all GMAC ports.
>>
>> Could change_mtu behave like yt921x, where the limit stays at the reset
>> default (9216 here, which is what I read back after boot) and the
>> callback only validates the value? If the 1024 granularity is real
>> hardware behaviour, rounding frame_size up and never lowering the shared
>> limit would also work.
>
> Thanks for your review.
>
> 1. you are right, locally, we have already modified the configuration
>
> to support non-1024-integer-multiple values, rounding up as you 
> suggested.
>
> 2. Yes, it is global. Even though the two SDS can be configured
>
> separately, the MAC corresponding to the built-in UTP is global,
>
> so making it unified would be better.
>
>
> In my next commit, if there are any issues, we can continue the 
> discussion.

Let me add one more clarification: as mentioned above, for the 922x driver,

the current hardware does not support per-port configuration (more 
precisely,

it does not support independent configuration for all ports; the MAC 
corresponding

to the SDS can be configured separately).

The modification logic for the next version includes the following:


1. Round up to the nearest multiple of 1024 if the value is not already 
a multiple of 1024.

2. If the value is greater than 9K or less than 2K, return "not supported."

3. For the global configuration, the current configuration will 
overwrite the previous

port configuration. (This takes into account scenarios such as lan1 
being configured

to 3K and lan2 to 2K, where 2K does not need to be configured and the 3K 
setting

can be maintained. However, if the frame size read back is 9K, it is 
impossible to

determine whether 9K is a configured value or the default value.)

What suggestions do you have for the above solution?
>
>> Thanks,
>> Mattheus
