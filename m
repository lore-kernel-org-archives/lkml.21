Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655089;
	b=0veWrmm9XKzLYkPG4ix1nYkF5K82rEXBBrjxtyu/tPPx27b95Hf7SJKJFXjgL1HYe9qt
	 2zJSPMclCaWBs1MmqDBAAdbgrbomdBRsATzlX9tSgwbnj3zDiKlax3jtgsKaJbvnPopU5
	 fvViHMf+QRqAa8QN/NyVeiIqxiOlasZ6oXiEjAd8akKNDvKJEevcnI9DOKpxLBtF8lTQJ
	 MCDeE0azO5XDzbZmve+yFoanhYSfFDk/HxgoC5QpCQGV7lzbt0KY1Gj9CLE6mr87wMcMk
	 BJBVnBhR77OxinW6uxVzEcd4uKZvZMzcce4/e+dPjNxQBkClkPMbd+Mq8Ub2U8U1vqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
	b=aT/00KOfHCLpsABvTweU8sypK74ypevu+R286AX81tyPuhdXgiXJ3vRO9UI/XWXn6V4P
	 78Bnnovftmj1ZZw0NtBPFIDrckhgWvSXOIvLdywevURVE2dxSEKY/E4CYG0xP+GTbyduq
	 P96rKsOUHQo7k/iD/6JBItIPtOhYdLHjM4meiyweqxcYsZKrbLPu2RklLvbWV24PiQn0w
	 TAZy/GSuAq0zktU1GKvC7TJxQaVv6Rd1PFesC1gSBfJVSWA1d9DL0NyEgsoo4X3PLGEnE
	 r7tSCP4FgcY+puiKxkq8ESWvjMaZdSXhbbHYF91jCX155xjiUPIZe7T3BvUi5ia+l8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1731A606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1731A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94958650b09so269704285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796655087; x=1797259887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=eoRGy+TLy7r3hRB/JtbVAhXgzOLLmP50W8YPiqqij/eoWG6unoAmhBINrHxqBHYBkk
         IodQW0kI3I724R2QuuVoPjSwCwT76Ye7nLSJEtGgm2B5QBXeOag0CSG576djMPTC9EEQ
         EO/LvCiKrxHbd+uz+rHdEnbW5OpjjzqnrRLcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655087; x=1797259887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=1rRctM56QJp2+1xRYbWZ0mBfxx6JIxzJqjprkKvK8/WsbIYPigl/mpGrlS7XkyfYWM
         A4wbeiPthUCm/9m2HgW8ZnOLBebxH3GcqYDzYz9Yfbk43m7mE+zcVi1R4GNsbC0GHWJV
         VgoNdMRbHFD4TFZxGGpCNQU6wgnatFalvXskE0/Q34ZkPrxOsZtHF6ilrrkNKMh5h/LD
         rxP+q8l6GPVkennxldGXcc5LJ3lEDRXoLOG0/VWYhLbq3SWt1uIsCbwy1DqzJeg9AKRg
         hTm2ufmjixVscscgSukvw/SSJ2PNZWKE2fBOdCOCywySzZPbKy7o2kVRbmiaeBS9x1Wb
         Np/A==
X-Forwarded-Encrypted: i=1; AL+hErEhJ7+z0zpdCSzvLsEFXKojhjH7wlKLPml2E1Eu8KLfSGBiSTawSwQrKgLPCvMLNk6P6yvw3nVvc399++s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TfazVXGZ1tj2X/zdTikQf5gHjnuXdx/MeApteO2VVztOh0KEw
	59xPiPDQItyLxjntbFDL3699m0adPpeL++n2l2Vve9KSB02oQmyreNfw/Mt0Ywob/Ghb33Wi3En
	yjJcJf3UL
X-Gm-Gg: AZFdTZf5+tYTtbHVdFZfYD6afr5tHADO1A9HPyoxOTraBFiBEamvEGisaoahN+GPca3
	N/Epg3yZqlmwbKQZPfNdn1nKGqrrhQIlWZ1fbyFuMZYUx1HW8WOTJ9ytJCIGdzkmgwPL2cPvk1d
	nXYVP8gvBAsjMHvDWeGb0FM0NU+SnloXPmCBxqss3FYDU+Xt+Am6aTOjTxC5Rq2qZmJE6lkP9MP
	kRpgJvKLgFOmkd6jqO+Ayx1LLIQD8mWKMqepNcXrkkR27VqQK32+oUp4EzzR8H4F5xS5urpLqf1
	hADyOcSbdFYDpLIvrGOMeBwRGYSkDZ/htduhqSLpInrVhkkNRpyBAuiM/USG4yRjza9rcx7O+18
	Y1U7DGvvLBTcYvWrreXe+hor/7sTC73FS4HoU7DCnH61rRTD2xPsTH8Jg018rX5GoeU48B7Be+V
	IEUjQJUkZvlBcNsAZGDRR/hBHfhWqSDzYCtTfJuajiU1HxHqplJ49GcDHuU7AxfGLsPCEB3pFgW
	o8hNENVSoQt08GWJbZoeAWlkohDbxl9auEOudFM5kVy6r75uZX8IFtw5L54bFAtcIuFgIolmSx4
	05SeFhgxQTZAcoGQyBGSuNx3bw==
X-Received: by 2002:a05:620a:2586:b0:949:c60b:7b5a with SMTP id af79cd13be357-94a82df9013mr1506586085a.52.1796655086882;
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id af79cd13be357-94a7f4eb49csm937164585a.30.2026.12.07.06.51.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Message-ID: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
Date: Mon, 7 Dec 2026 08:51:24 -0600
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 7:18 AM, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
>>> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
>>> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
>>> (matching the existing gpu_mem deletion).
>>
>> Why though?

Do you guys have a policy that states that unused memory regions
should remain defined even if unused?  (It doesn't matter to me;
I'm just curious.  I think the definition *exists* and the memory
is unused whether or not it says that in devicetree.)  Keeping
it defined is probably a good way to ensure nobody else tries to
use it.

>> In parallel, I found that the GPU mem region should be the same too
>> (i.e. undeleted)
> 
> Only because sc8180x-primus.dts currently defines adsp_mem as
> <0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
> 0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

That sounds like an error.  Shouldn't both of those regions be
carved out of the adsp_mem region somehow?  How does ADSP use
them?

					-Alex

> Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
> sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
> sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
> in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?
> 
> Best regards,
> Robert

