Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129549;
	b=u0tTGcAEJNpFEjvRHGHjQh0f0kFlFkxXPA3lwounT+am3UnyTkZPkoXo9n/1zUllZDmB
	 6r5cLY4Nc7Jjl8wE5z7nON71rx/NdOc/nr4aBkkoKhLPGf44JkjNhtMUDV/DB8Oj2SVtW
	 H/LrE/dMXA6HhyAKFuaMqpWnF9t6FxiyrAKl8xrcdyItdmfAygOusr+9hYHIiEhpsBqDH
	 JLgaW01hXtGa+lj8BBrU/VtEC6UvHDQEJjINiGEk+GJKWv09mI1TAMiSuIuoa7ttWOrzW
	 Cii0x94Yym7FWSgqQTRNkJNIGrNnOI5oVkMMWUdXQ1WRLXVtRNR1lq2/9i7CsWlII/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
	b=Y6o0n3rRITjGHCGA8apwLgkxm5UCDvl7xNZ1mCXbssQnTZABPSccIPDgvQfqd3/f5Xdy
	 44G/oAo52roWvqlTSsytSATtNMlehqbvIm/ydKXvH/b4SaLy/YrHbxRtM3XINSjpXAEO/
	 Jw/16LLjHxFOfg/2BQ1kO00VbXes2PTpQ9GUKBMye4D6RWvY3s2C3NP6GkH9Qlj9itbiu
	 LOkBa55WInAuQSYw0MMyqCk5PpNqATV11HY1NaMjgUyMxb0k9mkdOrS6CM6vN5kFUOcDv
	 i+efDu0S32YSpt0s9VHQ4bKADnD93GhcDFZczXNo9UMrnfDhs+d1uuAIS/GjaJnjcrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D33E606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D33E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c513a854320so931032266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796129547; x=1796734347; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=i8ggl1tBEp7xiH4CSbKFa7BaQiEh0JbjV019gSPzBqNnzlyT8BHU1e3+p6qyUlUyec
         tEV8lDywJcltqcg9yXGhh5YXLULVNq06mDQcjMGCCjy7Ge9zRLhktwrYqQfKwaOZs4mt
         5qBxwAGe2iuu0Zaq4GQHPE9KagJNPQQGaTXoQN7VbXi9PSNONYOq+PjgAMgMJC8ohIDD
         EjEADbaAnLrTtvBsAZiivnMShdhrOGqN1USd+Lluef9BJ01LTHfmPo77zozR46p0eILm
         90iJ0PfAloEnJyzTjnjzz0zlKJMxZSZbR8xRla5pHtu1Yrpo8W1o0mRHuGSfuU0/P2Je
         TXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129547; x=1796734347;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=NDvNv2H4/ZEKhLG4SXkdobYDDyMaCL1qZ8LbrjpCP5IzFkIIepjxzErkjYKJoPhFiT
         sMiQY4asawVWQ0j/uGTz9O4UZbel1fv5D1XnnUQauKh6+8ycz8RUPRgXTbUIwMcYHgSH
         N5TizOWd8saijyMPKpHkGIU3yUFBY6c0TV9aK0M/aMLRP1pDgV3ZUwXPrbH40wKqatgX
         4z5oRoax//WPnE4y2av2vFJynteRunid5pqjVTPEIcgFc0qGh6zafPZks9tWy1/g6SFe
         NVsC2mbEj+CpNdDISf7aJDyjnGBilrhhQmwqPGJG0ZNxMb/7bQNMrpsczeUFtYhzIhHI
         lDzw==
X-Forwarded-Encrypted: i=1; AL+hErG36xllL2V4Xy9a2xnvxCSjJZ/Y8w3DWfqzv7NpM4R+0MxouTWvxzu+QYlayA++rRbc6jFwMrygkue0k4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g2nS3I4SuE2r8oVkqbLa9KFka4iCvMDbYOHSi3THm+aX7P06T
	yC/HzrdS4piXxuZPwicOPfL3cF8C1342rqK1jt6aDUb8YEAknhBw7RiVCp2r98akAT4=
X-Gm-Gg: AZFdTZfh+FtZ43gPUPFFD7KoXrNCID2SbqLNBgZ2nJp9ijzoBirHNBj8fAEcPpvke/f
	XCsqWCdM9vstN6H13Uvi+ttgZUovscdf+eqCxUJZjvoZ1vnOba5Ml9lW2647tI/Gm839IMJuTsi
	YoqTzsslIuPzVsUSlEoMGEhx3cm1zoYRyywotRZ/nX4ARzjLHdZdalnMtQ/v2HIpJi+0yaG4GX3
	1AiBzYlNPowjXEf5A6IHPhPMZpjjmLsFAz7aBAxF7xSFMjqizM1j+4CwLWodOlxBxY0OZr0HDwj
	LOUjBncry7Rlm5iq0ClMB2OpjcwNK5dY+alGY7zqrBSygyccMUlsn07Kk6zoEp9ohFGdq4JVZJv
	K8sRuk6cCyXDfiq95+OZNkTAFn6NGCcPW/lJO5KYcpEJHT6z8Z8D5VDQPLW7dNNhuTOxcDlvivT
	lMp9ZekSufxRtFzSMgL6Vg3/s5C/SnHO176fCH6ddnVvIjBr/tlHTAem/diNaE1CYhL1w8T3ua0
	yDi6N0anN5AE1pq2gSdru9c68MZXZaIeeQQ0MMnEGLER56iJRMZ0+ufEZl+d8WUvFicetkI3cBL
	4+3moPI8rY+exF87InoBfoltgvdiw+fS7uMwjP5fNPUrnm8ddTZOTfdPYCi3acj/fR52LCsdvFc
	=
X-Received: by 2002:a17:907:bb48:b0:c2d:c98f:4824 with SMTP id a640c23a62f3a-c513a9af930mr2726444066b.30.1796129546688;
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm335580566b.52.2026.12.01.04.52.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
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
Date: Tue, 01 Dec 2026 13:52:24 +0100
Message-Id: <DN9ES9WQ5M0A.14IHQ8U8RREL9@fairphone.com>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <quic_fenglinw@quicinc.com>, <linux-arm-msm@vger.kernel.org>,
 <linux-leds@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: leds: qcom,spmi-flash-led: document
 battery supply properties
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, <lee@kernel.org>,
 <pavel@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>

On Tue Dec 1, 2026 at 1:04 PM CET, Qianhui Xu wrote:
> The driver (drivers/leds/flash/leds-qcom-flash.c) already consumes three
> DT properties that the binding does not declare:
>
>   - "power-supplies" (qcom_flash_get_battery(): fwnode reference used to
>     locate the battery power supply that backs flash operation),
>   - "qcom,battery-current-limit-microamp" (read at
>     leds-qcom-flash.c:248, clamped by FLASH_BATTERY_CURRENT_MAX_UA),
>   - "qcom,battery-voltage-min-microvolt" (read at
>     leds-qcom-flash.c:256).

All of these three claims are completely bogus. Either your LLM is very
badly hallucinating or you run this on a completely different source
tree.

Regards
Luca

> DT nodes that wire these properties therefore fail dtbs_check with
> "do not match any of the regexes".  Document them, require the two
> qcom,battery-* limits whenever "power-supplies" is present, and forbid
> the limits on their own.  No DT or driver change.
>
> Found while auditing a board that enables qcom,pm8550-flash-led with a
> battery-backed flash.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff5..e65630d8d 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -36,6 +36,35 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  power-supplies:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Provider of the battery supplying the flash controller. If the pro=
vider
> +      exposes multiple power supplies, exactly one must be of battery ty=
pe.
> +      The battery must supply open-circuit voltage, current and internal=
 resistance.
> +
> +  qcom,battery-current-limit-microamp:
> +    description: Maximum battery discharge current allowed during a flas=
h.
> +    minimum: 1
> +    maximum: 4500000
> +
> +  qcom,battery-voltage-min-microvolt:
> +    description: Minimum loaded battery voltage, including the required =
droop margin.
> +    minimum: 1
> +
> +allOf:
> +  - if:
> +      required:
> +        - power-supplies
> +    then:
> +      required:
> +        - qcom,battery-current-limit-microamp
> +        - qcom,battery-voltage-min-microvolt
> +
> +dependentRequired:
> +  qcom,battery-current-limit-microamp: [power-supplies]
> +  qcom,battery-voltage-min-microvolt: [power-supplies]
> +
>  patternProperties:
>    "^led-[0-3]$":
>      type: object


