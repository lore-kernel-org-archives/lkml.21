Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817891;
	b=oqIdb8NSpDP53BJNZB19YGmyEuvAsTAEn5CLO4F5MrW8STDRKy7l5wzHuyJeksUuUfSN
	 qYppl+w0p7IDEOK50hEcf3yhqerMHnjUrO8h3cFmTqsUYTYwn8ligQDd452qVEurRzV2I
	 uzWO/iWqdmmAKlA/DeuM2bb/wL88tsQ11OmT+B2a3o8FJCv2yvtWtFqwa0btnRfPnEA3T
	 37XFPiTJd7hX42tP0QQPoA+1MpFZAEvRDXRhcYU6Ss7KopyEP1OWBWaggR5NDKFOt00ct
	 l12qwfXxjCoMAl+G0+lBwOAmyUO+k4P3O/ed8L3Wyh37D8IFu26AcQAMoA1kaxDIgzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817891;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bKeFXJuAskwzsfCdMo0rFstxvm3m0GwXVHa8/bdA9LA=;
	b=IoQZTmnn6Mj/Sy6AfoR6O34w9fw8foUKcPiY6+EQdqIodr8X2XEgnf319fXIy+seoxiI
	 ltJ4bNRzhbZX1ipWmsUCEfsB7UDlsC3A3AcLtgNXgc00sWf/hEhv5spdOfai0wbUA2CiS
	 yU5xwVxqC2WUq5RJ0qTuYq1enBEdMTwMp4Di9tWLeKN5t0HP3h5NnJJF6QegysnFYhfSD
	 ZoTyY1iZ35ZjqAVa++sfCsKlQWqqI432MlphX9yiTJaYLx1XpaJfT0S7XDlhoU/57RVtz
	 zQp1fWk2g3Htr7P8l3dhHYkhCzgVojaoWgkxlMZgi2qnmttaOWKcEBBDK9R9NIh5Y4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D2606A31A;
	Mon, 21 Dec 2026 01:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1241285|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0465044-0.000433596-0.953062;FP=4897620879613865074|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kSKas4j_1797817877;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kSKas4j_1797817877 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:51:20 +0800
Message-ID: <f4b5a1f4-95c9-4a2f-9ed9-2053087b3518@motor-comm.com>
Date: Mon, 21 Dec 2026 09:51:17 +0800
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
To: tioan <mail@tioan.org>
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
 <64690681-6e6c-4038-be25-f24f563cc0ed@motor-comm.com>
 <mxt4vx9y.d4518312-81c7-4a2b-8c72-0b708fe084e8@tioan.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <mxt4vx9y.d4518312-81c7-4a2b-8c72-0b708fe084e8@tioan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/18/26 23:19, tioan wrote:
> Hi Kyle,
>
> thanks for the quick answer and the details on the hardware.
>
> On 12/18/26 11:56, Kyle Switch wrote:
>> 1. Round up to the nearest multiple of 1024 if the value is not already
>> a multiple of 1024.
> Good, that fixes 1500 and 1508.
>
>> 2. If the value is greater than 9K or less than 2K, return "not supported."
> Please do this check after the rounding: 1518 and 1526 are below 2K
> before it and exactly 2K after it. For the lower bound I would not
> return an error at all but use 2K as the minimum. Otherwise a small MTU
> such as 900 is refused, although a limit of 2K is fine for it.
Okay.
>
>> 3. For the global configuration, the current configuration will
>> overwrite the previous port configuration.
> I see two problems with that:
> - With lan1 at 3000, changing lan2 from 1500 to 1400 sets the limit to
>    2K, and lan1 loses its large frames.
> - dsa_user_change_mtu() calls the CPU port first and the user port after
>    it. With an MTU of 2030 the CPU port needs 2056 (rounded up to 3K), but
>    the user port then writes 2048.
>
> You don't need to read the register back to avoid this. DSA already
> passes the largest MTU of all user ports to the CPU port. mt7530 and
> qca8k also have only one global limit, and their port_change_mtu()
> returns 0 for every port except the CPU port:
>
> 	if (!dsa_is_cpu_port(ds, port))
> 		return 0;
>
> For yt922x that call could then set JUMBO_CTRL, the GMAC global field and
> both SDS watchdog registers to the same rounded value. The limit always
> fits the port with the largest MTU, and there is no per-port state to
> keep.
>
> I have only read the code for this, not tested it. I can test the next
> version on the GL-BE14000.
Okay.
>
> Thanks,
> Mattheus
