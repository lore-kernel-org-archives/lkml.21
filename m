Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495791;
	b=AOZbtR0XKgh/K8CU6VVmfMzYnY01sGFCaZTvUV6Soy8Wd1u4p6XZ7zrrsojbIqW5GQCM
	 ZIVDzlNYRxRG6xFQJxOv3l4P3TOjoU2GgTUGLjK6wBWp/fkMOqs4FO+NI6eVZdyHGE6ZL
	 dF0mONYudsjZM+twmj3Iw/s4K0lhmkVLks/QD0NVh9HCluoodRX5ofQCNjvoFVBh0a6tX
	 cVH0iFlYIdfrzrzXoXdSk2GSNoZWeeIB/1/+Evbjnj5Y7xZHyEmWo0TW0WUqCM5+CuuEP
	 jd1QKiWml3Xl+MuMjdwk00ylXXKenJ2wHx7nqWrn1Pl1mEnTsZShVZisMS1+Yatgvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495791;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tgd5+IGYq9b3Rry8i1h1sKpzkjg+xMX+PO7y8u+U5hk=;
	b=OmokYXqVzDogKptEYe8oNlqvELgDPwQpA1cZmMDcUZZbnjwj/E7ZmDEvP2AgW7s6/LIJ
	 ZtBC45mBP8IH6dhIgIktYSN0Gy0e44pQ7A+EceI+EnKlpmHW2ukVIueS/raIffq0GbKmV
	 nX5ppZnQUO4mCR5QlQiAsLkQh6d8nj/Z6oYTwGNFYoKDzSHsI2us8coPfo2eChuTZ9frb
	 cgzZlE0doQw4FwRG94nZblPQldxwox71jmWUn+sKkw5qlamk0APr7NCz8Zdtl8J7Mg2ja
	 T4yKCObYj6zGCigR1vPQEyxfuc8HO7Bm7ao9n/+XzNWNaqkZgijG0043NK/hU6uHUqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22993606A31D;
	Thu, 17 Dec 2026 08:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22993606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2667141|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.14604-0.00078381-0.853176;FP=10546175614916143124|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kPyp.Au_1797495779;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPyp.Au_1797495779 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:23:01 +0800
Message-ID: <abc67fa6-c328-42dd-8a57-647efee95f13@motor-comm.com>
Date: Thu, 17 Dec 2026 16:22:59 +0800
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
To: David Yang <mmyangfl@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com,
 wei.zhang@gl-inet.com, sijia.huang@gl-inet.com, robh@kernel.org,
 willemb@google.com, mail@tioan.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-7-kyle.switch@motor-comm.com>
 <CAAXyoMOwx4wgnFfUFiLiBy79VRf7bCKkKAWbSpw-iL9TVxmPtw@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMOwx4wgnFfUFiLiBy79VRf7bCKkKAWbSpw-iL9TVxmPtw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/15/26 21:09, David Yang wrote:
> On Tue, Dec 15, 2026 at 2:40 PM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>
>> +/* yt922x register lists */
>> +#define YT92XX_PAGE_SELECT     0x1e
>> +#define YT92XX_PAGE            0x1f
>> +/* CTRL: force op to make soft configuration effective */
>> +#define YT922X_PORTn_CTRL(port)                (0x80080 + 4 * (port))
>> +#define  YT922X_PORT_FORCE_OP                  BIT(14)
>> +#define  YT922X_PORT_CFG_TX_EN                 BIT(13)
>> +#define  YT922X_PORT_CFG_RX_EN                 BIT(12)
>> +#define  YT922X_PORT_FC_AN                     BIT(11)
>> +#define  YT922X_PORT_LINK_AN                   BIT(10)  /* CTRL: auto negotiation */
>> +#define  YT922X_PORT_LINK                      BIT(9)  /* CTRL: link status */
>> +#define  YT922X_PORT_HALF_PAUSE                        BIT(8)  /* Half-duplex back pressure mode */
>> +#define  YT922X_PORT_DUPLEX_FULL               BIT(7)
>> +#define  YT922X_PORT_RX_PAUSE                  BIT(6)
>> +#define  YT922X_PORT_TX_PAUSE                  BIT(5)
>> +#define  YT922X_PORT_RX_MAC_EN                 BIT(4)
>> +#define  YT922X_PORT_TX_MAC_EN                 BIT(3)
>> +#define  YT922X_PORT_SPEED_M                   GENMASK(2, 0)
>> +#define YT922X_PORT_SDSn               0x400
>> +#define  YT922X_SERDES_MODE_M                  GENMASK(6, 4)
>> +#define   YT922X_SERDES_MODE(x)                                FIELD_PREP(YT922X_SERDES_MODE_M, (x))
>> +#define YT922X_SERDES_MODE_SGMII       YT922X_SERDES_MODE(0)
>> +#define YT922X_SERDES_MODE_REVSGMII    YT922X_SERDES_MODE(1)
>> +#define YT922X_SERDES_MODE_1000BASEX   YT922X_SERDES_MODE(2)
>> +#define YT922X_SERDES_MODE_100BASEX    YT922X_SERDES_MODE(3)
>> +#define YT922X_SERDES_MODE_2500BASEX   YT922X_SERDES_MODE(4)
>> +#define YT922X_SERDES_MODE_USXGMII     YT922X_SERDES_MODE(6)
>> +#define YT922X_PORT_NUM                        9
>> +#define YT922X_PCS_LINK_CTRL           0x11
>> +#define YT922X_PCS_LINK_STATUS         BIT(10)
>> +#define YT922X_PCS_AN_COMPLETE         BIT(11)
>> +#define YT922X_PCS_WRITE_PROTECT    0x4be
>> +
>> +#define YT922X_LAG_NUM                 4
> Do not mix constants within the register list.
okay,  The next patch will optimize the layout of the macro definitions.
>> -       /* Ports with integral GbE PHYs, not including MCU Port 10 */
>> +       /*
>> +        * internal_mask marks ports with integrated PHYs,
>> +        * excluding the MCU port.
>> +        * YT921x integrates 1Gbe PHYs
>> +        * YT922x integrates 2.5Gbe PHYs;
>> +        */
> Just "integral PHYs" for short.
Okay.
>
>> +#include "chip.h"
>> +#include "mdio_bus.h"
>> +#include "pcs.h"
>> +#include "smi.h"
>> +
>> +#define to_device(priv) ((priv)->ds.dev)
> yt921x_priv_to_device().
okay,The next version will always follow the existing definitions.
