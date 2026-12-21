Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844515;
	b=UaQLq0xYb2J/nmxWrBJtSomFt/VulrGNCZsyAGmrw40pQEVtCu5AgqXZ/mNIQEVsDz3x
	 HiD0aiQ5BxD0XD3TbJFKo7Ow/dcKy080U+bsnMqSodYEkJFKxl/6r0a5ly7J5vezmbPVE
	 ExJ0NlFJ9JN3xckwNKOXGNwjLSCcK5uFDx+3m5qS4LkPo6YrfeEYnQBfQmrT8h0p05Kk1
	 N6HW20U3EkFF8AJyfYLAymXxUCo4PxP47pT51kpNvBYufFpcJRuD4f8gtmdF6W7Ed7xGu
	 StguMEPoeLuLfHdXKMMilKRiTPHUuLzXa3UF+YMLw9S7dLElDnoyBFdjQXlkuV5lOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
	b=3w+7cRc5Z7kc1z4Ig9n2+Uerz8L6edYsFArruDvnhgO7isMfaduMcIoLeevIYZQm1yZC
	 v6KV9Qs3Oii8dHnSDVpMcHwcBG0eKnDWa5DMpY9KAyvpVvn4jWW8r0gS3U9hi1RN+gQn0
	 wrgET+s67LJ+uQdz8HO/MbRdtVtMO0tWbQCWoSAPLgLpbTvG2y/LaI8aCVbXlinS/VW8N
	 j9SJPX+2zHqwGv3ApnGhG5AHMoeVE1ydwWmp70tmbsLj6SZRVDMB2pf38WWGb/eEvp6Nl
	 DAEPu3Gc2rq+lLfsmfDdR6nTGOkipjbP4JTuKawq2H+O4pWGSwg500U0sI/AWskSVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eLY9UU/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNrKgcRF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C8E606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C8E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNrKgcRF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p5WY2421057
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
	NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
	53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
	snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
	MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
	8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
	to4WMA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrhqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9247b0594e6so1163396d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844514; x=1798449314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=QNrKgcRF1khPCEDWu6ek8gPnwKrr4MKvHHgJFdGrDaOqaoscVB2daQqvCXWCJ0kPmo
         gBiexU5v67ZtCf/5hfAKF20/rRb9okmFdRYUr2kPDrkuefqmwMicC2aFLVbOPz0IyHH3
         ZhJS16ZcySNIIkal7CDEL9vMhRMiIfawsrcVHlJOUXZqcW7/VZrrBFKdFO1G27L9L2j5
         pOS7ZuaSY2+eeGE0lsYuojsR5cSdwsNaIFkfK55oimEeUKUZUNxX5DXVm0uDxTi2kgbT
         6FOYV8FV8qo31f+Wa/xPS4qMLJPwxQOyXZEtsk1YOvphNL8nywjw4F377W/S5lY3JhR7
         hPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844514; x=1798449314;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=1IlryIfKwgSt36EgC3qzMo5xA1xcZ05fDzi61xlAG84xSI1Fbvxae1M37aD8cHEMvN
         r7EctwKARg2NZ+DHlirPEXPhTMKNx6NnxYRKlvEnaLDOEFCK8htg2QrG26kbu+4gkgUL
         J9QhhHrXQb6L4fkjyCW4IygWGvR9LWvf169IlpRhgtWFaV8IGnkjMH88cynyLniMAdGO
         vCmT746IgOxtvpgerKSHz0dt2StZn1il5SNGzw8DhtufMmINqvSrpLdf0OPY5kOmAUmj
         40UoKdOIZp2l4kmKrFLrsHqBPxcJdxfDhr4jkLwUig1aq9U6c4FfKprRmXqxwDCWF4HP
         KqFw==
X-Forwarded-Encrypted: i=1; AL+hErFJZaCjBZYJ+1I9fyjDAcw88oTVF1v8McZTZX3TQrXA9qIL0Yp6/ykh4sJFChwi1lCmePgzXFoPmAKzIMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTq1rF7jbVCfoCIh0S6KkC84cuc+M8WiIuKNAu+rsaaO0RSOGC
	dsPaTRZMFP5b92Z7LyHavTftYyCfbWMDngLv8jZ96xtyUxD3oGZiQlZnYG5d3MftyuNNjU/Urkx
	/dfbtODI/wIjEvgXrUCl9SvtXGwm4JjVncmAfrpdWoY/GmP5u2O9y2Rb0Y1BsMBV++Q0=
X-Gm-Gg: AZFdTZdmiMJFuIa6v8PSziKS4vVuQdjy4B0woQHrwPLl654tqoAvwpjN9kfxCep2cUO
	ZJ6fk7A+FhHWbKCTh/H+Ei2HFMcbYEAzbZ3unpT5BtaJrt5K3EXGuKjbBvM5WJ9gjkyAVSIzALM
	gloDgpND0Vk8/FTm3t9ej0Wd7/Rt9VpSwJy0T/4Q644ukgDRfrvlSh2FkZ4nk1Pod457qeP9wOX
	+QL58RsDeHzgE+gWIqMI8c9VVeEO94+3QAq7y/6OAIwm3wE/P/Jz4onYib7LbalWTsuTRgVW7lZ
	UpzQAwbgojS2EfXbV9qdCGf/6h/loxrNDRwgrVKUUxmnQZMmVzQJ8gkKjqHZFCiVCnVbco4VYkz
	fvExZUnRf0/li7tU5l01MXxqh3d/kaOwRFMh+nGlXSmROPbg79D+ztZQ4FVXocwo9hTk/jnMPgd
	AJZVs5KA==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35480106d6.0.1797844513468;
        Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725;
        Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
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
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4Op_kyFG7BXjfPaoqYqjgApAYlvS-NYB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX1KQvfgMzpjBz
 VhiLRsLsT51JHGZ8UFTWdOSznzEoKrkyAhdRKEsol+o5bvmy2FbMSFbFs1g6x4fDNCDQZOKL9Vh
 D6zIufcV5HOIm8EeJ521/JKNx9LxXSw=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 4Op_kyFG7BXjfPaoqYqjgApAYlvS-NYB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXyhhj4qLACySI
 uonk3I1Optu9stikJdabP+W7x1t9A8dmni+DlNLx8yra5cV+TVKKwumk6UqBcX7ZQvwSOfysI8p
 azdvzfzsQj6ZCMwSY6X41rXLpzrzme5iUTay3MtcGGnvSpiWsOl2/VDs0K+0akXIUtxWoO1ge4F
 mVSy5lU4ByxXq5HMUfvCcvCNri1wbAQGrpY6okI8mzL8zNlMC5rRZROmQOdmyVsU4UpvfoSdG/+
 cQH+al3ruZgvSOfwGyROBc6GikoIy9jOpJESY1TXUeHNtxhJY7BHVQLb6fwLqxmDzpMj1y3V8Vr
 76aurscHqBgaIHl4QZYPBX52ju8c35kpGZN+XmbyPisVDS3Ih+mOpxJptV47MHqZIPRklSf/yoQ
 WijiU+0wZpcdmGJJDPR83I9ehyXsA5uUyzuyBjX+TOs+bwr6lr4XpDltkwcpVcY4mvy0NmlDJA8
 fiCz9jB9r+kjL+PBHDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
