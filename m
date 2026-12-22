Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955801;
	b=Wdb9gzHD6lfy1f9vgwE4jjkLGygN4MxAci3X7eTywc423yOdQpY0ovdsxmFv83Klh+1e
	 /De8MspCtH3wOAmqn7mVKxQdFj4NJuX6GneXDYvNjIQaiC6NFgleKqbmFLcrtGUOa9ldD
	 ELnwFp3Kg4yo6iemJ63DudmfpbXBpk5IE4tNSwuVbPkWRrcrHvqu4+MD0UdEJdYeQ249x
	 iCbEIF2tNi18GCGopB2t3RlGEkIqv6iFwp7zwW1IOSAVyUTXJ+/abQB0w4OZZ6EHqIZpA
	 r7xcObnQSTR3qxE+ihr0L2Am87E95Iy7b0qrP5Icd6UpZwUm3V0Z7CG9XypC+nBU9iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
	b=0+o8RHyRm6LWWUgFt0V5AbCyBQN5yDw8CIS8GkF7g1O6IOIwjHFrWS+w0MWyf0ESVsaF
	 DW9QPFuDeR3/q0hmCQBaAZAQ4ZeMmp8OjL86GfDNADsSulWmVkkZiWawnQVwobVlrqK33
	 JjyHifZxFVPHrCJhJb/gvIqRwSS6ESdakJUM0MobtAYmfHQiokKciUBQHi6RtbOrlK3PJ
	 veVQZ3r2FkSt5Nc387pgejBws1ZYp5Pjc4kd7KIhSoYUeU5G+cW8Sraa6cG/aYXHCS3gO
	 SRuMV7nMhQYHyL170PSpJdGsR3YbniniQwUXQ9Ju+tnYNfXkdVwFLMdG0qB6td7IIYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH4u9lK/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58095606EF36
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58095606EF36
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH4u9lK/
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-731ddb224feso433479eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955800; cv=none;
        d=google.com; s=arc-20260327;
        b=DgzKJ6HsCxplB2NL2fF7nORxsGsNcUNLWyaA6T0M/pMAlthIYoWvwTvgRNSCiHSGv6
         07lkiuvSis62ozHRIdAaFACHXVN+L56bGWdAyp+OP5HqiFzFC63qV/il7dRPVvNDQmxz
         t6ZsNMCQgxNGhcx80BpjXeS/5THUk7kMqOOCnt+cNlaev0ASlHLHlX2V7R4CDwH7EXfx
         jmSqGU+vrPKjwpzoZ0NSSt+rsav9gN6Bzyp4XXErMlSMCoNYenvLDgQl2Zkl1g3oxv2B
         B8fyIMqli1OSjr3MN97XuwsW5EMdeMsRQ4n1KbXVZrisCcXNgcGzJ0lKYPw0QJSMPUej
         6WdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        fh=+D/w0Fg0jGtFRU7jqVmMh5/ap0082pje15igrsQUhyI=;
        b=F84bK58h/7rEL8aK9oLO2Afcb0G33w/W5UalUNsyNThdPLz6TVmE3zbK9CSzM9pfGZ
         wZYMhuT4VMPBYkWOmyGVNh32BGfai4XaLZ1+pk4O8QoDvttBGxneYUKz3cPuyrZnP5dD
         DdvxgmYHidupC3p15EiW5DWKSJczUpnxUr7+nMOxFaJkRAF1U8IRSJLbK4R2jsXIeRDZ
         vAiItnSQ5BAb9eAZ+kSqY5Y1K5M6eqrPwh8slQ6A3DA2M52r6EMF7r8eLcKxlMsmNQqa
         OAFiofy9NXsB7zu1MYRwgpfFFww6nuRoxkEjweyNxB9DzMD/Bh6Md8QWczIO1VxNjSR0
         fsVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955800; x=1798560600; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=OH4u9lK/22wdrgBv0Uoo5hjvQKM9aWPXGnsbfNeeQZvLGGA/udsI1OZz++7Q9wyf8P
         66dbbVWWC2RlEa85Y2tG9WKxvkuHW17jKuXC3HZrZjce6QPt2tGJFW3Nr3qfhED9oTdY
         QHEPcjop9dJpXtjAP3qhy932yWQZaJHwV1rNW6N7LDejwnC5ivsUWmx174z2I9T5QhES
         1M4y0wYmmHDLmymRxapbkJootX7Uw/cterDZ1bXG+wrx/HRB/zfKJbI+VhB+BElk9xso
         D3QqHLdNT5BWiKyyGk2LC4DTP78dZDqRf2Rulg0vf3BFy9VKG4QbQaaIWuQmPjRhp6Gq
         nf/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955800; x=1798560600;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=ykVlZdbHcXa8mpbPyR3/YFg3HsmorTYsHV8Sq7Gwzp3Tt9iZlxCv38FOB2qz7J60y3
         B3orxV7o0EQDcG7ebAm6wdH9aMJyw2vNOtgmpUGejiH3M5/Y7FlUTG/0UCFqJL2JFuQN
         pup8ks3vJ8X5KIomgXIY89WuPEq0/w6xVXyr7AyDBJwzkvXBkG4/weo3c+etHcghCEQR
         6EHgrep8nhXSaoWei3igDTC6ETIxHjSHa457wt2vHHP0a0aycBEpLzAozL57qT+Olqub
         cKCBkya81+ih35TuPr1N8BONQVP2BK8r3LgFNFqoirJh34/jRoJbQpNBmPHtjuRGB9s7
         7MIw==
X-Forwarded-Encrypted: i=1; AL+hErGCRlfxrk26bsOmGC2kdaqchBvksC+tfg10ni086iVjT8yDpMEVYoWZcJvlk5KbXayXC7/ZyvkkJx1FLqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvIclXtqEg89+iADazcIdLkF8bBFCD+jWyODGpQi+gR5AEpC6s
	ERQoUcTRmStofAUliWu2b/fPI00rbJrXokc5zaNhtEdFCZzxO05f+6malKBA2jA9qJjTvvb2LlT
	znl+zwqkQvJPLg8Zqo6/sVGMGPxaGURU=
X-Gm-Gg: AZFdTZeBAy8Skx4Jb9jYSr4mgR/QivNw7PwP/uDhQe2a48KF9ugTrqSnFdWhFHWHIrG
	GgH6DOi34/dypRoZSFbSllulvxtHLowESFi1PIWFnN1dAVXRmzLK6535/M/G7qblQvoECuMckos
	vFp7z+oOFhp2uS2kWoYllTUybTzHc5x5SZ9cRXhsc+KMerTXyKwdiX5eEx19xPEPBbNI14UAito
	l4gTPb1ewKc+wH14zR2CPztcbqwbPomzJML3q73xMQIYqtOm7eLNBiAKEasYujQLpIT26IlqFxc
	3OMi9sD/oHp5C5A128zNdp9sOsvb/5gr8s/OhRvQQqfzreLq2YRjX7T22o0JPyEpnetkCMVRaSa
	mt8UlLK72nzLitfyo8sNljNTrTB603muYn5bsEgeSWCC2DyTaMUjLUyRdhQ==
X-Received: by 2002:a05:6820:c0cc:10b0:733:37b6:8d01 with SMTP id
 006d021491bc7-73ac68683c1mr1402492eaf.66.1797955800408; Tue, 22 Dec 2026
 08:10:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:00 -0800
In-Reply-To: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com> <20261221-educational-stirring-meerkat-a06aea@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:00 -0800
X-Gm-Features: Aa3M54qVRkNcrMZ2_BqEtiU9VVUPSJ9pdHu7cbdOPTAl6Iv7RquY-EqL4WGoxmM
Message-ID: <CANiBRxcXOGJFZf8=NEG+PE0jk+2OKfND=h=0ogYN5iw9-coPHg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> Does it? Where?

I meant the downstream exynos7420.dtsi [1]. The EHCI, OHCI and USB2
PHY nodes all list gates 5020 through 5028. I should have cited the
file directly in reply to your question.

> Drop "(12 MHz on Exynos7420)"

I removed that parenthesis in v4.

> I have doubts these clocks really are inputs to this device.

I can't establish that from the downstream list. I also overstated
what the power sequence does. HOSTEHCICTRL is at offset 0x30 in the
PHY register window. Accessing it doesn't show that the PHY needs
the host controller's AHB, AHB-to-AXI or AXI upsizer clocks.

The upstream EHCI and OHCI drivers enable usbhost before powering
on the PHY and power off the PHY before gating usbhost on suspend.
That ordering is relevant to the 48 MHz host clock too. In my held
local draft I fixed the misleading <&host_aclk> example phandle to
<&phy_aclk>, and I'm holding the binding while checking actual
hardware clock-gating dependencies on the board (there is no public
Exynos7420 TRM). Once I have that evidence, would moving ahb,
ahb2axi, axius and usbhost onto the EHCI/OHCI bindings and drivers
be the direction you prefer before freezing any PHY ABI?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155

Best regards,
Jiang Tianyou
