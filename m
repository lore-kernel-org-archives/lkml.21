Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205652;
	b=mucsVKHAvhf0pOgSrUKeT+rAOoguDqJmcA+3a33CrIwMj/CfMi+KLvTVtaNMzhYlKY2p
	 OYZsA6zIZFhzo72ebsddmhP7/YZP8DyBoQT9yKO+y/HidO0Vxlw0Sbf02Bjf2k0Z6TYQY
	 uFCJKyNhG2X3BIlw+pdXANHAXKmC/ZmcMGr1wIeRCy2oRKnlpQyKQ2QTUdkuqA4B7HiBg
	 yppwocfVCD0qmGmXHPL3SmSeUFhYo18/4eu1NEo1Lsdtxa2X9Wi+VDsfqUaPF3xiv0kpX
	 RtdjC58alRmbZ/u9BgPTm8XF1fbDUp2kF9WR14Wn4SoCAQCmfC/LG/tPvNloDKsGMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
	b=0q+kB7qz1dUkXXIAch7JcXatm/DF3h2Ir64YV9xncImNV2hfc4fN9qvk29J3UyXRpmco
	 kkuEps2h4we8z9aJd/bFzFLMYzhftPisK4x1frJCaQv7OoVk/z83nzJMyiKCIONjR6YC+
	 pow6+g1euqN08CknQeiamrnrhCp0HsqhJbbJ8bmW3PrkuWaYkMFu9QSWoPIo1vw2rLG+5
	 0fsPLeUTXDYVd1LoYSRutZWlHGM5Z2C+FHaxQ1oDsHzYMK75mlO+UEbiXixHRAlJr1Dt2
	 r8MONYjv6a5zMDelsdjwyDfIvdORjY/C8IwuL1r0/RamsGlo/PD6dCPYb02RAaEQOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HuOaujwG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FAB606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FAB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HuOaujwG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCIj1566387
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=; b=irIp17OfV5TfK5Ag
	nT8YyT4os1dVtH3lP+PulltTOXA1LB1TSlSHt0iV9atE4E2uBnbxy1lEnusheoxS
	HQGLyEsGz3EaC1kkOYGqu29dC3Jl8JkUqZrWTLsEMwA74himkEgrEGRCgUsrWk2O
	tYM2W27vnihuGpFuQ/y5hUhS2B6bz7mh6DG0/zjj6Xk1UHPVmjITAMvsmKwvGnAC
	My+HhTf6d02RWujcDuvilZId4Q+TXzflM+fXkAnI0HLWvkcU8C7mZYzI6ZD216up
	q/eepm45sBLkKYu4tLHdnjs7omUT4OWv2+xzWuHeT4H1e8AEOD+T8CgSJeO0H19N
	4XC1Iw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ax25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:00:51 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92106c98714so241380166d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205651; x=1796810451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=HuOaujwG3Z5Tb+a6dVXo4ooNiBRDf/+q6NLf25vJbWZF9An18dUnNxfNx4RbmKIydN
         0ixCp/8zehPeJRyR66dhTFCqsp4RZ69uAZF/RYZWjpcjO+wUwpfAiJ0C910Hwn/tFMgq
         RoLr8bm0/IZ3Xpo8xd//pUkvMApnG4HIHxkeiaPV2ZWUY6BHH41uGGt4dqNwlbli7ABv
         BUiSKy0KiKnAvcd7Soxbd7GiC8IYfoZ2dQyLKyQVJArfvLJCYF/48P+pBmD6C9+LVu14
         JLH3dQePKt3JejmqGS11BdKugKWC6W55nJNfci4a7hwc7FqWJD646qwEMF6dvxEMEpKd
         3Xtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205651; x=1796810451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=UxON3LB2+r5iSoTon7A75O93IeTjyAe72iNoxAFB3U9xAEofBhCXMZ+I8US0BFdzoN
         s+Xt6h5qSTWLavyLYEK85ZrbtwwAS34pz7xHLw9UDYG3nsME2uQivzNgveASaI23u8K0
         Z4jyldFzZN8HFz7LcbXZOyHM/pU05gbM+O+yEIfp6XKbdT6LotjWDyi40vM5tSCofMuC
         pWUBjuvbfTAFUupaZ+Dhhx+2edp7ToHEwnstwT+ERKUwTahNMMhuCd6VTJJJ+o1lTrrG
         aC+1RmeM7s4rjAB4QSYG1ODMHuYSg/3z8g/NVThLbrLd1Hr0+1YQJ25mzXce6FpOqyrK
         cW0g==
X-Forwarded-Encrypted: i=1; AL+hErGw9xRjiUGQrR6fAZ0oRKg0C6XjT+vAOWKF5Q/+kRtCvr2/6JM1OoTv9Bm5p79sSM/MZUBt7YYKkUgaQoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5YaJ8BYHoV0vcPT8ve3K11UJYntDSPHGrXdQY9v8Wc8yyhNOF
	oh2wMo6g+SSV/BXaQ33vUDAYqoRu2MGQXayQKVSVHKvnVbdBRI2HZw/A1BPzR0+usdDpNHskXY5
	sHe/dPNrnQL09oO2/XhJ2ILwMJnFy31mlqejckWgHfwhQZRkgsEppS+JEURPLy5r/D3I=
X-Gm-Gg: AZFdTZddlYUsW611/Nigkt5Hme50GvMKTzuTi4uN4Mxxod9wI9HFuLjLTbwpEiGGkog
	n+eVMmG+5lUCv3Vrp24r0ZLVcHQ10q63UsJw3aQqNnVruzDol0Cy8GpUqDWzDVJdveoQIrvLytP
	xQ0Mexow2xWk70Hv+o474UqaZC/obmZtYwe0HCLxwsRdL6IMSVxLol2gEdOFl8PaT/fUqyxw+pO
	1fruf/ITduTnR3fFm80+xEzzrRxoA/0srDcHmCkKAj+2+goOdoPQGBggqqydDehZqP5DQeQr+tW
	E7rAvbJHbcSpfMmIc9rhg8r33Sq4m/kyuSbDkTOxWWUNElU9mHMnU7X4w82BzSUkRq0IjLBqx3x
	eszYQWcg0seLyQyEqLt6U7oJew8TZIqUw/niAXdDxDl6FndnCuDcANhbMVGbPO780FX6LyjtLlc
	lxahWV9zDXuOx9Bbe5/VIThBGwITeEI6spU1w0v4Y/UA==
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778173216d6.0.1796205650472;
        Wed, 02 Dec 2026 02:00:50 -0800 (PST)
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778171776d6.0.1796205649774;
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:38 +0800
Subject: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2844;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=25Y6GEh2QvCgTg+Uu6wDnjY2aCdq/87bTVSwBB0N9eE=;
 b=o8Pq/dOipX9GaqzUyK+wimxDYTB/LJWdEFlI/N4mDtsULUQdXuVUGxEzmcSDYqm7+E6nwoR7L
 eXIlqe+rV2IAXR4fFVAaY/5uiMnEsivBn9j1QkWaH99eKzB9u+5+7z/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6svKyry5pOvc
 mtLNTvbIarCIcDaAqg2CrNf2JW0xMmOvbrSc7Nf/i1qScFHU0bZEH06h/rDg6gJfOIxK0eZ21LB
 Mym2IYPBJERqyrswRx+mN2UvhkNkXfQ=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec53 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=phh4jVAsEd3m1Lm_wzAA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: OoxBnYuthrH-PYvAkyFX26Rwm3EfkQut
X-Proofpoint-GUID: OoxBnYuthrH-PYvAkyFX26Rwm3EfkQut
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9byyu4ImXSxr
 oDTj0pH1ir8nNamvQiTLjBq6bnHpEDtY6xDlAyXTqVJvm1fl6nbnXoAewQKRGAWo5M31czQ+EIQ
 zO6pdpFCWHNp4pgHtJ1Kgcc23i77PftRHf3+LEg62f1g9BC0nJDOtNoKjQxm611MJ9aRuP/bqRV
 Q8BVTw3IyjM+zL7lNU/N8HLSfKTeGthRSQNyAq4kh2wEmPzqj7Ac1ChgJwxkYK/Q7CibHSpYrkL
 pMTsGiioX2+tDPy0KBQADg39mm1ny+RASC7vWk55LChCmMVGFHPPO5xUWmEzWQwBPzlo9BgfkZ5
 D1juQ/vwXNE8rNEXDVm5g/KNxq9iIY8/MbzTb28X88kf5NxTLRJ+qBLizAioYfPl4upsMWIs5Rj
 wblTmRoShStAKnrRP8hQRk/ri50bUKVw3ty7QGXhD53RSCoEx8aafVDrTYt9HRZfVIyPHSQ70L1
 DAPHBHG4z/BS0xvWx3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add support for SM8750 in the camss driver. Add high level resource
information along with the bus bandwidth votes. Module level detailed
resource information will be enumerated in the following patches of the
series.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af447855633e5dd46a39de9c 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[] = {
 	},
 };
 
+static const struct resources_icc icc_res_sm8750[] = {
+	{
+		.name = "ahb",
+		.icc_bw_tbl.avg = 150000,
+		.icc_bw_tbl.peak = 300000,
+	},
+	/* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
+	{
+		.name = "hf_mnoc",
+		.icc_bw_tbl.avg = 471860,
+		.icc_bw_tbl.peak = 925857,
+	},
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resources = {
 	.vfe_num = ARRAY_SIZE(vfe_res_sm8650),
 };
 
+static const struct camss_resources sm8750_resources = {
+	.version = CAMSS_8750,
+	.pd_name = "top",
+	.icc_res = icc_res_sm8750,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 6,
+};
+
 static const struct camss_resources x1e80100_resources = {
 	.version = CAMSS_X1E80100,
 	.pd_name = "top",
@@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,sm8250-camss", .data = &sm8250_resources },
 	{ .compatible = "qcom,sm8550-camss", .data = &sm8550_resources },
 	{ .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
+	{ .compatible = "qcom,sm8750-camss", .data = &sm8750_resources },
 	{ .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
 	{ .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
 	{ .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aaa16ae154ae99e94 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -96,6 +96,7 @@ enum camss_version {
 	CAMSS_845,
 	CAMSS_8550,
 	CAMSS_8650,
+	CAMSS_8750,
 	CAMSS_8775P,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,

-- 
2.34.1

