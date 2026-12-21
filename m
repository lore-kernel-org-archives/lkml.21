Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856340;
	b=c29y9ooKUKrff7c4Am8XwI4CS6gdUzmxZm8WQVnmga+YxmDm/pPEPWncrQuavNDfGkHw
	 5qE6pPTrSANfYANnFAWPMwyKfjwQBDtLQ5Nd1vW9Iw/c+Vri7LE6ASgig8EsfifDeyvDD
	 BoWXPnEpLuQ3iBDL/7jOL5Ek38Gx1cXPR84ZI81kuEwEjwn1o13fAE3LCQ1hc/yO7MNXl
	 1laUJuG8Bdy8PCzRTZHA/dI0qaQ1xaxEDtMWYNV7PAXRUU+HRSFAj6iJlGhmfb2f7GVzk
	 JUcnhyTyzC7lYYQLQg78MDY5vSaGfRjFD55bmmegKbYxz10MVSUDMexgv+oZGFbvPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
	b=0yf0DDx5EFkVwenjgK7IRLwEwvFAerfYXvfL6ARH5b25oNEaJDMdBmHn32mgTTS5bI8C
	 /tduBrMQkUI0XRU3RvSsWsxAf7uuro0252i6t2dlJPWnMYI3Ryea7OPunuhUQurj02Bor
	 JpZW2Gt8wPb16AhXMFFapph4Wnuh7Z7YsBbHHI3jpmrct8L4rSMlaDFnjTJQNw2As4lLh
	 8NDC4sQ8o5ja9xRjOxtwurUtppGN+A2yFBWfAhIB79d2Qq5onY2waVI2t4Qw0XHQtKf9t
	 lnNMmuj3nWOM+hTj5OXNTfG7zgQSOOahqlBWKSj4b1e7k5MHOC4UxYHepN10JX708aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AC9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so4495174a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=PE8vhsWFThQ+mwsH07adTcp13ScciElt97razWDNXYH6UZfbKHVf9+4RBs8uUiupmc
         n0VCb6gj+8zwrNE7oI8rAFfJWvitQVnxXNq6wBsc8OH29INRsrloEt+spR4fcEbGsTyt
         hRmn2JBny0Mvc+RL0826BxNnxd6zqfmP1nFFi94iaeKxn91wUlTjpw+pN4TRhkggwo56
         6xILoAKQ7/sKJxaDPZDzEmfWkTDrv9oUFn3OFcFqYIPRZkdQsXOpyTE5UnJdn2WSx8ID
         eVTJYBQepCiOXksc4uk8kfPFHdeUQBjEwk2NgCD1nNCf1+HUyezCAXgiy+vUUBsAFIae
         KMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856337; x=1798461137;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=jjYl3HsSTkm840f43zVYGIpZnF87PB05TXLX7iZXmi45a0926YMcWWzg0H5ouDgmsL
         6m+lc5TpvFin512+7qr+l6fsRg0gKhEJPbGUKzELqzb6wWSCcF5hwl2vHsv+rkKdJc7b
         Xmr34sn0d9mO/VPAgtu6UrvwVgQ0LBRLrWubGgYwFecd8uaHqAKhj7M9Z4yFaoHP+Z+8
         XN2jox3OL/YO5t3g0chk4eE5kumYTEtjSdZaz99zaZqXnR8MA9dA+nkE15yEupBoZRN4
         Px6kNjP60EoKYc/fNik/Ids0pCGP8+0tYPnYkLt6syDVb2IC4WnSCSr6ZuhIft1CwD+r
         dOgg==
X-Forwarded-Encrypted: i=1; AL+hErHgH6AWbSO5DD9SwfYn3tZlzHMuSTdGpOaeBnGWdGj3CVKbsKPmiQriy1CVfb/WeGKjwlC+tsJ37ywswhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKysLm0X7EjN0s98r7RweellfI1Qy7gUxijS+NnKPVD4TIqLXx
	y6UqylaLGR5APycO34HrCXQfgaOgMJw3Q06VeYQNIENjf0Zgb+XPVQY9hJ6Zhx4fvp4=
X-Gm-Gg: AZFdTZf1MbsUzDFVn6CkTblJhuKrf9ZVF9iUVUcQNse2AwPS1gw0KMcD8EJxMfQJKnS
	dgknKGr5osAbnP29niMvtskl85jBqMs0thh5Uoioy0znZG1IgDDZSQpv4/TfQNtXhO9wdNlpD1l
	gFeEvv5g4IOHJSbd8BjmRaClq/0Ibn+X5CUPvvaHuzLJkInW65w9sFkU7K6XDnyfIqe+TxHHErY
	0w+XcVU3VYeA+KkfaLivgb2HI8p+mQI+cOUrHalF31k3Bfx2rpr9Ftd08ABPDmCYFtcNxfkjVpQ
	rmVii6EQHoNaPV+786cJ2ksZGheiraLfNKBeCUKtBboigEfFwo8IRu1ZzoBkJSR+lh4WT4L+fHN
	PvC0jfGkeCbkbFFGlSSDo/l/iNa9oJ+C0F31+RADjYp10qkN/s/5Acv7Vpv6NKgdNFzzy+3zKOb
	S+oCjLg88PZF3rZO8cqWSDU6gyqxbBPTT0YGUuJjF5yjPbRoELNxk3Ckeq1fRMxOAqnrgBYcoKm
	WBLTJTCS02IU0IyvTeMyat6LVdgYWe7kOi6WJrb91AFbCJvzWq6bthJ4NrhFgY7+Jw5Wz2ofIcC
	+WJkUvazMzIHYobUIO0bD9O1kAytdGgj0ctOk/Hp3uL4LP9rDnNaEdyP0N1LQmlDi3822GFSLtx
	7u6AxELxTnUnUzmDXJnw=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215;
        Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:16 -0800 (PST)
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
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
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
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


