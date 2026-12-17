Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551013;
	b=KuuyCkMjkABPMLJlea9Ed5/yv8Hg0kBniyDC12KmI9OlQivk+Z9HIzly2FTZ6PVnUWFM
	 RYM1pQNOsdTy1R96InZDubXU2bxJlVStYq11q9enD02DMkGr7/BmtBkuUopDgw0n07GS3
	 ZaxSjhqHKZQmJOAjcwUsszPLrbYWvAezaJX3vJdQD6ebBa+OHsgiX0+uLNUa45bip50H0
	 hax4U+WQiA+oMwdiDr1bKhdm83EgXrYjKwLnOUO9Jflk+yfAWew1JQ4vjrRghS3j0msR1
	 8RHhKNc7Bsl2QFdxA9Zo1/gx/R2KDMBChNJhn2AVCFZVOeKYE/tAfqcXCEtcCJ23jqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
	b=cXyaM5nvPIOlLzl21wmz9jIrsjM+OL9jWUeWSLPOnw5OhBWZzepNYhslWkhQapPg7pBf
	 /JDH8J9CmibgjOarpnuNoHA4qaKV28HSvOPWC1XKrUnNSF7gZNOBNi3bJn3/0vaN96NGI
	 CqaaeQdBrniOwAJ34oElHPKObN4VtSEnrZvQTYdpnG7aaiWnoi6DEMZf8qtfvPs3gmMeX
	 XlYtbxgoN6FSFuycbrPAiuEjmOjXRQafOalIVetCsq2zgCtOOXkv2lsW57s7ofeWBm5Ch
	 eLQkx0Aldj4pwYAZ+506Ffcp8bMrxoYRzHDPL51czJ3P/57O5DuyURbsVAOANoK/HQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CC8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CC8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f052ae3c86so7316985ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551012; cv=none;
        d=google.com; s=arc-20260327;
        b=lJM6ypRh1fisBKjttTvc6ebLQKTr06o/5dQDYdIbhjz71Xq5TlE3qHpHfJdZHh2m8u
         DIc/5+nJPAXFMhSfqbDjPXcdokLEJ2cE4AzGL75YHDt5B/IgA7qO9FPoCEq9P9My/Bv4
         X4KNeaKT4uhspi3jgGl9+5nYRDDfNuOhOIsJdvsa9808ofzB/Xnz0Q+YFhNsxfd1VIoV
         cUi2X5YY3Y0o+SoZZiXjvOZEnlzPAIXiRVL2L5TTajQgMbzwW/hhIcJe2mVgmyEFs/MN
         isGpabiEP+g1ZD1UrD7t4MbZYZY+3fWbE0IvHe1uaxYemSBpvXlMF2xHz5mgMLcmpnp0
         D8EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        fh=ctKf45QVmRuVEMgSvSNEdXnWCxI83JTwERki86zVlBE=;
        b=hBMk0nOuQw8bhazu57CDVHXvrzkMQYVGNOXhcAMFtHHKiWnQmi100OzKQ0oY3oEfUW
         ePwyqUtb5nJVHmyJAoPqhbWLDOy6VgZ+D3yjnJIvFy5mu0mPE5dyvChZP3Pp59DseVLC
         Zdz62mGQ8go4bL+VlPHJkYwPxzUIw/nHUUhzNf9w/peJTacvkiEwykWv55ia88G3ucSj
         do24ZIrObXanUH7isaMyv9Nsq2Hdlp1KwiU5isKXx3f5JAg61DjhRBzbnNufMvWqZD0V
         9k6XjmJ5yIIdTOqeBFsQrdVNmKTD6eBrUgVomExV80r4i+KCN8R5/cbqGVLifrzTibb3
         dYtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551012; x=1798155812; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=hh9OWMaCTiQgsOc6r35UWypGM64Tyyo+p5tOi2MStVGCC9bulBebuS6u1vBjQ3rfRx
         R4CQIUU9ZSo0OpUaL3JgwkZEDjhZ0dYThhlQh30uppADObim/6h9cRDqvHZXmFLV45ka
         Lw0UQRMZS+SzKux1Gg7ukAEP6G5c/zlcgEfJPevRH7hLRpeojW5jBmB8shkF3quHwnCR
         +Obdo0ux9NZ2GLQs7X1nfhm4OjATKcv6+pXWjmxju1ac99KcNI3V9gOjtmyWXpwKr41W
         HBGYCuZf2eGR1rtd3OS8bSUbUnM3Pec+Qu2gjG/GnwCBjJnToHqQ0pbRK14EgErMa7Xk
         iJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551012; x=1798155812;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=u4TIAPJD7J7jXwygP3713BB/6oJobwotXYMkSY37nzxz/DAHHqSCc/8dHKuFpjFdUh
         rs/HABYLfcoSseGusN6wyKjIZkOBxTWUrSPXyIuI+Z32A3R1UD3ABWI4UHzNNdnaBi2c
         hB6qnW7r6vtOex3uVZhhgiJOwxseKqn5xxiH5ksN7Fu/EM7DN0pYiYOwZiH1PKakyi4G
         wwc6hEHC3hOWD/vJrw9XXdukg9/IzBO8aYyiUEmUz1+On9/x9nxsP6e3qcADlH45Vcvp
         23OpRqLNQZGgkQyoQ1NXbrGeMTjye/GaS/ZE0kmsyUo/WPtY/KUSEvlSewYGUOcpW/UC
         bHcw==
X-Forwarded-Encrypted: i=1; AL+hErGYtJqMzmC8hCGebL25AzJGak1CwpbgGVUCq9n9XDYg264iA0Qb2NTvCuNhVHK1o47rdEok3Ixwqf8rrYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Mdcxdt2IvhVOr12mYy1HIk9vfCcXVLoDbX7FEJeSUT21dZME
	xicYebYFhOXwjZJLKvx3XtLNPD9uglAr0OgRev3Hcs2xkcrTJbqz1FjhdvjLMsVrzSsoakNOM+S
	CkgNbf7xgYiy98HaIh8bUw0kNRS80VQ==
X-Gm-Gg: AZFdTZdG+ZbrcDZQuoyPOufE5W+5btywvyN/zSVIEovxr8DN+yf2l5G5Zd/JloIkviG
	4GTgcrnum3QHb8QMHcukXBNCtsZ9HX0BFqLtA6yOJBVFvdVt/freRE7X4ZISzfciDp+Sjd0pc3q
	SUDITzNMTAO79sr8MAUS7Q3+dzUk9VVVRdoCScGX1lhutvk4PeLZGJ5qah7z98O4Pzm2eA98y8v
	QU95xamnEWoUPr2woiLDjwFqTkFjWdYZD74BN9zqkNXJ0EWfDs4TdRIwCWQu1GjUpX4/i02kN6D
	ZhY3sCPwcxixVMET8aTxTA08f/BgB/9YcvGkfD9v3H4QSRVhb7tMHjACvWnpPFob0m6mGAGjji0
	ZGXAFNIcSyvhAMo3LFQ6b+3YyuOGAoLrwSPi9zkiM8Vuq2OrxXk/ee/rWIg==
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f5488823c7mr29679385ad.5.1797551012043; Thu, 17 Dec 2026
 15:43:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com> <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
In-Reply-To: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 18 Dec 2026 01:43:20 +0200
X-Gm-Features: Aa3M54r2aWStGQl4lR3P8pDr07onG-Igy8eNMn3TrKGzNESc8FarOJYHdC6mRBQ
Message-ID: <CAARotkdAyAJVz8MCi7MvGm6Y01Fgew3E8MTqGBHAr3ppVehNRA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
	Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 15/12/2026 10:39, Konrad Dybcio wrote:
> On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
>> From: Asdlerto Korry <korryasdlerto@gmail.com>
>>
>> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
>> smartphone, which is based on the SM7325 SoC.
>
> [...]
>
>> + /* NFC chip power, switched by TLMM 42 */
>
> Some of these comments are too verbose, e.g. this one we can clearly
> deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
> other part of it

Will drop it in v3, together with the other comments that only
restate the properties.

> [...]
>
>> + /*
>> + * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
>> + * have no headroom left and the touchscreen loses touches.
>> + */
>
> I'm not sure I can parse this

Sorry, badly worded. S1b, S7b and S8b supply several LDOs. If these
SMPS run below the stock voltages, the LDOs they supply have no
dropout headroom and the touchscreen stops reporting touches. That
is why the minimum is set to the stock voltage. v3 will say:

/*
* Keep S1b, S7b and S8b at the stock voltages: below them the
* LDOs they supply lose their dropout headroom and the
* touchscreen stops reporting touches.
*/

> [...]
>
>> +&ipa {
>> + /* the IPA firmware goes to the Samsung IPA GSI PIL region */
>> + memory-region = <&ipa_gsi_mem>;
>
> Please rename the label to ipa_fw_mem and drop this override

Will do: /delete-node/ &ipa_fw_mem and define ipa_fw_mem at
0x8b710000 (0xa000) in the board dts. On this phone the stock
firmware loads the IPA image there, not at 0x8b700000.

> [...]
>
>> +&usb_1 {
>> + dr_mode = "peripheral";
>> + maximum-speed = "high-speed";
>
> Is that a hw limitation? (i.e. no ss/dp altmode even in
> flash mode?)

Yes, it is a hardware limitation: the M52 port is USB 2.0 only,
with no SuperSpeed and no DP alt mode. Samsung's stock DT also sets
maximum-speed = "high-speed" on dwc3, and the stock kernel has no
DisplayPort (CONFIG_SEC_DISPLAYPORT is not set, FSA4480 disabled).
I also tested it: with the QMP combo PHY enabled and the controller
at super-speed, a USB 3.0 stick over OTG still enumerated at
480 Mbps.

Thanks for the review!

Korry
