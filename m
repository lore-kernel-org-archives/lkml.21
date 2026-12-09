Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806835;
	b=qydFD1xC1Fh7e03s49MFwlzFyjRRlhrwdviY4UG+taFeSwiX/UEhYkc00sNN622llCSm
	 mSZMoBS4ikvaHDItYPvT6EjVuEeHRCc7LIMC2oneg3TY7UY8iGhg4bWltoDqNjs0nVxli
	 s+/rzEEw7LncMppb0kkj+/Ern7WEr9s3k9JarN+Sf3mElcT7vVXsKylnTK4QojT4v7kMM
	 4zjEFZRLhifJShnheb7DjRrjfERmv6FNicjfRUKgDf1C5uXKlNaZ1D8bB69laB6fh3kp9
	 cJuouKPXhGSIBacLC6lkLbZ6GYsZN9e4TeIaS2hnEa7vsWZQ5IX+vGkv/5eZ9o9+baQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
	b=YhXYlPIHdj7rZCi0jW2sY0YzkzC1hCYJCivbNJXeRzGiKqDaC4Unc0hj4B6PnpWpmnb6
	 5HBHXLMgemqQxTNYiFQMpmoOSb4OKDlAMmbhnup9gciEJe5x6jDFmmuEhhpxYNUT7Zqaq
	 Z+JJ1LDavk4aosgc66VOsSw31wJC8j6ucMHbEzmrf4WvJauiBSv9RdbdJRLUWQzQKeQ5d
	 lXQjxUcrW/JuEQgOiVRcA5sXS+QHMekRzt5qZ2Xf/bk0QTjBJWAS6bEHGEH+SB1YV4jiw
	 Cs+yM52MQbiPJuoQCyi9NkknR/Eh15su7Ps/D4eI2qe4+sgLKRYiGnFdUtecs9bltdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDgVQSka;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1DOrKvp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C705606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDgVQSka;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1DOrKvp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSgn1111150
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=; b=lDgVQSkaCSFig4FE
	vNImdSQhA7M3ZFJ7PaFcLPkLnugffenI6a4mOng97/mSjtKu/crDMprow2FsniAm
	ABydDi1RXxZ122H6D7oBmpUbv427JudGwOpnKAxm4izMbV1ad+V7dKQsTi26Mo2f
	vpLk/zWkBNcG3fFhcYVhwqx59rWJF1RwXfre2LIsO+/3rEanAwH9mW3XZv3qPwyT
	4MYrtjLND4tI6ZsaFEGvMs99FeDEGcD/RSOB8XYCVHMCXEXQJQhdWKIyCgbSxN0b
	EVOdz9Hp/buTiMPI0eGKhygqGB3MUBoz0BdW8EUfKowstrFajYiZUoqz9FbnC/3y
	5qx8TA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1argj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so7503095ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806832; x=1797411632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=C1DOrKvpzXHBmX4NmxLEJxa+2uCmFVz2lOmxr0+z8Ns5cAaNERD2AqbbrIQqO5lhYI
         x227bkTyR5R9Q+SzQ0fo/tXkee14Uu2xd3eusIcqqMvffw2S/o7E4Q6VTyUPR7gjJ6vt
         Igtk3tmNvwgHEweVaHzDIuDwGW4WmwlMU2XiUOk5E0xfaxUVz6+X/Y7iDm4zVgx2S830
         QWKEZbA7iozhHoKUrvI0Vq+jTf1fgQAWkWvXEr3eckv4GPltLPUoYx50PVdJbr2iOioZ
         blZvPwEBrk+k/J68FK6RGr0JIJnRX4NZVvPmeznvDpWyiVo/U4/PjKl6AKMQzwFZq9sn
         oLCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806832; x=1797411632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=vs90PBjZiDAWpPvbTtlNfqo1zrP6pVY7+jL1QW3FVFa6LJSlzMRVr69+1mdsxkXJB/
         aOxttfvq7J0KkxvVZn9niY66L11gRdUPQ0WKPqgivRupYDnW3VNzEetvE2+xZ1wgXc3J
         LdtA+q3GO3AcUqOe+sHv+jVCyGXYQsgYY+6KauNfnWKJ8cNQmhKC3m9fRpK7P9UpWiem
         KXgoBXnk7+hTKNM2QElVDF1A2w4X09/au0DY2n9rkkZwawCj0O+N/PZ2xAqzQDxui3j5
         YOJNI8Dy7MXJSrqluslPjr83A5l1TN3H7I1gflY7rz2m8k6KkVaXRV2Zt0Rr3TauJEMA
         CvGw==
X-Forwarded-Encrypted: i=1; AL+hErHwSNCKgGDLcryXSyv5A13X0HlC+Hl+8vcXx+gmhQM63ssabksInNoj9RYtS5sB7G+Dggg4B+HFj0VcZ14=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzh+a+uocKK4ydeK8fyapKZNxekHGtzmtcmLntNWbkXoWVkyBc
	B2k4ukSxXJeiriIJT+2DSg8MUUgFzVs+a+4P6E2uUQ6xyvu63kvfdhh9c0K3xmoGobX9KqMV7Kg
	OgQ/W0Ts0kYV4hgkpwAfwPntCGMQCm92gBdeuMOAPH4IjrUZI0i2r6Yqk0KQUXxUsgAU=
X-Gm-Gg: AZFdTZeBDMNEfRXMkPIUiKuimiEhXpmiWxlqhWIKCnB/bI4Zrslc1NDX+Doa4nXvGGp
	5QFtA1HQ7sfiB5IZazmhhhYh9RAoSBP2kB5jXWUtqmd0K1pj+TzGX/nt0DmArlco6DCZvyUpjz2
	nhixpk6UlgOZEIXenBk+7HnKYcrEhYki3Wf4tpT7hD1DYGxv/qPPwU/UtOBe3Tt4/KzbB3LQhr/
	1KnqnDNYnfbUez/OhmlVmq68Y6j1czDstaOAHwq9FoCC8VxGKqJbeF4DP/WKAJzE8XvHiUEq3zh
	aOWclSJdHOv8lPRGOkEWTsxI1NLaA7DB58EMy1KG87nTYbu4C2ZbMf5HwPnbHc8pR/ZQIO2Py/9
	lbeoUUpU//mVg1Tvr5bhi9l+ej0S3rZTqIhlCDR9T22lJj02/2Dy0sTInqvWIxNdl4MFql5pcMa
	Gt
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917815ad.38.1796806831846;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917385ad.38.1796806831337;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:30 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:29 +0530
Subject: [PATCH v7 06/11] phy: qualcomm: qmp-combo: Add v8 PCS-level drive
 level tables for Glymur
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
Message-Id: <20261209-glymur-phy-v3-v7-6-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=3473;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=j9IGVyreTY3ATUwsXGl7oNAytRCEogVI+U9YY/RSqRY=;
 b=aVmtnsp2grAeR7IHZGXOc9rcWjhARItpDePDRr97Vky3TjtuTgGr0OmCQOzLXjrpoCSJKF+on
 yOXtHI8IliCDZyALw1N2TLFPdRNgxC3DoNEryqL4kC6CE5sGhGEOrpm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: YByjPgSbOGOtE16qnyVrHOxhErYgwPLQ
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1918b1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=pJ9Jp-POzqCVGtXzzgwA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXz6E1xldk3GEx
 MOx9LagE0amXs6xeUX8FjhBkVncPKAh9P/8ujFhpM6T1MQqZynPO/F92sTRc2tvSEt2lkiC/VkG
 l70ZR6EpIijEGzDoor4YAO22YVpjGA0VoKQf1gUlUK1gb91ousEfD+Mg+GgsesvS402ehiFmKJd
 aPvJcs4OyTKdLqgJzLV0c0UjOXvK2AGwX3ovhuCzyP+JNAtIbIkHtKkWoJfYzDBa/NeWWu/x+ex
 sgOPdB11V30UsGn+Lg/yciqMSTpjLNePq39nWl5gZMf+piKhgnO4QuvtGpm3dVVD75nsRgFXpC3
 PebRt7Fl3quvIm0nH2ms+RGaPGuWGCe4Wa1O0ow1I16ldk5lLxwNkuETMH8dQqrmxMKt/1gYbO/
 Id9Rt2JGkaSpHV2ZFRSYtJqmrAJ6uVibCG6dEobikK/8gGX+NNsCK/wwPhe1EcBlfd7hYm0whp4
 t0C2l0g2IV5Zv6qegpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+g4IZg1O1yi/
 Ni8GnOy/LyqM5WVDUFepqMWkBpLlXauDRuNPpzQMoq9U5Kvi5LRitUEC0uWeKMvvSFVWXarna4i
 Kz4YWBnl2JxCcD2LSn3qq+xPsXy/wBs=
X-Proofpoint-GUID: YByjPgSbOGOtE16qnyVrHOxhErYgwPLQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add PCS-level drive level tables for the Glymur (V8) DP PHY:
- qmp_dp_v8_ln_drv_lvl_hbr3_hbr2: LN0/LN1_DRV_LVL settings for HBR3/HBR2
- qmp_dp_v8_ln_drv_lvl_hbr_rbr: LN0/LN1_DRV_LVL settings for HBR/RBR
- qmp_dp_v8_pre_emphasis_hbr_rbr: updated TX_EMP_POST1_LVL values for
 HBR/RBR

Add ln_drv_lvl_hbr_rbr and ln_drv_lvl_hbr3_hbr2 pointer fields to
qmp_phy_cfg to allow per-platform PCS drive level table selection.

Wire the new tables into glymur_usb3dpphy_cfg, replacing the previously
used qmp_dp_v6_pre_emphasis_hbr_rbr with the corrected v8 table.

without the correct v8 table following issue can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..2e109b59f009 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,27 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr3_hbr2[4][4] = {
+	{ 0x02, 0x12, 0x16, 0x1a },
+	{ 0x09, 0x19, 0x1f, 0xff },
+	{ 0x10, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr_rbr[4][4] = {
+	{ 0x07, 0x0f, 0x16, 0x1f },
+	{ 0x11, 0x1e, 0x1f, 0xff },
+	{ 0x16, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -2569,6 +2590,10 @@ struct qmp_phy_cfg {
 	const u8 (*pre_emphasis_hbr_rbr)[4][4];
 	const u8 (*pre_emphasis_hbr3_hbr2)[4][4];
 
+	/* PCS-level drive level tables (v8 / Glymur) */
+	const u8 (*ln_drv_lvl_hbr_rbr)[4][4];
+	const u8 (*ln_drv_lvl_hbr3_hbr2)[4][4];
+
 	/* DP PHY callbacks */
 	int (*configure_dp_clocks)(struct qmp_combo *qmp);
 	int (*configure_dp_phy)(struct qmp_combo *qmp);
@@ -3460,10 +3485,13 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
+	.ln_drv_lvl_hbr_rbr	= &qmp_dp_v8_ln_drv_lvl_hbr_rbr,
+	.ln_drv_lvl_hbr3_hbr2	= &qmp_dp_v8_ln_drv_lvl_hbr3_hbr2,
+
 	.dp_aux_init		= qmp_v8_dp_aux_init,
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,

-- 
2.34.1

