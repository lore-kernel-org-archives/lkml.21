Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027236;
	b=w+Agpc0U+ooXCjyAc1XyOxIV7o8UCvG6jK3rC1LKHSUQA+ZXZ/wY9RN+hifB7PPRIhZb
	 viQduwjQSIoWG0drJ3XhEWobxz5Y7a6CU1KQGJEvKTDKPm9rewg8XlW6wIvd1Z3WP/WWR
	 zwlpHvXw7KTkh6Bep4Gvu8G2mNneDTc5ckPdC3WjplOXxlPG59B670UNcahPdxHKNS26H
	 hyIhz8+uwHDeB88g9KlmtniVKW3kNKKipADeoZATi2/MItid74i921DVGOED8xrEeHUpu
	 jSmNHgljYIhRdgtRmrnS8RuYemvQaICr+/mAl1t0SQcdIAPbC7X/kaifEQ4jXJv5H1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027236;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ITBQId6nWJDryXmXSx9S1aDMDjIcupiaOCQsP6FXM+8=;
	b=D9Xh1fYi5g0KDSxth0Cgd9MabC/YysRwUQEB7iC8NvhZhY2XQyWVS5plPcM4bFdbFSEE
	 ZYM9ohoYbp3JZ+7vWEmlQ1QT/io0MkyR/ASBAvCkZRml403y9gCAaZ/n0AADeZm/acXvZ
	 3tdBnsXExp1cihHBJJEsjfEaJZGwRKFC73otblu9XaxOvVT32J9WTzhXgebVPQ68BXxrW
	 tV/Cxth814PLjZJ6W+c5sL4ZLSJN52vtCpuaAW25PHYOYvCBx8BfORNmr1jzeYvD3aQjs
	 Lo2KgoiJgAcAPV+dB99C299i6dHEdPUFrr4ZHMbApPoQiBaEa8DnXt1Mpgx7FnmdpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8C3606A32E;
	Mon, 30 Nov 2026 08:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8C3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08618459|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.012565-0.00141769-0.986017;FP=8969772361308457778|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kD7fEut_1796027225;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kD7fEut_1796027225 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 16:27:09 +0800
Message-ID: <97b5ea5e-927c-4547-9375-08945d025633@motor-comm.com>
Date: Mon, 30 Nov 2026 16:27:04 +0800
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
Subject: Re: [PATCH net-next v28 2/3] net: phy: Add support for Template
 Control register for PMA
To: Paolo Abeni <pabeni@redhat.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, Frank.Sae@motor-comm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
References: <20261104060636.3901918-1-kyle.switch@motor-comm.com>
 <20261104060636.3901918-3-kyle.switch@motor-comm.com>
 <c14fb8f4-82b5-4aac-8c64-a2dadb210e9a@redhat.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <c14fb8f4-82b5-4aac-8c64-a2dadb210e9a@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 11/10/26 23:00, Paolo Abeni wrote:
> On 11/4/26 07:06, Kyle Switch wrote:
>> diff --git a/include/uapi/linux/mdio.h b/include/uapi/linux/mdio.h
>> index 06f4bc3c20c7..353ca13c64fc 100644
>> --- a/include/uapi/linux/mdio.h
>> +++ b/include/uapi/linux/mdio.h
>> @@ -63,6 +63,7 @@
>>   /* Media-dependent registers. */
>>   #define MDIO_PMA_10GBT_SWAPPOL    130    /* 10GBASE-T pair swap & 
>> polarity */
>>   #define MDIO_PMA_10GBT_TXPWR    131    /* 10GBASE-T TX power 
>> control */
>> +#define MDIO_PMA_10GBT_TESTMODE 132 /* Test mode control */
>>   #define MDIO_PMA_10GBT_SNR    133    /* 10GBASE-T SNR margin, lane A.
>>                        * Lanes B-D are numbered 134-136. */
>>   #define MDIO_PMA_10GBR_FSRT_CSR    147    /* 10GBASE-R fast retrain 
>> status and control */
>> @@ -320,6 +321,17 @@
>>   /* PMA 10GBASE-R Fast Retrain status and control register. */
>>   #define MDIO_PMA_10GBR_FSRT_ENABLE    0x0001    /* Fast retrain 
>> enable */
>>   +/* PMA 10GBASE-T Template Test Mode Register*/
>> +#define MDIO_PMA_10GBT_TESTMODE_MASK GENMASK(15, 13) /* Template 
>> test mode */
>
> IDK if this has possibly been discussed in previous revisions,
> but uAPI should not use GENMASK(). The plain hex should be preferable.
>
> /P> +#define MDIO_PMA_10GBT_TESTMODE_NORMAL 0x0 /* Template Normal */
>> +#define MDIO_PMA_10GBT_TESTMODE_1 0x1 /* Template TestMode1 */
>> +#define MDIO_PMA_10GBT_TESTMODE_2 0x2 /* Template TestMode2 */
>> +#define MDIO_PMA_10GBT_TESTMODE_3 0x3 /* Template TestMode3 */
>> +#define MDIO_PMA_10GBT_TESTMODE_4 0x4 /* Template TestMode4 */
>> +#define MDIO_PMA_10GBT_TESTMODE_5 0x5 /* Template TestMode5 */
>> +#define MDIO_PMA_10GBT_TESTMODE_6 0x6 /* Template TestMode6 */
>> +#define MDIO_PMA_10GBT_TESTMODE_7 0x7 /* Template TestMode7 */
>> +
>>   /* PCS 10GBASE-R/-T status register 1. */
>>   #define MDIO_PCS_10GBRT_STAT1_BLKLK    0x0001    /* Block lock 
>> attained */

Another question: I'm going to replace the GENMASK interface in the UAPI 
file

with plain hex. Can I still use FIELD_PREP() in the phy_c45 code? From 
the AI

analysis, it seems this isn't recommended either. Which approach do you 
recommend?

In fact, this issue was already discussed in the V17 version. Thank you.

