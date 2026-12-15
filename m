Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326829;
	b=SGpYKPIC5uvQWH3rSZiTB9Vsme6IXGClKYuxm0QvvAeiVBub1JsmB+7bUfryu9+/Ezq+
	 0P641RrWvbny6i2XIvnw8jfmarIb+nhbUT7q1U3X01IsougLVxbHLl3GSwPIkRNjT0DxL
	 J0+EybUKkx3SnUuo3OYH/JWqLYPSn4+kz4k2aTqSqWGjPBuywCl7KqYPrZIw3fg7qLjcG
	 YnZ8SOG/xye9Q3TqvtPV5xZ9Agz3bFBBRdQMeKuFCp9DjuxKsQHwhIisYCYW31ZU9S02O
	 S0IZquuDvVVNSVNOB1068U1vfBOlBjqhAyBvmbVCzXdMNtGLjrw8jmRtiBaN5zR7ALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=tKEVV2yyCu38NuafiyV+ZgWAOfKC7JXL3O7BhLv5JHaArhaH9MIpn+xWDPSL06uMx9JQ
	 mmvvvdrfIKqolQTz09VcCMszA9Rg4ygwWxqjE9+Dc8YcnLGUcwF2/YsRuoCPvExNPqtZN
	 GjA4O8eBsaoYFPrRjmzF3nLqAcTVBKbXG1UplCeOmewub4tGxow4zPXAvzHttySwsnVP7
	 SEmwg+GvbBX47QGG94pFAZO/hdYTMOxumUpkuFuZCpvC64j/an09vMMiEHvn2LTlaobbR
	 3j2syG+sZdO0ASMW+YKUmlFz0LKcbmnEXj4rtimJvBoFiDGY9aSgcx8NAF26S5DAm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A495606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A495606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53V8F145027
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1vp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso1454011cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=V4+4xjsBZ8rXoLkZ/B7eFLpKWo7HUGBl2IFcfZrNBg/8hAUtEE4HBI0LaX9b6FK9Rw
         e76v1mhzf43OQP+nbYKIOr6YirWVFLzSAaL8ZdfkvuVVuJLEGYe+klYrvtOKFaox4Dxy
         YmfsXq0LSrBCnA+X3A8WGBquyxAGhZ2FCUJar/39jbD13Tw9/1yn4ULdeh9pMEbDmePb
         qlFxoZZGfnSe2/1Hd4j32Uo/yRHGyRXoDSWLix2J6h5lyMS6sp7S84IiUU2aP/jX7ZS6
         poeSi4SZNaNFrbZATJhTLQnVI4YGrtm29t3gMdso8e6mprAYqO/dBqa60F0fMeL25z4k
         4pHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=P9GoK6Wz+dBrBhiWwLwYSpooejT2m0komzzrp2RVBLfvBkBh5wmASEhezRR/Ev2liU
         ul4oebOpmJA0ENswG7S6PY8Oaz2sOiZZEdNajqgfYxzNcp9VeErAc94Rh7dseifUP3mE
         7Ipwu5tfp7VGDfFxslto7tqad2egeZU+ztY5c66OjzRMYdjV3c9YpQzkshA76NKm2iVE
         Z5Hzz3oawGwlAXiVt8zZfsYPDwTGH/waorPkatCkXQigYIpmOtJd+gQjoTG9XMxnDBGv
         wcZ15OH+opJAVXWAtzaULp5/zGOVTcMqx1ng7FCw3i+4EuDc3bRhVqK1NZYsOGgCxgWR
         ZNOA==
X-Forwarded-Encrypted: i=1; AL+hErHp9lMY2KrqN9UqCcXpzSXrmdo37EzGzpCbQkeUOXtJ8JMYFaByLV5DsN9Z1GWlxmanEhqIMN3R8Jd0k+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LZ1fdvpXsoxuZ8eifBws+0gVmytx6G043vHgrR7YFZUdoJ0uI
	xyyTbSv8TILaRB9anIktxGSL1czK/dcbvHEJtLAwnY6D3VpH6Yc4auZlrghGJKrJocqLnbzgOpc
	p+4osP7N4nYHDI7/TxPGUfV/gWQd/O8JThYQfRL9phLZ1uEDUxpnuRpLdA53nnejpLTU=
X-Gm-Gg: AZFdTZeGW5/LYKFz1EYTf23NQPFZDw3AVhE3ebkfH8VwriZAEE7Gp08Clf8iCEF52ra
	Ky/q1ZuYLWVCeLUWI4MR3honGWiZtJF2mnjCoxwzPiAWG6qfBjeHvVb+41zZDrKewNxXrMTKCxk
	9b4yhk641tTY4VdylexLJ77wnEQBmpY0brn3jR0cpTo97rpbwOH+nMB456loha486mlnQJa8x5R
	kgJOon0ykNId+DPaKMP7YeEttFkPo012Wud1lstuIAIChESSsLTK+x2djyCQJk49l7G4/OWvU2D
	lk3LmB4TjBhw2+AjRMF35NaXxT9uPh7mhHzCAaHOpevsVEMGNsV5STl/ICbc6Q3v8Ba8ZpQu2o1
	4sCGyfPtkzshnsHePyAJBOqY/Z0NbyNrn7PbhHWBeWfT8qWNrRTewGUnlXYrFpSRU3ZbwRbY=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218481cf.2.1797326826793;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _YNAKoYYmZ2Ta-4Hxbz9gsdTia2jaR05
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9MVGahM/tPVE
 1ctv/WE46sKvTaglT6gTozJwoRVDvPqJ3G9X4DqNL59FNP2AN1jQeWsilyC1/o0dzOmWbIfhqia
 djL2tKZmwBo46iD/a6YzM8d6SJfnTMzPkLS96nqYpbgG6k/ZtzHcpo/pN1CTJz9sXPveVNYIFMd
 TdSxy4ZUAY/odaLwiDE3Ktnj11vWSHnwIc+Tk1HgxeWNj3ZrhoUjxBNm9rRyxwKypmlK0O8M/Vi
 /ZZl/7680ohde4byQW4E1BwODpDup0SMF7jBQmGkuD4lAGa6WoAOjjW9+FP5NPetuwIgP7qbCro
 NYUa8Bu2nbq+lwgbKX82P3Ka7529jjapzA9zz7f96kBiQrC13kIWClDD90Cfx3BWZAghUdCVSMU
 UzVSEeQqJ23HcHaDIu2VDnpA28wfc3INrlrNQ2OMqU+0BDSuYa7cLn/4DVW+R28ucaf1gMYvi94
 cWCfJyXQ/iOuZUBRKtQ==
X-Proofpoint-ORIG-GUID: _YNAKoYYmZ2Ta-4Hxbz9gsdTia2jaR05
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXwB5C3CBLWebg
 T2oYN4sLHbezSS4RqcOGqYTFL8IPGYmdqE+GmIZbaXfNNYx3vEljNi5Qy6dS/yKrHYnitY3tEay
 Pe1zw6ruAwCH9Z33DrIWSSuFOZxmeh0=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
