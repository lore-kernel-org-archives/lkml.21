Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997018;
	b=Rw4MEjTiBs3ukz6ODTAzuv39yw1e9clZ8sJEcrSkSu0nDeGovr9ZP9QajYv6wUSjgBaX
	 qrRDS0QF4ocTxKCod/GXXTMr0y5X57U5d1WMAARJ0RoBEgMHfX+o53DhAs1zG/mAX22YC
	 b4JZDGRws4TZST7UQT5oC5vKYjBE6JmgG37ni6k/L6sKrxBp0T1YxQFU6LMwKak6brnlw
	 pY0k6wAFN3zdTT0KvxNJSNGFmEbzUGLYwoMz8Ul/WTFUTbHOMO2kwM5vJiTVSbNYopkFb
	 niZTfjnMEdZ8sig6yZAszA1vz5770UrBfs1/Rqc/9tcGlx4laWAaAOmvXTmVTuBU9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997018;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=QtcPWYkpSXgzR9CRKA/QT3PnlL8HVtrJxc9Mg5Es/kU=;
	b=WtPrComMuLNXmlfio2pS2M7ELcXGAd5dU5HIXoPU3dospy8dMXRXJ0ewezSVh0tDeW8U
	 r9Hq8nGjEpVCgJHRIsBPTEHTTEBIFAgLgW8XKa9fICSmg6l1tfSKaLGlgSKzvyyTw2yLC
	 +mUZ4jppsbhb/kLsrslw7cPBPHl1sN4XqRBik+xNRtYeF6LgRdo8nY2vD0f3fcyxuRNS/
	 EXpItx2itZkMk/nMgxlHwQt+m+Ql03srBJYuAX+nZC5MF9FHk+WHnNFjHHHdKvTPe0x7O
	 pxykXw00cfyjTpLtYrEPcIMzfEJ7NqlskkGezbhLjWB/Rcq/RtN6pODlOa5IKnLSOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b="0/Fc9+xK";
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFBA606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFBA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=0/Fc9+xK
DKIM2-Signature:  i=1; m=1; t=1795997015;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:cqz78t/to10tCUGdyuMiimCAWQT+
   v/t9uPaPUgpSnQybEnwFDTZv9jflx943wAa6M2CG+8wJvX9XoQG3bavBmLMOf0BrlSKXm8kwc/W
   vkZAWJ0v3uZglJRrnWVKkY4XgBake4his8yuXBVRgWHf6an3f4T6fW5Vmm1fc0/UUe0crF+QPjJ
   fbtYjlLdcedjTUA853ZgNkWgzNxLtZRF0n1mN3WOyguLlTWYWgcij1Bq2t9uK/vk4DU2HuJm4Vx
   EJm4aAHLWffo8jl2dRgSqqU8mRpvUTDn7Aw8mHVmCaY9YgEdImaNyku54GpyVstqwv7n+pq9lI5
   su6vUMdI/15SGw==;
Message-Instance:  m=1;
 h=sha256:
   NFxQLM1IzfnHlnJaaUS07ZEXsgSj0zcZj+51oJV/6PQ=:
   QtcPWYkpSXgzR9CRKA/QT3PnlL8HVtrJxc9Mg5Es/kU=,
  sha512:
   yV3qF3cZa7zTNeb0wnUFvQaMmtV7g0U9Rk2lROM02WOwLs1wEOs+uC2dAxqs8PHCCat0Z/UR60PKZ9lDnnDlQA==:
   eBJ+ogASa52zAuLeL2YkW2sNxNl5D1oFNPem1pCpk5oLU0TeWJhvNZPXwd6Hwpc4WZgMx78GEOF3D/g+zfOZRg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1795996958; x=1796601758; i=jonas@jonasjelonek.de;
	bh=QtcPWYkpSXgzR9CRKA/QT3PnlL8HVtrJxc9Mg5Es/kU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=0/Fc9+xKRgmzdNulRWS6NlCtAdXVtCw5QkEL1c6oqSz6SRmClqVnjJyhc/DUB95H
	 YlnrE77O1SK2WIl/ULU6V90h7L0EHnUIZi8CijJeAEgIxvjQGQz4WZOoYBINiY1PM
	 zTBXDzZWkzE1lzJuFhUBLrStE3ktPMOVabmZ6HUiYs6pRu/uGVdfizYyba1fvweBj
	 7C38G0/7ktytxTUt59aYgtLRWFKITIEGyAtDE9EsX6k04sD9vfzUULYxW8E/Iyyzq
	 BegM0yTYLE/vi62bW4B0Djzmp338un8sOtnjYumbsnZUnZPfcjgww0VROG7SXPvSk
	 9sEcvZImyv4JkV3uzg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MeTkC-1y5m9q1hn2-00iEzs; Mon, 30
 Nov 2026 01:02:38 +0100
Message-ID: <3247ac84-8cbc-4c86-8bd1-4bc663af9de6@jonasjelonek.de>
Date: Mon, 30 Nov 2026 01:02:30 +0100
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
Subject: Re: [RFC PATCH net-next 0/2] Add Realtek XSGMII interface mode
Content-Language: en-US
To: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261117084748.2387647-1-jonas@jonasjelonek.de>
 <df35e0d4-9f1f-4882-bc6b-257add4e9fb1@lunn.ch>
 <6fecc631-e493-4e05-aa3c-61a8b0d2d1cc@jonasjelonek.de>
 <CA+_ehUy2UYqELMFhh7Gf0JZ2uwVHFg4kGFbz03DosfgQC5buJA@mail.gmail.com>
From: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <CA+_ehUy2UYqELMFhh7Gf0JZ2uwVHFg4kGFbz03DosfgQC5buJA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:kwnwQgc5jCKhRwgjVA2HhN9h1GPaNGZCav1usV1Fs1GocAVN9Qw
 saEwo7r4f7/npoUZVPKBJK6o6YjOw2MppAghxZ0Ba41sTSvXCzI+5c1JyCjzxC2RKiIbqeT
 BKRClpA1LwzuCMxhhTN1yJRXAZaevXX/vBtDSJcBJe8/cxZJGG7VPWpJ/QGe/x9bgZFkxyM
 HzE3m8uFYavKTn5hgYbDQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:x+YPdwzbt2E=;mQBqSkMqBCv+HwolZFBRvMbtSR7
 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
 nfZjo5HCtWaI3i5TlcOUyUaM=

Hi,

On 23.11.26 13:44, Christian Marangi (Ansuel) wrote:
> Il giorno lun 23 nov 2026 alle ore 13:36 Jonas Jelonek
> <jonas@jonasjelonek.de> ha scritto:
>> Hi Andrew,
>>
>> On 22.11.26 22:24, Andrew Lunn wrote:
>>> On Tue, Nov 17, 2026 at 08:47:46AM +0000, Jonas Jelonek wrote:
>>>> Hi,
>>>>
>>>> This RFC adds an explicit PHY interface mode for Realtek's proprietary
>>>> XSGMII transport. It carries eight 10/100/1000 Mbps ports over one
>>>> 10.3125 Gbaud SerDes lane. Each logical port remains limited to 1 Gbps;
>>>> the aggregate serial rate is not a per-port Ethernet speed.
>>> We should be careful with naming. We have already have QSGMII and
>>> PSGMII, for Quad and Pent. X is too vague. So we should somehow
>>> indicate 8, Oct.
>> In principal I agree, the naming doesn't really fit the others. I just used
>> Realtek's naming for now, they use XSGMII everywhere for this.
>>
>>> But...
>>>
>>>> Protocol identity and naming
>>>> ----------------------------
>>>>
>>>> XSGMII is the name Realtek uses for this interface. Calling it simply
>>>> "octal SGMII" would describe its capacity without identifying its
>>>> protocol. Existing modes such as QSGMII and PSGMII already distinguish
>>>> multiplexed MAC-PHY transports; the PSGMII introduction is an example of
>>>> adding the generic mode definitions separately from a driver user [1].
>>>>
>>>> Cisco USGMII is a relevant comparison, but equivalent port capacity does
>>>> not establish interoperability. Cisco defines Q-USGMII for four ports
>>>> over 5.0 Gb/s and O-USGMII for eight ports over 10.0 Gb/s, using 8b/10b
>>>> coding and a packet-control header [2]. Linux already represents the
>>>> quad variant as "qusgmii", with its own control-word decoding [3].
>>>>
>>>> Realtek documents XSGMII and O-USGMII as separate RTL8218E interfaces:
>>>> XSGMII runs at 10.3125 Gb/s and O-USGMII at 10.0 Gb/s, with different
>>>> hardware strap selections [4]. The SDK also distinguishes them in
>>>> phy_8218e_macIntfSerdesMode_get() and applies separate initialization
>>>> tables. Realtek's O-USGMII is therefore the candidate for comparison
>>>> with Cisco's octal USGMII; it is not evidence that XSGMII can be renamed
>>>> to USGMII. Compatibility of those O-USGMII implementations would need
>>>> separate confirmation.
>>>>
>>>> This proposal retains the vendor's XSGMII name rather than assigning an
>>>> existing protocol name to a distinct hardware configuration. It does
>>>> not assume a particular XSGMII line encoding merely from the line rate.
>>> https://deepwiki.com/lotusmomo/airoha_sdk/3.1-sgmiixsgmii-drivers-and-apis
>>>
>>> Airoha also seems to have an XSGMII. Is it the same, or different?
>> Looking at the referenced code it seems to me that this is rather used
>> like 'xSGMII' - an umbrella term for SGMII, HSGMII and USXGMII in the
>> SDK code. Probably the deepwiki side summarized that incorrectly.
>>
>> Overall I found no other usage or naming of a real XSGMII mode apart
>> from Realtek switch SoCs and PHYs. Those PHYs (mostly RTL8218D
>> and RTL8218E) apparently are exclusively used with Realtek switches.
>> The RTL8218E might be used elsewhere too but in contrast, it explicitly
>> also support O-USGMII as a separate interface next to XSGMII.
>>
>>> Adding Christian.
>>>
>>> I hope we are not going to have vendors introducing there own
>>> variants, and we need
>>>
>>> PHY_INTERFACE_MODE_REALTEK_OSGMII & PHY_INTERFACE_MODE_AIROHA_OSGMII,
>>> etc.
>> Doing some more research on this, as already mentioned in the patch,
>> there is O-USGMII: described by Cisco, being compatible to SGMII and
>> QSGMII, using 8b/10b coding, 10Gbaud rate. Though, this should be
>> totally separate from the proposed mode because it uses 10Gbaud
>> instead of 10.3125Gbaud like XSGMII does.
>>
>> Apart from that I occasionally saw some vague information about an
>> extension to USXGMII, allowing 8 ports and reusing the USXGMII spec
>> control word and format.
>>
>> There is no detailed documentation about XSGMII, so assuming it uses
>> any standardized frame format would be risky and very likely doesn't
>> apply. The naming of the mode - given it'll be accepted somehow -
>> should reflect that and not conflict with variants like 10G-QXGMII.
>>
> Hi Jonas and Andrew,
>
> yes I agree with Jonas here... It seems to me any vendor after the 2.5g
> ""apocalypse"" (2500base-x vs HSGMII) just decided to use random
> naming as xSGMII with anything that transports 10g traffic.

I think Realtek used X because of 10G, while Airoha seems to use that
x just as placeholder.

> Also from what I can see in the datasheet, they don't really declare
> a specific standard they follow aside from saying that the xSGMII port
> can be paired with USXGMII and 10g base-t (following the fiber spec)
>
> Honestly speaking from what I notice, xSGMII is more the 10.3125 fiber
> spec than the ethernet one...
>
> When configuring the the PCS with all the register, clocks and rate
> they all gets set to 10.3125.

So it seems like this is no explicit support for 8 ports carried over
a 10G lane on the Airoha side.

What might be the preferred way forward here regarding naming?
I'd be fine with OSGMII instead of XSGMII if this doesn't expect
any claims about the real wire protocol being the same as what is
"standardized" in USGMII and USXGMII. But as said, at least I have
no information about that.

Best,
Jonas


