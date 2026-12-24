Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074530;
	b=IQaF8qpuPde1tadsHJjEIfK5U/OPEsnIBjpx1qG1HltZpner/9EwMmDSe3wdWoyDT4F1
	 C5qsQ6+sjvGIxi5otDRayGfoWPMlPKnDby1VFICapLg+W5oW8D7M7gkCRmODfVcsBG5AS
	 qN0XslN2b7+iV5F5y8Vz3n29hoiUqRT2myRnRUIj6bBparWwHtd499un4e5lPUqllu9d3
	 AyQOScjsdx14hOsCry5b5KQpoCNFtOWE25xxS2Yv85CV9b8pneTcvnuTwd4wc3qtsLqse
	 ZszXelDcMoHksbCVzwCMsUP3JiBEdV0lORTDqtL2fo526r7psiA5tAhKknf2ELDNvEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074530;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VmHPNmX8kt3JUVqauWhAj8mrsvbsi8kI/VfKHATWzTI=;
	b=JpQ4VsdryyqvmScm77sEdIL73huWLa2XpIIYIyGYyYYJ4EUbg3vQ4fzSDedjjgy4SuFQ
	 k4dznxqVj4I2t5G2dxl9sPvAs1Nb94we0EtZCF2KongUAN8UNUvyhhbMmVPkeY5w6AODf
	 yQ1Ss8CfNZyw7q09XE8cbtADNBM4ZncgzHjSyR8QGCTX6XFWHO/fzNk1988l5AaTC5qWU
	 ehmSVjevUmdzUQhx37P7YO8++K3E/pSZ7ci5Vhi7awH4La+/x2J8pp9r86mSbCNVd0B9n
	 qwYbwg6krFOlZLHUPhk7w6HBtSj9vi6hbrEwT60ZScy/ZP6wlZzetbwYufdsLOVTdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56B4606A31F;
	Thu, 24 Dec 2026 01:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.4848767|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0143172-0.000994639-0.984688;FP=16857563639113899032|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kUqGfNw_1798074514;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kUqGfNw_1798074514 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 09:08:38 +0800
Message-ID: <d10fa71d-7332-4cdb-bbd4-cd8d4eac430e@motor-comm.com>
Date: Thu, 24 Dec 2026 09:08:34 +0800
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
Subject: Re: [PATCH v20 net-next 0/5] net: dsa: motorcomm: add support yt922x
 driver
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, david.laight.linux@gmail.com,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, sijia.huang@gl-inet.com,
 robh@kernel.org, willemb@google.com, mail@tioan.org
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222110717.4e4f42c5@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <20261222110717.4e4f42c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/23/26 03:07, Jakub Kicinski wrote:
> On Tue, 22 Dec 2026 15:12:46 +0800 Kyle Switch wrote:
>> This patchset mainly adds support for the yt922x series to the dsa driver.
>> Currently, only the yt9224 in the yt922x series is supported, and the
>> corresponding tag handling for yt922x is added.
> ## Form letter - net-next-closed
>
> net-next pull request for v7.5 has already been merged, and therefore
> the net-next tree is closed for new drivers, features, code refactoring
> and optimizations. We are currently accepting bug fixes only.
>
> Please repost when net-next reopens after January 4th.

Thank you the heads-up. In the meantime, the patches will be

submitted for review with an RFC tag.

>
> See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
