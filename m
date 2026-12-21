Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818319;
	b=sZQtF4DKbmi2hYCUm2C6OMzyTn3xZGPQBeKpN5rCBc0ywqMdhcW41/4dahfxNDIXVuFm
	 IZkTYP39UvQ5XGDzAaxrrl1hpILCZBoQrTVuIcAo8lcTZREZfMhROPbtQLyong0qGZ2kZ
	 9Py5gIP3md806UKN8MdmisuNcktNYfm5hwT0M/ZSd8B37Vs/qSbEB3djyvNsymsj/V6mV
	 rtbOT5krUxGA/ZW85X0VyCqP8valfMBHP2EDi6xrag+DEJsiN6vs+63SQvQos9F0NSuh8
	 PzcNq0UVl/DGIN3HCMHR1/JH0CwfeH4y4cjSbDKJCdwypAca3gpEgm9/GLA38KYo1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818319;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RqZDP+tEaAFuOOLcWHlmw0v44JJCciki2jtsoYpnRA0=;
	b=OTM5keT+a8csG8cfuozeNIpQQPJBqeIMk7i9G00vQdn2VgI6IseWb8ymtsSByMT+SWZE
	 VXKGg6iKAMGY1WFJ8AtuDb+Ku/Mtg85P/BwEvOUNiM/A94x/Gc+SzfOQfvQehe+laB4pF
	 ef9exuVPHH4TDT1GSR9bB/2RCijn4KJ2KDKjDeecMQ9YjJS0D67RppmYOHSywmj/vPgc2
	 bSmeCaLO3svVW6nYuK2Fm6wBqyWMSwlXFTgawrJifQGFtWg4ydbeZc1wzhkLCm0jqN4x/
	 ygWdcDVCNM0pLkrwaK8T7ZoAs6BDRxinVla8ermzUSd7mgCls6kKsi/tEJ6rnhNNXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC32606A31A;
	Mon, 21 Dec 2026 01:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07775714|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.117472-0.00022148-0.882306;FP=14293170105489197591|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kSM5HVz_1797818305;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kSM5HVz_1797818305 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:58:27 +0800
Message-ID: <0727cd4a-6aec-4a7a-99c3-4c85b8413056@motor-comm.com>
Date: Mon, 21 Dec 2026 09:58:24 +0800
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
 <CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJYA8Zbeg@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJYA8Zbeg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/19/26 03:14, David Yang wrote:
> On Tue, Dec 15, 2026 at 2:40 PM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>> +static bool yt921x_needs_extmode_check(u32 major)
>> +{
>> +       return (major == YT9224_MAJOR) ? false : true;
>> +}
>> +
> [...]
>
>>   static int yt921x_chip_detect(struct yt921x_priv *priv)
>>   {
>>          struct device *dev = yt921x_priv_to_device(priv);
>> @@ -2279,6 +2290,14 @@ static int yt921x_chip_detect(struct yt921x_priv *priv)
>>                  return -ENODEV;
>>          }
>>
>> +       if (!yt921x_needs_extmode_check(major)) {
>> +               dev_info(dev,
>> +                        "Motorcomm %s ethernet switch, chipid: 0x%x\n",
>> +                        info->name, chipid);
>> +               priv->info = info;
>> +               return 0;
>> +       }
>> +
> Is this helper useful in other places? Better to inline it if not.
Okay.
>
>> +       /*
>> +        * The final frame_size only supports multiples of 1024,
>> +        * and larger than 2048.
>> +        */
>> +       if ((frame_size % 1024) != 0 || frame_size < 2048)
>> +               return -EINVAL;
> [...]
>
>> +
>> +       mutex_lock(&priv->reg_lock);
>> +       res = yt921x_reg_update_bits(priv,
>> +                                    YT922X_JUMBO_CTRL_REG,
>> +                                    YT922X_JUMBO_SIZE_M,
>> +                                    YT922X_JUMBO_SIZE(frame_size));
>> +       if (res)
>> +               goto out;
>> +
>> +       if (port == YT922X_SDS0 || port == YT922X_SDS1) {
>> +               if (port == YT922X_SDS1)
>> +                       index = 1;
>> +
>> +               /* bit4: means the configuration has taken effect */
>> +               data = ((frame_size / 1024) - 2) | (1 << 4);
>> +               res = yt921x_reg_update_bits(priv,
>> +                                            YT922X_XGMAC_WATCHDOG_REG(index),
>> +                                            YT922X_XGMAC_WDOG_M,
>> +                                            YT922X_XGMAC_WDOG(data));
>> +       } else {
>> +               res = yt921x_reg_update_bits(priv,
>> +                                            YT922X_GAC_GLOBAL_REG,
>> +                                            YT922X_GMAC_GLOBAL_M,
>> +                                            YT922X_GMAC_GLOBAL(frame_size));
>> +       }
>> +
> Could this check be left for non-SDS ports?

The non-SDS port is global; this code will be refactored

in the next version.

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
> Where's the offset parameter for the `n` wildcard?

If you're referring to "#define YT922X_PORT_SDSn 0x400"

as the definition, that's not needed — it's configured according

to the different phyAddr.

of course, YT922X_PORT_SDSn will rename to "YT922X_PORT_SDS"

>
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
> Still mixing EXT registers and constants within the SMI register list.
will be fixed in next version.
