Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858501;
	b=msUgprCAM04rD11oI/BFQGoQdpyKXkcXbdJDw84B721+OXtReTkQ2SKGvH66fqfFMbOP
	 2h6G8M/7TuLSdiokQl7v8Vkwt3RcLfrzi/wJqG05J7gwPstiTCKDQeFudTxOcM8FVAjXN
	 dz7/0SOOzgrPi0NNA41Lnv89ZHLkG4BdfOW/NAZ1BH/mm+/SbqtmOWsEhJJ+yuma39V9W
	 +hWkcTlwT3COnrWpTuKyUkB9SE7EVbRW87bGjvbKf/lzYuuEWCY6qCZtLViORFi8sGNaa
	 Kz7xYqQAOE/TdQV0X1bBL9ZI8VDySGREtaaFLqbtLX44DbWq36QPBS5X7KfcaBr7lnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858501;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
	b=sDCTmjy3/Q0+OmaSFEaKEToNE0y28u/PC/OUquvEWuJgFj+zAxqbttgQO65nAuaWOI9G
	 bv7bnQI+H6Y5fcU7Rs6/W/4QiOTlp2AZrDlBnyckPoWD37ZazLhEKqEzJAzKENM83H3/7
	 599YNyQM+LFVzqdQ2OmVF0YbDhdZyuGu1vAPh9dBEYyue77N+uGHJR9QMZ9Qks1aXmsD9
	 aGZau8TQJfuYhS1j524ENvdMkvqHp24u/xe3ap4awRz5bJJqsI73wxDU83iDu7+w9MEQz
	 quy0+nkpE7jEPCS8dwzseJH8H6JHJtWKDmkFM/cfpjLxt5FgQH1vXIbap+M0QOl0JpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JPtWHYdB;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0625B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0625B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JPtWHYdB
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so4657a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:21:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858500; x=1797463300;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
        b=05l4JPrAQzUScjjCZSCrFX5utvtrhrnYl3HOGbzOllAOx49YC+NTviZ6kU9oHNN4sr
         PYe4G6/7fUCLCRllSTlECWVl6vWyqe1nR73mFZxQTcZeT6rFaRE8y9jCLk6ZBx8fBmU6
         Mi6/+ypMQ/7Jeqm+PPqbu1i2neKIcAOY6uULVAwJlr7igWZhUDPEnXF9lupCEEDcpA/n
         lCm1N3OnZsZGXrR96Va59R0kidEf2PPFL/87bJMP2ybzPYmPXpoToCqbLv5HhcqWLUk+
         nYBWgz7Wp7YzeobkN6IAIlpIY9hYskcbFOQTnt5Aq8mCj2lZseENJnAns+RiPma4eXyK
         TpgA==
X-Forwarded-Encrypted: i=1; AL+hErGjETBde9OUQfc12iDIrKV+disS/+yU0DTvMwWZZpiPdSu3BxhmfJla6v0LBJuuve3aWUyfgbw9MMGg7zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAlO6rulkZlRTZB26Qbhg009VDfGm5h9A678PXpYuwIqrWmsvC
	Zt83qUVF3G+wipsyn9uaAdUNLxtEB45YTytxCDWtfsTrKi29LdM1BoGiS1TnBbDC0ZGdl9FEOnG
	afTbwFM91fOvk5GR+GVBQwMv2tjmBZDDfxJfxArKUv1YTsmEPO0E+L4bGU2x3zbgBeNV4YspJS2
	D6uHQCXJyTuBT8iY5A8xcnJWJmNo0FoQW0/NiEqV1B7ozd7MepoMr2Mo8f65oyagKLaPFSv/PGc
	NLH3US1je6cyXfViDvDJJna
X-Gm-Gg: AZFdTZe7QmyAE3za/9DjzgN4uxKoO4Ep+krMyo4cKhhhCY3CTyQ/oJGmJIv8K/5qSQn
	inY7j70fsfOWzYsHPHsrIXz6NciMygJDaueKmME5TQcAfIt7anL6G8ZRqMG5+lktF2FyEFT3FWH
	KsWnhJAPOP6IVlrJ8V3EmDuV/pJ7Y8LgHaZwqJz1+hcK0LVPbpaFb+/EykWVvL5LQEniT225tro
	9TlsVQ4Kr0N9DNkCpuRBfFGZWchgTs/oNRT6c1fXZAs0woJEZ0fFGtR3KYFcxgVDdaABrKNmP2m
	gWt8LpZokhcyJvgjv/YmS1bF/8VyunjqgNUXXgWX05dlxcsupGNQpfGYoPhcDGTer/ItPvdcLz+
	yQBj8qQrJxhPYqvSFVlDDxW2tqGDiNw9BomRt4BbYusLL43JaMHk21XD1BBQVmCKXKmuF+3KMVz
	HFaZNyVB9YSJpEAb2EGzmu6oEV5OGNQZzmVoEmtaIZ
X-Received: by 2002:a17:90b:4c52:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b86f361747mr4814101a91.19.1796858500395;
        Wed, 09 Dec 2026 15:21:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm179862a91.5.2026.12.09.15.21.40
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 15:21:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so5021385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796858499; x=1797463299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
        b=JPtWHYdBT+R7tbW/yoDPDZpht4d6sQMTKugV4LxW5iqJQqnHnWbKWnaXWB45TasnGc
         ceK24WOdjV4oepj2qPliSztlfWc8NwwgfYsyFg7zMX5jfNkbZDG23L/lg+CoBL48nwtb
         +J0w0NH6/LxrO42F6D1LLNYGyMUygq7ix3fjU=
X-Forwarded-Encrypted: i=1; AL+hErFxUVLk2qjWABwei2jvX6+cm1xBM0Sbh0DLrKd0eYD/wU08pqK90tN/aC3oTfvwexPzB+qAixHMbN0xkUM=@vger.kernel.org
X-Received: by 2002:a05:620a:5383:20b0:94a:d2a3:8cb5 with SMTP id af79cd13be357-94ad2a38e94mr162370685a.77.1796858498913;
        Wed, 09 Dec 2026 15:21:38 -0800 (PST)
X-Received: by 2002:a05:620a:5383:20b0:94a:d2a3:8cb5 with SMTP id af79cd13be357-94ad2a38e94mr162367885a.77.1796858498491;
        Wed, 09 Dec 2026 15:21:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442d3f5sm295752485a.21.2026.12.09.15.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
Date: Wed, 9 Dec 2026 15:21:35 -0800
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
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes
 for 2.5G
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-5-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261209213540.409737-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 13:35, Wadim Mueller wrote:
> The IMP port of BCM53134 is a SerDes. Until now it worked only
> because CFE did set it up. After a switch reset it is in default
> mode and no traffic passes.
> 
> The SerDes is the same block as on Northstar Plus, but it is reached
> through the port 4 MII page and has only one lane. Use the existing
> b53_serdes PCS for it in the MDIO driver and add the 53134 specific
> setup from the vendor driver: set DETECT2P5_CTRL, put the SerDes in
> fiber mode, force 2.5G and restart the PLL sequencer. Check that the
> PLL locks.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---

[snip]

> +	/* The SerDes setup needs to know the chip */
> +	if (b53_switch_detect(dev))
> +		return dev_err_probe(&mdiodev->dev, -EINVAL,
> +				     "failed to detect switch\n");
> +
> +	if (dev->chip_id == BCM53134_DEVICE_ID)
> +		b53_serdes_init(dev, B53_CPU_PORT);

Not a huge fan of running the detection twice, once here, and once again 
in b53_switch_register(), maybe it would be acceptable to move 
b53_serdes_init() to b53_switch_register()?

The rest of the changes LGTM, thanks!
-- 
Florian
