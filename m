Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284111;
	b=ocpXaJCCZMEAwMFXE9FJK8b4pd4gw6F6bS0n0iC+4PN8Aod+rrmVM2FBQKwzrC2+QvpT
	 B0H4lJ94Knav0CIxLuh4ePNCeceGXpcpFPODSmCJirsbdPI4wNNxFz6mQZrlQzGZSLx9o
	 h+IxvfDUp4AXQqQySQYI5aiVNCaxh+T6dviFbbQ/BO3C/BqUY5rg7Oj/ESog0ZiCpciwT
	 MjGcldS+ge3UaUq4ZRmC3FvCNENNtF4+XqmGVIcsCo9TAWG/3TJIEc/fLo/TOUsCJO8K2
	 evk9+8Akgv6IHffYrqI9dEhqLlz6+oaqvHe8H8yuQC1IcEwAxhLID1Zrp3QWdcrW30Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
	b=zZz8tEOS0CobytNi97xcRkz03btYhZ1kZ1TjsxDCD8HcKfrSZNvT4a0TDPQ72gPmZbOv
	 kmYCzW7J5nY+cl/n4wAaCTdXxg6ngna4BX80Hx1eo8ed6ce8O8MtBsnILzHitjBFlylp0
	 yJydSRK84tEgxRnNZWDx3LOvNYVtsDbPtynVrw+OB1MHfy3IR2KyC6tII7377i5gkTpHv
	 K134q5ver6SUj7VviiBbBrQ0PHc+XlkbnKgXAPXIebR+61SpqlBJachmKbWi0ltGFJ5xX
	 nk6QeW9kyayC3XNBE0sEDOUyte5tKPH54DZKEThYxPGIrlt2wClD7CeGRO0kZO82bQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC264606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC264606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPJDFQW
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso992101fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284109; cv=none;
        d=google.com; s=arc-20260327;
        b=mFolmE96u33yH6gP+dj/5qyelsU0GlBMeiaWKCXeLNw3Xib22HAKdTCW7arsmA5rkb
         jvvFLuKZ7DMLwu3MF1IlAmmffN/j6oYhsfwakgECSj3aSR+MPULLjUeI1AksjxkH0Nin
         YuBHx+SRMmV6GziXkQR+KakhVOYOXjCDGGRbAtuokO5ve9SWHVZ/3y/nHIJw3AbAodsM
         7wSlzGPRIBLqTR1Sg/eAJP/kA/+H1d3jfknv2UJaow6P3cpKoQCHUYMjYnB254cXxUh+
         8XICOX3SK1gMMmASqbXUGcci1vyNPtVtNlxgse2jpZtRZzeKK8Jnc5SI6Eagmgc7hNpc
         F4PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        fh=M7xkVPnHN2rqlSNgvqortozrjCSysMXctWqdLZrVI5A=;
        b=M2gEiKYua5MS6EqF6x3weo1kdmoxyzvGqvQXJI4auEegvqEXxrDos7f1pL+yYYuu9A
         5Qc3Z6blDyfrLwLeI2KdXgZpnUz34r1UcWy8gOtpzwoQaDE/OZDESKHm+6KlmbuvLJpu
         uMLIABHCI2ygGmtj0HA3dXE5nF9/DGopk5darTgksgqyj6hgGO2suK5ur/GpydMaxUH/
         79UqzTnQiWbJiD8SH57DQQQ79WJEYn4x5+UB8dvrzINeE/uHcT7/qgJ6Xnf3GiRj9Xso
         pXZFGy8we8PScVifNx92IXWuF8x9T2on4QQwqXRmMvov26Cr4a1UefK4XcYqUyLL6kuv
         DRGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284109; x=1797888909; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=JvPJDFQWF3iqRks30N0mTJdqnt2cU/Vo2nJuHkbXeyg2BpzE16Ac5jxc2M+VhdcBIN
         i1C8IPVXLJv6RCinoGLgqHJ0KBGx3n9V2+jyTSyyp6xWedpPuon8GhKhiGnfVS6erdXC
         0+HCGO+30x5zETYXCEnhXHcNt9WoLwGeVgL4KDFihWsrCjSTmZJf5lAlkNU3xBUA8ypR
         2he5dUV8e0nqSzE79uk8KXHnZ4AcaMv6mGLUI4neGiy5YtQLwzAHww7FlpWOjNjuJOzh
         3gYpnnp6pHeuVtzV901PUKo5oHjCCbJ7O4KSPl2h0466iHDEcDM/8PUYcbGBB8Gz7T0z
         st1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284109; x=1797888909;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YcsQtNP7ha87L9BA1brLc2r8w701GN9DFXJzDMtw7Q=;
        b=tB67daq7lhIJgC80aluH6/6Td+zFn4ukRV/B3abM3eXPqYXuV2zG+X31SywO/N9VbE
         VddahMRY1g5IaMgmlACzbg5Z8j9mItlpu+Yz1oALfQfoCpN9GqvfFhnNH5LH28r++9zU
         4xay3MQeoD7e/CYrGBXmmOpp+qyIZgU3N81KDJ7vDk23ZcT/xPwg8a2XOzMt+twsiTa0
         B90RiBUcTpa53VxXPtNsBqu/xBQag9ipQwM7eVp3J0AryEw7GUaZ7PK8HCSLMa+tvab7
         BKdDEGIB++m1l8U+TcnvT/D38RKR1qG3jdm9qXX2JZeUQf2KzxzmIes2h4xmBWttXpO1
         Y37A==
X-Forwarded-Encrypted: i=1; AL+hErFnpTnKR+mFB+ie7VEii3zkjnUmGbaXqFw10JND//HKNOMSPWpi1dc+HNtHcJiPG/qgFCDn8GUkQdfotV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWxd8dG9kQHjug9t/v9bMYaY1CnULHgCCW+s10XnurRSSTUkXI
	DEZRJV6LiXu3unneDlxFlqbHEcLT0ny941NJNfMFp530YOX44i1Y1009inrUdOtzYGi6pPSZdYA
	xiRD3LH8f5t6x2YlTkTfzyRJe4smH51A=
X-Gm-Gg: AZFdTZcJDCjpAJ8M8jErZhz5LaPWdvWc1da8zS3dhc16ZBoByiHXDeI2EQbfgKvBHcD
	Juh3TIpRDsGQwzv+bSGrRkOSinfrUItIkalQsV55sgMahtaBOCMq5wV6ZIrZRhjEzWglLLFjluJ
	mqgjCb4OuysV0WtV+Z/16lgWF68doZU4wW8aqyU2UwPph1iszx/HUzIZBporiA8NoY4JagQr1qg
	C2E5IcC7+8vUf0RQE53uThYKrP/dXOFhxrbH+0eYCa5tccQjitl4GsyjyI+5of/ELFvVKKtTjQZ
	DzV/mhrYpYIi2opDcNe/QwTioDudm5BRF1LA3+TRv0lkW9wD2SubvSp6Poeu+xRBWl1HSTXmg+O
	juBl8gMRTKoldszKddiuMny6n33P69Y90fyS4QaecKDaYbyJxNuzN2hzH2FH43m0vK86dyKEQD4
	+B6xGcTE0lW6f1oC5//piFOdgivCS/ubs+1dSXQY8=
X-Received: by 2002:a05:651c:a334:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3b4c1ab98f3mr21024441fa.8.1797284108813; Mon, 14 Dec 2026
 13:35:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:08 -0500
In-Reply-To: <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com> <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 16:35:08 -0500
X-Gm-Features: Aa3M54p4-zmYIVXdAawFnigwYG4fD3oPzdKDMRUA172jyxgLo3PqSg0u2uXYOOY
Message-ID: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
> > +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> Does CCI require CAMNOC AXI clock on this target for any specific reason?
> > +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> > +				 <&camcc CAM_CC_CCI_0_CLK>;

Hi Vijay,

Unlike downstream (where a separate cam-cpas driver manages
TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
clocks during standalone I2C transfers (such as sensor probe while
qcom-camss is unbound or runtime-suspended). I followed the existing
3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.

That said, I noticed newer entries (sm8750, kaanapali, glymur) only
take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
let me know and I will gladly test dropping it on Surface Pro X SQ2.

Thanks,
Robert
