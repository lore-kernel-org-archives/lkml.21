Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986446;
	b=2ywCZiwpJ1TX/Zeb+8zXqJg3UdoQ+eIwO4i9xRFtF9+Qi/8I4r+lgthtnCbEVeQBmj4H
	 /YSpDvZCUmEZYy3cM4WRAaKw56QXX8dEu+SNXv6eebitWf0pyPXEBrGeTagGe0v8AC065
	 mtDR9NX8hJ5A/YgjfYqPswK6wRUV7QuzQyU3zVwe8p1+/c3vKnHIOrV2Hd6U78Zup3Grv
	 KOYQigGn8agiMdeWXM5Kx0m6H2gKaaIC9cNFPsXmVMuzjZHLKus5cHkWy+iz0bFUEJGLI
	 X3u/qgl1oF4Qg/orPR6ERpnrp52p3XCBaTsK4dAKhTxeCYCVNKqoFs5/Mm0yNavtl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
	b=unJs7/7enj/VhSFK9mjD6g/CHHPFrfhB4wp67SeThskn8vUmNYBy10QS2MO9KfDDfbKk
	 mEhal0NKkga+Oo8i5N9x1c/0JTIUoUlc7Mno+COGIM/rkPN8dY9r6bsbrhm9jmF1B2YRb
	 k41BKhXM7rh5WNYrjgcpc4b2SOCP2w3MH1MEdW8PrSJaAGM0gt780mWyynBaXBl8UUfZq
	 GgHgtUPDBWZ3tbGV2qDzGofkiVQQ+jiBbJYBsIRohaSJDZ5Puolhg+enAqjqA0EJl8+mp
	 +U1BlW+hn4Nyf/Ui3XP4aL95ad8Drw3lbypRkPyR+IwnJJX4NoSX+po5Akvb50oT5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSc8OxKs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8BD606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSc8OxKs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppE6904673
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LYn26pSQcAX2GZlcJnbE+r
	fBfcltQFZjgEFfTnGGk4U=; b=BOdzNqnp0PQgxnvyZHEv50WiN2fzagc1/wLO7q
	S3V6wUpoUJFm0YIv1Evma55b8cnb+x824y31KR4a9Rcr+o/S6ZWVR/y4WHHy3b0F
	AjA96eU+ebRal8THfxD9qTVM04CQPehR4d9RgfqSHkz+QR27x+5oY3fe/E0lEEH+
	QSe7jPv2lNy9I7LDtEiQpBAvSKNlWJ/cpvFrurV8jpCn1WD29vy7S6P2v/o0k5ml
	S5pppo5FCyhD5z/P6HbdHWR23OQbNM7GkkgEmEQFGp0FxJMUPlfbqe/ACNQZgGT6
	aW7hhbMqhu9vumhMvUVzjOEtx4YSS2mK0H0OV4nfJ1nG5U1w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa3gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso769224a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986443; x=1797591243; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=cSc8OxKsj8PgHDkPjFqNg6lqLd7sDWgTr8sGMro1QURIOewA5gl9VAxxBIYbTumu99
         gOAsUsxb6xO1wJA4n66KRCp1O2QKuIFRlk/R2bnGrPTwH9TG6bboIYchJoO7/sETnGCf
         KMdztYMP9+Rsp3cZwKpfa4SWsEb3cN0pCTwajtU+ZPphvtLpBdOuT18KDyrzmJkU6Z+k
         W3ovgS8d8+WXnSVCeKaNUlghwCeL5xW+9kWYajxV8KZI1EQbPD9uPdawfgWcm7SE/lmj
         OTrp2heiGC0aMnI1yIwRYDpsB0bCo2UagiehMMnPN1iJp+l2hk608eotbPX67V9s7LTr
         adHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986443; x=1797591243;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=Wz2jZRolH88kTyB8o66+4131CSaGolHCZivJtxqmiiQ2+8/K5sLu4uUmtkisskBZRq
         USm9GCGt/ngx6cf9pGULbs/ryNkm6SrbFZhn4o4ejX/kCQ0ZvoClxMcfy0FPWEr7Bz1H
         Awc2veprKd4xj5+t8mVtxMkX74aBtN2PbzBvBHVV8QPqwafldRp/Id/kIwVaBTaiZtjb
         XW7UwT4ygVZoWBPmZJ4f6CnOc3os2zPiLHbVz8efL1pIoF1slKRvfyBFS0ZtEEt9AJkc
         rQo05Jf9OvzPhYiTK2gyivOfcoqYA8Vh3NIsBdpfdnRb5kH0S5gGr1rWe2YtX0pFPnVn
         vgzQ==
X-Forwarded-Encrypted: i=1; AL+hErEjle/rTPuvX251dCdU80QHuwFswnPRek89BUd+6K5URkXUDCxnsJMlOa0jnsNPgNYSuG5kGKKt6nyPgEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH4OEg/75XQF/WsJ0K4u//SOQQlpFzxfl0XN6l/HTdcs6fxggX
	cVms5/2ot/sZdjxc+TTkOoLTXA3HHZrorpCNUFM7k6OMao8Q8wtq+8V302aPfxyRNS+K9P+eX5w
	QUOX5bdG2JC1d/w4R1OgxWgHu3St0kUX4j48a0JtcxVkYnvIw0Rb3y8Yf3TArwxBNwnc=
X-Gm-Gg: AZFdTZeDdkZ9i1NncrbPkSUwcrnP8/81EXlMXGiZXoOGOSy0JPwmPIIBZPbofLYNbhX
	2qhT0qmvwqtkLL8uzIn7pqkCzCccxqCsK/t7H8Obj/fKC5wWy70GczkzEc0QDHTFoc/aM6blxdf
	P/t56xg/ssMf9JE89I/SDdfvyPWE8aafFfq8ZTLGj1KONJKFx6lpboRQPirfhek1b64sQ3E5BSK
	uAU44SmAiNLBSfoo5l58ZVS1bjmGhI11VVKnTkbzQ17IHS6rMcBxeXMXzsSUjphL2JBSMF55ZiR
	4clUiwKiMWYJllFR0sF0Gid/TjZkE3qa3rFx93Y4ja8O9Hr0Vg/Pi8IGt8e2GLeT9frlloqb4E4
	WHYChWXrFY8aHYPJZ3WHzN5+LSMDDtQ87G4FxlG1/yusenzZFGEW1rM13EhUXSSf/yzy9+neT2H
	s=
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746916a91.33.1796986442811;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746889a91.33.1796986442318;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:01 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v5 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 11 Dec 2026 16:23:44 +0530
Message-Id: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADnWG2sC/3XOy2oDMQwF0F8JXtfBkucRd9X/KF34IScOzbi1J
 6YlzL/XTiFhINkILkhH98IypUCZvW4uLFEJOcSphv5lw+xBT3viwdXMUOAgFACfYnLcpcLdzJ1
 QBsHLUZNi9eIrkQ8/V+394z/nszmSnRvRNg4hzzH9Xt8VaHuP5QJccMLeilFaD2Z4izlvv8/60
 8bTaVsHaw8K3ggQgGsCK6FRG6W96juHTwh5JwCGNSFbC+mk8YLQduoJ0d0JFHJNdK3FTimHUns
 x6gfEsix/6mVCJYgBAAA=
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=5394;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=+QkJOgKD3F5a3sWWOd2JpQ3Gm8YfqWEdYFf1ymVMjuA=;
 b=Gn9BC1FDZPz/JTQGJsM07A9NC7yPTlWptMBWExW/3ODcqsDeWl/XJGGM2VmEeibT2Sjr8ROxF
 e3ShYaMwmItB67sSby8Ce6YohSrj248KVdkjl+WYzhiTQJXR20iAlQk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX00nj85KNbA1G
 i8asvkfFPN2ZoKkir1WBb952jYpMy5jC3yncK2wFLfaNFTNwlkpbk8i7QVv2F2zvkef9L/SWpYC
 RXuowDCVrzjgfFAo48ctyWGk6aLdTEg=
X-Proofpoint-GUID: _j_3bJWpi66e1ehwB9Gby_7tc9F2qLGl
X-Proofpoint-ORIG-GUID: _j_3bJWpi66e1ehwB9Gby_7tc9F2qLGl
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd64c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX2LPIXSCdqTNn
 u8v80OOH+rMSwdDAF1MCHWHMiORPvk4OCEjXCJvZje+6UWpmoviSjlrztQkDlxw74ZbiJlfBjCA
 TGWo/uVdgPFJHGadLTYwQMHPIbz3saYc9uKGZWifNdXgaiV3V0Xe9M479LVPCZI7992nlVfyv8l
 3n3D0CBahl+WH0F6BKnMezRxPtS1Z9LPcWGWNfat7uUeGdgQRx62uMq+7C1xYstIvDTupi3g3eb
 PEuUqtJEFtM+SYrd6RaONy6f7GTyWh0VK6do5f2xsArC1/5O+ATEV0bIA8tl7XYhVIlmj0fhnqI
 WadWqL7MlJUiQj6a9+CcpZEj6Km7w7mpCVxUlCRev+mZ0uxFMbAhl1v7XoRwNAVKr/ocCBZa5ix
 XUXpoyHqeSaPUFtm8XJhkPPDW9lWDSbXH7a2cpVOVM8gVBDmgsIZfCFhA1WKLQPzXECK0ZR1obz
 qCeaCNCIlg/6qA3zTCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v5:
- Addressed and fixed all the sashiko comments. 
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration. 
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as 
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry) 
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1. 
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 386 ++++++++++++++-
 14 files changed, 1352 insertions(+), 21 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

