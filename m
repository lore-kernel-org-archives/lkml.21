Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489399;
	b=cC8H0SCl0j4rZjA2NWK7BX73TDyeDuFoxWAH/AQaDZ76Kk2HzmsxZ/fgxvlgEO+LiDQD
	 5FT03H332OOcgIm6RzazoMWYNyfVGnoHgNJ8z/+fLFk/nAu6lrADPo2krhMrazEavIuLj
	 Fjtv6fje6ikWfR0UCqh2NLRAyv/GoS+h6NmVyjZB8N3XIOpnD1t0eEo61usd36Z/uTvjO
	 UerzdBJzALdxS5lXpBLr3xv5D8Tpzip6/rAhmKBwM9ONfsksEDbl5Ht3pL8/uhyN5iMFT
	 IAI6fL7rncoqYfLVW7E4kX6aAqMu8Dv5imzQ/b6FWXCntva0/ER+5IoKGvKsCxh6mGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
	b=gVDeBupn4mDKrLrwOQGR0wRP22lUmqx5URoctloFY1YS8ksztokDMXyVVE4Rh0UhRWzB
	 QkRiInjch51eG5Z206//sf7G30FiLdX4QHpKzHpVfR59Mt4ckWqcisQh6tTIGO4YsEFuE
	 q4JASl9H+YR7bxPuy8rpZKpfEgP9/cdto7qeWoe4x746RCQuVI+d4KH8LBIzbBO19Znrm
	 lxJ4CDcTZPe8ad0JFl0QTl7YlDPAx8EQKU/sfLfoZyzGeEn7UrOlIMKn8UdLfhwt/QNoF
	 pIhk2goH2+IB2WZLmXMa7Q70gqh46ftrPI9v27zAWsoGEzs1Xb3gxfWAyZGyvbTKBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuksOlDP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/AS/mRa";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D59A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D59A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuksOlDP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/AS/mRa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bUC22402413
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3cT1+nzNep6C2NbQTaubGh
	Rklkyu+BpdzbknTDTIjmI=; b=LuksOlDPIW4x7XXH7/7YynfbX48Z/EKlQDxKyw
	LQsphCaGIYVtZk6QeRn07/Z0RTQi8PSPrJTusuu8P4jdVqbqpuVe898RfiBgWg6j
	6z2XwKA/rZtbUuB6/5xI+CNcV4LsCY31T9FlHaOqsh44MDyvF3ubps6tbihRawDT
	DaKow0ks2PAQD51TMYkWCQl9PcTpKYUD1/IbkqISuQW80QemsK4WOjLqCvY9fBxF
	PFssGKw+vkChyCp918gW6nGorn69e/q3wuf/HdCGI0sjXaAd8Wioj2k73IuSfHc7
	14H9ey9FUyxJAYuXSS1nS/ufqb+4hhu1aOxyMaf1NQ5Ju0Jw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggr70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f540ba08b3so4523595ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489396; x=1798094196; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=E/AS/mRaidvIydbOr14xoKFIugEyRjbdQ9/uoh+6LZCqORnEviGZ6VBznV6ZKqzJ2O
         3OfWw2HzSIdOrB8M3a/56tqYN2CSm+d9tKB1x+VTmG1ggYtCUsfa+kJvfWw8mDcRj8KU
         2pMPCVMu/YekHnazAktlULVJileFLf/8MvWTNqLngmJFW+MVyZ2V42nQGelB72OIaFdb
         KyRjt7x/1UPlmSo7QOQ6H7xu1YyKQyIVui3hUoTFnHC/wZ5me0qx5REY8U2d7TIJDY3a
         Y3RLm0XRpPAVkGf54DGdPkgTvEGMIT5ts3ba0jBSsd4GXoBaw/9wXiab7uYyWUoY6tV+
         ysBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489396; x=1798094196;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=EAM7dl7lSPjFw9cOQtn8RxroVVNrBHxerozAR3m9x/rpDe+cuKg8puMIQsZtEvGMKH
         zXGbIUqyui4hZCJrpnkcj/mRxSSgmJFIazR1WwCzqCqqDXBKcG9+OBgasH/tWP6y22HB
         VbAkDqT276wOdb7AnNJ4x4aFMraNMEnlOt7f1j50XMI4O3O/n0NcNAxZouCx6UmODeYj
         /wi7WJBaU6k7Ed3ZP5gDzmBzuykntAKUvFPvLxhpcgGZ1aRixAnfwF/p19uhMBPzgAqG
         wodr/uNXTlW0vTbBDxLBqVjSejZyh+HMXYkFJQ7Zk+DsisiEIiIntmG++iNXKYyRvalo
         XvGg==
X-Forwarded-Encrypted: i=1; AL+hErEQx3W+gMEp68oV1VaqttcQ6K0NI+Yc/TBx4TNHYWp0kC+EvjGR4CgFn6/umDNoN4luozdJhm8Vmc/Kw8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRnE85r6e0ciNN1pEdSj+09Ir9CmC8eSDKScXnRZrGB/yVcwTl
	tQjfeYhAFWRZa0cN5PNyqx5QW/on6YPhFL27f6ENcFh5w3JL+0Zo9g9nxq87rM/15REmmpWcp9V
	nBJ4hsc86+FMlwCzlZCPABkcvWADKYJUaPKBue8IbtJWoArj8bKJFT4iEoP4R9d0Hj/k=
X-Gm-Gg: AZFdTZfbYLrIqXfUILXxH2s5cROkdzlpZDB+kGw2mBhxGMHzI0iI78zWPYWg12KlEwv
	+Vu9GfbGuxa8sFUf9D5ZS8AqNdHSFYD+O49fVq4l3UoiVDqBAkLuXVeQxSlVQV83PRCbfpucWyg
	+vqG22Q3q4HiFRmncn71td+41G2AS7bwy0R4twK61PWhUpmTFEFx5NBheG32WtIOBsug0OsSP0O
	4h7CEbXbWBotsSbE1ldJmVLl+iE86XnwCEKJQjdzVp5dDHN6hRE96R7sBy6xgF7T8JDJ+UKjt8D
	hvt+aZ6DkbjAvYcGlpOE0YsB7fsXFHCskIB9UGHUy0/7Ub5pjr2/yvlNK5AcC2MnRY0PyMn4/+F
	C7xV/jdSF67CwLVFPvM/c8lH4cDr8V/9UHBZFbt94/RsrI24VQWxq6RMR+novvLhNrLUeIdkSGA
	BgdTr2ANHPzys=
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876765ad.54.1797489396073;
        Wed, 16 Dec 2026 22:36:36 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876635ad.54.1797489395530;
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v8 00/10] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
Date: Thu, 17 Dec 2026 12:06:16 +0530
Message-Id: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOGCI2sC/3XO3WrDIBTA8VcpXs/it2ZXe4+xi8QcG0cTO03CQ
 sm7Tzu2jGYFEQ4cf/6vKEH0kNDz4YoizD75MOTBPB2Q7erhBNi3eUaMMEUME/h0Xvop4ku34Jn
 jRmkrNGGtaxjKby4RnP+8ea9v33OamnewY0HKhouhx2MXod5czehf14bB4ZliirU1FamkZFbCS
 0jp+DHVZxv6/pivonU+jSEut/yZl19/Ss1daT4EG9DcQk5WXO29EjyLDanIDhEZcY4xkFQSyc0
 DRP0ilOxLVEaoo21WlKzVoxK9IYxU94guJcI1LRgtZU3+QdZ1/QISjnP04AEAAA==
X-Change-ID: 20260824-glymur-phy-v3-b67c4702dfb2
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6404;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ECc5tuIFs0LwWRDKGDqwDCiIVv/HALKF2T9z9+woea0=;
 b=qLtU+6VS7t8yB/THO/avPGbzNLCIsbPnnicBWZYM2ZRIjLb1J6Pyb/CFnzd9Muid1+Uz8kkSF
 B2G4XSeow3+DMkiDC3nIjUPwpdcS22/T9j9Lr8IJyGPaX8vNwpOrg1V
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: yCYKD_ZO-_Whz4NsTyxt7Jq2oSrg4MBV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwZuwWd5Nm0Z5
 JsqzpVwoo5P5ixG1Ixq+6JuUzHVmL9z+0oZCmY621PQWgaZZXuVBtnXOCEpJRL9nCtf95pLjC6J
 We9YT/OyulaJlFZd1K/vas7PJfsXlZIQIzm8TVBn5djzDhePAxTXiW7sQtXmFAm9lvM71Kfxbw+
 tN1Pt2kcfuLnOUeig9R8lA+W+TV2n1styG0DREFfYM8HWyWZarjkbCEyLXb+CY1yxIb+y2E8z1k
 kVj/Qb2usZzZayiYjKhpF6OtFRJjeAejHslrvtqa5gKeE1WYNTwN2DJir+bFm5Ig1u8vSNzbg7K
 z5/t4rioUK9kH21ztOvvoHhfy8HbysAhmykggNXpcSzSmAHq2TfLYJPkiRaIGVrQkFeSstUzjo8
 yo+9WY73vAIgo2BXXffoIPcL//nOTs5sWU41u29P/cNBgcFAjsKW0bMQKDg4O+xTT604heZHfFj
 /lPRNQe7NS1MvBsUC5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXyylHg6fWnDZ1
 moKK36ANcpZKyZz8IowsY2xLhWDWoA9bS2NPIEQukrQ89g7sOJ4IO7hmKwqmKvKiametKZD1K11
 9PtQ+9Tv4z2jdLJOHmeMSUJwdMk2pAQ=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b2382f5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-x5z6KlyJpaf0giz2FsA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: yCYKD_ZO-_Whz4NsTyxt7Jq2oSrg4MBV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

The existing DP PHY PLL and AUX configuration for the Glymur platform
does not fully follow the Hardware Programming Guide requirements for
DP over Type-C, which results in DP link bring-up failures.

[   38.158644] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link
training #2 on phy 1 failed. ret=-110
[   38.160656] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link
training of LTTPR(s) failed. ret=-110
[   38.167330] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ
0x01000000 when not busy

Update the DP PHY programming sequence and PLL-related register
settings to align with the latest HPG recommendations. With this
change, DP link training completes successfully on Glymur-based
platforms.

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and
settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Changes in v8:
- Addressed and fixed the correct sashiko comments.
- Sort the changelog in reverse chronological order.
- Drop the commit "phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()".
This change requires further modifications and proper testing and will be submitted separately.
The remaining patches are independent of this change.
- Link to v7: https://patch.msgid.link/20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com

Changes in v7:
- Rebase on next-20261207. 
- Added dp_aux_cfg1 and dp_aux_cfg2 for nord_usb3dpphy_cfg
- Addressed the sashiko comments.
- Link to v6: https://patch.msgid.link/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com

Changes in v6:
- Drop inline unncessary comments (konrad)
- Fix QSERDES_V8_LALB_CLKBUF_ENABLE value for dp_tx lane from 0x87 to
  0x8f in qmp_v8_configure_dp_phy(). (Konrad)
- Simplify qmp_v8_configure_dp_phy() poll sequence: drop the redundant
  intermediate error check and the second readl_poll_timeout() on
  QPHY_COM_CMN_STATUS; return the single poll result directly. (konrad)
- Replace mutex_lock/unlock pair in qmp_combo_dp_power_on() with
  guard(mutex) and drop the goto out_unlock label; use early return on
  configure_dp_phy() failure instead. (Konrad)
- Link to v5: https://lore.kernel.org/all/20261001-glymur-phy-v3-v5-0-3848c2615d5a@oss.qualcomm.com/

Changes in v5:
- split two patches into more logical chunks.(Mani)
- Add proper Fixes and improve the commit message with rational for
  the change.(Mani)
- Fix the 2-lane DP that was broken in v4.(Oleg)
- Link to v4:
  https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/

Changes in v4:
- Split patch 4 ("Rework DP PHY runtime configuration") into 4 separate
  patches to address review feedback (Mani)
- Add named constants QSERDES_DP_PHY_CFG1_V456 (0x0f) and
  QSERDES_DP_PHY_CFG1_V8 (0x2f) for the DP_PHY_CFG_1 magic values;
  use them via a new dp_phy_cfg1 field in qmp_phy_cfg (Mani)
- Set QSERDES_DP_PHY_CFG_1 to 0x2f on Glymur instead of 0x0f (Konrad)
- Update qmp_combo_configure_dp_mode() to ignore TypeC reverse state
  on Glymur via a new dp_mode_ignore_reverse flag in qmp_phy_cfg (Konrad)
- Fix ignored return value of cfg->configure_dp_phy() in
  qmp_combo_dp_power_on() (Konrad)
- Make AUXLESS_SETUP_CYC, AUXLESS_SILENCE_CYC and LFPS_PERIOD writes
  in qmp_v8_configure_dp_clocks() rate-dependent (Konrad)
- Remove duplicated LFPS_PERIOD write in qmp_v8_configure_dp_clocks()
  (Konrad)
- Make LN0/LN1_DRV_LVL writes swing/pre-emphasis level dependent via
  new qmp_dp_v8_ln_drv_lvl_hbr_rbr and qmp_dp_v8_ln_drv_lvl_hbr3_hbr2
  tables
- Make 2-lane drvr0_en/drvr1_en values in qmp_v8_configure_dp_phy()
  depend on the reverse state (Konrad)
- Patches 1-3 are unchanged from v3
- Link to v3:
  https://patch.msgid.link/20260828-glymur-phy-v3-v3-0-8e73ce7c4636@oss.qualcomm.com

Changes in v3:
- Split the monolithic patch into a logical 4-patch series (Dmitry):
  - Patch 1: Add DP COM v8 header and fix register layout
  - Patch 2: Update DP PHY common init tables
  - Patch 3: Update link rate specific DP PHY tables
  - Patch 4: Rework DP PHY runtime configuration
- Improved commit messages with detailed explanations for each change
- Better separation of concerns: header additions, table updates, and
  runtime logic changes are now in separate patches for easier review
- Link to v2:
  https://lore.kernel.org/all/20260721-glymur-phy-conf-v1-1-7c8909552c5e@oss.qualcomm.com/

Changes in v2:
- Use the DP-specific v8 COM status register definitions
  (DP_QSERDES_V8_COM_C_READY_STATUS and DP_QSERDES_V8_COM_CMN_STATUS)
  instead of adding new N3 USB/DP variants.(Konrad)
- Drop the qmp_v8_combo_configure_dp_mode() implementation and
  reuse the common qmp_combo_configure_dp_mode() helper, restoring
  orientation-specific DP_PHY_MODE programming (0x4c/0x5c) and addressing
  review comments regarding DP_PHY_MODE handling.
- Include phy-qcom-qmp-dp-qserdes-com-v8.h for the DP COM register
  definitions.
- Update patch author to Ritesh Kumar.(Konrad)
- Link to v1:
  https://lore.kernel.org/all/20260419-glymur_dp-v1-1-ad1067a8e8ae@oss.qualcomm.com/

---
Ritesh Kumar (10):
      phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
      phy: qualcomm: qmp-combo: Update DP PHY common init tables
      phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
      phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
      phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
      phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
      phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
      phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
      phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
      phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 361 +++++++++++++++++++++---------
 1 file changed, 255 insertions(+), 106 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

