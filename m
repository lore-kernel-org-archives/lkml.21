Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419567;
	b=GfWiYXFWcap9o2DBXxjD1FuO/QiJBlbpK6Ye6f/BiTUAmzuRFkdVARriuqzsC5PiAFCq
	 UnkyrbV045L1hBkDfRFr89rARovCE0Xbd6m6Xl6nNU4IJXnRHp2S2bbfV+D1IXLxcMPwB
	 Pdo2aE07z0V6a98dqm/vACB48SCoR6aWcZSR5acDDFV4A99aeAdjoKJDsMMMGtCXDPUiL
	 ASZkTsS6o+TGrbFqa7ljgeJ7tBw6BiV62PueJp8ObuFjYVsHvllULYULlxpYo2m9CvP9e
	 V/i9peV5jPAnF69pT4RpnwImA59xUbs/WkpXx1oEjJ8UlrEudWq0CU/07tCblb0ACDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
	b=rHUesMLHM4256QDZQZQswqEiE6m0FmDF7osZeMI8K5L3JdhK3Kx6b76/8jmxf9zBYktj
	 SLu0NAWaQUDPsUX42b4puTrl7Ohn9y4gjVdIkQQf5S5eLmDFR35GCr1RirskeBBmycOBU
	 Zy4T7L3O4rRWlc63qHlZaosKcAUFxsksWqo41um+tRQPgGnDU+c9cqmRDn5uVK44iZfRq
	 hUTZApwTvR9LtaOSMmbu0q37+UHzG+jp8NPdLmYh5grJYvnBldGUQoBEM7JJjohC2/PDd
	 g+hRGif4xPpjv25jGd/SldLe3NA7F9aUJ1hs1ZaIv8MzDCQB1j3dim1A6pUxnqzUVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/l3rhT/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFD4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/l3rhT/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BOv3425349
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=; b=VrYmZC91pamSz7r+
	dOMIcxaz5zRjPUznx0z2SXuu37/kAU1/8P4/DMZDFOyzBMpadtGPkLrpNM3BTkv3
	RlvVL+WDpnA3w8r4gvZkqoDxqI8rBTiGDfneLwrZ2QzY4gb2ElpboGdTNGGH6Inv
	netFkUk1nYThK3JbyJpabFmJ5sveD/yU/U31o4j7tgHwYYONnoQkKEQ4ypOGt9W8
	MKw414ggoIi7UVimk9VyNUkjtaQlZqCSiMoK7fewZUbgpHW7emfGX4bSwrw677bF
	0JQRFxUlqhJJaBPMQ5kI4SRiYVimx6f42acfghkLE2Obl53w7p7FcgC1wdfthcui
	d7PsGQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sgrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso2518161cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419563; x=1798024363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=H/l3rhT/plQfmUQlpsFbdE+GcZjY2aqJcqdsvgoSSC0jqrhmVDH2fj026F/G/oqDRk
         Kk9Q19fsuIK0jZkKOBfLSu65SOP+gvqFXJIQB7zVVQ2Uk1yAjPHwUU0rfxzT2AMe0VUY
         tLPm3tBoyKOuTTHluL/3KzAxUpBk/7EVodnD+YXAw6bSVtB3/FIEx33u9MiuEIYd9d/Q
         KV4QKzOkPx91rMqMn7Nd7IEVycEOZVyu6jHJ4fD/MFg2wJIuaJecXbqz6AvoX0hXrji0
         SwbmGKBO0PhgdkpcAHAFki58lV1J56CtJwWF6VjJrvF/SNYAwqq6Pjr7nZHaZR2HYNrr
         HRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419563; x=1798024363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=xDj6q3BA9KK7Ug9SA9zWrq3OFGwPsvy+NXv/5u10SiGkA4X7+ak/u02zJINpV2wZY9
         xZkXNvaE7t0cM0cgHOZXtdUMYBa1LZ6ODUTfmBMt94Cnf+/w5FWqp757All2hr7GDpRM
         zJ6UdPhwlQHjwaa9d6RFx9r2QwZtSWSojwialYhUQCG4Mz6vch8Nb6XeqzvulXsg6FV0
         wvhA/h32Kma2hZRyHP7U/BezGCALyCUmunehyPfmZ3Z8HLIKCExcVoo93NW7njN9sRjv
         E6EPTyACpBw+LP8b/rhCVNy/Kg0Wh5cF/r67JYabPmeLDYVcUrMFzkmZPkQ3fCNHdMhc
         DVtQ==
X-Forwarded-Encrypted: i=1; AL+hErE2YfmWmYJp0s34lXDRvy5DYygP7GHD4786t5tGz08PIcflraWiM9T1k7o8Ks3XYmFyA/FEDUyaN+SvNUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YTzC2eD2m84TWML06qHiNQYIH9Giuz62yQL5cRgkiaIHihEM
	BEqZeV2fKP4MS5RiRavY03wI9x6nHh0/gDWGhbl8SiF4XI1rwoD1QP1AMEvXsM2/fECTyQXDPos
	THuNV1e+L50Z5ms7Q5cTvdWzoyPYokDTYUAdNWwtATtiLchXnQpW71EwRVzZyDvi/iY/Wvr8eDM
	c=
X-Gm-Gg: AZFdTZfh/HVCq28Z9PWfP05DNM5AMwZzqI5q/TmtyRpdqgGdxe4hwRujPzVGCwrRSyq
	6hwyLkCBvfFQsdQfe8K13JWaU6SaeN8Tx7WZtK3HI5ANJ5Ek3wtdQ6uQvFynvt3sfh30skG8hlH
	C8CE5uLx50xp7ZrclNvFNIPcK8S+TdHKh3AzTpLc2YbTn0T6sZjh4/bzN60BeZFCVlzgGHJECyH
	KDAJ+dl6+N8x3ePCPIMSbAzfBE+ZmfnJCUQ5+7H5bTlaJhKLHI4cxQUI4t8ZbSAmzeEsz/JkYsF
	0EL5osfrlPnju2JW35XiYEF3qggJCbwPoBpJ7hz0jSluT8VYqR3KHclPL9KDqtiZEg5BVL4T6/8
	MT96r1DQoTHvJMsbPvTsIsBixE/fE+eYIoOskn+XGF49tLaZmMoPMPqauUvsk0d0VylNAC4Uq+5
	1Q8uplCA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44099251cf.0.1797419563466;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44098931cf.0.1797419563042;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <b7c0dd7e-c5b6-4f66-927d-fd7bdeff23fa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:40 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX9/Q6kH53FX5f
 ku8T5U5qPiOHCVfe0Hk3jbfW8MctvjTrcCsNm/xNWIA9vZkVGOZtMdNlyFIbz8qD8ZZkdD7dmZ2
 FolwiR22qZi85BeRkBmFVJLATzQWAPvE1CSXcSG3/vfEvpOq0I0vL+38fRVq7Skh1+2kEddYWZ1
 pNtA1KAHXWgk8clyL/m+TBBEzY2v49HW/0ZQoKUztrYwCXJBdJmK+nGxxFAX1+qyDl3E/g3yiTj
 c31JHbEnk2qMfoUypfxRdHrvvC7Ceba1mAF0i+sRNEogMtYtZoVQkh/ik37wh8AlC9ubiGOgYlQ
 1pUKnIVyUMKmK5K54RClJRLkf5gjulPS9R+aPLcuHAL8qU7oDIvmnOLVmHJsLTD/HlcPeVJxfdf
 1gI3ujM1X9PcwfWbWKhd5MxU8SZSBRWMB/XRKnO5xfK7CWaYDNyDKxXf+1OAclcO+RsOOfs9+0v
 ZgHuS804yGC2s5fWg0g==
X-Proofpoint-ORIG-GUID: PQth59Q-E5VhD1vwRNxn3zoKQl3FaZo5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX2xnUoqfJbBln
 S5wtQlBcbIff07nD5D35pKryCiS5EfmbFnM6JiYmRIVs01pcD42cUCnzEiwiW+7yeaKMyiQrr1c
 +SiumbR/PU4nSKpCILg0ZBVgKD94X3o=
X-Proofpoint-GUID: PQth59Q-E5VhD1vwRNxn3zoKQl3FaZo5
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22722d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=035T6ktG-qQT827C-iwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
