Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517534;
	b=uD0ukMVOVnsQtDHou/RhBAmgCwraq7MkQm8Kpxm8k9eM7t/6cTF1cUM/5eMJNCNJzzUI
	 wmW/vK08p80iHvcIMItpTR7pLFZ6KHykOI5mcK6EjprKsVQsYkMrLv9FClionhGMQQQwg
	 UoVYcxstVCn46Lsepz7nBTkTsaDjc8pnkEbMHfmKA5/F5PTBKPz8c/AD+GqD8YXGyHbhJ
	 +zvmUrMUDEw2hMN/hCghvstVjtPs5euvgyNLyhgzOF9uO1l70X2nuudJls17P9nTNjbaU
	 zYvZ7NkfgHP96ewEWNo1RUeuso+OiQocG7lDoiRNXFRWxIf9lapKhtzFXgesfzynETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
	b=Odabiw3mGAkJxqDVD6LEe2bjAmuh8cCCYcBZliIRV42hRHC5jQo45Cp4BGr9B0RUDI3f
	 5281x9mx/EZTpiT6mFfyBysPYXPDiirriaRnNzYBcZgIlzN++hnDBzXPZgVLA5V5Pwe4j
	 SiPiTghYG2nYPxDHmpetMP9HZw5xOUmJSBpMe0hCXiwVh5KLYCLSup3O81lKA7NWeCPgd
	 qVV4DYdCF2WMhJw5Vdb9SmvStvwQ+WFrKJ3cTfJePoVlRjwXUrZEUa59HsfM/VjVhz0ek
	 yFEs5MPi2dcQlClm22vovHyP7jHKC6EQYe0TXwnBtSBpz5UK/z+9Zok97fmr5/C9bQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0CD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXP93295432
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lQRSP/I+AhdywIb6BE7+X8jc
	eGN9Du8hTQmyPviiT/U=; b=Hvk16mmquqBmUoNA2r5T0RtJMBJ/FlRWxG81NJVH
	VMgzmuipfJjA23Vp91PYxkipIl1ePQJGLNQKDpZh9EEbfdms4OnIRuIZoBPdtLCU
	zimYAQ2LJA+j/1Nj0V9qtd+PTrnBBIVPXzipPSs1qM6FfnUqzZ+kj9lMZXtU38Vk
	BIc0J03tNZhbDTLuUQLdxRsoThmdH6Z+ps0cFQFvQ1dtBZijWl5KM7eMZBV4ssiw
	Qo6VpGIhTCeMxlWCPiDBKjWVSp+Pbwo+rjs7ZK4e2DDNQej1x3n4B8FAy3tCXVoa
	3EAEytBPSQtEuQxooJ/UeN5H/968wZ/g6/WAk71x2WVtRw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e4b2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a193c88deaso92104241.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517533; x=1798122333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=gfxI1nCCxcPA2CdfS5OkqHjYpMMVIERxXrTNf89RktXKhYvPxJNO70zo7dAV14CtrI
         Wyvoix6WuA98o0pk31gkmm6fkh5dP/lYGTN6PRTEEw7sDM1z3mDc3SMWpSt2M0ZtcstS
         Bo3ags+v0jw5NmEl5NZhxTSe0EHAatsj31QG7bTb+0IwC0XSAsPBbG+qJK2PCGtDrwRH
         ONivxTd+QsPgwAO8dCNJFSwegZa+kh+RH49Q672po4SEh4ydMCHE37c23Zl7YYieAZFE
         TtgBT3BznU5OCdmf1S/Sp7wQoUE8zBBGmNpX8R+1TZjMKLHOSN2lI3wVu9TAZtseKQSb
         5Lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517533; x=1798122333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=vRtotG2Dv1jkErjwGeKW77V+4zIcbzWDX5NrazZu4JFl8Tuk09OQN1XDpLm4vhGYOg
         HGuLG+pjPlFG5ykLp5s2qJ6+Ck8v/0uZhh+hXFamrZwfSMKt9NSHWE4JOSDlUlOBYPsN
         kLupIE2U3S9/Hit2TvwbIzhudvPbhBnzjngTDkZGsXWDD5yX9AWt6673BPgRD174j0XW
         zwegc6xV1NlSYMArM7JogJiHWkLiVjsG6wLQxJXQyKdgjOVYWvM76m03mo5C94JcRQs1
         9PH/tvoXDOhIicegJ1dWIXBGaX9YK6IYSdrMMLbIhDDJFLdhA4HTU0xapeWCPsJrZQ8k
         CEBg==
X-Forwarded-Encrypted: i=1; AL+hErEO4e9azm81wX6QGfnGIT6sdplsJE4hp/bGjhx3e0/0GO9MI3BIEqA3gT9kRBsjuZvsZecctliHJpVMaTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVDtqsfcdMC6QlW7imEdMAXymtzhwx2VChVlTpg1ejRrpbwOxp
	+XssZo7dh0RhlBKWekDd9bS+MLLzA4ZDMFa7CsaOTn7LZP3JDJ8x3a2R4B6v6G3iBcdHMQhiHMp
	U0kguDEFHTNP3CyaoTyVr1pua2sxUXbiY29R/mGEyPqrT/jLrE/lgjjMsC14oUKbXDXA=
X-Gm-Gg: AZFdTZcJ9t5WLkqM4MDxCKk0MMJhiuxuZUnZkbb+aXTO3t34OoGMFyQGPBrwXGVEfS1
	8ajiiVllz4zD8CNE/T4mOXC74wFU9Ab6KuA0r6iJP2MOcDRv2krUJfFGEsG9sS5ItymDKB8ld4x
	MEOfi/a9EnVy58+6swKA7IP7X7fqm13uVIPKpa+uxH2mA6r/cSaE5sRFbnNNxk44nb+mdg5rEf7
	qTbUDcXC0EdnrhS8XEjyuLCo1HNqDcxtrcIfSPri/VfXssG0KCmSCVYQwf8wvSazXpQAE8gcULI
	sVq3tDRxhl3OS8/cBdNDomRjfG6XfHSw0mZ0vL9FNLN3tBEGrhg1xAr3K/i5gmUGaxjrsjb2cpN
	t+yBEDXYeLq7sQ0VoKoxUXWoIej01fvHjEIzK9vhSFbQetjjBYZXxKBj6SBBwEbnUtL8aGkLD6y
	0B
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626504137.32.1797517532473;
        Thu, 17 Dec 2026 06:25:32 -0800 (PST)
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626446137.32.1797517531790;
        Thu, 17 Dec 2026 06:25:31 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm217028585e9.11.2026.12.17.06.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:25:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:25:29 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <wnpnf2d7kceyrenbt5xu2pl7bhqexa2hggtcvo2eljqtcmnve6@wqxn2v4wtbb6>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23f0dd cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_rQJ6ve5AAAA:8 a=EUspDBNiAAAA:8 a=alfxzDfSl764oHwQ5EAA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-GUID: Q23GdAlPBUasLyNHyDDVh9uE05bPXAJe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX9W93RxUQuh8g
 DQHM6rfViG//jeoHu6FsJJ2nxWkLt7xR/PkLzo5OdXkurXhoHebfE6Rt46yeCG+NjSghfhAnx2j
 8XixWzkAeUfI8rDqd5NvtcUW0ytUkXI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX8HyB2pcuL4yp
 CQnFuTyRJQ/ZaWpbcnc7AB4/cSAHFqvndS9XYPQg4H2rLO9hu3+Icvm2FgC51GEyqBiORbsZsr1
 qsLDzt8GzV+/3JR/+XhTMboVzg/HUT2IEZoTceDTML4R+1iN1d2ekL2SHpHE7j0XnoeWuzOkmiR
 7RF3aIinYCXJGpbSzSj0F/xFE++5NPoIs/lGg0gLbFTkLsntioH5AS6Nv5yvunqi4XXGOklPXu8
 Y8QszAtJv+J8OEJ/GxoH5tCVxyGiAAOnpXLMhZQjprpW1SQEVqVgdWBEW8sD/0bDS+pYate568K
 /wOYpBit5SatoFP85xcSRn822K5sk1aqUN46PKueVv2LVwd6a9GDFL0X/2YTu4X8Q1wFB7qB1e4
 uaNvKrMjpccFlGt+EZpBKBGVqgDQQh6Ja9ZTYQs+biz60IVV02PtpONHshHGPeWvO3xqu0dzoS0
 BOOy9tkT0D5x9BvOWlw==
X-Proofpoint-ORIG-GUID: Q23GdAlPBUasLyNHyDDVh9uE05bPXAJe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057

On 26-12-16 12:27:07, Maksym Holovach wrote:
> Kaanapali has a second DSI controller at 0x9ac3000 with its PHY at
> 0x9ac4000, fed by INTF2 of the DPU. Describe them and pass the PHY's
> byte and pixel clocks to the display clock controller, so boards with a
> dual-link DSI panel can use both links.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
