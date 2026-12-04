Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406338;
	b=3q8Y0aeBOCZwotKZuUynvKiKhss9Sr8BoZnXL1ws2VTOIi1pBbceoz6y4QGOVzRTwbGE
	 nQaupHqcTxnvseV1V8rYIWtqJpXvB6Y1n0L7LDMc/RXctpojty1pGbE2GaLkOGFUBJYaj
	 PHcemnbhJ0Xwmir5LJbCzwIzGMuI6rsIQ/m+EOCyGdh9ey3IFpHA5XbTVOf8zH8gsL3KJ
	 cg/BSgMqUA5TwyIeLCsgz6BiJNf82Mnda4ynoSz0dtmBMrNG+bEaVEvzSNpLLceoJ9lZA
	 YNS8tLwJ/Ndma+gdIZfnVbV0JS7i7d07pNFY9OfVe5J1e8ZvGvylH0WZ6TZhsgZpjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406338;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
	b=rKEZqTduWNuB76ywJdJRiqBAX7xLlR22QyVWh3R69nR6CBGczzT92o/JRJtuo9Vo2xTu
	 DOIpKmVBoi8Q0E4J9nDvbBz3S3Vaf2xPQGrKVNVF0ARTjOUMIc7NWD7uD7VqRaucsSN/n
	 V7WJZJKCGjtvCzStBtFxkoBdKaeQgoOnZatVwISb4c7FtY51XgmA0rnC6AL6tG5jxGier
	 GJoBkJvvjWtxYRLCmLznUmQ2VsPN9rcFVimMuKoSRR0XRS1M9jRqdg12ZjAviUXq/Xs8A
	 Zfmufv2gMWU2BqLyExQzUnX+2OQvv4EYY3PaNCTXQWUf7n/jW3YNyubLtYDcEeoBVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVd7i2Ga;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90045606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90045606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVd7i2Ga
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386c71feeeaso1532961eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:45:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406337; x=1797011137;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=ebGqrUOClJ6/9S2RDlWbeyJeaFwM8wS6AavipXLQW437YCzuHcVYx6opJlzP2e3hMr
         oxWnaxnOALGAS47bRCLPcCUpNH+KtQs4C2z75HAvK6eD2M4SqBiybyBMeFYOO65WTkHk
         IOxG90INjeXN3WM263HxEdcaiUcmVlJ9zPcm5kjvBADsplUMyev7Olbo5rMs0P51pViL
         vqlv1Y5EGvl1XZG0Ddg6glROHbuIt7q0f/uXCKzbamimIcyzdH8u4BsoO8foigUZwXD1
         uORZ1DSF2fXHcBnk2WnHM2X+qe/soj41hQbAOlMssyuLXjWB5Or3HSSH5TfgwpstMWlS
         3c0g==
X-Forwarded-Encrypted: i=1; AL+hErEY0CYyvHlxuzygQ9ku4GAOuqD6EMkV1xQ9R41ei3XAGNNn5FnWzHr3uk+fI9TcLSpphrK07drpPgymLx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVHzoPfdRrkdEn/thJdm0p3ICmLjbOJVeU3/9j+E3T2WkhMocY
	0qPGNnwZd49mKv8BDtPyslwGJmmrE8PNVuntnH+DIhHr3fZqJ3wk3r7n4Wm1V+Y4qOduCYBxUeH
	uvQ2CoRMq/QnpybIFC6kOKOFv8+m2MIfXRBDDzkfHkrbiOKrME4lTmaz86HiE6YMaJpS+AV50nM
	dT0XBrrVO6qyb9xW3Md5kJJ8VUwCZu4tXsu/75IrLap+gQoQ9rr095xqklernDOE25hdf0OxREZ
	WsjkUfL/MRwNe0V/rmq2yBV
X-Gm-Gg: AZFdTZfdacMnU3hOpXuUphvIF7BqwRcAw1YuIejQZbfsafeKBEOatu6dMDo2Y5/dHfL
	oHvK9FamOtypPhRIsquf/9lFLxjYPH7FbQ21aB87dE5GqZlhwi6kLqUW69jRrNu5pul+fpcIVbH
	OpGhVW4mOD/y6bVdiIl1qdKl72ApzQiL7xwGJWNom3wV+qeo2EJeRNQ1bZEYmT6p89MOI7Cjr2M
	uS+0Z3fMywjvwiYeyaT1yRKMwllj0f65FLhBDB52XLY6ycMiGkqmqL17QzkD95q7PWVG+XCyvZj
	zh/royICTOICHATYAGS8DRn/BfCa0fgUM19mVz1ClHHtG99RhAHwF/KCax2x9FpY1FN1/xKhoPh
	yEwCSf13HXxXdf2GUZFqLcyQ9//BM7oSE2v/DaJWGkRMp+dw0U1mShgzmaYyE1DfxxLNY25/Yp/
	iPwBwZeca74Dcojm7nh94L4OpdPz0nvNGko5ojt0/bMIc=
X-Received: by 2002:a05:693c:8085:b0:382:c1cf:163b with SMTP id 5a478bee46e88-387521f7e84mr2433324eec.32.1796406336355;
        Fri, 04 Dec 2026 09:45:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875219ed2csm435104eec.11.2026.12.04.09.45.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso727380a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796406334; x=1797011134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=SVd7i2Ga01vkQ7ev/LGtCZiV1b+ataKMVuyrLVPQorssLqoOYe6U7nBsSAp7yZmHCR
         7VqqZAvE8ZAxb1oT4UQsJxYftStttBTYK23uQfHOyTNse3P80zWU3WWvGSKgODhjwJhW
         n4W58UGIXGXdu3O4pDNsGfkNtanbd7BF3FRrA=
X-Forwarded-Encrypted: i=1; AL+hErH1VXCGjAl3eMkSdNVOl37ZLRwibn2PrjgOzYCeqwGAJMQJYymfI/8q4jWYFkh+2Si6lsr4BCUTT6DKhO8=@vger.kernel.org
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349394a91.53.1796406334031;
        Fri, 04 Dec 2026 09:45:34 -0800 (PST)
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349369a91.53.1796406333611;
        Fri, 04 Dec 2026 09:45:33 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm5026983a91.16.2026.12.04.09.45.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:32 -0800 (PST)
Message-ID: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
Date: Fri, 4 Dec 2026 09:45:30 -0800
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
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot,
 MDIO and SYSTEMPORT0
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-5-wafgo01@gmail.com>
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
In-Reply-To: <20261204151052.393800-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 07:10, Wadim Mueller wrote:
> Add timer/watchdog block, reboot via its soft reset bit, the MDIO
> controller and the first SYSTEMPORT (WAN).
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> index 485863f9c..e1d20799b 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> @@ -152,6 +152,19 @@ nandcs: nand@0 {
>   			};
>   		};
>   
> +		twd: timer-mfd@400 {
> +			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
> +			reg = <0x400 0x100>;
> +			ranges = <0x0 0x400 0x100>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			watchdog@80 {
> +				compatible = "brcm,bcm6345-wdt";
> +				reg = <0x80 0xc>;
> +			};
> +		};
> +
>   		uart0: serial@12000 {
>   			compatible = "arm,pl011", "arm,primecell";
>   			reg = <0x12000 0x1000>;
> @@ -161,4 +174,28 @@ uart0: serial@12000 {
>   			status = "disabled";
>   		};
>   	};
> +
> +	reboot {
> +		compatible = "syscon-reboot";
> +		regmap = <&twd>;
> +		offset = <0x8c>;
> +		mask = <0x1>;
> +	};
> +
> +	sysport0: ethernet@80400000 {
> +		compatible = "brcm,bcm47622-systemport";
> +		reg = <0x80400000 0x10000>;
> +		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names = "rx", "tx";
> +		status = "disabled";
> +	};

This is dependent upon the bcm47622 systemport variant being accepted, 
you can omit that for now and add it later when the binding is accepted.
-- 
Florian
