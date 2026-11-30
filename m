Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024491;
	b=QYmE6B4TfrR86aibvGy6QZHOUnULznlIxoStyGobixd35NAcvX2vZiBqo5xWn1ez2ZCd
	 E6mgKaCxPb2ADSrzafFDAIheakKTMEaGV2VKWlF5mo3gUM5NduRHgRme7TafPUOa74Aau
	 l96L7GhabJJZiPXOp1CGAkICSs81rseI6kZXcScsw9+Bvs11LRuJjruzozZ9KrvXDaxmV
	 1MoPPgcUbY2lsyLNiG12h2Yp7rdJnz338GjS+N3umVi7mDultuOCuH39UWD3593PEEhuD
	 YeC+J8zGEwsztdYPhPOTI/9RdSaaor4/XU17ce0kMsqpyiFakX5ABb9U0Hm97BhtuGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024491;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KYumLtZellP5/ADLGWQvYONqf5THx+kr7FH4Ab6BtDg=;
	b=ZvmhPdWrbTYPtCejNx29egRHskGP69EP+MIfIrLG3517Ufej+jrvQ6YbZvb4skDMm0m3
	 /y1Nsc3Ns9yVjIrrpJhr9/nMtpGCfEOh3lkdm3RgaFMamacV+gQajInZxu9qKzwuKUiXk
	 FLZGbwIVeqKFAnRviTKVvMBat1FOXozth2lahvsQFgBSVj3Il22BaKKGSRimLMNyyG7Vu
	 Y6iOV6glwszAWNfNBVAP+J2GVXpTl0Y0WimZInS/cas6KEYZLAuSKM+OYQN++HgHZjOv2
	 zTqLAbpaPUUX0BICJsDfXWMhM2Npj/srABXDsvDwsDkq23znMnLZkmfgZ2V2Hgwsu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.101
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com [115.124.28.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6824E606A31C;
	Mon, 30 Nov 2026 07:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6824E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08957169|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0211978-0.00277384-0.976028;FP=7139077156879111710|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033040092104;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kD3nPcW_1796024477;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kD3nPcW_1796024477 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:41:20 +0800
Message-ID: <f94be95a-8c48-4f63-90cd-aef9967caaa4@motor-comm.com>
Date: Mon, 30 Nov 2026 15:41:17 +0800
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
Subject: Re: [PATCH net-next v17 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: David Yang <mmyangfl@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, sijia.huang@gl-inet.com
References: <20261105031442.4164960-1-kyle.switch@motor-comm.com>
 <20261105031442.4164960-6-kyle.switch@motor-comm.com>
 <CAAXyoMM+HYhnZ_pV1wvjP3zEBbjNrWT6ry5bKQABiLqmHNn_iw@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMM+HYhnZ_pV1wvjP3zEBbjNrWT6ry5bKQABiLqmHNn_iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 11/12/26 00:57, David Yang wrote:
> On Thu, Nov 5, 2026 at 11:14 AM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>> @@ -2608,15 +3104,13 @@ static int yt92xx_register_switch(struct dsa_switch *ds)
>>          mutex_lock(&priv->reg_lock);
>>          res = yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid);
>>          mutex_unlock(&priv->reg_lock);
>> -       if (res) {
>> -               dev_err(dev, "Unexpected chipid 0x%x\n", chipid);
>> +       if (res)
>>                  return res;
>> -       }
>>
>>          major = FIELD_GET(YT921X_CHIP_ID_MAJOR, chipid);
>>          series = yt92xx_series_lookup(major);
>>          if (!series) {
>> -               dev_err(dev, "Undefined series info for the corresponding major\n");
>> +               dev_err(dev, "Chip ID: 0x%x, and Unknown major.\n", chipid);
>>                  return -ENODEV;
>>          }
>>          priv->series = series;
> You are fixing your own code in the same series. Is there any
> particular reason for this?

Sorry for late response. No particular reason — I'll fold this change 
into the

same patch in the next version, so each commit stands on its own.

