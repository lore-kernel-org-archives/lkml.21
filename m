Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723654;
	b=nxN2YpqLKgFcC5j00pHZdaqsXdHQx3S1xT84RAxKondQZ3wnTzcvpRf4yDERB/08mziD
	 05S6TNVLM7JrsnYd0nom+kCVlgqsUa0YLPPTRerrOyDXTk1fJCWc9zZxfFs3DGlSP1jAz
	 aVhsON9ST6+rof4BBLHkBrYW4vuXX1q67tfuQQ7PdbOL09VjUoUVquqNfk41HV2x3djfj
	 N7ix5+AYkNkUTn6nRgfC2XbiO8vT3SSWaWfJBNwZBWaA7HfwJHm5F5yx6psnhLDBHkbUq
	 AXlurAbyYlhw7QJgYubHPpbHnRMQtKctKCZ/HC+V5qiW+EYon5vK3rXxKddH2+EkcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723654;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=M7oEjm4wxyQ42l4zyAZjCF7insbQK7rG7YBntarZlGI=;
	b=Ye1+qa5iQBkkfPV/HBly0BXrT+XRnBAvnNLFzsZqoUvUJE7JA3DE8I7dPpQuUluJnnxJ
	 8di/kN0BgkmYCyV/NpysK3v+hXr8a/6ZBBpRsk03dxlrr3SM8Ab/b5YeeaBxilOYHhiV4
	 U61w9LDI0fs2aY8AxR+ll4UgvXwdx1N/j0FdSyj4P7q6bwj78zgDI/csdld3C7Jaom1El
	 HUtaeNd+VmzGE9ZsPvtPa2DY/zLCFvkUwMXaDA6d5AHfazTAN13LnaUtE/tRsItqw1LZT
	 Q5slyaT+P1/5b2y7iOsWB5NP74SS2Gf/njKsK4H5MfXAAgivIfXntJF+ODpZSsRBDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=k8PoD9nl;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF893606A31D;
	Tue,  8 Dec 2026 09:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF893606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=k8PoD9nl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5DB0C1A199E;
	Tue,  8 Dec 2026 09:54:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 288F360259;
	Tue,  8 Dec 2026 09:54:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5DF8111EA0A2C;
	Tue, 08 Dec 2026 10:54:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796723650; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=M7oEjm4wxyQ42l4zyAZjCF7insbQK7rG7YBntarZlGI=;
	b=k8PoD9nlNgqesCHX7/EmZ1SXz6Gjm4fZEw2cLH1kECkpnb6Y1KTvEMr8SAaP/ye4U0Qulh
	LgZHtxCWdhYQU8RMexLKcm2vQDP2j3BMrP8vZStudrNpqjcak8zrXaik0XQtoZZNb9TROr
	xX3CTwGU+Aw5tjBYJy2SJNpcDMvBQ7AzLpk1oxOEVWqQa2zNYtOOeR/HoSFtOmZbe9GSPm
	MQlwB39KclNb1s7GeWJw0dCb7joB/mkUi5F3v/nrchZbpnQPPQ79qgiAO8HlItF8JBg5l9
	lCblckC84PniPIIbYJcBllp6/RTmcLoTOEFS+khsTk/nH/7vCimlq9onE/JJ1w==
Message-ID: <70162626-6571-4c6d-857c-b64a6d377216@bootlin.com>
Date: Tue, 8 Dec 2026 10:54:03 +0100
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
Subject: Re: [PATCH net-next v2 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
To: Conor Dooley <conor@kernel.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
 maxime.chevallier@bootlin.com,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
 <20261207-feat_tps23861-v2-1-56cd36af4767@bootlin.com>
 <20261207-decipher-canola-d46222fee34b@spud>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261207-decipher-canola-d46222fee34b@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/7/26 20:29, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 02:08:43PM +0100, Kory Maincent (AddSecure) wrote:
>> The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPWR.
>> Document the VDD and VPWR supply properties.
>>
>> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
>> ---
>> Change in v2:
>> - Extend the vpwr supply description
>> - Modify the vpwr supply devicetree example.
>> ---
>>   .../devicetree/bindings/net/pse-pd/ti,tps23881.yaml     | 17 +++++++++++++++--
>>   1 file changed, 15 insertions(+), 2 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> index 0b3803f647b7b..0c7427335c988 100644
>> --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> @@ -30,6 +30,18 @@ properties:
>>     reset-gpios:
>>       maxItems: 1
>>   
>> +  vdd-supply:
>> +    description: Regulator that provides 3.3V VDD power supply.
>> +
>> +  vpwr-supply:
>> +    description: |
>> +      Regulator that provides 54V VPWR power supply. This supply powers
>> +      the controller and is also the source of the power delivered to the
>> +      PSE PIs, therefore the vpwr-supply property of the PIs references
>> +      the same regulator. This is why the same vpwr naming is used.
>> +      Describe the supply both at the controller and PSE PI levels to
>> +      keep the power topology explicit.
> 
> If these are channels of the same device, does it not make sense to drop
> it from the child nodes?
> 
> Or is the device re-exporting the supply to external devices connected
> to the channels/is the supply also attached to the external devices
> connected to the channels.
> 
> I dunno what PSE PI so I cannot tell, but I don't think connecting it in
> both places is the correct topology unless there are independent
> connections to the channel and parent.

The PSE PI (Power Interface) is the RJ45 port.
The VPWR is wired to the TPS23861 and to all the PIs, so I think it's 
how we should describe it.

Here is how the datasheet describes it:

VPWR-----+----------------+-----------+
VDD---+  |                |           |
       |  |                |           |
+-----+--+-----+          |           |  +--------------+
|              |Drain1    |           +--+  RJ45 Port 1 |
|  TPS23861    +-------------------------+    (PI 1)    |
|              |          |              +--------------+
|              |          +---+---+
|              |              |   |      +--------------+
|              |Drain2        |   +------+  RJ45 Port 2 |
|              +-------------------------+    (PI 2)    |
|              |              |          +--------------+
|              |              |
|              |              |          +--------------+
|              |Drain n       +----------+  RJ45 Port n |
|              +-------------------------+    (Pi n)    |
+--------------+                         +--------------+

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

