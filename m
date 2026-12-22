Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951585;
	b=dDu1T/lhKCjpzOz2WjvsiHwD9YWDA1jCiJ9YljC4uRnX08RXGVgj+DXScyexF3Ycwyb8
	 q8o7tftHWZv8+fRrb29jnrDjmhHWbgpxL6Y8ruJTjkWblN4FLrr4sGnZrUo9BWAPuFS0i
	 Y/xiltl3TG0D6hUxTyn0OqFwrd/jmBoJjy5E7TV88uOsoxABK0bU8B26/nc3ag6Knbm/V
	 zPIQb/NmJ5Ov/UR9ucp6AFyDg4L6jD6t5aFpe+R9wbpSSaObut0Ja+5AjhhTZXF64PfON
	 XmclnDEwptJVQA4K+0F3AONlbhCVJikWNwsV6Knnnwq0oO9ssZ2H4/ZKLcsYftD3JpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
	b=MI7R0dLWVIqcvKNlMVmxxXt6dZLhzUcsZ6kiQgJ6Bdc9Y8SPqOwrDa6Dxb52KihQex4I
	 Um8R5qqAML2xI/4y4HltYXDacac7LEt6z2Cv6enjlHvq039glXc1cmfyoklJo6bF6K8FI
	 IhVBfc5TaTBVNYrAMmnUPrijGM3hZix6b3St4K8lgUiBVV/Hj9w82SSaUoG0c4xZSw9sb
	 R4dqGdsxCS4D/MnjhsvFqY37waH5IoYCLQVgeHUPwh4werGnOXM9viD3JfxxQfVJfovjx
	 1RSzKzaZ7MgM/QWHuOih2Aa1rzPAVBDvw9E0VMz9vKIzBeJ607JX9LLJyxWOwFfZoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=kDuXNl6V;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17747606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17747606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=kDuXNl6V
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so138076766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797951582; x=1798556382; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
        b=kDuXNl6V5yBwkSe6pXXujEFGSW6Oo0hIWT/4XTGQks1Hay6ZlGGivBCWk9LRzgAGj9
         jr/UPFLCaRN2pniPXVepICyviefbxQoT89Pfy6WHiLJ7R+nOZBXNUwa0b1m19C+gfZjm
         ry/UAqxQVZbVNmK7lONcO6KmsiVY7Gj+kmquHNuj0yFPeX3BbQ6O0MpsFj50Uyq3P5iy
         SaTiGAx8/zhdg/BaOnelPWAXIOfoLPPLKGlqIaKwEHtKlMRn5bsaG5y4v0+Mr6vWinGT
         v620Q9SX3CqLPRaAu899NdYC5bTLLyDAJLHANmTD9I//ESz8t0l/19VLYryTWkSnIdLA
         bArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951582; x=1798556382;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
        b=RvynWS3Gs080VvYm259lo6rBtcU87oMzySCBDRY2Kr/RvpsYdYbV1MBdTzqPdyR21l
         o/ol+JpoTAzrPv+KvARSs5qcm945d3PR+d4XpJ2XldGJCQtvgMSIc1LoaEJMSz2zJINd
         NvIXvluUoD5P9ro75DM22jMFhwkB2vRHYh6gk5DL34i9JFCALQKyHG7sa1kqY5N19VoT
         goz8hYaBWQrs0SWTULQexWpLoWBzKOsa7nitlnx4bpokSTj7vgEyLFOk0GEOTroJ0zuK
         7fIpfUbZv1i4LBjZ3OYXkeK+dbb6NTpeZl1kfxTAEDNUCvImsiz1j4QmUXwabYKoUxKS
         j/fA==
X-Forwarded-Encrypted: i=1; AL+hErFhTxZRa0afZATms1HwYMGNDusFrX5ruaq53uKTbaLW/f71VQ9cOZcsTN0BeHVcR+cHAeNLdMqYU3llMcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh1MunmFqePMXW71Ej84Q/onpdRh7evj4hYcYUqkTqYUxfLc8W
	HXnGEZFTk/G0N7rWspJnqs0F2hkp52YoWe6XvHDHrEOeSTt+xd38tvFf2l/fMglFzHg=
X-Gm-Gg: AZFdTZe0CQB27UxSX/IMiJ/+4OtXW+1gQ99UB9nCoRJ2w9dHTdZa9xXy2B3j6E6BJ79
	zXd1oU4wn83HS9J/YgMwcYlyzztqzjxcpSKoHCfur24N6gTyXP/LR1NvqieVA/fSklek07GMqqf
	MdEGC91yzdJHDLT5viJCvs3mFnIlHwkFqTlIfQ/lVZsd//VruQsoeINho1frvBxrmBTFZyvr+Ht
	8KTuXw5/lu7fsUY0osJotKG6fxEMKq2eG0pGQyTzuYMNhfQLW0pKbS8vhmW5Jq6hia29e0FZdbu
	F3zTH7fW5ckq8sOObuFoTolLbE3vhxd01OABzr8iYWDvX8a5f8NBONCjmPtK8sQtHKMqIkrMxlZ
	jzQ3tAa4yOWD/w++TH3R1iRpzIaBemcgNBoKtrcMmlF6znkLJCW9T0sUA2BWnBvxuAojrPeRuBJ
	uei4q9zNlu01oqxCCu5BV1XZZPPm+F3zTOZf6I3Lj5GoksrlG97UZCWBksDLqaO4+kIh7JaYMBR
	oxckLJ5K237QUH+XgL0Fjj3P/okiB/6rUoyI6mNtedSgPQq1tTU539lzfpKczLb6Rz5Evf4hqie
	DQLaGqObLOwVOUrkjPF4MST8weXKqKmvwftb1bKR22sZAV2LC8nKPMjfGsmDlMyeXqk9oFy0PGp
	Xyw3gGPz+sb50ImSFzmY=
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr160789166b.33.1797951582441;
        Tue, 22 Dec 2026 06:59:42 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm254688566b.35.2026.12.22.06.59.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:59:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:59:41 +0100
Message-Id: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Krzysztof Kozlowski"
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document
 Pixelworks PX8618
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
In-Reply-To: <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>

Hi Dmitry,

On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
>> The PX8618 is an IC that sits between the SoC and the panel to provide
>> adaptive tone and brightness, color accuracy and HDR upscaling.
>>=20
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 ++++++++++++++=
+++++++
>>  1 file changed, 118 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks=
,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,=
px8618.yaml
>> new file mode 100644
>> index 000000000000..34334fcb9896
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618=
.yaml
>> @@ -0,0 +1,118 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yam=
l#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Pixelworks PX8618 DSI bridge
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +
>> +description:
>> +  The PX8618 is an IC that sits between the SoC and the panel to provid=
e
>> +  adaptive tone and brightness, color accuracy and HDR upscaling.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - pixelworks,px8618
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +    description: Clock connected to XIN pin.
>> +
>> +  reset-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active low RESET pin.
>> +
>> +  wakeup-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high WAKEUP pin.
>
> You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> how to plumb those together?

From what I understand, if you pulse this gpio N times, you send a
specific command to it.

These are the commands from downstream:

IRIS_POWER_UP_SYS, (1 pulse)
IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
IRIS_POWER_DOWN_SYS, (you get it...)
IRIS_RESET_SYS,
IRIS_FORCE_ENTER_ANALOG_BYPASS,
IRIS_FORCE_EXIT_ANALOG_BYPASS,
IRIS_POWER_UP_MIPI,
IRIS_POWER_DOWN_MIPI,

I haven't quite wrapped my mind around when I2C control is used, and
when this GPIO pulsing is used, but I'm honestly not too interested in
this, since probably all of the fancy things this chip can do, can
anyways not be mapped to upstream DRM interfaces, I assume. Downstream
is using custom ioctls with custom user space hacked into the Android
HALs.

My motivation for this driver (& series) is purely that this chip
consumes quite some power when it's left on, so we need to power it down
to conserve power when the screen is off.

>
>> +
>> +  ready-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high READY pin.
>> +
>> +  vdd-supply:
>> +    description: Regulator for 1.8V power.
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI input port
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI output port
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - reset-gpios
>> +  - wakeup-gpios
>> +  - ready-gpios
>> +  - vdd-supply
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +
>> +    i2c {
>> +        #address-cells =3D <1>;
>> +        #size-cells =3D <0>;
>> +
>> +        bridge@26 {
>> +            compatible =3D "pixelworks,px8618";
>> +            reg =3D <0x26>;
>> +
>> +            clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clock-rates =3D <19200000>;
>> +
>> +            reset-gpios =3D <&tlmm 40 GPIO_ACTIVE_LOW>;
>> +            wakeup-gpios =3D <&tlmm 43 GPIO_ACTIVE_HIGH>;
>> +            ready-gpios =3D <&tlmm 47 GPIO_ACTIVE_HIGH>;
>> +
>> +            vdd-supply =3D <&vreg_px8618_1p8>;
>> +
>> +            ports {
>> +                #address-cells =3D <1>;
>> +                #size-cells =3D <0>;
>> +
>> +                port@0 {
>> +                    reg =3D <0>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&dsi0_out>;
>> +                    };
>> +                };
>> +
>> +                port@1 {
>> +                    reg =3D <1>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&panel_in>;
>> +                    };
>> +                };
>> +            };
>> +        };
>> +    };
>> +
>> +...
>>=20
>> --=20
>> 2.56.1
>>=20


