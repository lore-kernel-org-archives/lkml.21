Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.61.229.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963795;
	b=Xufm02Qwvr3iWntPGbnYS44cObp2YUaKSQnJHtyaDJt31bJLbgdCJTt++UWTa7wIGp9R
	 O72EfrAC5mk0pOi/4SFfOfp2llRUZL1bDqVF47Hy6VxBjBzkMYzBJH863j074d1+N8Oeq
	 BtrECMAbg2rNfI4FxnSjnQEs158tyh+3PwzI1KHm1Eo4iB1VQMQ5Yz66WeOsSUvwLCljE
	 lkLwlMIQgk2tMbB18WRIHiAm9KevtOlCYcId22bZuv6q6vBwq4pReF497z6J37/TD6iy1
	 aje42WkGHKRxRyNuxmWNdXPgFG/evEMgvqcS2f9C5/FYXpHa616YgjNuQipSRXEX45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963795;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=onYvKmU4GjS1AQ8GiSvEeoTVZ4/vM98IpDG2QoHBLEk=;
	b=RDvEP0rN43b+6qBcVGrKOA159/5TwfyrlW1yJyL5lXUE976JMIF0IPFHebxolRRivna5
	 Mb0BX/yUl1CN/oO383OqAoCoE76VJ3ARD4jD7v9CNBIoAH6tiawqqBaM8WUejPmHd0UBd
	 YS/Ugxc1GgAckInkjiYbXFRL+DP+psKVYTr4v5kYvJgwzGelD0pY/ffIeHlBy6bk+h8C9
	 DPUJN7LZzQ6vno+V6vt1S66pC4SrI30VipSUyBQrBEzZFNEJoTub7jg01F1+di45z0dK0
	 Xhpwc32BWEXqr8wz4uVfy6aIqOyda+jlifEt0FVYQA99kWlFytYLubpatxF4ZrzN59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nergzd723.xyz;
	spf=pass smtp.mailfrom=nergzd723.xyz;
	dkim=pass header.d=nergzd723.xyz header.i=@nergzd723.xyz header.a=rsa-sha256 header.s=clown header.b=Bs55dBuY;
	arc=none smtp.remote-ip=130.61.229.222
Received: from mail.nergzd723.xyz (unknown [130.61.229.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D36606A31A;
	Tue, 22 Dec 2026 18:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nergzd723.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nergzd723.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nergzd723.xyz header.i=@nergzd723.xyz header.a=rsa-sha256 header.s=clown header.b=Bs55dBuY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nergzd723.xyz;
	s=clown; t=1797963785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=onYvKmU4GjS1AQ8GiSvEeoTVZ4/vM98IpDG2QoHBLEk=;
	b=Bs55dBuYiBLrCoAIppzPWrS2kKeX6rDqLxRN+1AOqJ9r6LTL+XYjkSbka/4RQS5RxPbQ0V
	Px1UW13bQWDBBAnCXpmxF63q8hWsLO/G0g3DSmCaC9+DawY5KYzq5WZRBEfP9P9VFFfymV
	ryqHaNzMXxnUM6M33Hldwk9SDynoDByNWNsCU7Ippffxjm/PWEI8LPETH8KYq9D+y7OE9K
	yxZvVQynJacr2uxCtcoEYElfpJ1i5Ksqp6l+Fiy37R4uWqcO6hUOU2RKFzWw3wV8cWcYhY
	TP4VYjAeZkmpP7LOF4c0QQQvpbv0zJTZjRkVWhr8BaT1Ol1vbK1WP9Tu0bYccg==
Authentication-Results: mail.nergzd723.xyz;
	auth=pass smtp.auth=nergzd smtp.mailfrom=nergzd@nergzd723.xyz
Received: from [192.168.1.104] (<unknown> [178.136.40.4])
	by mail.nergzd723.xyz (OpenSMTPD) with ESMTPSA id e40295db (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 22 Dec 2026 18:23:04 +0000 (UTC)
Message-ID: <5767c9d8-74cb-4157-93d5-d2f310837df1@nergzd723.xyz>
Date: Tue, 22 Dec 2026 20:23:04 +0200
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: Add OnePlus Pad 4
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
 <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Content-Language: en-US
From: Maksym Holovach <nergzd@nergzd723.xyz>
Autocrypt: addr=nergzd@nergzd723.xyz; keydata=
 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
In-Reply-To: <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Konrad,

On 12/21/26 3:44 PM, Konrad Dybcio wrote:
> On 12/16/26 11:27 AM, Maksym Holovach via B4 Relay wrote:
>> From: Maksym Holovach <nergzd@nergzd723.xyz>
>>
>> Add the device tree for the OnePlus Pad 4 (iceland), a tablet based on
>> Kaanapali (SM8850). This variant of the SoC has no modem.
> [...]
>
>> +/* Level shifters of the TE lines of both panel links */
>> +&pmh0110_d_e0_gpios {
>> +	panel_te_shifter_default: panel-te-shifter-default-state {
>> +		out-pins {
>> +			pins = "gpio7", "gpio9";
>> +			function = "paired";
> I'm not sure the upstream driver supports this.. although the
> bindings contain this function
As I see from latest -next, pinctrl-spmi-gpio handles "paired" function. 
Additionally, kaanapali-mtp.dts also uses the level shifters for vsync 
signal in "paired" function.
>
> Konrad

Thanks,
-Maksym

