Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=Si9n6ZwE4dk0Qe1qYWblz+o3N34RUg3XVnxCJL0k3IgP3IJvS2gKiqhsJCjvgH7nWSdN
	 0SgBKjz4uRZGwBsVNa/LKzr9Fm66Mo9caWf/ZPPbdsydCa5PiFU+b85ZfUb2eYr6hQbvf
	 hafIRP4IBIOtRqWf+RZKVkSO1duCuThq0XFPtjh7QpjbChesdFXXo/5rY4gQLI8Ytnev1
	 vJQQrTyto8dDtQ9AIqM9lfKhe7/9cXvXqusSGzw2Heet8MrjizWXM5QXSEdNYNaAddDle
	 BF+6uaH1d1VBepdy6y+WI1PCSAy8CCu1EILXsXVS3dssyWCMM9GQG5Vx84bThHiVFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=oRJcc6vu+e15BgOIRitBl7LMsCtpuc5guOpaFzf4WT+zA10/QAN1+HqsIzAqVwVSVdN/
	 v38aBaOcWm0sKsgUmOZWADX83zfT/i+2tdnyYjahDOzNjdgcDI9FUEgmEjw+6i5mdjA6d
	 2bvr8i8616fyjcjthQn4ul59EBR8tLMWeNEpMMXVNHihtR49FMIHMeYaaImOqTtTuhVuv
	 wE3+8l0H9YjSnc+oHerwmoi1IDaOwBgGCnZxDFoebV2bu4OGr62obPf9FHxp0xG6qPqi2
	 8AuaiPrmNiYz7tIviNZlUAmEpKGTWSEGmYcukYEnBX7SfgEBnAoTLBvrUyCV8cCc3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1664F606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1664F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIdsvQ874035
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9mcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so35915151cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=wY8CVLJryCvbiIugvosqDF1vCn+62mLCuRMtwyUh3F4r7G/ILQjlewJ91/spzibZy8
         ELL76/Lqm3cZlDEZjMxTQFxDi0eAfoWK9BLVRJn1bW+HrXNelEBaJ/oy1Da3Cnv8H68D
         yzK641UzRnB+1A6kGsbdXRWoA7GQBswyRywa7er9fAj6YKntgIzqYYPxkHIiuPecYOfa
         AwfipVj5Isp47/qqmIN6RcVCo/QHoOOcACC3W/EEQVPlC490JMOSqsHQbvPwFasiKhLm
         ILEiMTa7xeZMUMiNsqmqSrnGFYwYZbXLeMszPRE102muqiJocJ+XrTzcMrGaLNswxhBT
         rEhg==
X-Forwarded-Encrypted: i=1; AL+hErHBK20zQy+EOiWhC8Wp+S2XLiZdlg4btcWQi1J2maN6BzR6wnrVWYEU60RPfD7ngmAfBtzPSIP1nvT56rc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3XUopptsCXJLjo2mOBq9h0AIO4MbVquzs/ruaOJPgiKif6Opd
	nbgP5wqLy7taz5sivpMUS1rWIonaB5kryQr16sZ3fnuZbJYlfK7js5Ru5qZ/xb2IJhUo9O+p1AA
	apV7WWLe9Ap/Q9vVQx5iVPKUPiWA2S/S03VKrNQJRD29U9mhK0Mk11Owd1rC6uohxxQg=
X-Gm-Gg: AZFdTZci/IIl8VJ7nOxH64OZw3XI5aVaeMnHEGsbM7ScLP1FOCBshCdiv00R/47Silw
	y5whDi3f/R8/70e9B2dVpgHyPDKopAtY49E/2k2EB2AZCIBrQu3KqXYne8+mqWDmxCsQkYv6TG+
	C+nAOkTjMf6tKw1WybYdriXwm3DBvaDsfiD22mhNGND2nOa2sXMtutmQiehT8K+pB1DI8VbR0Gf
	sWzt9DGMqPNd3+jrIVY5qS81pfv/CJIASh+X1UKyZk7eKYaqldBwa3VLAb3UGWFY20hnpeMMcMG
	SvRuUgwnpYosnHXFXpnkT0fabnjGSDuIVmzDACqXOErzV6s2vSqazzWsoxYrczUMRufVTfu3ZHP
	pXnFW3xfZTj5rhMGdne7c2rB6K9V0sfnDh43Ze8aqPqeAO3XVwki+mHlzIM9HRrl7LOxUoD7xzI
	2ODi5RtM6wALoYOC077lDkNFTJZnH7ZKvL5J/MbysqFeY5EjS9afswkd0Vs0jjyQ==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004491cf.5.1797117498333;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX1dkNsEV3AThw
 S94snVGaQDzuoNE/xvOTJwXVytyL1v53kpcGgQb8Qflhd0p0qeNCAsf4lYJJ5BmgSeN/xNz1ZDv
 zulR22yKfpz4mdA8NYzoULxo7Y4NZvU=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd63b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: etL2akA6ZNJ1arXpDRswG7aFKP7W4_oP
X-Proofpoint-GUID: etL2akA6ZNJ1arXpDRswG7aFKP7W4_oP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX83e3jhMDE1NH
 hlstOpwx7nsGVbAGjSCOzO5ju/I3c0QPRSCNK5W621cTMecAFIgqJrNWTSD6KBc37GRxjk/iqr+
 OFfUOo3yym11aHvy8lh4ICQNbC1bHCjrb1AFXeCbiu2mdA23o/ZBOAuZw9yUpiASB3BAQ+ypMOW
 wOJjRYpPyCxvz7vmCkXiSesxGW1k+zgha6IrFEetGv5d2Dt4spSyDb6Al7IOx7PtdWFVeTbIPiv
 fSr1cB2XT70VOH5oMV3DRxoB+pbHFPnuYIGICaTVK5vd6P6CjsZCS33hwvyFXOnNNhbBysc10/G
 Ykim38P72EddzKSrBxaaw/NQCwYqswkNjkEtGjehsqQS55oGKPxNTLvc1oMC+eisHaw8hNm4oqR
 t3tJcytryCUJgsIQA1ezpwQC0wyN8UE5lQaAaQgkFSinztYCY8BtOcfylcDYfAPkfbT5wgBFnl8
 evWilraFnFGz4ETMReg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


