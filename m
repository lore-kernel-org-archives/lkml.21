Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622054;
	b=TsGrdHbOIsbsILzzbRdEimbYmZN1DjfTBVQHbs6kgt0VbCjfsX00t0aKXbC0mGyN5f+O
	 cUFn9ArASUcTE2L/Txw/twyebr6KAYPSNAcG1cNq796QBh4KsNdqddusK2toYp5wwW1MM
	 +zhBIwRIaRRfUxGNRL5W2peuZ49PY8sauh1CDVl366hZLzqowyccT3ZDuqgjjsu+/0FQD
	 fQPe/4dNAdsZudt0a8Y1ExSs+gS0iYoKXapg1k3P9PCyor2XB6bI5IcndepR6yEtK7C5b
	 D+WbJDt/+MppMJlqHZRklpQhW1a+w02fggoBn7bwZ0JomN5Rc8yWI6eAHhS3UYE0WtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622054;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dInaA/5f9QvYHGVmP0CyUJ6J213UGdXVxbgR4l4sXvE=;
	b=DdLXhdwqdIusBqfe/d+fqFswnSoSWNdCpg+h8TNDh5778MQxEsBd3hK0HU9BMnBLnVPx
	 4y7ywUGDaO4utd+kEgfxwYsEy95nmpb66UD4ykWC/hfApnPqSb4zZn1O8Wb2V4Ygb0zSm
	 BpAl3EF6KQGixMpGmjAnMUoZXx16iXoPbFImjBu5gGvk/P/86kQUx0YvTgPxsx0D1pZc7
	 582zEEm/PhJdnmkd+oRC9TqBFAYx42o65yIMLU9yGh+BfTwEhNxTkd43ww47JSuo2Xb/q
	 SfbLium4ETi9cXqECryS3ug84Ibn9TVrasG5RldpbxxTKmVSwgcBVoEqaQk+iaO654g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZS2hwQt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE22B606A31D;
	Mon,  7 Dec 2026 05:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZS2hwQt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084BC1F0093B;
	Mon,  7 Dec 2026 05:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622054;
	bh=dInaA/5f9QvYHGVmP0CyUJ6J213UGdXVxbgR4l4sXvE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZS2hwQt/UakGctqpPBqT7NMd/R5027/e9Sv6nnvdeNLBy1MCrqLgtHnbWvX59xias
	 juIC1JbGu0/Y+K/87V/HIrc8DFJPsA88fnEwvpuVXIpmVv+coPyl0asco7plpNgm+x
	 QGrskQXoC9UOIQBpGNgqtO22I7Z1eVWqzjfHzkDWXzujjnLVYompSLXVEh4mJUDGMZ
	 3uf5Q5XB1Dw0vTzqHbs827/+VAqD9dVVmRwsfymSXSP0Ld8GcjnKoEslCzJoqMFvOU
	 kR7zAWMXs7jwCjLjbZd6ftqw+99vQgrbQe3RJ7LNvf2EeK05xONk5ZdPJ/p5yU9IEZ
	 n/lTicoekrW6g==
Message-ID: <cc57194a-0810-4d23-aebf-ea858b8b00f1@kernel.org>
Date: Mon, 7 Dec 2026 06:40:48 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux
 for DP alt mode
To: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261112-eliza-wcd-mux-fix-v2-1-ce7eedf47bb3@oss.qualcomm.com>
 <8105d2d6-df33-4e93-b882-2b6ce210d678@kernel.org>
 <0b0f0c01-4436-44c1-b0cb-bb6a93ce76c9@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <0b0f0c01-4436-44c1-b0cb-bb6a93ce76c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 06:18, Balaji Kalkonda wrote:
> 
> On 05-12-2026 08:36 pm, Krzysztof Kozlowski wrote:
>> On 12/11/2026 11:18, Balaji Kalkonda wrote:
>>> The WCD9390 USB-SS mux routes the AUX/SBU lines between the USB-C
>>> connector and the DP PHY, but eliza-mtp lacks the devicetree node for
>>> it. Without a physical path for AUX, every DPCD probe times out and
>>> the display never comes up:
>>>
>>>   msm_dpu ae01000.display-controller: [drm:drm_dp_dpcd_probe [drm_display_helper]] dpu_dp_aux: 0x00102 AUX -> (ret=-110)
>>>   msm_dpu ae01000.display-controller: [drm:msm_dp_bridge_hpd_notify [msm]] type=10 link hpd_link_status=0x0, status=2
>>>   [drm:msm_dp_bridge_detect [msm]] failed to read caps
>>>   [drm:msm_dp_bridge_detect [msm]] aux not connected
>>>
>>> Add the wcd_usbss typec-mux node on i2c3, along with its supply and
>>> reset line, and wire its SBU endpoint to a new port on the pmic-glink
>>> connector. This gives the AUX/SBU signals a physical path from the
>>> USB-C connector through the mux to the DP PHY.
>>>
>>> Fixes: 193fd5f1aadf ("arm64: dts: qcom: eliza-mtp: Enable DisplayPort on USB")
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> v1 which was reviewed DID NOT have a Fixes tag. Why did you add it after
>> review?
> 
> Hi Krzysztof,
> While reviewing eliza-mtp, I noticed that the DisplayPort node was already enabled, so I initially assumed DP support had been fully enabled. However, DP was not functional on hardware, and I observed repeated AUX timeout and "aux not connected" errors.
> 
> Further investigation showed that the WCD9390 USB-SS mux node was missing from the DTS. After adding the mux and the required connections, DisplayPort came up successfully. Based on that finding, I submitted this fix upstream.
> 
> The Fixes tag was intended to reference the commit that enabled DP over USB-C, but I inadvertently omitted it from v1 and added it in v2.

The DP patch from that time, before the rest of USB stack was in place,
yet it was still correct code. Nothing to be fixed here, because your
change is incorrect when combined with the older/mentioned 193fd5f1aadf
commit - there is no USB there.

> 
> Hi @jorn,
> If you would prefer not to have the Fixes tag, I can send a v3 with it removed.

Patch was merged, so nothing to change now.

Best regards,
Krzysztof
