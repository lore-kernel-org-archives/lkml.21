Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756211;
	b=H3XBad5hsBuQyjJUw8r0TzNPNR+J/lAQOc+zGq9RAm79wYrnPHJBs8p3trn8EGGrw5fB
	 /RtvdXBUylSikfW+XkbLFzuXdAkxr6zizrutolfUzgxqmB11VtVMNQk8tlaJ5y1TVTRYV
	 DsjOuVVYcBCHBCsx3kmKko+97BrbHrqq/MZhcu9yZIo+o/l95vhPpCWbVojbkOYe78XOG
	 D4XRmUBFI5VZIZwtZcsaYrBjz89+oRn0n/HL2F8naFNH9FULKEV1A/6QV+7NO2SIWn8Mp
	 Ulxu5dVszItL2eNMs1qgM481kXNBMoXHw518loEQDGRLX7dDfT0GRmZyjViGWOiODOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
	b=uFGTWc5HhCBc1bZ3u3O0DexSVlMC8FTnmeVhyUWake73iLCNq+bjHD8asYCr09H7kqsw
	 nKXo5Mxi0+FftC9DbPt5bEOu/mK1nSNPbk1c/wLga45fM68iLnuLXiWhCEQOHfrRvXF8p
	 vEiFokdgk/bEkNXUWEyTip34dgtViTpaXCjEFtkterD6HoeOz8ZMTNiNgHVkI8xIz+HCm
	 y9W7XVPgxgXFslaZm3y4rfMdBoLlWodipzBSmD1qVvEDtOqOlvCXQHl3gP0N8gBTXkBe0
	 oFdcKVG50ar65WIklHY06xCtQvsoI5IQjbkwvl3puIMt0/TlFBAo/Drj76S7h++tsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Omc1zrCM;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAE8606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAE8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Omc1zrCM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8257496eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756210; x=1798361010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
        b=Omc1zrCM5PX5LVZoOrNeTGnt0DOqcbyFRafdFUUFTuLrFsH9sSqQIcNtYc+6ypga2G
         YnWi6oe5fCwq1muakl42SkaTHhmLZwjiRm8sVecu+OCu6y3zZK3TIxZTUUCTDHYUf9dk
         K5T6Qg9MwvFv7h5hW0PBwIokIFAGZ8zaEQ2fatrkwKihWi6tGYnM2rXOiRJHS1Ppsfe2
         YQbftQpve2sgqHFmyYlellziqlKk+LROURDTKygSjK/EyZlGKV5lP3opyVBfr75rOnxZ
         YRPd2ShF8iqfnC83K+VbNGE9lq9h2WFXjj5n4jqT328G//nz05oWnIeV+NKA+e0kL7os
         JgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756210; x=1798361010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
        b=EhXzXeLDLIUpFFwBtOf1oP9pC8VvFcNy0XD9SXgTdpRbMsRFmY9JFzobfRxbUF0TIU
         VnGUIID/bUdpP72H0yS/Q6z5Z5AM1z1QfNVxrfXkmpwiTLk+dIt4qLL9+4aKQr6o+foa
         +pzzjwcUFd2mNZE2QeCDzVPfe03eMtgDMNCnxZQGRLq7pUPHSi4wsb1EMLyp6n2tqKxF
         QHSdnWhINOT/NXbEe0NKaExjz/8EYG5EgxGc2pQptnkGZQKiXxVS3LMfIn65tpQB2DZp
         uQHZVyXHF3WzO9Y46NEXV08jaZlRMAhlG/IbNZW2ZJNa7PFFLJRvi95ohhEzgFqiLPyW
         pO6Q==
X-Forwarded-Encrypted: i=1; AL+hErHKhuLEvn6wrnp9nBiNjwcvzjrzXey8pxZVXhjPTahFJSCEBfSSu/IXdprPXdqAondb6/nfV4QQrzQNxsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhPynnF1TBmRZ4W9hc6nWHmTFWi5+LMhAxEFPKXXY6dhCL8oVw
	EuWVWfacp502JcQtw7FfpUleTERxm9/VlvDpZ4FI/XJwbCWIlaG3stPBSbx1CA==
X-Gm-Gg: AZFdTZcwR/KzPOv6cUHR18HMtztXXmbx9ULKSMFdO/npovTT3n22zh1J3SbjFmbcyaT
	r0q4WWNHZW/tqTp8XFYsSiAZa7kSj7E16l7Dd6aITU7e03BxUKf0b9ML2IfsdjiPcDRGQ1s9em6
	/ULaq4MeYdiWZEL9I2qEL7lbxCHmgqxyOp15DKDn2LzSd3LHXz4Mv7Lj3joDUd/yY/KzDLZIbE9
	ROoKgUgZYNzShjE0axy0A834kmRQVFcbxw0kB/5u9bs/CguVFJbHUc/r1gLrP5hNvZ5cWgC46hf
	W6ZTNcoaB5XO66YJBj+ECCDUxa7x7aJZXwMU9uXJvwzl1JYf+tFGX2Ydr0DwBxffun4qjvpQVBu
	vehcB9htOf6EYbPgNJu1x/yMllZqN9idlgrxfBkZtpvXNa8GIUTOnM9dl4595oUQw7dY+vzm0nh
	xRVwj+q4cqbjpLGBm9c6Hlv3tuTctLqlTwh086KWa6ox9mM61LBQRZaVp8dt8UGYJVTdOtQrv5d
	ePGuNTaIMrvVG5J9nRLqGvlvVObd7gef6dMNthJikU5c+NawGPUAsLov0TWttjmp71bXQx0Gx2F
	lv4sy7FZEn9EtDHNuz2t3R3/6YviAnLoh2SUYtqOqLzDXyq/aoa+Zm3fm5W6pHcvEaLAACtK
X-Received: by 2002:a05:7300:6d2c:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38a9cf41fc0mr5907597eec.11.1797756210222;
        Sun, 20 Dec 2026 00:43:30 -0800 (PST)
Received: from [192.168.1.9] ([106.214.2.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm13229917eec.3.2026.12.20.00.43.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 00:43:29 -0800 (PST)
Message-ID: <f637a708-5805-4d5c-997c-2ddaf3d9f044@gmail.com>
Date: Sun, 20 Dec 2026 14:13:21 +0530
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
Subject: Re: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
 <20261219-humble-colorful-boar-e9bb1d@quoll>
Content-Language: en-US
From: Charan Pedumuru <charan.pedumuru@gmail.com>
In-Reply-To: <20261219-humble-colorful-boar-e9bb1d@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 19-12-2026 22:07, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 02:41:07PM +0000, Charan Pedumuru wrote:
>> Convert STMicroelectronics STiH41x PWM/Capture controller binding
>> to DT schema.
>> Changes during conversion:
>> - Fix compatible string from "st,pwm" to "st,sti-pwm" to match the
>>   actual hardware variant naming convention used across STi bindings.
> 
> "to match existing in-tree DTS and driver."
> 
> Because variant naming conventions are not really reason to change
> existing ABI.
> 
>> - Drop pinctrl-names from the required list as pinctrl properties are
>>   inherited and validated by the pinctrl schema.
>>
>> Signed-off-by: Charan Pedumuru <charan.pedumuru@gmail.com>
>> ---
>> Changes in v6:
>> - Change maintainer to "Uwe Kleine-König <ukleinek@kernel.org>"
>> - Update "clock-names" binding to support both single and dual clock configurations.
>> - Add "maxItems: 2" and use enum-based validation for "pwm" and "capture" clock names.
>> - Link to v5: https://patch.msgid.link/20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com
>>
>> Changes in v5:
>> - Enforce stricter validation of the clock-names property.
>> - Link to v4: https://patch.msgid.link/20260625-st-pwm-v4-1-958d7d6bdf39@gmail.com
>>
>> Changes in v4:
>> - Fix compatible to "st,sti-pwm" in examples.
>> - Modify subject line to point to the correct YAML file.
>> - Link to v3: https://patch.msgid.link/20260625-st-pwm-v3-1-ace9bff88529@gmail.com
>>
>> Changes in v3:
>> - Fix compatible to "st,sti-pwm".
>> - Drop pinctrl-names from required.
>> - Modify the commit message to explain the changes made.
>> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
>> - Link to v2: https://patch.msgid.link/20260618-st-pwm-v2-1-c792d5795ce2@gmail.com
>>
>> Changes in v2:
>> - Add the missing interrupts to the required following the old binding.
>> - Modify the commit message to explain the changes made.
>> - Link to v1: https://patch.msgid.link/20260613-st-pwm-v1-1-458c2c89709a@gmail.com
>> ---
>>  Documentation/devicetree/bindings/pwm/pwm-st.txt   | 43 ----------
>>  .../devicetree/bindings/pwm/st,sti-pwm.yaml        | 92 ++++++++++++++++++++++
>>  2 files changed, 92 insertions(+), 43 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/pwm/pwm-st.txt b/Documentation/devicetree/bindings/pwm/pwm-st.txt
>> deleted file mode 100644
>> index 19fce774cafa..000000000000
>> --- a/Documentation/devicetree/bindings/pwm/pwm-st.txt
>> +++ /dev/null
>> @@ -1,43 +0,0 @@
>> -STMicroelectronics PWM driver bindings
>> ---------------------------------------
>> -
>> -Required parameters:
>> -- compatible :		"st,pwm"
>> -- #pwm-cells : 		Number of cells used to specify a PWM. First cell
>> -			specifies the per-chip index of the PWM to use and the
>> -			second cell is the period in nanoseconds - fixed to 2
>> -			for STiH41x.
>> -- reg :			Physical base address and length of the controller's
>> -			registers.
>> -- pinctrl-names: 	Set to "default".
>> -- pinctrl-0: 		List of phandles pointing to pin configuration nodes
>> -			for PWM module.
>> -			For Pinctrl properties, please refer to [1].
>> -- clock-names: 		Valid entries are "pwm" and/or "capture".
>> -- clocks: 		phandle of the clock used by the PWM module.
>> -			For Clk properties, please refer to [2].
>> -- interrupts:		IRQ for the Capture device
>> -
>> -Optional properties:
>> -- st,pwm-num-chan:	Number of available PWM channels.  Default is 0.
>> -- st,capture-num-chan:	Number of available Capture channels.  Default is 0.
> 
> ...
> 
>> +  pinctrl-names:
>> +    const: default
> 
> Drop this too, in such case.

Okay.

> 
>> +
>> +  clock-names:
>> +    items:
>> +      enum: [pwm, capture]
>> +    minItems: 1
>> +    maxItems: 2
> 
> You did not implement my comment. Above allows any order, which might
> have been implied by old wording, but not really looks like implemented
> in DTS.
> 
> You got my comment, you implemented it and you got review. Then you
> invalidate it because slop machine told you so? Honestly?


I will revert the changes I made to clock-names property.

> 
> Best regards,
> Krzysztof
> 

-- 
Best Regards,
Charan.

