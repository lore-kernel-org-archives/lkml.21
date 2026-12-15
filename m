Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396543;
	b=3QUz21TdGkB1rchvXG2zIttFudG7zNNuMKUF11MJ44zZ5q6LpgycqElUqd9Z6mgbkfT4
	 +L2st592gXAlSGTKXkVRlt4V0Uf3jsb/l1OQbTvDoWP1DFsOHK5ezM2/ewKZwrWLDwP9x
	 F5r/lwjCXlyIeDNNhrP0Znrr4oub3JMvcD8Yt4iRTBLPBjHn7HD2+ST4hPecDNVS8GMtq
	 WrM3SQho86Kw3jIfwbaJYoXRAspaU8pNYZeuOsge0RWW8yC04dzYaFd8hh08Zayr6Hgwi
	 yttIhoEWfdtBS1kFkr0wss/XOd21b465OcAh+NpS2TxfFFDBogiNgHNEtCYyF/M26Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396543;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=8mwm87g8T05CWfexEvXhIBGQ1XCHgNf8bs3GSWeFcE4=;
	b=Woz8yJCw33xFgcZp569e2Wp5Bzj3GqGRK5fw8dVhTRiv56zyEqBHCI65fvBIfFoK7yjP
	 gMdnK2/gzw58jJHQg1meeDoaPC5Oy4WKSt5AEB1i1+Hn4z7HOr5v/wPcDDgeyfcXX4SE1
	 /8SpybLB7IsdchNIOvSuKc6T+kDay27v1e0RV2pZfUUoMiok0IlhG0z4tmn6xM0W2PAND
	 TSWTz8Gy7Rx9X7vUFo61qM7c+cNYuQKM0vp4qqbp70vuCdMyNLG5HVINX3efQYE/+Jnf1
	 9muggT4lbPFD7wgnkeDI1Iljrj+4vm+gHvdmbzBZxsZCC8J2gq1yPWTxBphdVQP18dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=okV06sCE;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DEE606A321;
	Wed, 16 Dec 2026 04:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=okV06sCE
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jq1f30hJqzMlrm;
	Wed, 16 Dec 2026 05:48:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8mwm87g8T05CWfexEvXhIBGQ1XCHgNf8bs3GSWeFcE4=;
	b=okV06sCEmaVFeO8y3Zilyystbb4CDPfVudip550WqDSIjQ96NwKgRRfqaF9nmkGQkSDLMN
	bnhA+GAN/Mupq7x+4IXmA3SXWBgR7de5jIKe8o3tH0ffpVDmQwnR6ZA7aWLbjVmN35+5xj
	NRx8Y7jf+jeiqKdkzmA9AwvSltlFYwbOpNrH5jEuUw1VHklFBOG/63PiAJQh2A2qPwmaCy
	Cak4TfVK2gwsL9XSh/XakD6m8SKn5nCjrKo/6ZS/XTtN8v0MMo9MYU0snU7krwWvlPQAlM
	yn3LTdpqpLEo5OVzW2vu3iMx07HqOhM4aoGRkpE+sCclN0tg1OPDIgNItkHpMQ==
Message-ID: <ae9e2d84-88f1-4bf2-a09b-54a194c1d634@mailbox.org>
Date: Tue, 15 Dec 2026 17:01:18 +0100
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
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: Document Renesas Multi-Protocol
 PHY driver for R-Car X5H
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Biju Das <biju.das.jz@bp.renesas.com>,
 Conor Dooley <conor+dt@kernel.org>, Hai Pham <hai.pham.ud@renesas.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Magnus Damm
 <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Phong Hoang <phong.hoang.wz@renesas.com>, Rob Herring <robh@kernel.org>,
 Tam Nguyen <tam.nguyen.xa@renesas.com>,
 Thanh Quan <thanh.quan.xn@renesas.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Vinh Nguyen <vinh.nguyen.xz@renesas.com>, Vinod Koul <vkoul@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
 <12fa1c54-ff09-4194-8dc3-7e6171675a46@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <12fa1c54-ff09-4194-8dc3-7e6171675a46@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 1df53b9cf1d2a88f260
X-MBO-RS-META: fh19meyqts1syjy31qj4i7z5f3md3tjw

On 12/10/26 5:20 PM, Geert Uytterhoeven wrote:

[...]

>> +  resets:
>> +    items:
>> +      - description: PHY0 phy0_phy_reset, and if Ethernet mode also
>> XPCS 0-1 reset
>> +      - description: PHY1 phy1_phy_reset, and if Ethernet mode also
>> XPCS 2-3 reset
>> +      - description: PHY2 phy2_phy_reset, and if Ethernet mode also
>> XPCS 4-5 reset
>> +      - description: PHY3 phy3_phy_reset, and if Ethernet mode also
>> XPCS 6-7 reset
> 
> Drop the "phyN_phy_"-prefixes?

These phyN_phy_ prefixes are part of the reset signal (in HDL) name, 
that is why I kept them, but dropped in v4. The rest is addressed in v4 too.

[...]

>> +        clocks = <&scmi_clk 340>, <&scmi_clk 341>, <&scmi_clk 342>,
>> +                 <&scmi_clk 343>, <&scmi_clk 344>;
>> +        clock-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
>> +        power-domains = <&scmi_devpd 17>, <&scmi_devpd 18>,
>> +                        <&scmi_devpd 19>, <&scmi_devpd 20>;
>> +        power-domain-names = "mpp0", "mpp1", "mpp2", "mpp3";
>> +        resets = <&scmi_reset 340>, <&scmi_reset 341>, <&scmi_reset 342>,
>> +                 <&scmi_reset 343>, <&scmi_reset 344>;
>> +        reset-names = "mpphy01", "mpphy11", "mpphy21", "mpphy31", "mpphy02";
> 
> The SCMI clocks, power-domains, and resets do not match the hardware.
> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_PCI4
> clock :-(
I will do v4 on top of the remap method, so the scmi bits will go away.

Thanks !
