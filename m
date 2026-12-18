Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597354;
	b=0gnoMxE+kNNcmtTcqxcTY3mQ0HVF1rkzkO01o2wdODY8CqZd9vQuzJiVDi+J1Zywbb+S
	 np6kfUChEJLuLpn1nrw3BUYSDd8/7lwTLy7NdGohsQUkbfzGPyC2yU1I3chFal/ObNN6n
	 XfYXKSJza1boBxVoYx5574rUu+AeYeW2uxHjpv8oHWJ/Z+yyoFl8qwWEOlIiRGk2Zic1a
	 Qj9wQjbWOSL+1Lzl9Rs0DSZGBjuYrxJ/0QhyRQImHcL4GSA/x5H91MNOlFlcLJOAZjwxc
	 15DVen9AIvdMlW82ISsFbO06rbV9DZ1H4PwI6v+/bZGH+zcZaxufnbD/PFIpeNKxTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
	b=agQmIhx1CSWg4jad1bKAmUXtfC1t4Gikbw6BK+ZfHAlRozu0fstt5GGShTjZu1JcHtpG
	 GRC7fRYl5AFEG/TfkrxsNa9DHwd7ljwA3jP5RU8+Otq1J31mSI5zQjkNUp1dDzl6Zq/sv
	 8h86iKmKVycmB9yUc1I5QpRIoootoc8ThdMVMfKoLLE02bvVZuMmjvEqg0nrfvBG2X0hi
	 vNfRylo06NcodkShJ5tWUyjGPglwwZgao/yJNM9CbpObE1lMAwCzof6zFZij2P0Ov/7hJ
	 N8pmf084W3E633JuJ1JqkAYkXGV/4UVBykMCLoGE0SG95AjyYVN+rMz/L22i5JkBqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgW4nx1+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfYmWeFY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E710606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E710606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgW4nx1+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfYmWeFY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsZa2075074
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xrAHom4qyRSahQ6QnoqgHn
	sNbb8o20H2bT3zSu8J7N4=; b=MgW4nx1+enGphmsb4dP+4uOBMm+4gdSKjCelJb
	I2Hg7y3PUqVYe4LsLMzj4ab37ZH6OC/EKbYB+Kk/T5d2n1gmvaiumiyo5j8izYum
	tClfCJt3PGBHA4yOafTeFxqO40mNZroR+KoNAWeNhVzD+uOCy0pLGaF2FH5GDbjL
	2rliou/v/jorYaTE+mr/EMhddYr4B4jwjFxcVRp0SbchxUq9b2TU21ZtiIW1ZJBr
	64CoWFPr63vVnQTUUDRsFuk6nuWtJQCApQz7kk2GSdgWIdtK+lBGGwFfaLFpydcT
	qestsbl+XrgyVcVrFouB+rFjXrc03PaHfZ7pE+6l52yXUH9Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:35:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so723060a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597352; x=1798202152; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
        b=cfYmWeFYHg0X03FXjnQlgBa/jPRi1PMpuRRP9urSNyl0CXYMK0JTKHEcFo/2NNi+Um
         w4kDsHk6W7bkDRPFkLYjiqOK9GyNpJPJKK4ulX9bzzTzxxHs74C6q7Zf5mTmNnOo3T27
         OIjRN//alM5i4dwzoNC8hiFiLuDMWJxBjnxOv4RLqUaA+2NENMzUh5XhSNR1Z4Z7ACu3
         y9MXX1IMIa0mrN2QXeyLdsjBxispPvP7w2fKhMnG46VQ2i6kiqJUMUSdTWMJvP6Mgmv1
         Rvt6ERkw+rn/xd5oBT4JckyTBkevVnPyni1it/0V1gtQIFzAN9su7whQF+n5yE2vrQKD
         v7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597352; x=1798202152;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
        b=AIxF7YMMRCemsoqT8I2sRRxLHKOhe/x+RJhoSRSNtrh2XLwrmk2j+tmvHcXIA5GRqo
         vU+g9Dz07UBB/Ynh4fNxNXsTpg+yoKQ/A94dZdJlHUTfx9cHeh/mRGYtdbya+uOC3nUw
         Sd8TKY2KcnydPTRnqS/O4RlwBB+xIcphhhqiKisei4jbN71UKKJ7589fO5WdbfHeXuJh
         IGjSMESt4UE3EIQ08L7vRHq5z5isxwa/uQFNhL3+XwIlQszG3/1s1OLRNS8QfX0cA87P
         nrz5mdb2+pUxKlw6R04rJYk3gdH0yZk8tmDpVygJsmoX+pAbTAnLqxqYxdLSwhPGOJ8y
         7c1g==
X-Forwarded-Encrypted: i=1; AL+hErGHchIb/Fx9puS4jFlOldQIRTV3sLVJjK7UwVC/oSqcLPdCOxvvPQ9fQnX2DkitLX80WelBP6qAxNn3z0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqQyRT6TSiJxHFYkIgT89YqpzAH1uaFjp9fIfBg4L+F8ElGsWi
	G/7TOR4Xq2X4yM+rNEMVLZ863OmS26o1D83z1Pv6fUYo/o+oELISqIkooZtB98zQpG/F4jInfpt
	NGs4+7ZSmCp7gGrF2QWKNZo0Y9x6rzgpoIn/TndR9Vf6aHUPZhaaSFR/rPDkiXdo79qmvBGfTO+
	c=
X-Gm-Gg: AZFdTZd7kzNTagS62YEUw3IDlPSsdx3bW9pRx2eTlKQJnyhDaZJ8OwxhqT9aXX3Dc2y
	+AJPB7wBmbYJtFLx9wNxagcwOjiECoS2TuL7OK4dcgA7UKjgAhX0bXS3VP8nM/UDeYljJx4JOBt
	u0KZY6iFeulRv7SoWYQhGLprzxPdmB+fDTtukF3uXx5YeUjQI/Gj7//BE6WOJ6gDAP1MXRX/vJa
	ws4xcUgUT1E1MvybPOfB1WKUy5fZ5d4+0yc7Sdg/axfpr9Ps/+K1exkNlb/vv2THbZzKt9QZH7A
	mWAbenVlsz3XcrxqPq6vDSN3YtIXuN4swO8SN1HST+XSwSxOImZLx73bWe8K47bXvvbsjhD8ZUj
	8157CnBK/Qkwf2G7upf8AWZ5+I/kliry1Wlvb1GU43yNzjvBetHlEbgpMwBXD5ovb6ZP2rjo9ca
	qy8dmma/IrzYE=
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b9700071a7mr2659391a91.8.1797597351379;
        Fri, 18 Dec 2026 04:35:51 -0800 (PST)
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b9700071a7mr2659350a91.8.1797597350866;
        Fri, 18 Dec 2026 04:35:50 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:35:50 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v6 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 18 Dec 2026 18:05:35 +0530
Message-Id: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJgoJWsC/3XQTW7DIBAF4KtErEsEg41DVr1H1cXw11A1pgUHt
 Yp894IrNXUVb5CeNHzzNFeSXQouk+PuSpIrIYc41iAfdsSccHxxNNiaCTCQTHFOx5gstalQO1H
 LlAbuxYBOkfrjPTkfPhft6fkn54t+dWZqRJs4hTzF9LWsK7zN3ZcLp4w66A0bhPFcy8eY8/7jg
 m8mns/7+pC2oMAvwRmHNQGVQECt0Ku+s7BBiBvBuVwTorUQVmjPHJhObRDdjQAm1kTXWhyUsiD
 QswE3iP4P8f8W/dJC4EEOghm8R8zz/A1zzSeRywEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=5738;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ZNFgfmNJtYNlvFD3L2pw60GGBpQ6CgwVAdT20XC6VHc=;
 b=/CzFIf6tHX51smw+8gL8cWDQFTOp04/uknIMpYr7G+noWmxJRmTOGY+331HxhcfsatB4f6t9I
 JKQIrwjh2ZhCRAicGNitgbifU+cDGUymOR41cNqoud+qDbcsx/mmjzn
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzDcvpMsYgHvj
 pwJGJriGmrpVw3/xcBEDrUYS474zxNCvA4f2LYjsCoNX2/j7LZyu/nj05zrElqOy1OMBjm6PYpK
 4FeSXYBoxcRG1YK9T4dCjEE/nn9ijcE4x76sY9Su+XaoBqbE7RlfM6DdV6BHUi0ADrD6UuCnFns
 Gd2c97i1oAm02Lb0hGZhOTqbpL2h2ILy7TYXNUlYVFmoMalLWkTxGqoT+E57Y629sOfF8Eta9Sc
 XgIFSMsPTMPfKOFmtwm9+B5UTLrDfNhV8UYKeIasw4Yu8D8oxTiZjXE+vHhLnnVHr47wZQk3WSZ
 T2i5q2mMZGQn/1sE7Jlz07FloMvpkPVAhxzblXmkWIfuJgGk1rRKTUS72pKCEgcZzmpNNse6HH1
 VGQgneR6nkG+LVJCLiLduraWB8d1VJmQ1rzVpqe6FJZ4c822ZejAxKfyhI7RltCpAASgMUhxRSH
 KLoQWMzE085nEiX3XJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8W4Qw2emi/mx
 QT8cW1OSkZHq3LC4o0ZDxIcgxVo6DcO26z7ESTK/KztS80bUH1ux+wojn9Bde62dqOTfN1dsYsw
 ENFUsx8Gw5JR3IBlU44JkwQNiJuadVg=
X-Proofpoint-ORIG-GUID: EegRoM1OmkE4mipAIj5QM1rjN6I5smwN
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528a8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: EegRoM1OmkE4mipAIj5QM1rjN6I5smwN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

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
Changes in v6:
- Corrected the WB_1 base address 0x64800 => 0x64000. 
- Corrected the interrupt mapping for intf_9 and intf_10 from MDP_SSPP_TOP0_INTR2 to MDP_SSPP_TOP0_INTR
- Unify TX_BAND setup before resets while preserving legacy sequencing.
- Link to v5: https://patch.msgid.link/20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com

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
 drivers/phy/qualcomm/phy-qcom-edp.c                | 410 +++++++++++++++-
 14 files changed, 1376 insertions(+), 21 deletions(-)
---
base-commit: 3d66c899971f47afb76e64507a9db656c00dc012
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

