Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804820;
	b=WhYfCLD8C7Z3tYMwgV25vfuHWObBfICx2Fq7nwJKRcKfaObE4fb1LxXBnCnOW8wPI2p+
	 04pAIHC6MGYrh/bA5/auZEsAdYQbid3bS1uNCWSafa3kwPvxgFp69LFpAotIpIOYqP6Sl
	 uWLfmernoQ4dflCQBwDFEtOUC4AKtD9skt/b+Whluit49z8Rpg2bdQGoShPO2NyUrIcBO
	 ySrJa/VvVDjT0XdtmSmsRQzVPvcaEhVRDwSVR5vyiiCmvBOFJLAzhgWbDIZuYOyDP66Ex
	 e/3FNRp59OY9KNJoSeY1O3kB7+6fUN+EWHHq3UKLYyy44eNlJzx7awni39xVZ7k3iWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
	b=3WoROI+MYEIiePfJKWvrpBcFGlatuV4u/Xm7tWXeRGgjbQNErwrdRinZSph1ndtIs3+j
	 n5SG7hgeF0Ymr+8sjuh2v2Y5smDrI/ZpcPcCBOF483tm1PRTM1LqTu+pZQ0wgV5kBOipa
	 sXsG/w7umhS9V+2p1Z1Fla1qCnTShL3wmPC3qdJaakIC2XZIBtKh4X93ln2KNZJXHJDSE
	 VJUGBS+KvoOyCOFHMQXiLLWVguA5EGv4OvzUwM/6jk7ko/QPZ7Ufsk1EDDninUNMkIRIl
	 cPefxEI8HGV84zj2TPM3HMKEZoydZ3jPX10WLgRL0hHvIOmC/7qb6ytznWVX9/YyIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4CE606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=N7ZdPxPM
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so261538966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796804817; x=1797409617; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=N7ZdPxPMtynlYCDoY/h1z2pm50si6WQEpiXpRJ0Qj1crJWzlzsfq2y26UNhR+uhQBk
         Gt1+Wnn2eo/SEvMVbtrGTz5PGpFMrxmZlYhOO3UpDUAYPhzaOsuOXBJE1AlDdhwKsXJT
         C61kwx2miqshDUcbbPTEitzLSoxpMIW32vmaWGsTbKjKB90vGwyJFGTdBBFy52jw1te7
         27nA8kRx9+VFdom7XMj0iismgC95ZX8fl1u6R4OCFpS52ecCEUuhImo4+gudzt5dFrF3
         /Fn3I2EGZg+jOwpoUktCf7lH20E19FWsdbqL7NdddU3Teb35HFfWOeN/J7ZzGsGwB/qx
         t4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804817; x=1797409617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
        b=ZeHT0PQyA7wo/McpfwxiPvbNsYgDJlKkwJWDc7SLJVZ4XtAoe4Hg4H85I58Oy0qeeW
         tS87FQb4O5vbG/Sqx/GRjLh7gUEmRsVfR6Bbw3RVZWYX8MEsNHaMHQMqkYJgqGbV4FEN
         KkhJMq+66ZwuwaccNrblDeXlP1O/SVK35uDOGpE/u8o+nkYWjoOdRAGdzsWpuB4Z1zSr
         SUUipNSMh0YIi3RrysGxQ89t4nBxPv/ZBJjUfTvGkhwOCrWJTrCsAYVxdgefFzYQN6wT
         v/jQQGOfbdDt12F4iv6qE28N2DYt7I1ukwETFdG1FwfN1z8/OTE+Lcr1QfWY/AxBwaeU
         Jxdw==
X-Forwarded-Encrypted: i=1; AL+hErFx3Aa9kALfaAeUr1uCE40JL+flZbpNMb99pkeiKsXUkSIwsrSxRkqqfcMzOwP1uWxiMzA4ArdQ3Dt/238=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLRiObpn+cT03HLfVd/+bQm4oorhOvqWt1KJ4N01JbxDq7uTQc
	yv0/5+fq70R6hMn3+Ki/zMK5xpLiKRTi+AZwHbXVm7HtS4mh5wTTXQ1CXY8R/zKkxlo=
X-Gm-Gg: AZFdTZd53hfnv1QhsNXlHMOEwwSBNS+EULHcD9e+7qhPP3qCkx9K4O3zqehvLlUFP8v
	//TN2fUigxecNCnlR0SHXPBFdDtJOnAX6i4ArfMPR28HZ/vBMYOtFtnBWoBqB7C4wta9Bgn6JK/
	ExrjC6+17dzppPb4Ffmkotcq/paCpAn20Hmw3GzA2UNQF26Tq0dOaBC7WCHf4IlxDSVd7ijmWgM
	ilTR9t+y1ySmEs7udshoBuIK7tylnB/mWguUagZPNhWfMtr1a4y9YSh2yMehnjqcgKF14hWL1wY
	Z6oFf5xS9winEJvL2PR5CPehTgvEEcPhtFtp88XB8/719gd2N7tLVExGElR2RhhcebfB84TFsKo
	pEpOvTGzf8Ix1tevWh5CnpTaqryYArHHhPKt+GHlYXOvztrqVNi0+x51ZejteFQ3T+1ajRp2/GM
	BlphwT18czjxQGnPO/3J8qSMJuq1gd5UzTvwSfr4LgWNxsRLH9DKynYc23T5Cnv2JeQMzxuQciD
	Jy40fTvd5yyef5cUw4YOy6iufVTDyMh8gUAfHJTZhnYbWNoR5p6XXfuFKKxDy4AHtbf+h2Y7Icg
	SVvyOEnddMxC/7zUhNsWPaa9qfqs+64c9kPKCRc1kL0OW3+nIvW2I1ZQTZoPVscSswGkP0l1Vg=
	=
X-Received: by 2002:a17:906:d54f:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c5595995b34mr163739866b.1.1796804817422;
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm59087566b.34.2026.12.09.00.26.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:26:57 -0800 (PST)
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
Date: Wed, 09 Dec 2026 09:26:56 +0100
Message-Id: <DNG25D9Z31SU.NWOOC9E85025@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bjorn Andersson" <andersson@kernel.org>, "erebion" <erebion@erebion.eu>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
 <axM0l9pKpBmsjAGD@zenbook>
In-Reply-To: <axM0l9pKpBmsjAGD@zenbook>

Hi Bjorn,

On Fri Dec 4, 2026 at 10:46 PM CET, Bjorn Andersson wrote:
> On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
>> Add a node for the camera flash LED found on the Xperia 10 III
>>=20
>> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
>> Signed-off-by: erebion <erebion@erebion.eu>
>
> Please use your real/full name.


As per latest versions of the docs
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#sign=
-your-work-the-developer-s-certificate-of-origin
it says "using a known identity".

I have met erebion multiple times at different events, so I can vouch
for them, in case that's what's needed here. And they have their website
and everything under this identity.

Regards
Luca

>
> Regards,
> Bjorn
>
>> ---
>>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 ++++++++=
+++++++
>>  1 file changed, 15 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts=
 b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> index 6e2bbf4f060ac..4d78c500d00d3 100644
>> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> @@ -4,9 +4,11 @@
>>   */
>>  /dts-v1/;
>> =20
>> +#include <dt-bindings/leds/common.h>
>>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "sm6350.dtsi"
>> +#include "pm6150l.dtsi"
>>  #include "pm6350.dtsi"
>> =20
>>  / {
>> @@ -302,6 +304,19 @@ touchscreen@48 {
>>  	};
>>  };
>> =20
>> +&pm6150l_flash {
>> +	status =3D "okay";
>> +
>> +	led-0 {
>> +		function =3D LED_FUNCTION_FLASH;
>> +		color =3D <LED_COLOR_ID_WHITE>;
>> +		led-sources =3D <1>;
>> +		led-max-microamp =3D <150000>;
>> +		flash-max-microamp =3D <1000000>;
>> +		flash-max-timeout-us =3D <1280000>;
>> +	};
>> +};
>> +
>>  &pm6350_gpios {
>>  	vol_down_n: vol-down-n-state {
>>  		pins =3D "gpio2";
>>=20
>> --=20
>> 2.53.0
>>=20


