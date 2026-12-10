Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916256;
	b=eBkYWcFjrmYnRO4jisAkAazf0ATHJ/r7Q5awdVD+xl6bHBqU5mwIeJuv6pOYocRXa1I1
	 pXLMKI6mX1qEceYnF04eIzjGiHWQQYeFwvik++EPs3QXsM2zhBWnMnJwszRgel+Q38FjV
	 7eRyowSd7fRNdpKBdBD38dOEVqdEcO+ppTAl6Cd7kb2r/suPXVC5YV+kOZ0ByQY6tv047
	 AWczRYUKUGQ9e2lZ/TaJTdRXnKCdSHPF/Tric9NJG0ntJaNVB1gh6HhCFP3J+XjgkYqHD
	 e7vh3meH+C4vlZPTOQXcEmjZeC/CxGHw0cKUGHi4QkLRi/DUZgv4QiYey9G88L1ZHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
	b=mvVtxYa+8YY2LMSQJ+cQrcWtyjSqQTW7o4KrJbeZWYW0MN2ADo8KBEWDW9pQimXNh9eW
	 ld48Z3fzIz2/hfffkHWSp2UTqFb68UgDXo66fw2xe9WSHk7gd61OjA3xIN/Q8RowHlcpE
	 xTtWq8/SiFec7e5XWKOzoOno8cXSkM+BjB0EHlfYuz7BbadL6xxI1dhQ9+g3fevPKmkxU
	 AIV02koOPglknXtaISLx8N+2b9Vl4WophQlkFFHzr/eWZWa8fSX4m0+A+Bxbn5sn/p7Fz
	 XzgSVfhqfS9ACGFeHaUsBEzEX21Lpdc+sUWk6MSQ9dje5uts9LTAL0PV/7i0P/0jlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E196F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E196F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWxEN3228281
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg87wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a82728c30so44936485a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=RSN7qgVp4pai8dbUHKeaL2+Lz2W1KSNclsvbUYUfu1G8x+cN4UYPZIIL/9Sxo3n2vZ
         Mipv7yfNq3PW2Y6VyYyWsjBuNLs4UpxmTOAcyG6RosNfnGhmlettdmIi1/YpdqB+dCxk
         eZk4LCxMDsvnX/4Nov3OrJyO2kcWDWBJTMD9A7t/6r5Amel391/UMDRY1tZsGMlIWL96
         XjgRgZ+9B8Ghpz0r5KVC6d0n+LONnup5tEuEzsbc8pkUhjgf4PshscbW75q/GH3uTQ1L
         qng5ODIemRGhQn0z4HbDR3Gt+UzrKqZcMzAx+I/ERooCVvS9CMqLrHdu8V3R2CzaokSj
         Opag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=wqYji8kwWHgTvg9Cvd98G2F/mgUFv0SapqVHM3DtplSKXPk81YGqawxAOGmS4MICwJ
         1a/HxR2y1g2ZmSdPHUrcz17btNe3e4JyFrsCsY5npdmxidPRJB0uWNKlmh7gk1LTjCDJ
         T5c8cOPUBEE9hmkQkavajry3BiHGLbNLqRuC4rPZVmmqgXd+jAd8xuYy8M8JEsaynPtp
         /liLno6PcgPRZ+qHbK1exJf1EbW8gIs3bqTo1IlI/zfrXivf02C4hi+xw4fGE7JmmTAf
         Ur2qXItuuTucQYxeokW/zzLeziON5fNJOxxNq5CSXvGQLqiXyqj54fm6xBQXawrFSFzj
         aaoA==
X-Forwarded-Encrypted: i=1; AL+hErFsq3n0/Y4h/PA/SvPAeD+GZ3Pv5gs663Pd+PJEdieaHvcT0S897kl7kunoyFAgGyCpGoe4W5uF5kE+dZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s5B8oNh/nF/OPSlDlt3lTmoAAjDBLFdbHLZmykn+k0HaiNdZ+
	JVljXBJLlZyg2y5/6GdiCrcPQSgS0OKlEcEazJP7+dp56Uk0D9+iMVGAT/7nI7PVHga9OeMZqQy
	Ox3nM4GtboDmA+uqL7htNS8F0xIDv5dxmtFVa+isPDz/h6MDzCMesOYqOnxizmL1B3LI=
X-Gm-Gg: AZFdTZfyHR6Tk3OEFS+RGcdL9k+sVwSRNscLzP4slqbRJbLRxDNLUOkHb8PAhy8LC9N
	a6opM1Up7JubvD29KNY/oIA8+0hQu7Gus9mu/E27kP/zIbeHj3TYWOThOHPkWXR9q05eyXCdoBg
	0rJIJXNEc98n5EcwD2tmKDLMcc++813YOjR6fdlPk9nEPsYfqZtHFVyx6+gbLGmIYGgzS9TUOi/
	X9EPvlYQd6FIkkygX7qKNe1DEEnHERn9L6U2PVl87nPr7JKsUkdpvoX+lo5K2FAl2uLUHXWmHRB
	tsWP6k3pKS+UBvWuXiztxr4WAxwpaGarqsQ7oA6a6d403j+vEYCTu8KEReTEwwmEW03rdiNq1/f
	ZNOyPmcw4Hs8j9yzL9UbqtmojM3519xpCv3On6Vwnm22HT7/9LOLraNcwblZDD14j8dxTSxI=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744909085a.2.1796916254094;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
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
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3j3mSFbES0uU
 mcZZ99pwGsJNT8H27Oxil/JlQzs44MNeQ55PXWuPQwEXHsCFIpMC1PdXEGrxKNm1DZQjDu+YuQJ
 wQwim2xSGPPpmSrBySE0z2ebnP4e1AZQw8G/stPZvnYMY67BJ2+6Pgz7X6Qtn94PfVkCzbhcGWC
 DPXeYv/wR8yTddbfmfHJuraHoXFWLb+MStI2fHZ//G293l/HTkgJnaXUHsBoQBIVTLdgV4tnHkn
 3hqk70x2JchsdVJXGNY3JRFO8tWHg7gLpH9Gst/OmM1W/aEsfFCqUBHn8JAvm/zD9MRmHC20RRV
 9nYAuXqUQbFGdhIJJW31TzDkyjVfooMjNKEnXXzcTs/obEWDBeN2m+X2gGHGDCgbXSDSgxHDScl
 wESXTuaEVwtV/R4+IctmOHHrvSOe1tOF9eo/k59/ZaUha0bk5j1m1pLxbQdXJ1GUPsldR3ASUdh
 kvDDVt0Ex8tJUYoe4nQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac41e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: IEXERZhIIvJZKmH5VWSn2k4vw1lq0iDh
X-Proofpoint-GUID: IEXERZhIIvJZKmH5VWSn2k4vw1lq0iDh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXw+ArDkvtwIf7
 Czn4CWVMNVPINrqsCNjjTyk4Asl5hFhAxJyA1b1OqPc6jdhmoaalIUn549VLtdI975UkaGQjODw
 6/qUR6fRnzKRHt7OGboqXAzrY4w30cI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
