Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341627;
	b=vV1NMmitM5wZrMuCUhz6x5Nn07SzBdq3gCAh4nRnpkJX5x83F7hwe2QNFzaLEdCYAztH
	 slrWEw2lp+riFay/8mnpfbmXd+WlcM7Lwd5JqMAb7nGhTfhvLZTebinGLY5xnMLYjrW23
	 SSuisvPmkis6vXNz0mFutMVSoE0xBXZXKvVjbIYJ/fT2oScga1iXmQ9RXBxqxYCH6y2Gu
	 aOrIU59jMjFG8OQYpqZI9AODdV+Y5rz6EYBy/2a3ljcTPdWUIUk396ecWIA0vFci96xhL
	 5a+hQWCuXWU72N4JxLmqbvqUU4ACmdsz4y4k9ljjflum2TLSpGKF/GHC9++lfacVksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=;
	b=HDJv9+4JGZvN3+rMgJGkKgpqbdpH7T3D/LkRgpG9s0zmRXUhcf1FArdyXcl7fyjGhfR8
	 Bd9eBolG+GnomxDXiB61moDpYCiarJVrTFlVCrfgOBi3UEUkME6y8YNmyZHRf++S3tqXv
	 +/L1ES4iFKIj3Ke2lWPcOTmx4vgcXkRG/A7Pa1a4HFBD8GD5DuWez2QGgqkPtsTqHbkA6
	 tFMm3dxtOHo3Vjb0teUON0hIjaWeP1BO3JYoIuAvqKEqRMzHgZkxbwT2T8o09jvXz4R22
	 I/q3mCSYpA3BvGUAsU8miQ8hCxE1bDhQ0T8hpy94/Z2IdnmUUSm5afTNUpaURc//f2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5JIPXfY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp6tGE9+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E377606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E377606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5JIPXfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp6tGE9+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18ul1238277
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=; b=I5JIPXfYsqr/6ugy
	VllwRSWv0kw0Ngt3ZGwG09QUw18J0zszmBk1LcYdFNAx2gKRTX/+I8mVuzFLNM+9
	0dYGbLvhdmyE5rNUNVfyULLeJH7pPA5ye2EKfKwL36Kf0smopjHhtV6PaW+KTv3t
	tuG+T3q3Ma+opR8OilRxjM6JoxZjpcrB0NvQc7073h2j6N2GXhhkPnjS9gk3LYrl
	owYUpOQcSLd5XmNcGewN4CJrvwLJRUtyqi/dSG6zzxHhYfcJka1uoc1wOTV2OaPZ
	kcFxeGUgmt9PtbYm0aUDrJpu79J4ea1yYd0/F7jpmCR85ES1T3NdF7RLRr5hNIGc
	oK3zJw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj529-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso703660a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341625; x=1797946425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=;
        b=Rp6tGE9+NMRr32yx60hcmKceh3lJyUhOwKkRQ/ej9CDI16KekSm4/D7Zj8XdezCv9b
         6UeCg1dwn3gNqn+TerDFbo7ras6ly1NpuEvqMQOKSireoL8qiHJXVxVWLegrpRwxv5gb
         pFbvQsHqGI6QNhTu+Ah552iXv0/jMPnD+xS9DGEYAh/Ulps47e6JReX+O1QrsGsww+rW
         k5uiCUIJytG/CFcgN8iqo8wnoW7+Hf6yZUPgfpPfXSonuHRh/YyWAeZKkJ/ILur2+Ppo
         VE81TW21H0LNkvCLGomfdANuepzYdAGisXJI6cbiIkRELsW1DmC/mHVkT4o8ewq71xNj
         +MaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341625; x=1797946425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=;
        b=EDKm2O1AcalnbuIT9YbqYxk1i1jsdhAtXwYZZ7Y99xjonocDWYswQV8NEfEGhPfJeJ
         E1zjHVet2Jx9sAT4Uaj5EAuREkXDqgvK4rf7fzM2w/rM1bRUV4gxQ33VczM0BI1kzKrf
         tQN4esGqK2y3bXx2ZSkOv2JwTVQsT/EESlybP1wyuSh2pZVlH425XFn2dHHOKQ6cRSi4
         ZHFL1nrHxHPj76xGasbBGvAgGupy58YqsHuQ7EvMDZl/BdnuZlaVELendquOEk/crvJM
         F2VU62jpplfYUeA/Z6Occk26VtTF7v3bRC9gzpojfNVMYHVu7LJnO/gXHagKN50zEunl
         hQCw==
X-Forwarded-Encrypted: i=1; AL+hErFrNAn/h+CfYg15jDk9KafiBTF22oIrARQedSm5zFN2bqKLjdHJ6ufEj//lHR0gLh0Fz6W46xdEtWind8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8lPBvQD/6kxmKoyAGLXgbWw3BB28wKiN5ZQ2O4UEqBBzPxBi
	8ahdS3SKE90jHLsNtbcKEZGF6zD3/T0UYRRu7Y2zBijo9RlCSWIxvFj2Ubx1CghCMTYZbCbcM0E
	nK1DdPCN2iLpvwJ5AGoo0SKmwfQ/NaHIjVpqvpkBqS6P/kyzx3Wr+Z3DgNvx4aJOtXFw=
X-Gm-Gg: AZFdTZdD9LqUvvbNRLxEINAOUrVqFrvjBvDtIfn7UPxUxq3T7mmhGoDIzxd88fuVNw8
	PzdGXl4T5v9KrXHYOJuQt7VTjn7jwBeFVx5Bj+AzRdi+uneId8Ln8GcyMF0Bz1Wd/3Ak772hki1
	8VDKaIF9etWA0aor8gjF60jbmWdcJ2JFH3RM2OGFpun7pOSc6gPCQuG3NnBVtZdXVduehkgfJrR
	hu/3Sac2UivgTxFF4H1gQZghAvpTwI5r5eR/syYLU/Q+xfgH6mbCIKTQUc6EUQHWMpX+HkvfCaB
	H82gZ/cmbaTO/j2fG64nC8Ew9yBcC100v3q0K3FmytJvwaCV0sij0JGKnPnUGbl6umQQ1ZBU8ki
	IzVPkZvcJSt2UOPqCnCms9Px0yYnCmycDhbW3sVn+HzGjHDvaS+rCxgXPQVEJac8PnrLiRfo7ZA
	==
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1915610a91.14.1797341625122;
        Tue, 15 Dec 2026 05:33:45 -0800 (PST)
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1915562a91.14.1797341624599;
        Tue, 15 Dec 2026 05:33:44 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:44 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:33 +0530
Subject: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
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
Message-Id: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2757;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=ucZTmAqqCI7gOP7ouSdi/e5GlgaDFczwTVHH0UdGmdU=;
 b=ytN3hPoVhVsKAJ2sfx+rUBF8ZxtHvJNt1O5v9DqeOfFjUpZJIxxBLujFVtLJO8xD8iFXPvUFX
 BqzhoMxlRDMDBfHBI5rlnkToFAhcqChrDGodDlgpKBt8CmEWZIv4NMY
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: rAZibkz3Af1QmkXeAq6sIBBsCcbf_UpK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4V5nm8AMxIQc
 2jhFq+SkLiuMXNoDtxdCqwR8t3IbMET35QRPnGSyFMmahdxpKaquacBNhN+64Zmrb6J2xGfDkzy
 02rZLwqJL0h48wIypqZBp23MdjaGzpU65ddXQmoYqjT7RsTzznmcFRL7SPc2CmhAqutOoFKpYdS
 ICLaZ9ArcM6zz2wsngo490NZ1+73wnlOKE6T2YEhUpSMhsTD7hlejKeME2JGDX26J0zQBoNfsiB
 yagNVziLWDcrl+eEkQQaaAhgoykjmOXz9bgaykG/4ADEH5asSQWYZ3Eysi2lpBdg8FUZnHXUR7H
 rQoE9kxGDFS/tXu9Q5HOnHC6UMpdRWz1PJy0d93hxPs4f12xxLVlTS3aXnOoAallL2WUum9HJ9H
 Ext+xfYyw6nM9L41C1cCpy3VmK8WH4myoyZcjPgmiXreab6SAO3qsTlfseRry/oRkwq327RtYv2
 0Wulm410McaxoT/sHMA==
X-Proofpoint-ORIG-GUID: rAZibkz3Af1QmkXeAq6sIBBsCcbf_UpK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4CJboyDT4706
 BvHdcmI0gUIpz4RNtMpXSEpTGNGSpcw5mf270V/aHFc0ciCe3+HSHXJJ4a3PsTBhMAZo0JO3X1m
 IWTRlQLfmn+tsvv71oDCKwxzQpyKQhg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2141ba cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LPsMM9aRbwtvba6vAKUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Add the A845 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 845.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 86 +++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index 12013311ef88..7afa15db7440 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1486,6 +1486,90 @@ static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
 };
 DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
 
+static const struct a6xx_hfi_clx_table_v2_cmd a845_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 4, 1, 1),
+			.clxt = 10,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(60, 1, 1, 1),
+			.clxt = 10,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a845_limits_tbl[] = {
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0xC,
+			.mit_time = 5,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x12,
+			.mit_time = 2000,
+			.curr_limit = 5000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0x12,
+			.mit_time = 3,
+			.curr_limit = 24000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x7,
+			.mit_time = 3,
+			.curr_limit = 6000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a845_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1774,6 +1858,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.max_slices = 3,
 			.gmu_chipid = 0x80e0000,
 			.thinmem_config = 14,
+			.clx_tbl = &a845_clx_tbl,
+			.limits_tbl = &a845_limits,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },
 				{ .name = "MC0", .buswidth = 4 },

-- 
2.55.0

