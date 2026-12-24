Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074174;
	b=NUS9/3xbtivThiik0cU8I6gReCOb/keRa0zgVNElxwt3rue7tS/iIvn2izdsR/vtJE6x
	 NRWilqL40ByCqpM0LSTHPQ3KEZadBBCEGNIhjNuR1D+tF1o3t/ED/FBVz16QUb8dMu17V
	 wP6DUnBPIA303vzkt+SfFLOramb4Xva18hqiUVDNH19VqWF6uJLPCZOgwvjX3gZitmH69
	 KXfY+6lsj0yRbULc/4UV8jKbEItlgJl0PO3ylK3pusS90zr7/a8qxMp+M4WHQNsVDbyVW
	 BOe5JvGy4rTbe6OMy199vbM/1V+InIVwAyS5XUzof1AXLMxO55T4jiZ5iNGXQnUVHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074174;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DSldh1laYo/V4DmerDoaJ3/gnLhfcFOeyjxQa5QvbJ0=;
	b=r9P/7o1Jsp+ekTDXooUC+/jhoVJ6dIsfLahdo2OAnx00KrdjseZ3Txdj3EY2lvLmgMVV
	 L3v8kevUvCy0npSXG4dDcV71S9gf0sGNSRDmkCfUQ6YBTf9hek1fG8QHRCvDoU1mxT0PV
	 IGSdeT8TvKzW1OoR23OrAfqVjbZAR8iSr5CwWRssHZE472kRyQ3MfpQdK48empKJFUGlb
	 BV6H3aG9/LfOsj/A3I7rGnA6KT853VbUPjAldx0xaHZ/+t+1F+/EG9ZR2HHZh++If9oot
	 36E7Zq31YaqtLPLYxbQ9D97rc9+21Ygi3G2LlnuB9ptfZYd75zaFjh+UW45Rh77FL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870FA606A31A;
	Thu, 24 Dec 2026 01:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08575848|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0699938-0.00119688-0.928809;FP=6011047754148252752|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kUnFEJn_1798074157;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kUnFEJn_1798074157 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 09:02:42 +0800
Message-ID: <72ee8f91-6d66-4d7f-ad67-08f7dedd9555@motor-comm.com>
Date: Thu, 24 Dec 2026 09:02:36 +0800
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
Subject: Re: [PATCH v20 net-next 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: tioan <mail@tioan.org>, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, mmyangfl@gmail.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com,
 wei.zhang@gl-inet.com, sijia.huang@gl-inet.com, robh@kernel.org,
 willemb@google.com
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-6-kyle.switch@motor-comm.com>
 <mxykhjb1.e6e31a9c-3ffc-45fc-885e-2bd8e86bade4@tioan.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <mxykhjb1.e6e31a9c-3ffc-45fc-885e-2bd8e86bade4@tioan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/22/26 18:34, tioan wrote:
> Hi Kyle,
>
> thanks for v20. I tested the MTU part on a GL-BE14000 (YT9224, CPU port
> on SerDes 1): I copied yt922x_dsa_port_change_mtu(), .port_max_mtu and
> the register defines from this patch into OpenWrt's YT922x driver
> (kernel 6.18.64). I did not test the rest of the series.
>
> It works now:
> - no "nonfatal error" lines at boot any more
> - lan2-lan5 and sfp report maxmtu 9190
> - "ip link set lan2 mtu 1508" succeeds, and 1508 byte packets pass in
>    both directions without fragmentation
> - 2018, the largest MTU the conduit allows on this board, works as well:
>    3000 of 3000 pings between lan3 and another host
>
> One remark: only the limit of the CPU port's own MAC is written. I read
> the registers back after each change (MTU 1500, 1508 and 2018):
>
>    JUMBO_CTRL 0x800, XGMAC0 0x17, XGMAC1 0x10, GMAC_GLOBAL 0x9000ddfc
>
> So JUMBO_CTRL and XGMAC1 are at 2048, while XGMAC0 (sfp) and the GMAC
> field (lan2-lan5) still have their reset value of 9216. That does no
> harm here, but the user ports depend on the reset value, or on what a
> boot loader left there. Writing the same frame size to JUMBO_CTRL, both
> XGMAC watchdog registers and the GMAC field would avoid that.

Yes, I agree with your point. The next release will improve this by

deriving the frame size from the CPU port and applying it across

all physical ports. As things stand, the current code only programs

the CPU port, leaving the remaining ports at their default values—

hence the 9K you saw. Thank you.

> Thanks,
> Mattheus
