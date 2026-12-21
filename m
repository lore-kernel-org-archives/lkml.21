Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861854;
	b=pXx6LtbisNP5gaIpvxjvWuUAscM7vuV9b2ULrzFcs65WyXXmsA56nlpnbh+io/qxK3oV
	 bxW5DNTxayx4l/dWK6hPID81oHdmpukc7ds5+O/yuBkqfk67tG2lSOkHsYrV7Ps6lXQd4
	 lQiZS92QbfdHcjLRHmqJMu/BsC3PnlXQ/jsuhFIrfk1tBr1XgTlUbn3+4UYntNtA65tNf
	 +2yZz1L1kbygu5EKLd1jhKchPf+Rhu46jUlYqvwE85YaXVXPkPkYuUcQBaWbG8u7UqwWP
	 kEqKGPZLoAh9rDZDIkYnqakG/EVYTvGYpk99SxF27V5TGe5mp7Wz2RCmFiEpbyQx5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VkgueIwOax8GO8Em6OM/lhzn+rIiMAAnni/YJfw9OlI=;
	b=W6z+9x64NFXEGGImhS1/2nyndR+ENgC0AfKqi1fNo+3y2HKv3iETwx7WgQSmmQK/mDoM
	 rz8s695NWRzvZ6ql2Xv+RCyxzFt+aXAD1OSwrbmMIAWKP8k7hulZMj6Jv64Yx3ijN7d1F
	 dGMSFNHYUdZObFnLN5oZjVmpPoLSU41JCsybIy41Q+5r/H/wQaJ2BVXSubU5fkWwLNo1t
	 WMK98oLJkm9GEdL4RSQBi6h5trqt2ZduunEwd7hUr3GsygwPRf3Yhje7PAjaiwd1VEFnO
	 ZAb4DlpmQCjxeQqX4P4Og/S4a7NFvgjeSYnT3v976yHoUGQly3dDTkoaFk2IYuIL+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tb2dSsIL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeeIHO4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5783606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5783606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tb2dSsIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeeIHO4r
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV4JE3247615
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VkgueIwOax8GO8Em6OM/lh
	zn+rIiMAAnni/YJfw9OlI=; b=Tb2dSsILyeEQLPJx2xTc3VWuTisz2qQQBDCuBq
	FntlSyGqju0UlPnlG4UXXashwh70/LeY/tYc7wwbaKeQdZKNycnnwzLAjORswRw1
	aZ+Iz/1s6bDHQOa2mV/WXedEwHhpxPCwHsE4W+jOFqFmwJzwx3WokSAfaGRHxf70
	apuBLmDeJzxdT5tFQQFgEvAs8kupE9MjCBQz/VjOWBEaAFit7vsgIMvhaPLXHsv1
	0kX9cI0RmrA0wrQJHBOGO5YT3u7bSF1HoDICfiDGtdvwJoYtZnff1IN9U7HDVNlY
	Jbx3KGuTlCHYCCbIhFa8wMtFmrPHb22s6cyrEMr8yW7my1fg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:13 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd87d8a5bbso306090137.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861852; x=1798466652; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VkgueIwOax8GO8Em6OM/lhzn+rIiMAAnni/YJfw9OlI=;
        b=jeeIHO4roIq0A3le2naJFt8KdFuZysLMlDGVE2st7v91kf2/cpemIAbHV/bgmvO39Q
         e27Fy1aVObQeGp73Un2Hw7g98GhpheZXlHafQu7JqLUZGezt/1DCtsa2MGGIcu41zB34
         HxPTeCY+zzcv6ohVf2LNAua9I3r1K0jyjejAJQbsAxo62C6SCM5TXSq/jTEmI5KHGgMT
         MIMx7CC8LhtCS1k6QNI3BTNTEPkSDYFwSmC0lc4gr0M1rlcGXnF1zRQqWDa3pxol9Lf/
         hDTZjNyQC7LDscFgw2dONu19k7TiUFNyL2WMNBWg32hMV+ZqW+ZgQvIUzgfyltI9VC3F
         ixrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861852; x=1798466652;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VkgueIwOax8GO8Em6OM/lhzn+rIiMAAnni/YJfw9OlI=;
        b=f/jDZRF0TLcYuAzs64HfpZ51/IualA69ZIjHAMUVpJkcd9sVf5gOVktzXiIptqRlwV
         E9L0ax0xDEDbikqR/4uGNYGKo+oFnuwZfa/EBBv5LyK5EDhzbtnIExF2E889qWIJzf44
         wK/G+T+DsqgvAW3JoOubod06tM8lxobNrTAmyl9B892T5sPDus2Iy7oaKCq/K1AH0jwx
         UOmbBCnjC67Aoy+SWBY9H7WzZwXHEXcgrkjzBR20ruAQWvL7v25rK0SBXG6Asy0lzm4B
         DeY0vRZX0SFqH0w25uUOuuCIoOcDyrTPp4XkUCIwkeZaB1WFRj21+mBnE2moD6ePlaT8
         lssg==
X-Forwarded-Encrypted: i=1; AL+hErEkEyJl2gMaXz6aL9GDbLhSaXl/C9xQNmG+W0hQLe04Cp+lRFuKujRksJ7cQenrnZRfIIF7KUaUxS/imvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6HpyCPWOcuhjjKZhReylSfDCO2xS17Q4h0gCSS+Z5w7Se2MMP
	4czbHK1qgxevJe2IVCEgf9bQ6mmjciDXoNWVgZ2EgMvk2CKcUjbQhjoprcECEyJOXC9fpifIoZW
	KiVjlLcbVEao/C7TDnE8jutNib9sokpzHijxln7nRoaHRyC8tMpqBj6zqeNtL3PkN03s=
X-Gm-Gg: AZFdTZe3l3uiALSaq3P8yWHndWp+z6p9XoUPXOHw5BPgVXdxjJpefdaV/bdSAuO31am
	/5wZuij2FBUmyugO7anDT9g3712wOQjpJlGV1aLkzT0zWyLm82dHjXu5+kFijnsGLKwLer5bBxt
	AEDjPwwg8RGqX/xw8+ZUJg754Xhi8pbKLLMfOOO0UOh7mIxOXdC8q4Wk5RdTKyEBl2cN2TAM7+C
	fUE6v7M3PfxT937NEz9cUBWUE6Zwgz5Tt9xPASjmitm5vwA9jBBE02fTM3WlJVPEGIVeSkqpIxf
	yOltzJ2jSL3kekDy0AYWl+AvIGfj1louNzyzYPq+1A4Q4/DtGwWHXebYobOJ7GKSsjcQH+psWLz
	PBtpvL64gCGTN0GMqbrYMqw1AqYdSA83dwbemtb4zw/iRiQcwr397DxePbxN8dqLjtIYSVTrp6l
	Ar7sX8aQ==
X-Received: by 2002:a05:6102:8489:10b0:7dd:b2b7:3a2 with SMTP id ada2fe7eead31-7ddb2b704dbmr362040137.35.1797861851907;
        Mon, 21 Dec 2026 06:04:11 -0800 (PST)
X-Received: by 2002:a05:6102:8489:10b0:7dd:b2b7:3a2 with SMTP id ada2fe7eead31-7ddb2b704dbmr361969137.35.1797861851163;
        Mon, 21 Dec 2026 06:04:11 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb319fdsm1577611a12.3.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 0/9] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 21 Dec 2026 15:03:25 +0100
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QQW6DMBBFr4K87kTYQOyy6j2qLgweylQxNB6D0
 ka5e+3QZMVmpC/9eW/sq2AMhCza4ioCrsQ0TylUL4XoRzt9IpBLWahSHUujanDBg2cPo/MEeKJ
 fC13lbDMMjTaNFGnxO+BAlzv0/WPLvHRf2MdMyo2ROM7h525dZe49BGZPsEoo4ahNXSmtHUr9N
 jMfzos99bP3hzRE9qzqSZKq1LsklUimrgfrKvfaGLdDum0nBzwv6Tvi9g7RWUbIJYptMeElwr9
 Hpo3bH0nA1zZIAQAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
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
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3572;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=no9vNS3EtC1lhd+EcgprKBcMmIyGNQvEMoYTQTmBXf8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG2zdPzHWMs23h+ZXKYvPrg81OFD0YAV+ABM
 LRnHdmX6/WJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxtgAKCRDBN2bmhouD
 17FCD/90o8ABDQr1QANolIHBZFSmuRi7SmIGko5+DA6opi8KbMQ0BKA3Ku7dCUQ3uVItwAb+C2h
 ozoRe17Sgjmv7WIrS2tAikMnP+7dSWRCUQe/YNPkIwOyfoE9eE8sCKB1SuxY69JfZflpT+mGo4/
 9NA2WDObMJXFxhAnqZDsug/lYUoWHlVMN2la1+ynRK4NJy0vRjMXsjUJ1Q3QmHiWJvEGY7C1Qzy
 +zp5x4CGqR9WL3pGI+jvv+wXOhpfqbJITFMf8Al1W32GrGHz8iR2sQQ+7JRq6XNoWyBD//WHZ0c
 CO1FwJLGSum9JdDYyASUA6vUc46xyDhmkqaDz1dYeLP4hL3gGwemWCDqcJ+BaGQ3JdT6X9l7azx
 tdseLw6s9GkhD7IEbjtVyahkVxxL59yTQSYbuO/V05RykV6S6LWE0kAODV+t85rVaKmBbTF/CTM
 10Af2YtpL+mGqYDSF3Fylps6Zv4qHySoA3VDd5ErbX/YF++K2Wf9Y6WZqkX5uxCeaefUnvKBW/h
 X+c3FVueHD3b8Zjpfy+OZPoH5pQ817TZ1xs2fFWdR35RIH52QkjV5uJfwRokpRczx0DOjZaYXV3
 YLe2jOAtWR0oPN56Ld3FLj5LB4+DztBloXaQsX/9Z47HisRSGXoPN/VAAbH8g+zyMb2Zaz2MIfZ
 VrpgkEKOushQz5g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: Z0cFWM1O5FT14u5irm_RwCH9zWIfMkI4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxIWevBdT3feZ
 +ArgYRzerPCV6XZOOxNTEmdcvuJzfEteuXPt0/WdLDR8TSrWL6RDkZK/24+c0vX6jcBMBSdCuNH
 CrQ5HOzvgygyk6CkUV0/YaGflZXP7p0=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931dd cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=tBIr6eRoLzmxCL20_IEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: Z0cFWM1O5FT14u5irm_RwCH9zWIfMkI4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXyMclF3z+YyzI
 N6tJzuxBXgr1cg2Umkgi/BPJxyjbybsqRhtUscgzosynmUgCDoLGsvMLo7hJw2LOYIWp9My+7o4
 4c8sJsnAMSU2KVU22KGK1KAIbPiBw2lhkhARXNtEbzO8iKf5ZH9Wlv4pIOXuLTpgUM6FOcBmMG5
 xydObVr10vGEdu1cpan3a6prMZVsEirtFrLqkgTn1tgsLPCD0jB87xIhI+C9B5el+yEpzeLBBh0
 HRdIZxBspmc40CRl11qHw9cMuXbscnszS8O4gOgPW4YAJNfjzyugPOdNnfkl/0NFu4rk7NvWCkX
 lNeeCbOYe0kkLTtKvPT33MVcDIOSV7NJb+GVuokQ9j0Bw4fhLUdeCvXEfHUA3LsbY2XJe/xo2Hz
 oh83robFomhVnyCPLpL6joft8KWXhxWSNA2dATuLl+M+ULvL8YHzmuIFSm0FT9SkFknNyYb4edm
 324MZl84ftVXr7kH6sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

Changes in v3:
- DTS: Add 600 MHz OPP
- New patch: drm/msm/dpu: Add INTF9-11 for Eliza SoC and other variants
  (split from previous)
- Address Sashiko feedback: quite a lot of changes
  - msm_hdmi_clk_prepare() only if bridge is powered off
  - Fix error handling of dev_pm_opp_set_rate() and clk_set_rate()
  - HDMI PHY PLL: Correct few 64-bit divisions and rounding issues for
    PLL
  - Drop unused 'pll' member
  - Correctly handly uninitialized PLL after SW reset
- Link to v2: https://patch.msgid.link/20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (9):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/dpu: Add INTF9-11 for Eliza SoC and other variants
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  70 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  99 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 156 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  32 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 757 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1611 insertions(+), 33 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

