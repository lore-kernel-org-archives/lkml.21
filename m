Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858237;
	b=S9ypt3VxHfmSY4h2EEiyheAXO76jmUBt8xLkktA4ETa7e1yl99NBlWLAKttQUA4pWoV7
	 3xR/s90if5LY4Y9G2CjXvSMxiF7x78n83dVY1a9s60KWh6pNR9olpWF/adlz46oRo9uLj
	 zkMCHx35JWgGseJF2ZxlujPLcCfKJYxaTfMOH8xQyQqYh0mgk31Lr4adDNAJmdFEcGbkQ
	 GKCgm8zoqjpfSYRsqMnK+ESyJekiM7hqDs604+u3kXOW1hSArIFtbMGX7zQGnfmJ5jB13
	 M/DobJjMH7yJyV5MT6p0H3gjAw+zp0dEVISDH9lP0F70qXMSdOOwePaOF4DVHR8DEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
	b=vlxKHw1Gzx7jWIWvuJEk0kaYiuJ8hroQSTuOnuwniwIBXeNleyg+ABi5xYnp3LNfmBwi
	 zpfVk0kD1F0uPk8bQWxA2E22F4m1ElNocJ01xUxewrqc7gUowN7c3na7m0ElaFmpqqZez
	 agPqb8O7ORhj1TIXmgdmtMbAQLsyEsuC5jlxhkSgLLD0febn3Zj2lQmTG6RGcjcg06SHe
	 WEqVIzRWSdb3leqFpsYkMh5U+LNhe+U+9Ea9sdkWkypNStv6lnjgt8LE7DJUTSEW8N+LD
	 jqSgnjnBSlJEg6Lp/PVWD0VxGGok1r6dRlTyqI7ZozGHtfy+jjagnKJVAliKFYHTOgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD70A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD70A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599d98db65so245092466b.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797858234; x=1798463034; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=BRvaeZMhotjN6MK5nvK+iKPaXlEOjs/oEMQQwlll+d6y3CCDCCT+s0Ydlyz8XLs3Ni
         /uKyXOa5bOcGaChYofcNjOMwwahb8dQ76WtST8HfaWBFUW1PYibTsRmzfLwFc3sVC86e
         3ETq5VQfV1brHg6tq338xo9ZMqpzlHHt9JQ+B32KBmHQ3EZwKYXfRm++tRPTI51T9/PB
         pAGJotejPJkEqZ6HnjidFnBHNyGcanzngrHKt5OjKIgrcsdrTbUWM6EHSOr68UVBDWRP
         4jpXW4BjmMVWgkzqxhXEgT0OK6j/cuAXF1T9SVnwiVgBRCUvVDww73fv1yP1F+n1AjR7
         Epcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858234; x=1798463034;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=gUqeZpiFuH7cUPOVpCj21AHbFpVxulev4LTnWLBXQVAvmLGlIDegv7oWQjNcFHsxui
         J0yMJMxp4FnOL9Y3bQpl6K5IHIh0mixKznNm3BajzAIvLpf4LrfWXBPafi0ELKOfNgjB
         cP4jPXgE60cLeJ6FhecdQDjeUqnShWlSmO+HRnVzCaRDWApojvCn2Fwg6B4y+MnMvnj7
         YwPHqocBWYgv3LUQpXvTMsfoMd/0pn4PGoGZXXJJKfF+DjtR7I5RcqagCWp/Jglng/I7
         J75u3zFDx664Vw4fGbIpdZ6+pvQ/w/hjUHQYf+vLr4pBtyT3jJRoSJakiI50IJsqn9Kg
         +aLA==
X-Forwarded-Encrypted: i=1; AL+hErGT6ohigfemPOSho5/VRJUkX3wjFNk4ghT9KTaYnFUvsIGIp6/psOiPp5mk6xhINLaG1dhI+1+wYPmACO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG03zrmvonIC5juYnhzgrxCl7hylLWtifieWnphxVwp+iWL9CIb
	4N6PZayBa5jJ7sutyFJVijRor8JJ2lkD8Vj+b4Jlnkkwkmtrvj2uiDhJHvkRzUjkFM8=
X-Gm-Gg: AZFdTZe7ZcZzs8AWHgHO3awciAkb5yVvwFkQPWwVBy6i79ymDYM8R592dLbB8edpPZ+
	OsEvw/asBPFnaXEmTvIPW3Yoqa4Na29RO5I9XomzHIc6vNBPGWt5Gx847ecEGzJJ39SolCwA4aJ
	5DG3ftkfyFtEENrGA0HOb93FVQGlkbE1Xnx7YiklUo8aSl/E3DwEGeLb2jByeEzkK0P0j0u3yu3
	NNJZKDO87PE6g8aWZFKnc9UVgViatCoJ8IMVfQzY4S33uqhBWWvju4r5OM5KKdXZkzP66baFQrZ
	nD4KfCR8ICQMOaspKyo7rRvK0eelGw3x1Tc04l9ozlkt8XSdagAVW+NWIQ6wpefRGwdwQ7BwZ++
	6rYIZXp8Uoy8c/FD3hj2HaKi72elU59Hf96fQeMYrqaTQI5QM9hrsrbGoip68VBjg9F08elFnzn
	0Tuw5Y0VroWAK6+HTVcRxG92cMAok5IWtIkA9JwMTOLtLOqpEYOLKZOp50WDdqLIs93Rqy2N8x6
	TUcwzCL7QXKXzGloqZ3RVrzmeVe6bhMAtIG+bav20Jzlne7ks3L9+jBA3rCaZBr5YKw0g1xIumw
	qvJWPRopinhe87FLFPk8TcnNye3g+gFfqO3Pnqt/5oDqvRkUCbLpTPwpAS+iSgQ4nosXnxB1las
	NgdzIX+USJj7oAY+3LhpV
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032;
        Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:53 -0800 (PST)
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
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


