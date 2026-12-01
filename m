Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131308;
	b=m0pQn8GApH92TPTQGPMeqdmI8wXSv634grRomNUC390Dwr2K0FjHPWUpDRgSIoEANznf
	 J9zLpcE6OmUo7P41uyCAGTIvNcTdMzbSBWJv+ekkzi4fle4hHWB/DuCjdnmb773cC076P
	 TBFWV0j0wHDHVjAcKtwa2iRQsBLqk1x0X8/9JfqIwe4heAkRtHVr8BGhQud37H5cLed1Y
	 8tCvg7jZ9IbtJW2q8VUCe9iRbuUcR7MbjT364YAHrvk6tOSI8RU5VVKCnoaOluNvDLzZv
	 0OCUlrj7XjhbRx1lueEsMGWRqmwnar1AIkmws/TAq52gBCCPlo69xfba+10Bpow0mng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
	b=WzS50gcjb96YYosVmC8CXpKZ+1P0wrBkWbVCCacTppjTd+ZNWGPROyv92W9Bop4JZtXO
	 F3/MhpoRtbNBidlpp04F2w4Eqd4BLUekne5Wk3Pm7QHzUXGwJlaM9g2Q3/muKVw9sTDBz
	 C3E0dS91Ft+eIZ7q1oJeEMieg2EzC9L3TEKvm53+4hrf5pHOUxQwVH2BJy5vzxl+2IaJp
	 WLaW11zO3mHTqEbMK4dyy0GiNmdWDZfserMwDOu2Rf2wsP61xgywpzSVW1rlUEZatVgJ9
	 cu+YBeuVblGkBeWlM0ZEB55h2BSRu1MTavhhpXQYVvH3ULUkjlhAaV7MT5Q6W0rFU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F049D606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F049D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1suV007588
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=; b=eQ0da9qbtPz5sEPr
	GhuIPt3z8c8l9Y7j+YVMU9e7G4HMi6H7MHzH9mNnlu0qXZ/qeognhhhtPkgYgxaQ
	TThuWm/JtrAYhlI1zEkm5v+/4hiUfcElTgjAMZh58FMiy1LhJ/urPUmI1fyYsxQg
	p36kvIKSnwyiXAjU4lc9hK3/INPKyemv4Ofzt6VOnrj02+pVc9Uu2slszo2grpdk
	7T0l9yT/A5BG8NB7T2Z2dtTQSOpYKbgDlXrTqogTh9ZspF2WOpjdTL9qIatfrtS8
	xrvYW8HydPpN9pO11H7TIzDAH/fwZszjF1LZOQcHJ25XPR0WUbTqIPUUgul5BxRk
	eDocXA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng190y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:21:47 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so684419e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131306; x=1796736106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=YZSr92B0+8/tNXzx9idLWHXqI0Di4yqi16qA4Jh0MmrRIcaHHzypGDsgQp4mPuOT4C
         JjKVaw+sICvqKFphEa75jhPbD5M7XIT76h+KkBnloYXPq0KVayuWQGkFOlB9grXlcar8
         n95d+OowmIue2XTtN6cx6bMK6bkr4Wz5zY1bbEnHoenS7tzm/vpywCWJHh7ekvbCqCy/
         +Yn1O82Eur0uxpqJV2j6KT9YAu+6zNkSahjhTr+ife0QB7ZsFTpGmTwvfkkZXnirk/Ai
         re4SBqX78DMDZNJ5Qj+6bUruTOC5VLikHtrTKDkL8kqCrLfHr8zEkIxhfavCcGPtthzM
         B0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131306; x=1796736106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=OoWxi4GCQbdeDKLZ6egtbuZMfwqN8kV6eeUvQO7wtAkg8Y80Nzy82GWHLXceAa8wm/
         TKZSwohPHbBe/+xNuVtuTNz2ZQqpxc8HZInWa5iFZ/RvMx3FjOhyPbvSQjMATrie5Cp5
         UGSEIr3oQYVmDLemYFUqVvlZhs0aqhA6vWINL8zdzz3e2Ih2AqEChs/VTLHARo9RNZIn
         YRHmp2uM1vhVaebpXc/iVfaonE1EJhQyD+9RRF/MomQz4q87chBogp1q3A1YBBstG9KH
         09lOnNy98VddmzJdpUFiw4fltfYynHprM0igZqxTdtx8JFW7JF0eNBu8Rj4pvnh2n4Z6
         aI5A==
X-Forwarded-Encrypted: i=1; AL+hErGTtI2VsII5rNB3A1eBcWU3TWC1EdNIjXUy2bykwA/AsNeGTrlHwf5F00x55kvz0yX7w4P9EJGqe1MIMXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BUdRaGpwPGS3CAvRoXxVNrJpypFjZjK89UNqbRmjm5dP1Nozz
	XyibhRFJM/fRTfg8RYxoOKt8bcDWPOhkDV+iFx5UjCIKIz7T2o/f9vGNKwNfTaU2r8FGwpqyWJN
	MnBZ4uXSlPIvARA4hLkpoT9BbxCmJGz6dWTCeL/YiZZZwgWiKeDIFhnS5Z86DSHX/p3k=
X-Gm-Gg: AZFdTZfHsRNoq7qXkeYRk1sSS3t0mobP7O7zyVHjkHwmv+IV8ofqSpY7AL4yis+SocY
	mbSQyd8OztOafB1YBzQfQZfribw1yVBB7tDTA8AKCLTpWfXTa4FD0zIbt9PmcBdX/SqcTpBOTKc
	H9XAHslz6Qx7nYiAFmwO0FC92XbHqSupcmFTaM0pPUlUrl4ryQ37JQI5on+dPf3RhYzaU6eWDnw
	1jt7TlIaZXndafPP2Rtd1s8RLaUswEo7+SFOW8o9DAXrWvex57Y9Vqpa3RUK6FSKdrVF2AJWB+T
	KTjdZZqt5Z2R4SFPgMhcXphTXe86cDL6TyfoNr4GfT3cVWySLvtgCCU0kVmkNQPIzsLBUtk25ZB
	hT1IeQObU9DJUVO8M6skHFkUqCj5cOp/aRIfmRsLpvPBtVcCTw3TSJ4YC6xy8jJ9GvKCwtQ==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223714e0c.3.1796131306249;
        Tue, 01 Dec 2026 05:21:46 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223645e0c.3.1796131305748;
        Tue, 01 Dec 2026 05:21:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5235530e87.58.2026.12.01.05.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:44 -0800 (PST)
Message-ID: <5f74fe6b-ecf0-4efe-96c0-30244841e499@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:41 +0100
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
Subject: Re: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SaDAvPAZJH1vD4UOOzWIhjloLqoExjqF
X-Proofpoint-GUID: SaDAvPAZJH1vD4UOOzWIhjloLqoExjqF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX79l9ThrGjGot
 56ALPshk1JSkjP5kN2i54Ec7tMKVNQaCJjjFb7sq/XICF70v/lc/is7IMqIb1XnrSmN2IFAoqo+
 2J0ACgbBLc1YFrEUonLHtOTFMKWvT8jT1pY5cREsu9sx4aHAzQz9v9/7xhYaidtli8ieisSsElM
 cyR8OlUvfvKRcNjV4yj+gBJSz9L+g8HKPciDJO66ouu1fnSm2wLH5pEVoyK98bnocPipB6BZiBo
 u5hz3xP8s/y85J9pyrxEOZtOM/CSFFROm9opkqEPwLntmAiGrqP5aAaoja+ILHcGLQmCMou714r
 zLq+qSZFNifhCFTpAspcx7EWBiEPAaDPnuUZ1SVQFiHg9S3QO4Wzq5otvuf2Uv/y6WqB2YwX9F+
 9repybGK5k7+ENhSi3YGOTIh5fJSjDrNm2mgqJmUFOt//iu5uNqrktIgoq77/B+UA39pELS3YU7
 5HfZ6Ij0Q+jgduWNlEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX3bulU9m1tRqP
 c4ZcqIgPxBr2PkVkZ9myAd5LwmdzU2UmlQm7NkoMDB9b20MJodDEd39DZeCVvPrK5hM0E44yd6l
 eemH0844jhB1XlBfslogMxNp2frkFIM=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec9eb cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Q4R6WLpK51wB1Xrs0_kA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> Qualcomm SM7250 features an asymmetric 6+2 core topology where the
> Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
> starts at logical CPU 6.
> 
> Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
> LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
> the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
> can probe and register their respective DCVSh interrupt domains.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
