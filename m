Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565333;
	b=3s++H96aGdmPMPYSmSW0fa3jd+avGHUUpnvRjIxzuqfhIu69zc9UEe8v9bSpXdID2+iC
	 svcQpZKBvNVJpXw5sYlEdqyYp7iEj9tSU2J7PWRWmXbI1crChY+9nT6iyqxZPZrBl5P32
	 Bmbkjk8D12M6E1C3FRDnRCwVpckhQBvFK97jObEGZnfSfDsfHT+NIxKwf9ei21u1N1YOs
	 JUKCm4p3uVE3SGU/DvmSYVYp559zTBqIZEvuo91uzwVv+ayDPe1Lc7UhFhWJBUXgZfH49
	 IcyLUhFSKR0HDkd0xjb2y28/mE/kJIkgweLP52hVii61pPr5f0AEPAZI1LaDAQ2SfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=Jr16sgfyTvA3QIGtMZtNZ+AWYwoNDz/PKdT5Yw0zwTXfJcvjxan5/jcbYA6ii05yOy17
	 kT9oljl0jjyN+Enu6IKvhkBXosgbSUPky8/uPvNDZ7y0lplOJxz8+t255y5hMFewR2ENU
	 rty7Q+qoS6BCtNKNmUC2v+HzQC6y6F765bSMwvKwGK/HIh7nixyXehXZ7GEt52cYTwe8o
	 3c0CslTx6LgvnroiwppmI7Iyo8JmlF4SDL02JFpNRnwpDgd5i/LYdY38VuI+nG2ksIfIr
	 /rpO1lhOhBYlfzGn8k1F2+N3K9LUgoTi45dbu3gViOsp/WZs2IbjvK48voWOjXrx99A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FF9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so2079966a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=jQVQw9zQUmvbYhhm/0LAL0CVbwcsT5N6DG/Fsq/WriLIe7xteWnyo/RdiL5kCgJXh8
         jGdaoG3Dre5iH8HsAwhie5nN6hXTdi+gwH5p8I9yjHyMkTuywP/N4xNO7z6WFzTuHmKm
         kTs16AQY2BXwWlFDZDIy8O4Q/OOvrKxM3ID38jGuyIg7Pf4L35sa9PVpvA7OXeDwHWEW
         1niHeF71YzLDEsLAofkW/r3jovxreow73/I/VQCF89VYAj4ReeZvQlkGTtJMWmwlHOmk
         z4G7VYFnpsAShKOEV116Xy8LzGOR8MGjzw9b6ae8hpY1BKpZrikLJZVzLvVKYTBMW11b
         QcnQ==
X-Forwarded-Encrypted: i=1; AL+hErF+cQnjMUaj1nvd9zV7hZq4ir9fJ0HAJJU06lQvlzKGGotw3HlwO3QeAA+TvANyX58syjhgChYXiIbCgnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa83xtfNz/oa9vx/tf3nzZonEKMCA3u/tWUONnOFC31Nx9TSKA
	9FxYzHp5U5iWuP7czd6uwvpBXaYXx9URJwxvWoKpPsdVOVuXrYG8zoWiVEn8gKeG9+He2Fh5y6u
	XR2kBuR+iSY9mAR+DQsHEr6omDpAY/pKmcu16ctbCQ1MR6/3jSGeqdV4Ww2ZeGv1wqUSOx74o37
	lbYeJFM1kZptyEk9o/yu5gyDukYV3ESh7DH2IbQePlHRKx9pRMdJVfDGovLOe0eflT51mO37XF8
	g/4OxQvYGBnoIY51EE/xYfG
X-Gm-Gg: AZFdTZdCUMXFbf3x+hbraV0h6gH2DzIx2vmtkl5qbRw+GeY+pyBicAIlq9nQ3YEHk50
	vZBZQyURNa1qnn3nPoCYh/IkXpJe8kWCwC8/bNrq+vzbkI49PN9OH0QvD5ONl/1cKjtmeFTiAXG
	BzEjb7LDCrKTexxlhLm/OE/BFADstL0u+tkgofeA7IBASwQdBt/6OCzzF+oqPAEEv5iYbH4DTmy
	wqh063LYC9FD8eonHxOrHNpK+Bc/cjNQJpN/jhU9q+oLU5W9QO1kPYJXcpVhGXpQ+S7rPonhXEj
	AkaXCMHbz7Iq7jVVA3sbVjn1ow9jmYjZcTg/JcHrheAlhxt79cxOCV9qhzlbi5Jt8jCT6YjxhtV
	uL5kqAsd609TivR6gWO6ddy+Ej6cDxjcMao/0a34XUrlQrNMIkWWbJ6OfCiDuG2so9kQ7XE928e
	zZOgup+89k/WmB2qs3RElHrHSRStQrRHhdb4RZOPXJCUsB/kTF+fU=
X-Received: by 2002:a17:90a:e7ce:b0:3bb:ae46:1297 with SMTP id 98e67ed59e1d1-3bbbb7c1e84mr17181989a91.54.1798565331694;
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm20220772a91.0.2026.12.29.09.28.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso615246eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=A7JTLsXkCdxLQy/PPYnbQuEo9osGjjF/Gp0gsKtFPQriCTMB0DQUZAdkZAubzQ2ghW
         7lkVigBYmYhCFzCq2DCNn2XIYdfcmZ3RN90+3/th1JAKpXpqqiH6KorAenCozE1H0Eoi
         5iNGv4lee+Y3i8zX4Kg1S0iyGsj8D2abi0FzI=
X-Forwarded-Encrypted: i=1; AL+hErG0d1h63CIJxXi6igkPq6StONxieGWkpV0+UkaLJ8G43Fa4HxvsKKilTFClmUfLsLFTuUTzk94DyhxDPk4=@vger.kernel.org
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533766eec.10.1798565329998;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-8-hjf3108@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

