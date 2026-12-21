Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893471;
	b=MYobJL9SvOh96C3BEvRpFaAiLtdony81Nd77O8G5dzp479atmpRtfN85lmEOxYlgLifX
	 IFkpEgtiMZHZKUUTmxuO/1E0IUD//7N8ewTFvYF85fhimRCwhJaF5KFWgyXj93Nvbx6BL
	 zsFQPegb2klL4XC0OgAf5PinSPuqB7OfIkKhuehUr9lEzcPiKpA1PBZAYQdtdTcd0GHuR
	 l3THDWP83fW95X+ZWGnKs06dg9IQkLFqB60V1CuYU8Xxe8xse1Puu7PD34tkRAQC2qOIQ
	 ID0H+byc1wgahH9s2q1uWsnXh8ead6Okm2rSFTM+DeEVnQJsOMt7rhI8DXvRStulPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
	b=wyysgCEfY+H6UE/UGyHBhR7Gs7GX24PGLh7vD0xo0EEkMWhwSben83ndF1jcvLyArXdI
	 3I6RLl4MT77B5ABGvGNzw9+0fLr+oXZ+eKCgNmVGjMa3SzHYhf1ZbypBeJhGclbw616Af
	 eWr/Ec2PRLq61R89Y8VTGxBtSHXZl9JodYE2s5AHyTD+PLXwfRwJLwO5GkQLtXySmKFy9
	 JjQIrHsxLkuIFYzE0Y52VRlHTzFCsKc986s+NelMiF3bjhBr0Y61dhKL3Iez7PuQbDxMK
	 T+bVBla1TbR/5y038EimbO18D28X+MxL7LOYyCoj8wVjZDHnK/9g5iW59YZiK8sIMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Sq0qi0oB;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EE2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Sq0qi0oB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec860521d9so100508f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893469; x=1798498269; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=Sq0qi0oBWMGswCkxon00Uwp3JtY3lq7jxRinceWwKQwtozulQhXLlzpMm3YLb8s5bo
         Rfjbv0UZ0XvlvscNK/OibND5IDGOiE2Ghr2wEhRGZQL2G1KBlYPCZl8mpNLPLTg6SQos
         thwdHJMf82f41HIk2A+Ql38EKTAcMHFbwFAEXw8hVA3NfwRVl17EPSHTrYRy1jmsJmkF
         FqC3JShczEpDkKxpGl+fPcnTaBKIx6W2RqaFNS/rGiUAjeacFVVWHm/lIVf8uTGKCGBD
         dmoxawjGoFI35TvFBCCsnYGbloLcOUmlIniJCCCXrXJCSm4g5s9WfOhnQccMIbOG1VNg
         ARPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893469; x=1798498269;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=dEUC45UHkKcgoRISLFC8pDxvWoGN8DCL9cFJSE7eZI2tOMwLKtt1HDbdUmAr+9/8QY
         uiDU98vgeHYTzxi38cBkkLgbfjwgy/9oMXU5msNPs9zq6rDPrnhAlDMkpZ05lH/vcixw
         e3Qg8gKYUTAO+tlup/Cdri8LLN6TO5TYpIXzCl7T4jFveoIBHlu/4pcdVmuRn4hIxou+
         vaiyd6V0CISKfN8Q2ITI9Wnf4iKFKM4Jim+/K2YYbo6kbtNBsPaIzeSopx9IQAJZ9nxB
         42DgpFRXLkLvmdSu6o7rkAzHMGgzNR/2LeA65s4ODmgbJ7bg2Ukn1dXiUvlbIQffHL7N
         0YaQ==
X-Forwarded-Encrypted: i=1; AL+hErHXeSsrsVNs/HzFpS3XX9lMh9M5yQYx/3VK19deCbwsqgGt3HfRIaSZCD1iQsAr1+KvTW4Vaf0kogyMTPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1iORNjBUYhFl8p3IdYzMeXa6LnJ0BG3KXUxWYUWWjXUAbnuEJ
	6H6ORjI8nGsYpWDHNfQIi6g3yVZ088f/65EJbIPHct8kYunWdN6q8R5S8iKFziQxuEw=
X-Gm-Gg: AZFdTZcWCIVX9lRPQonO3zQ4WRgKTVYIqDysuSQG3Aw4l8GdPHYWSQuh6RTFWW8Izjk
	NOAtdWZAL3+rGVHT2N2EjXEF+tzC882OgES3c0cTmzjQ9NRRefcjQ3mhlwFHgkeuW+vlwd3ZNJk
	mPa50OYumrKdEQIIWraDYEEmqnhQx/Nk9mVstw5bwwSqUvitIr+WA4MeXVChfpip1FokIwcxcW5
	HfBayxzl/JE55ln5UAV80zPOW45u05YxXNqMLdrGSNUWLELluLYXmG/oSYoVY12sdQQ/RCmEO3X
	OqfCBE2PzgXbTB0QROMBocwzHUzn1F7PcoMveUL4hXz/5CbpFBO/SPpao9mvetdNQpoA1gbkYJu
	CEuL0tu5xyTb1TnfjHgYWJvbakuy7wBRE4Q9lyliDHgk2aH+tyJpceG3eUpFo25M/NDwdlwMnb3
	vDtK/XVN+rRquYvEUgl9vxbWxCWDJYK8knNi3zSKijOAecNctnHpAtnU+zORxXkdHftvmci1JOR
	E2jkJiaewC1+8l4QiLzUXJL7Ee/rTbaTlQeT7Ziuqg/5yEHZ+O0U+Tefr6xEnZd1mZNcb7OXJ58
	3xUkFW2OM4fySkacmFh7YcZd90BihiuE+S0Alg7khHImSao1lVzdVfss2REltAql01EV
X-Received: by 2002:a05:6000:2082:b0:4f0:1ec6:fdaa with SMTP id ffacd0b85a97d-4f01ec70058mr80034f8f.37.1797893468338;
        Mon, 21 Dec 2026 14:51:08 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.2224707241935657841.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=1047;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=zhe3StB91qXXDaPyqQDLg8HlQsNzV1Rb4/gkl5Uiapk=;
 b=O6Bq2iXoy3IKha5/PXmjVTUk0FCfk89SIZSw0BQdq7inJRDR1mK3AgHiG0UNx8gib/St85Fkw
 MDn+c7ISL7AC2NqZ+RP0RnxAJIWX+i+RX4lvsd9uEhT4nYRBNGxiZ9p
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

> Describe the host BIOS SPI flash connected to the SPI1 controller, so
> the BMC can update the host firmware.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> ---
>  .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> index 8eae2b91feac..3cdb90ff999a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> @@ -300,6 +300,25 @@ &sgpiom0 {
>  	status = "okay";
>  };
>  
> +&spi1 {
> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
> +		    <&pinctrl_qspi1_default>;

You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
explain why you can't use bus-width 4 if they're wired.

-- 
Tan Siewert <tan.siewert@9elements.com>
