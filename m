Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855860;
	b=prV/S76vvitlX4VwibX/NXsQjH6F1wdPunoVfRX0qGY1QIUtqAI/P1JMg2SqZMCqjePs
	 Esl4MV3cWm6A2sHXdDXoCNFzzYcop5n3j5a5tJ7+UL2sp8gd/qz3jK8X/CV+3EFBowWhp
	 OW0QWNNU8DPyKOUtD9m8bowbc6OpXWW8c9nUnJ0yEH1xKR8BCT6uDRwQjLdQYuABgIlQx
	 XCz8A31AYcZLs5DxVOFddUMh7JEiFyj39sacGoHe9zOZaVELPYd4SnmYSWgolkMK+bHOq
	 hmLRCeyiaXo1Z3cUD1uFGh+8aSgsN0Khu5GzZjYsLkjrU4GmNSKDp0/B0r99q2Ztnnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855860;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=rGL4ahCSk4yR7sIu6H2pxeY4DO1lB7dQlXB0xyq5hhE=;
	b=NTNovqKSGTJtW8MnKVpz11RVzUMynHiDK3pQbsA2/eH1mT5eQfj0lq5GyFd18thYwxeh
	 0lp2ipvqHTzH6dzG+k9nBUs6Gu2jcV00p/tymWSssZzdqlkF0r8NyUjaFxAWWkFbRwp0J
	 gD/yS6zQyJxTqODX7dzPTIEybt31Z3rZBneuU55ePnsUzBxlkJOqM314yccSy54IwpQ24
	 DBkRNglcnwmBUeKPp23q0eBatRpkTksNdF6vlxHX8L7WUdPqidilTzqWVL11q5QJY131P
	 6s9w53NxMedCrkxgx6OPrt7jw1KMAYEOHMCBR6M3+vOT989TtpUAJxHs0/5p/cobHyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=0ajqAtmc;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDB0606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDB0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=0ajqAtmc
DKIM2-Signature:  i=1; m=1; t=1797855857;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:oaDCoAkhkbTYmBtJAc4IIMrfl3jV
   hZtMgFXPtyAovVCistyZksCHzpiVBZN0koIPeiF0NyWE5woPgWszVtwPoE9InqDmCYF4kb2tYuf
   5nT5cWar5B5DOG4+RexZ80eXgVgAtFAW0Cy6oGbD3Vy5+0U0c7+o3YaUSQ6qjm21Qf0kFHLwhMB
   QdfyLp4QR/C4aFXK5U546VmSheS8pfaGSELZx05bYHBFxBLbB1aCFJkpQGOdgkOrTrq1b6GddLp
   udIQkqoO1tgQrobFKqn1zQMv5MsVxu8BxMjanIUAGlap6SAOZjB6Wt5OEE7ESjuoD8HBBAz0TX0
   WOA7YvqD1j0PGw==;
Message-Instance:  m=1;
 h=sha256:
   GPbUuqEMvPM4850QBHcOwxSWMIZO2CdjHzaIUruxJH4=:
   T99OXA8Q42EkPhYEQZ/tHa/AURElwhefHnbOPSblymo=,
  sha512:
   oBC8drjMGvvj4Jfu7UUcgPVSxHsUfqplAYjZypYkW3s3ENgHoLAzMarp2ZrcWVVdrRChiXIFexMcAG+8bP1WrA==:
   qKZ9aZ4Cr4tHoJc2aDEe8523Nv0FCKIdt7/n6v18C4k1TXImPjRmbKBPiOFIK8lCmt0OJ74weOga737QGt5FFw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797855834; x=1798460634; i=jonas@jonasjelonek.de;
	bh=rGL4ahCSk4yR7sIu6H2pxeY4DO1lB7dQlXB0xyq5hhE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=0ajqAtmcDk7ax5E8f0IEuyw6ETW2Z53f+moKkG95Aue8BPsINmmLbbIhHyPM1swW
	 uK4NeoNBbz0wQpX6S611d3+SxXjnlR5QBWR1QrKKTPbCgQ0CxMaMXhjFnf7jkNJ2e
	 SIIK2bKtmdtBymsPkLNmBpDNVGx5MxiN3UiqedKs0g2xX/72cN0lVVgv6xI2f3ApU
	 GIj4/ShbbNlokWg4M2zubr9ESL09Pofh/45zTE4xk2st89u3YdLTVNfZcN3oe/xsO
	 zsq4Xj4/G4V152HfoZt3ATUs6Na94leqQTisvdEisy9Vt9z7KO/akSWuOQgmCXShL
	 LynLKxRtr0xHLiUBkg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MpDa5-1y9k3R0mrf-00o8N3; Mon, 21
 Dec 2026 13:23:54 +0100
Message-ID: <200b1ac7-4f83-4b47-ba72-69cb586a1f3a@jonasjelonek.de>
Date: Mon, 21 Dec 2026 13:23:52 +0100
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
Subject: Re: [PATCH v2 5/6] dt-bindings: i2c: add support for Realtek RTL9330
 family
Content-Language: en-US
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
 <20261220232305.2548219-6-jonas@jonasjelonek.de>
 <20261221-swan-of-inspiring-karma-5feaa7@quoll>
From: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <20261221-swan-of-inspiring-karma-5feaa7@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:EJwcQ3iEi823Gc5U391my0U4miZX4U51+j/EMO8jnS4dSCfGXLk
 IFmRgR1nVRAArVISxAFgz8kQmYOb5u8oaMiKvhdYKNAnkBimsgO36jyW2V/IbWNncRG5Wnr
 yC0yE2RL+sEj42LwmaMQSWbAc4uaKHhc2cIHY3NT27LVWi3SVdnG0sURRjjr3O0fMn5Mefp
 1+onvx9KxJnJr78CHt0Wg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:eTC3mdx3wwk=;XYMCVtGqW7e5zWyE+7imwWXcXXJ
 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
 72GljHKOf+nlcJZWacg==

Hi Krzysztof,

On 21.12.26 11:13, Krzysztof Kozlowski wrote:
> On Sun, Dec 20, 2026 at 11:23:04PM +0000, Jonas Jelonek wrote:
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - items:
>> +          - enum:
>> +              - realtek,rtl9332-i2c
>> +              - realtek,rtl9335-i2c
>> +          - const: realtek,rtl9330-i2c
>> +      - const: realtek,rtl9330-i2c
>> +
>> +  reg:
>> +    description:
>> +      The four ranges must describe the control registers, memory-address
>> +      register and data buffer of the same hardware master.
>> +    items:
>> +      - description: MST_CTRL_0 register.
>> +        $ref: '#/$defs/register-resource'
>> +      - description: MST_CTRL_1 register.
>> +        $ref: '#/$defs/register-resource'
>> +      - description: Master memory-address register.
>> +        $ref: '#/$defs/register-resource'
>> +      - description: Master data buffer.
>> +        $ref: '#/$defs/data-resource'
> Individual registers are not an address space. If you pick up pieces of
> an address space, it means it is not a separate device.

Do you suggest to just drop (and hide) this, or invent kind of a master-master
node which (just for the sake of having one device in a contiguous address
space) wraps these otherwise independent I2C controllers? Realtek and their
SDK suggest there are 4 distinct controllers without shared parts like RTL930x
and RTL931x. I don't know how that looks like on the silicon level but for
whatever reason they decided to interleave these addresses of the controllers.

> Also, none of the definitions are actually useful here. Do not
> complicate simple schema.

Those came out of this non-contiguous address spaces used by each
master, as an alternative of putting just the first address there and hiding
the rest from the binding.

Please suggest how this should look like for such a setup, I have
a hard time wrapping my head around these bindings.

> Best regards,
> Krzysztof

Best regards,
Jonas
