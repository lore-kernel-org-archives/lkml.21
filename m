Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117517;
	b=yeJmNT6Dq0cru0fyKDuMeE3NRP9NSlkC/8hWnOKFRmDlnmZnZJdY79N97ds7bT7FZqUl
	 ZOaY1Qenp1vaJGAjjAGYEZZku4N3F0jR+ERpHU4hd3DYX5j/XzcuT8xLRCDYk1d0HI5Kz
	 sdC99eAG76a8z1SmKDxe/a2DkJl5nWsb5aIfQlQ7tDMfIFq52zSCnQwiMWQGJjNdu9zYq
	 JpfnHoTboXvAsNcr7PKfYB/IgVHRJJN2m+LbK5w/ch2fYdAT3G9xfi+POWA6G8M1xSMZ9
	 /pxHg8VUD2JQjNminpqP+9JLuAbNog4ngMOQf085MEvGh9t7wiTDacMZ7OIu8LV30kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
	b=1iDT7sI0lTQVQXNVwrC0VnqOVd/zBi9TB93rFCIBFVVwZjINr02TxW5DYpb6daU4VuK1
	 njFmRAmjykFF39JoI5dVP46vzprQkEVPwTMnAh0gpDpa9ZDrEWAxmwCtDrz4PKzsvao5i
	 FvSwettkj9BGbUlmtrqXg+uhPIOpYz8kgXlQLjLNlbhZkGvwLxo82AiNtxFuTJeULI8ot
	 j2VTZz3GaJtHACCWcN+KsPrNPF1ulWxc4sB0TzXma1T2v9oK3OGiDOorCZNOnbGQ5xoNU
	 B+fDQBVm0zduoIInTcWRQZ+J1p9/SWPhC5CNJqnBSs0SY7kWr659GFjEGZUQ5gEdCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86B0606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbKaP072998
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=; b=RG7pKIh87YwZuvnu
	Yx8thWxP3HBjD4NAWFUwitlUNIeGrqddMQ0LbNqIXRQAAF5KS+4Y9HiLmT4U1hNh
	j/2vEWFCk7hBHBFehh2pvEVUMTxVOKUXo+qZFWejfB3m2j7o5lmwDvJ+u8n/lvEp
	UzVEP+CpXAikxlAJ3L6c1C2uR4P+5cuad96cuyhfvnFzWEHfZUqB0vgqPYkc1eAY
	c0nl2uaixX98squfKptuKqiRGxjExSupwkfJuVNjBExq0DZck0lBl6O0K7xGFdmU
	sM9GYtVb9o6oKTsq3VBTXQNQfUsCV/WprubI9GkRIZmpHip9PTXVb7RtbGsj/8Vz
	lLdr1g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so8045701cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117515; x=1797722315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=iL30sGEgeKkOP7sZNRbxLw7PxCBvCKPtscyd7nI9dBSkk8brtRTAZhcT9OfBbzR8Oi
         TIJkPx+7ezBz4x0rhXoG0CsUD3kln2C17+FZXRtcxsxIlkhIk8aV8/3X43OeHTAAeZ8Y
         7CQF9g1nlDYE68T7T5ecHTyhiZD0XTiwSR6KQhK5LJAdpwbLSsyhsfsi4n+S4iatlKEF
         BAB/3ToVBAWJhDs0l72jOkVHEzbxbZtRl958Bd2txgzCUNlEv220+aXpjT664I+BpGFy
         1WiTD1Pcgoe+HMZjxsodmE24sNa/MtumYxCWbtloEhZ7TwkHRc76bkZHWdxcCWq2puo3
         JUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117515; x=1797722315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=Z55N2IF8V5Todmtl3xRN93zwclU6bxfzRBuYX/BcWqaaouCJQ410M4jG51ZVsr7dG8
         Fk7RV/irlNLY9vXWFFkdR8UJD8Nz450Vs9cdKOVc3/IWDedT2tLldtbgvohhBzz8Rhkj
         MK4iwJKK/MzcRkTZksyIkuRO8Bi0xcNLkZvPxkXLkrdxDW+OKV4Lb/FnJnki6wGgeeEs
         eHK0zNSY1fUhSSeMpMPQQ3rb60qZ/gcY365GtTSgn84/2vdQ6DKD6I7BGp2FLtvHEKGk
         r6DcTKQuyRwRpAtPVDFgrz32SuHrL892obIFB5vL9go675iRbP316jSyd3zdSzfsPorx
         NbzA==
X-Forwarded-Encrypted: i=1; AL+hErFL6ZEAQQeUPdC/Q9g46vorIiGQlHQOUCMvG12ek75mCeQj2BywTJeKHTN7W4pvg8Rg29rp1rmRlHKAufk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xSbg3GTv183r/p+QD00pH6cczLZWmgtPplPvf2YkxPSPrnWNl
	qhv97Xn1rF4fMk/HJElvNCRzFiLAl90t8Ne6koAuyfXMiQFHm7OxLptmHhXfpm7ZeRK5nc6BAHZ
	VAeTeKkhPh+ajVMGlqer6n7MkT/UbAIaG/QcRfugNYVFv0OwtsXtjMW5QmxTLFerI+Zk=
X-Gm-Gg: AZFdTZeg9DL8DHs3mIlBTzYCcr4yx+pbbmXDgVkPcd0+Mw1/54sncciASSsQcHaXfwb
	msBFD4U5OPjAvgq7911sFz5ktF90aQb6JNei3Bs1yYAF2MQwx2jYyNdvawznb0yaT36nVn7DwEX
	6Osgk7wAkMj22O2QlkQGQQIbletVs+HscSBDkNwudsSpAANBKiXVqmy2/maSYbnoOPfxfe/kO3M
	FOczLnvQiFDr7VwRCHRlwWf1onUxAXqOkEiFtt2dcyLIEV22OL5xC0xXT1SgLgJEgzEClnnMv5X
	3wy7L1ugt3uZ8vBZJzhjXJOP341ncLCPxXY0uWHDZWwy/HcZv4HUgHZhGGclTqDDRBYui7OMsg1
	IhxLXprzwlr7O3eCTr8WASNUishdYMtsJm0yQSX63xn8czfxf6oAozrUCF/ZleYquiaIyhLmePP
	ow8npqkHdtT3gbXYWQ0wNiVTxj7EN13MBHoBkStFlKPscSuQsGSntzp1tVmVGBtg==
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42955301cf.63.1797117514646;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42954871cf.63.1797117514155;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Del Regno <angelogioacchino.delregno@somainline.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Danila Tikhonov <danila@mainlining.org>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] drm/msm/dpu: Add INT2 GDSC power domain support for Kaanapali
Date: Sun, 13 Dec 2026 01:17:47 +0200
Message-ID: <179711279301.3092400.18116743608168759784.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
References: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/1y3+uqbFC3c
 HCTrEp2j3CBTCK5r6h+nMcBG+C59pz9Hwt0yCv9bTDl4fs9ZMOSyw9bzrmOHcaX3RIjTCIoWAit
 2LSZOzluK/sCDNWj7SRYiHEBvqW0prg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzcAWseXt31Ue
 qoB1yAkXyViUS/1BYaWT+9GtSGV/UvRhFLUeo2RCf7A39cqXvdTGkN+Rj9IDjlkubN5d5QkoVQu
 PYqdX9gKqFp72b6wBdmsAhBY9dHUBwHz00glWSSP4KFA09sn+r0dKFkmLI7ixhvEfU5tgdnt78k
 ye/EcKgR4AkLImv/PoHnienLbpXpmu6NMn3ijZAkN1AMRPT9z3LYM+Xf7Bfxbj5QEsYxNAh+9fV
 yFT7ioa+TZxxnU3qrPeuKz5AYuVsOTkOnrIy7ay5zvaQfiU7AzbOrpO1j9d/omXcW8pu3nrCJRr
 B2oTwTZSHqcDERYuYqj1wuhhuWj1hoTtN4juF9pgzVG5l3QWwwTnlAHkztsTHfRixGlTXku9Z+O
 uG1CMIXpJ3VbfaaNZ7kpCwUBgYb1Ef6hppBim7flQSM94YNYsLaBnU29+YZpcOPfbcLdcMBe20t
 HQTdSGADCAZc5byrqJQ==
X-Proofpoint-GUID: wlgVNocBoRFp_Dvbu5m8lS9OCuSbtgG_
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd64b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=flRCj2FG5nblvy4CfYYA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: wlgVNocBoRFp_Dvbu5m8lS9OCuSbtgG_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 16:28:50 +0800, Yongxing Mou wrote:
> Kaanapali (SM8850) has an additional INT2 GDSC that powers a
> subset of DPU source pipes (VIG2/VIG3/DMA5). Without enabling
> it, those pipes remain inaccessible.
> 
> This series describes CORE and INT2 as the DPU power domains,
> updates the DT bindings accordingly, and explicitly attaches both
> domains in the DPU driver. DPU performance-state votes on CORE
> are propagated through the genpd hierarchy to MMCX.
> 
> [...]

Applied to msm-next, thanks!

[1/3] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1c51cd5b7e5e
[2/3] drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0b210f7b6820

Best regards,
-- 
With best wishes
Dmitry


