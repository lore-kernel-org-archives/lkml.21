Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313735;
	b=zFq4MUix8/bE7U6rKdomvWDJwqlUUM5avuz3SwlhloQQP4d1Gn41/ydnAs8xT+PUxf3T
	 R4jQ4YRgnpxCo0TevyprIUvMn3a8nEQYf4Hudkwb8DtHlvWbeiXa/p2M+7oDQQSaWtRQH
	 SqWAG7kGeqoqrH2Xu+de8hERtqI9CdR2ROsmu6Z6dZDyqEzvQoNAzu56XrmIkmOY7QnCc
	 puoWmX+ZApVsDND0M+7B0DGj71uCPoStt/i+GKJ0AmEau7uDz2kRV412vf0Xeof5AP/l6
	 ME7Y2EyhGz4c6CrqrUu0csJUXEDJlf5h8VT+1TW032rmUbIK4ao+ZVwmR9KelV9PcNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
	b=4XYmC8WYXrZ/iaRusZmH5RlyqzDzwlE1MKyYpM2PTrIW5Iw47zIlL1Ws+7JbTlMU3hsi
	 ws9KgTrJaDb9MkBcqjConlhMlFWmixo1n6d8p9/y+9+sRl0PEbPvoxUc/AyBmTYibaOfC
	 IuOTpCiyBnbnqoDZnbu/y3y+Z8zEAhANvcVN3pWWEeSL8/Ed6rC2GEoB6A8NTUArsZXIz
	 T7G0aaDpHzMJfruMiyBkPeovL1x3f52TDN7j8zVmy0PatobmyQ0drf59A5gRPtkppFb36
	 j1P5kTTlv6v3TIegs/IDsSXHzxg0vE1DoWr8BtfkheHn6Y30ty2IuU5jRT057p0mz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BA1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so181336a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313734; x=1797918534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=e0q5ApQ5tPB4t4gQs9PiPNjQ+K45VO/pAUm4D7bWC1NgilbTDAOBoUODSaa9i78sKx
         UZVMuSZIBxcqga5c52pOn2qXThyDOAg/Jy+TSaVWSU2W8HBlYqGtG88FNIR7y2AlbTwg
         ZPr3FtbJZh+VJnzJ/difAGQ2s+OLqpsSkHTdZD8T3kvpx7Kk+LxyNeYMUDBRxna2wUEC
         JtaDCdthQEKrF4B6kQvosU9VhDwaD+Vplnefg/KIHpNStqMehpSVa1t1gO+NAYxy9/IT
         04VgnZFZleUvt0mzco0Xet+P+wh+0Nl+VczF4pasWt8NpKWfBPDTCsY6O2E7pMsQ/2dT
         jFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313734; x=1797918534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=lzojBSRoks421FUBqqtDWT+yucOzHVOkixQcETItmzDuFxDmsYaLvc7ukDUf1KjEKA
         8jy1v7Ferjt/JPIa39xpK6z6CplKBqTg2G7RWva5HurWdi4HTsyBfLPr595sntw/u7HY
         MEwnBo9y52WyN5q91JEtANLTaobzt3B2tElyDhQYBugLc2UUIL/jlVCYcPmaStaa6k76
         3cW79l9HzCVHW2DGiGmgxflwyyLrD3/erQX7wZtmVEi3tTD0ta79pRcbOtMOESesQn6d
         x4+4BAS1uSOR66g2La/KNqmrGih/cVLutPTslH1FpSdHw9zmfTYkfTzDP3X6ABpTc8WV
         0A0Q==
X-Forwarded-Encrypted: i=1; AL+hErGUlJXGgEVk31+zvkA7InAR9Tjumlo2rrCxd5dwxK9cFf+KsdW36WXMptlo6lTj25fa2T8XdnHJVc8OBNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSathaeDjWd2kWhEkfS0gozWYgxNS1HAnyIpmhwjqd4rlsV08G
	B0TnE/tue9Ji8X8+GD9S6pu8E+Rslde+cHBcOnKSZh/TqJrahSw+qY50
X-Gm-Gg: AZFdTZeaoPNX0ITh/SbKubgdwBGpb0/219efP4zpoMFbJ+z8jyC8jX8ZNVuGTygoQV+
	39T1woSNoGQ/DfrKw8hNI/KwaXsbkass29bGQpkTwhqdJFz6qbjSczzSQzR90Da1a6td7JSnjCI
	W9ed65slloQiLl9MFQ7pFmTBsvBamSv/2fI45SFZJISEGLb1AazJSqUU5TYpWcy2t6hE5a9H+kk
	ZvK1eidZgqcLxJe7W7+5jZgaLaEaoOM1u1ZNDLCt3TkISXBK0ZqQ/Z7wKNN1fbr78uDzyf+wVEx
	qkZwXhXEr7g2lrvYN9aOJsrK6SYY7eKtW7fByOKBhPf4xAijUZGwMCEQ6ts2gRaj/P4RVWe43cz
	l4vjR9ALGytR0Gr7Hit5iQiJJel6O1HWQSEgEiKzRpDEunnue5340QaVb1qIo3yMLwBVvaFjsKo
	nZaddurVK9OKIO+O6PLsMWOKMuOGNA3GCg7DULsLRWBjrKDXXPLnTYTpB0rzM+RlLr9R0llfhRh
	rba5WuPss8eGvrb/70fqlITwKpjca4mSEIuVoR1enWTy+DUPXtUs5tI4M8PQHz5zjzujN1Llubw
	T6VqhsKAFVSyP9plRC4gkE3jFsonZXOtXdmQ4ZOWIgxoy7dG9UMj+MGZA/xaAngHt35by+utLnK
	895KW6mE2cj5w/d5rQsi5ShPHv0DUSZ4=
X-Received: by 2002:a17:90b:1dc1:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b931377806mr1244302a91.65.1797313734016;
        Mon, 14 Dec 2026 21:48:54 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1487343a91.17.2026.12.14.21.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:48:53 -0800 (PST)
Message-ID: <eccdeb0a-bf8f-4320-aa4f-80c1653ba03c@gmail.com>
Date: Tue, 15 Dec 2026 13:48:48 +0800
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
Subject: Re: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 stable@vger.kernel.org
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
>   3 files changed, 14 insertions(+), 1 deletion(-)
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang

