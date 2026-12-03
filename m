Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309762;
	b=4Aq6Qk0RZG22VS70dAL/pZuPckPvT5xcPpE5kD882wOLy1sciefZ0PY/1ljSizEDzzhz
	 keFeTVOEQohaBH3O3GUK+vaDFyzkQ6jBSRk5D0OjY1+kR3WTmQi++YEPniy8bJyZ5Axtc
	 RV57eXF0SoMrrtE92kH7IeEoeXlhC3GDUh8VsOzL7389nfq1xDUFSLLM9GdAtR38fX/MD
	 VvPjcuHF21h+wWHzerax1O9LUe68+j4+RLJ4lIEeuEjWfkVd5/b0c9lFmWEeVb11wB7Qp
	 gv6Fe6fMqN0VdyREey+6biqB9cRKkk6Li3d7hCQ8+itpsk87vVh4vKrnchh0kIsNUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309762;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=osKUO8zG8vucPR4B3MhDwWuZQ/s88+1nt6zU7Karq88=;
	b=KcvGskXdGPGJNDPVgwBzF4TCN+FGlwTGlmwJUuSEmlOqgBw8wqfnmV/9KyJ2ffAp0tqk
	 otEYgQhxuYqwjygPgtGUWYa6eh8ngzvq5CAVpmRb5wIMlhiea4B8v8mzf0Jx2PqpbcHuP
	 sUXX3+/pWV2jQvkgPOJ4TDEQC427v9G4dzMMgW4nGWbyHYXTZ1RPm6ma8j7LnTJwElzRn
	 WwDYaEOFZlsAcQqcJmYLyvgRkdZ+XBWOHnhFFf5oigEQQ/+3dEb+9NbgXcz4Xg4rV8AzR
	 a9DdP+SKJk65EyrxbL7yuQEY7hMdZbv7T8Unt+23mrT61xLasy6XdrLIJ9vxDi4oPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z2bW73ru;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5E6606A322;
	Thu,  3 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z2bW73ru
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EB0951A191C;
	Thu,  3 Dec 2026 14:56:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B56CF604ED;
	Thu,  3 Dec 2026 14:56:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BB70E11EA174D;
	Thu, 03 Dec 2026 15:55:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796309755; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=osKUO8zG8vucPR4B3MhDwWuZQ/s88+1nt6zU7Karq88=;
	b=Z2bW73rusZX3R2Mz8bnhkqzYHbxkEsk3AauylUHiYJbfMmAn3vFBoKH7telmTtgX1obyDO
	6Q6tGEIbIFbL0qkInwlqN7+PVqJs0VLArqQ3dIWCyIJoocCe3xxzre/fVVAWBk9nDcqUT7
	5l1ys/nJ4yX7tKKGfusYasL1nDgcnCoHXcrPvrZ83SdMk56tHQmoothrGTqSUt7H6GwOwS
	4h4xsf6SMurLLVIHI61JZXKlLWm3FdBLT56VB9lqaxaU1NwEufQf3b/+jOt4unUf3lun9z
	uAGTBUdLYZ3prk6SSkAR+XIuzv5Ivggb//DeH4xKzjELLSbMKYKgIAo02VvW9Q==
Message-ID: <65035acd-20a4-46af-bc6d-6cef5b10b5af@bootlin.com>
Date: Thu, 3 Dec 2026 15:55:50 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261202-feat_tps23861-v1-1-7d8320369817@bootlin.com>
 <179630770202.3146.9149495969686010628@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179630770202.3146.9149495969686010628@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/3/26 15:21, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The binding adds a controller-level `vpwr-supply`
>    (ti,tps23881.yaml lines 36-37).
> 
> --
> 
> dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
> 
> This adds vdd-supply and vpwr-supply properties to the TPS23881 binding.
> They describe the 3.3V VDD supply and the 54V VPWR supply of the chip.
> 
>> diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> index 0b3803f647b7b..6e1438e5eb32a 100644
>> --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> @@ -30,6 +30,12 @@ properties:
>>     reset-gpios:
>>       maxItems: 1
>>   
>> +  vdd-supply:
>> +    description: Regulator that provides 3.3V VDD power supply.
>> +
>> +  vpwr-supply:
>> +    description: Regulator that provides 54V VPWR power supply.
> 
> [Severity: Medium]
> Will this controller-level vpwr-supply get mixed up with the per-PI
> vpwr-supply? pse-controller.yaml already defines a property with the same
> name under pse-pis/pse-pi@N, and those PI nodes are children of this same
> TPS23881 node.

The VPWR for the PIs and the chip are the same, so IMHO I should keep it 
like that. I will add some note explaining it in the description.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

