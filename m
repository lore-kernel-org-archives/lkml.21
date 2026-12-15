Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341555;
	b=M/ReQ4NUA6EqkkutgqNgdir+JNah1xel55FWKTCOVe0u012l9x5+ysr19fK7+9DzHzWY
	 5xqFu7Y56GFOgc/zNwOlSNimvmRhIKjwOGXuWBJlZ/SeVEswiWd4mtYrz3kp1xhb+7ifG
	 GfVIRaU9eVAxsjteMUhav6KzfJc07/hRoTMIqxo72/wtj0THovOioK1sAJEF3P446lIrw
	 qvkqU0PrT9EG3LRC9F1jrRE02E7gCfuQGMZyMSh3S171Y2HXjcv5IUCjMJtBwilwcS1xa
	 ds7KNcHTBx2oo/POzuAOwFiiFpYGWp3u9W7WVKijPxcNGIBV6ZhaDkXy9D7EhmngdsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
	b=3tj6DoYtSi32+XeonHQRwGukD2PGmskeW2+4DESSdfXiibkdMU47/W8s0k2X43VL8sa4
	 HR/mYmx2E9z+4xebHXMB6/4eNr2r8vzKx0M++84aQdyjj05dm/x0I3GGTvTVyGnBCKnIf
	 GmwCFVYsfHnOByQESxKf4OdiyQ9G4LBM2eMnNg3ZCzRkJczmvxdwRRqZyL8BvTI7gK0yf
	 aRa9YpR2my4Lz8JGCgjTwNjjCVjVD+oTiSFL5Sjot52YqiK6beMsxJdAchQhClYbM9FSD
	 YdphfG2X2E8KxDZAfvcITMZbPGRKPmlM14PkPbFieUSoUDQBT+R5ZBGVHJdzL/gCG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGdYfNPb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=et0CID9x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53BB606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGdYfNPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=et0CID9x
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Ab63191751
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1+62pNl3AFDLrrXJO2ZZwc
	CkTv3La8hkk1eyVZbL4vY=; b=eGdYfNPbuu4rkpcnrQdr23yV9U+c6paptv0jOQ
	qfnjmzdtiV2zGEQo3dCxJnxwgpb+hutGGppmsUjnjbpq0Hf3xfp6z0PjGK1Xxo9C
	GODQSkUxQViEO1t2N/SAvWEUbeWVM+9nOJ47kSqy1UfSV4RpLnH+ZUlKZbCuICI1
	crARQGsTDxNePfck0RPFzYMpHuGA5seiGjqFl0mt8Vj4KZ4gzrWcgkERiwFqI/Zn
	m6H5DIHoSVtX+OysOSOtJsxOHHsOH6KfW6HyFIHk541iDRIvaEsY5YhoTJbap0G0
	77VVckIvZ6yC3dKjbTPenLTAwB0xhfRTBFBJ26vUCx8xWHsA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1khq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0558afebeso881956b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341553; x=1797946353; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
        b=et0CID9xPgrsE6QIPr/IJrHOgIK4VRrhcrVMCPsr7eMZwIFHS9tYADdWDYyvZN9P1w
         g0NYcwWzUc1MPoCYmnnRARHvRwTMdZnmikaZcppWrYU98LCZukXXZy1ypfc5YGr/mXYl
         D2NQCc5j58lCjFiWEurJlXyJ2X+lYRhrtSINjnejzHZqdA8iA6TbtWRjjObGd2+cHdE1
         CJTdceQmoeu5gq/bDn4Z8wWUPYmYlbB529WTMtR78KLGcbMEom16A7KnT5Mqcu2KQ5MA
         BRRBIEsOVNHmPnE/ebAAEfLmRrYB/ItV6zyWVtG/DDX/I6ppFAE82f3kud8fwBIDaIqI
         h59g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341553; x=1797946353;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
        b=ZrpqSmBma1rmX6QTg2D+Wnbp5hZoFgzkirG6B5LEUMbyw7pwcSzU6lhDXbk1yIasAI
         l51dcat4y2v48pToLvhl4uAp5A6KRnSCESgFVeocT/9AR1vnC94SENqLc7OSEDS0NB0P
         71LFGE6tZMZhikRutrDuJll+wG+KyQWXFJgCueGxSNqPmqHagejkzfNKZivIItNvb3Pi
         qFDejxkMMbLqSxwhurMTlJCAZvWGBQI8/6P1WX8Nhg/+scceID8TvwxTOg48pyBA8ZEc
         EqkQYTSa1BJ57j81z0oa+fAIocCg4JVHhsrxmUjPR7lTvYePm9oYr6cGjSpo8DbxEZk6
         QcUA==
X-Forwarded-Encrypted: i=1; AL+hErFj5pkOoSbM7pS2lXgmP7wnzk70kcFj1F1sugHQ30i2Y+Ts7A/d3Ee0wqaeTlXafmUAqurN2psn0xccc0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKu0rrUwK1wpTOSL8ijoMP3ZUaBpxvEyE/Gunk4lbhEHAZ2BlJ
	mmwX8oDhxHO1DeE3IGi81PMn1lsTYW8tTheM3CT8HOKV7mj8JqMPJD7rZnpHo6XSY4t2Sm8ATsl
	KjxyLRQtVAA817tXAO22OiWWNAW9/vYXogv6Un8xOsW94flED+4xEfzWGe5/DRmGTbdA=
X-Gm-Gg: AZFdTZeewjclnI/0OR+8byxqAN9Kvg1ZwQp5sWK4UAO6OQbaB7JPi8jDr2zXR0xY2R4
	ECDU605YrNK7MSYoD/ohVIFgZ42rHXb4johk5cRwTZADulcMONvDnc1ELvsK9oW5g8c5GuglTgZ
	lXmGmXKuDtnmGDG/r4J/hK3GNCCRFAfwcZ2Ev/QIItHB4lBYbrJCvd23nvX3hFSq84p98XCAaqf
	FRIFSn+HnoISgcE7JqfU4fUD44vaq7omNCso46WSgUhaPNaTbLCZftGwMF6b4MJY7Q1mWYJF7+7
	JbmIXu8oYTRjyHlzmiAO6/q25YZvs8VYZxRm3dWuuUliFLIoDOaBdrwz2/poPMJ/fe1LBhjCr6i
	HJnbSGn70mcnHQ9NsMK9uzuCUeoMWagMR2hzJw275Vu1Gu7JI07FT1UgKzyTM1IzBI+OoYRmmsw
	==
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8e9e9bf9a15mr8038068b3a.30.1797341553027;
        Tue, 15 Dec 2026 05:32:33 -0800 (PST)
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8e9e9bf9a15mr8038032b3a.30.1797341552343;
        Tue, 15 Dec 2026 05:32:32 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:31 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH v2 00/17] drm/msm: Support for Hawi & Maili GPU
Date: Tue, 15 Dec 2026 19:00:25 +0530
Message-Id: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPFAIWsC/22OQQ7CIBBFr9KwFsNQSsWV9zAuAKeWRFuFtmqa3
 l2oJhp1Q/LJvP/fSAJ6h4Gss5F4HFxwbRMDX2TE1ro5IHX7mAlnXLIVAK311dHDuaesMAJtZXM
 rLInnZ4+Vu81V290ze7z0sbF7fhKjA1Lbnk6uW2cN3jqaWoGDIAmoXehaf59VBpiJ1yp/rw5AG
 S0MWiX2pjJGbtoQlpdeH1PxMj7JZeYUz784FmVLpUGLkv1yyWHg710F5QfPEy9B5AqUldL84ad
 pegB/qvIAUAEAAA==
X-Change-ID: 20260811-hawi-gpu-05b4ecfc3c4c
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=4046;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6ItCMxs24Qeu1hvBTgouyqfFdc5p+I0FoKjpka8MIrI=;
 b=LhHc1cok51kDP8U/Dj3zHrxGWkKcfag6BLUmzIriYiOwFOFy78V0cXoENTC1Z/y3vWYoqSVIJ
 uxCqBu1MSnpDnbwIZqc55K+Bb44iIGn5KbYVJT0Dschj8UDQGrrYkXs
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX2wtrqzYh8rOX
 owCLAd4II/nhuV2fttouuCt+/eH02MVvGtbu24ojf5t4K7Uuwc9LR4LsBuWrsHUjfc1933jV0vA
 3Oxga8anGVlLt2n7vFcsvba6K7PvHjs=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214172 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wI_w4vvK_Hr1TrU8kOAA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: CvnvTgnPe7HbkE8fb__IrONVIBiISqZT
X-Proofpoint-GUID: CvnvTgnPe7HbkE8fb__IrONVIBiISqZT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwd/C1xnC6zu0
 TfHFp6mbfAlt4C8YoGPdrIZjnbPfV4UFW3K9n1zmInReR0fuai71TKFd+bG9IpamzLSqalA6Xh7
 6oOKczPMTUX2Bdph4+0UZgWrSaS25G7tSXt4avymt+XLr3bp4vUhYrpt0s/IIglTYB8ToEGLUxG
 XxlbtxsrKeeTLhEa8dEWlC72CHQDj+zjHYEU9KvoN6rpNIkLUas1ZUoF3L/Dx1OdTbGb0bJoAUO
 yODW8TAiMhJaLn7Y+EUBdy2WNLDWLGMyh/F2zb16kcf40ByX4fiH90bLFIKwalrQnO8pt4nz2lG
 unKnFAyzAZqNXcFCPBfAZOSmLJUOkx4Bs0WVXTIdG8Row+Nk08xbVA6fTdWg8gYGuIm8is0T20G
 edWoRlNWU1xAqf6Zu/91RB8nrnrjQ86ogE+wKytccISDYOXIaHvX7YNnKkOcvOZ3h1YoKDKN65q
 ryNIwE7WNP+M0LK/U2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

Adreno 850 is the next generation of A8x GPU present in Hawi SoC. It shares
the ADRENO_8XX_GEN2 family and slice architecture with A840, but has many
architectural improvements. There is a new block Matrix core (MALU) which
helps to accelerate certain compute workloads. Also, there is a new Bx rail
that powes a part of the GPU IP. GMU is now powered by a dedicated GDSC
powered by MxG rail.

Maili GPU (Adreno 845) is very similar to A850, except that it doesn't
have the MALU block.

Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/45384
GPU firmwares necessary to boot the MTP boards are available in linux-firmware.

Rev v2 introduces support for MALU GDSC for the completeness of DT
description of A850 GPU. It is not yet wired in the driver since MALU
support is not present currently.

The GPU and GMU driver/dt-binding patches are for Rob to pickup and the
remaining patches are for Bjorn.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Changes in v2:
- Rebase onto next-20261214
- Drop integrated drm-msm and UBWC patches
- Rename the GMU power domain from "gmu_mx" to "mxg"
- Update acd values in DT as per the latest recommendations
- Correct the A850 GMU compatible to qcom,adreno-gmu-850.1
- Keep the existing GMU clock order (ahb first), use minItems to constrain
  the MXG/MALU power domains and restrict the power domains to cx and gx
  for all other GMU variants (Krzysztof)
- Replace the "memnoc" GMU clock with "smmu_vote" as per the latest HW
  recommendation, in both Hawi DT and bindings doc
- Few fixes for Hawi devcoredump crash, GBX RPMH table error handling and
  clarify dependency-vote variable names
- Support for CLX feature
- Include new patches for thermal cooling support
- Include new patches for MALU GDSC support. Update GMU DT binding doc and Hawi DT
- Collect trailers
- Link to v1: https://lore.kernel.org/r/20260923-hawi-gpu-v1-0-0c3c79a1a470@oss.qualcomm.com

---
Akhil P Oommen (9):
      drm/msm/a8xx: Fix crash with devcoredump on Hawi
      drm/msm/a6xx: Reject malformed GBX RPMH tables
      drm/msm/a6xx: Clarify RPMH dependency vote variable names
      drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
      drm/msm/a8xx: Enable CLX feature on A850
      drm/msm/a8xx: Enable CLX feature on A845
      dt-bindings: display/msm: Document A850 GPU and GMU
      arm64: dts: qcom: hawi: Add GPU support
      arm64: dts: qcom: hawi-mtp: Enable GPU

Bhaskar Reddy Valluru (3):
      dt-bindings: display/msm: Document A845 GPU and GMU
      arm64: dts: qcom: maili: Add GPU support
      arm64: dts: qcom: maili-mtp: Enable GPU

Haritha S K (2):
      arm64: dts: qcom: hawi: Add GPU cooling
      arm64: dts: qcom: maili: Add GPU cooling

Taniya Das (3):
      dt-bindings: clock: qcom: Update Hawi GXCLKCTL compatible
      clk: qcom: Add Hawi GXCLKCTL support
      arm64: dts: qcom: hawi: Drop invalid GXCLKCTL fallback

 .../bindings/clock/qcom,kaanapali-gxclkctl.yaml    |   5 +-
 .../devicetree/bindings/display/msm/gmu.yaml       |  91 ++++
 .../devicetree/bindings/display/msm/gpu.yaml       |   4 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |   8 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 | 506 ++++++++++++++++++++-
 arch/arm64/boot/dts/qcom/maili-mtp.dts             |   8 +
 arch/arm64/boot/dts/qcom/maili.dtsi                | 475 +++++++++++++++++++
 drivers/clk/qcom/gxclkctl-kaanapali.c              |  47 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  64 +--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h              |   2 +-
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c          | 173 +++++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h   |   4 +-
 .../dt-bindings/clock/qcom,kaanapali-gxclkctl.h    |   1 +
 13 files changed, 1345 insertions(+), 43 deletions(-)
---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20260811-hawi-gpu-05b4ecfc3c4c

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

