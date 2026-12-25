Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167832;
	b=pxQgBsvTaK8Byk74poQv/iPLCpbXDdSLvHbVGZX+ZvBdmp95hmYX7GmVW/gJH1fE4pTy
	 sTMTI+5ZbFM42wmHFP9D9eD3wV44D45t/roqRvuk+rU4XsatZ+LSrnnZSLh+Rq1Nl11e6
	 cleK62qTFFpjCq5uB6tyHV3zM16CRzrUghbv7fhPyD0f3fe8Z4MC8KutK146oRUjCx5kU
	 3bSDysDjp+4QJldNmMpbit2GQPCMJBW5cjQF3RuNzxwDhrh4SNjkVKUL3232nHuSJdlFE
	 dxzEs2ZPOYWjdu6XR9sWaXXiE8E6QdX04LUXSeAQo2CqwzftuMHheY+Mtu8t0dRX/MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
	b=VH1ktLAJx4bCYuquFiiu6D0rU4HAaudEpni0YOJveSvmECLcJzwDmNylnx4VIaVh3BMp
	 M5rJP8ZYSWZ3Vnhfl5M5/TTpmt2Hbet1xUQs9YKyc3+VkX6P2OJG2Aj4iPE45QzRGbltB
	 0Zj/OqH78K/masO0DF9h8w8WB3yAIUH6vm8Qj+/Gzbk3+XLpOPxwXxvdByXs1/qMLL8qU
	 zho0MpiFtZ5HYAyhIWqMjdPHWQAVj8OQ3QxIns9svTnQwbAvSFfWmxpDQ0OCv2Cxc6JC3
	 5sDd795Mn5jQlel/cSFUslEbEGya1xiSOGDWyEwhU9AtvcbtVOpm+leuHfNNu1Pev0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FC5606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7481184eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167831; x=1798772631; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=zgALhuCs/D887gf2vPSELvXMdjuAZ97LzRV3A8dxfCWn9BzrY0DHOVazY4vtG8260O
         EKYEwiao/mZNSImvv/Lh16UqSmcZbHD8A/YFYZ+g3Jf8L7XVC3AOPq/GuGMhN4LLRrJ0
         GLBsQY0r0kkIrWKCm1BIcG5KY2PwFk2CSScshz92pZR+cEsG4ch0wKb7Rxsh2uA/lbfZ
         oD12ge9PeV32a246X/tMrRqk6pNfqxb+TwyX+3QwcDEpmZQmu4/7D/o4KPMKNMP16o2N
         93ggMP+BMYvyHK0Mm4q4835yM/Y+zMIQTsr2FY/Ytzdp5hsOUiuglPQzdzlAMKDnAtGY
         VlsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167831; x=1798772631;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=02Uf+SKx9jIxifMdOVxgaL3+0kjlKFpIYgivJjVmWfmYuuXfw29s10FulU/D7mvU4p
         yTmy3/exMfHFruQ+Td0pAPR1POc/gz4NOxakTi8+lbQI7s7hZUSoku8CO2HL76Ts+ZEz
         iYf3pHJ315WX5LASY4AstmE9xuJFTiAMTOKz5MJD8a8ogbMsDSX9pQbVL/eClMVg2Hq9
         lhRHjMpMwfZ1C5UQNGfjlRQxbDnvhz4QW1le4r9IkjSuUJkKja5HI+r43dIMLXjEHE/D
         XKsoaIejIjy7Mrzr0XbUDunbJsaXgXnWheHGZGXfxfTc3zrgK8GWYH1nkd54Mn+EaN6q
         HKtw==
X-Forwarded-Encrypted: i=1; AL+hErHISJTo/3q6/wzuyCbJBDWLmjM+5H/oObQVg0BpB5C05BO3CWvWfPYFdlN9Tng1AWYbENVy9BChbP9Uw9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQOPnPkwYMtXC/qKgUTbkFAAUrIIQHSN6H1Y3xRr/WpOearNt
	3w23l12SZxiVOV4sKpUKIqUERWnPEbkyeQ2LUmblmFwSpvhxF5SRlqA3
X-Gm-Gg: AZFdTZdj0gN2DhpRChjxkgUvjnTgBI1Hj+KOgOrt4kkmzAvNfdX8bHf2iA7u7Kty9nQ
	PDOBXjwzlZ5j6HgybOWLzYi7RjXE/qZ0hLU5bR3OhGj2kLSjOGww38qYOne4Mh/aO2zDeMfjyUR
	BusUWHAw6MKtsMIa7YSJrIcSkqVI5lxIFNWZTdRxsYy2j8jh7fPCe0cm3prT5SRCG4JB8lXAH47
	TuTtMM94rlYiQMQxUmCJMlDSB3fzy6zQw6dccYA8HKQaCgInLhQ3ZvIcIJ+7B6Sm1S7f1Shu4zF
	a9OWsUGi10xQonlohMDV1IhbYkZooNwEqQP90shrA/XCY9Seo4PUw0xceovzf3gDC7VrdjZaj/0
	OFffaY0ZYt2rlGsw+JnAXrf/PKbah3ST2SS9HOQu5/OvEli7cxcb28W1UbEIGYUEczkG6mztyJE
	CKu5vJyaR8laY740UNWpiR14WuXkNpm4DgUhtQTPs0RflBHpXvqkDtsjHrtq1MVggxvviWi0oRM
	3NPwBlqB4osT48r/4POok0s321TLpxm3obGMpGuFnJmwPSBSV2a73PXeUnozZeFf+wkG+QG6egI
	u1lIoPZBqAJywAr3LaU/x/Q8WxFZhRqabKsghnMwnkdUfsszvs90dt1CBBH1EYUPA6Oqf4XxOrE
	2cbdiz90sej8nQtY=
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr13393801eec.6.1798167831497;
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm10085591eec.27.2026.12.24.19.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in
 suspend if wakeup is enabled
Message-ID: <ay3dDc5u_gYPtwvZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:24AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> rmi_i2c_suspend() arms the attention interrupt for wakeup through
> rmi_driver_suspend(..., true), and F01 selects its wakeup sleep mode,
> but the function then disables the vdd and vio supplies. An unpowered
> controller cannot report a touch, so the wakeup it has just armed can
> never come from the user.
> 
> On a OnePlus 6T (S3706B, falling-edge attention GPIO, vio from a
> GPIO-controlled fixed regulator) with the touchscreen marked as a
> wakeup source, cutting the supplies also raised one attention
> interrupt, and every s2idle ended after 3 to 4 seconds with nobody
> touching the phone.
> 
> Keep the supplies on in system suspend when the device may wake the
> system, as edt-ft5x06 does, and skip the matching re-enable and startup
> delay on resume. A device that may not wake is powered down as before.
> The cost is the controller's sleep current while suspended, which was
> not measured.
> 
> Loic Poulain posted the same suspend and resume change in 2021 [1],
> together with an unconditional device_init_wakeup(); it was not
> applied. Here wakeup capability still comes from the "wakeup-source"
> property.
> 
> [1] https://lore.kernel.org/all/1637085699-1914-1-git-send-email-loic.poulain@linaro.org/
> 
> Fixes: 946c8432aab0 ("Input: synaptics-rmi4 - support regulator supplies")
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
