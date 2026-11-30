Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024181;
	b=p75H4yH+tUgfod0cGKnPchmvUBLAISgoj5wjdlYt3SzrrX94vecUch1k3ZMrolNreNRH
	 rbPZNyFsD5FD+8+nV/xlLTS0kofm0abj0fmA8UJMlRE0Tkrk5+ZROODaLyHw5XHFY0/x5
	 kTwQgMjRF3BBy2O5jPQ8gjtM4PfevxgXiwsgVaQd7GbSS2YY3Gndf70LqSBKJE++SEmVx
	 Cf4PMHJTw7vhwp2H7F8h7OZWbR2NMAn4IjZv5WKpyzVucLfn9NxRkicHguJRIJdO/mhgI
	 U9URIhHGl/rBngLTnFFUCEviNN/41P+G2/Pu85obykwdm5nSH2McjbOBXqx4XQzwCdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024181;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TuCIk0L7jOjqRR1kVVd+aBhnSWBOLgdswIezXTsaUY0=;
	b=NWdVg4Qt9HMBSbSNSfOpBD9d4bCmgwIVLf79JodcnkrBgk653j+kjS4WA5zppd5pMjuD
	 u8yBgMk5Uw8ExTgqoTTXb2zYTUd2bVS/ot4qbkG7j+iA0efKlEvLPTVWgMOwh79f+AYcM
	 pdX76eAPFEBmwo52Wk6us96dlwZu0ar39HPbmcIpQkACjzOCElrkOpyIIb1dQroCs6ugp
	 SX9imvm3g2vB1E9MdMM939GCIWCLe7TeAE84Cv4S5GXtCYatuu8tTuqMZbBt4MBnP8pT0
	 0UnQvGsBoFWtsGoWaRwcYQUr/Jg9/4ZSLYpmN1ugRSGY7Rg4u/Za8dRE6LwguTQZB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE5C606A31C;
	Mon, 30 Nov 2026 07:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE5C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1598436|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0332123-0.000287633-0.9665;FP=11814660332556709650|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kD7iguo_1796024166;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kD7iguo_1796024166 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:36:09 +0800
Message-ID: <e7057913-0f4e-4928-9c5b-7c7245ec3c36@motor-comm.com>
Date: Mon, 30 Nov 2026 15:36:05 +0800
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
Subject: Re: [PATCH net-next v17 3/5] net: dsa: motorcomm: use fixed-width
 GENMASK_U*() helpers
To: David Yang <mmyangfl@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, sijia.huang@gl-inet.com
References: <20261105031442.4164960-1-kyle.switch@motor-comm.com>
 <20261105031442.4164960-4-kyle.switch@motor-comm.com>
 <CAAXyoMOTWjCHNQ6tV-KF2=DaOpXVAbX795hWA7Q5dUQxwH=i7Q@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMOTWjCHNQ6tV-KF2=DaOpXVAbX795hWA7Q5dUQxwH=i7Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 11/12/26 00:54, David Yang wrote:
> On Thu, Nov 5, 2026 at 11:14 AM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
>> @@ -2285,7 +2285,7 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
>>          if (res)
>>                  return res;
>>
>> -       ctrl = GENMASK(10, 0);
>> +       ctrl = GENMASK_U32(10, 0);
>>          res = yt921x_reg_write(priv, YT921X_FILTER_UNK_UCAST, ctrl);
>>          if (res)
>>                  return res;
> Just removing this line of change will work.
Sorry for late response, I'll remove this change and update the commit 
message
accordingly.
