Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341619;
	b=N6T9Y1kOMmfqwlwchfnU+TBDvwXK5YSLa4gUS//IhTub0alcdTXStYQUJ+3BeDFgpr4Y
	 wBt3BYEPp9nd9V1fbhClc9i5G2b97CBlpCOE9D6U0WivF23Cs4kSYlbtUlRURJ4YgmG0e
	 iIUOi7Di0aAJHBDUeGd39/w8CQIHRypk8IbK80k0n8C+y07OEk7Q21Sg8QTWxBJZZDuTB
	 cQmqAsbnRpy1URGkdS+sluZjqSHpKbcot0Nc6LARNobEMnue+xyYOv4/kz5/VV6f0Js7u
	 8w0LVnHmFKzbsBVfplCFSh+uCcQtdpLa4Q6nhdiQbVbM3vL14LWP1CWB8KWcsB4hMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
	b=Oqe3wjNUTINeM9XJlNBIcOutNgaL9LLN3//Vee+jwcmm/5IIz5ORhABHR3HiCHFD4klL
	 /7/BIgSN7gE/EUGLFTNymTEHWUi93OAik8rA5QX0d3aFIfirE7f5nASMjOsDxPEce58C4
	 rpMCilLfYjVVNo+tgF8hmrTB17gXxBVCGTYUO4dF/fRvohra+SO4N/YIJaN2+IaptjExo
	 Q9BCBpyZuO+Ic23PZpo/8Fz5sI+KHY5kDgn4l6oQep2Y3UaW8wHSlECtseRPKjEQGbax/
	 iRRkDV2V+Nke0GlBv0drp+nnxilN4Phog5xpaEJKhZLd5oN6XSRbLwtkeFTqD3b7PUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76511606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76511606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2d0O2052255
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=; b=S7fLHc+SJdm2w8d4
	Hy/Q1BoA9d//XU90vOop/AnYg50HqA7GOT9fG3sQs8QGNIcO0uWGF60dV8NysaVq
	tYX+kBHgCxVC3NtGzOZg3djZNaIKAaFwaNpHrPDvwYLMXkdUmNtR6mpfb4r2r1Sb
	EQKWjZQb21mIwf350SWusiahsZtk5MY5NDK15exP4hX5EJQd0gA3w7yWQ7bMXhpY
	6/hTNUAQ3O8dZyjTgtaBB6EKvnuJ7X01rRenjkkNJAlxlBxOLxum+m4hRcKOeO25
	F27Cl6WDnukhZulKKiyXN3hFXQLrlYmAjiouU0ojFSR2S8UzTcb795yN8efRbTCq
	DVX4KA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtytg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso986816a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341616; x=1797946416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=kps+CWRsHp0Nzq4cU/hmzT+K5iVYViRGbQAJfuSr+NwxS+oygJ2asbdP8N2+csr/t9
         9AsUw0sKinRZow/dcSzpK/J5iBmDqHlm1RCE9LhV9QA7dkp95oIxHeQOyu1EGr/PiQpj
         kkSiiPM6o/tz0iemUUqW7CEJM6/rElK5cWAcv/dok4jd077cYN4aziZhJlK6BjbBSp5G
         13xVT4fT5G1dTm/Zos7kJh4ZbXaGs7ORy6TTSMe1a5I+VbX2X0T9Y9MheT2DTrzd8XSL
         5wfQEKe/GhVJNPJcPgX2HXiKJEYbQOfCQDbo8II7J229Gd4OC2BNhrACaIcEfOI6+9DE
         k+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341616; x=1797946416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=IS55/CDhDd59SGtUZDUL7n6vc486GicgXdnhT2hpG00nf1IiZjEQ6mVUAud2vB6J8i
         uu4cl7BsApumc8XzAPOlMU01Yo6L75QpSAon4cBHHTwAHJBGJXlEHHgtiKlpPAtvlw8u
         w8HGfVOX2vxOyWDWRNASDGUJQeylEP530vQX41KqkW2QcDySJHgUJOc3ywlVK0GZ64Es
         fBp/BssxH56FvX9h3kX7H9vOukKs1VABiRAW3Zt6zSZs9IZOxxxYqU0gHcxb8NSC6weH
         I+SDg1ogareB28U+I/ke3rftzCqSkFyD1XHJ5ztJf6kTzSaBxJ/qrlVHN76ZTgO8o1mc
         /qpA==
X-Forwarded-Encrypted: i=1; AL+hErFSR7QG7sAPodj+nWQVK87b+KU5YwloE9n0eXhduTEuJgkyznNwsFAX2h6XL6rRSoEpEd5+cd8zeJQyh/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7xJtUHX5IIPNbzhDFBMqPnLPFD712ycsxhUAFdiCaz/hT9da+
	J4TR4LpG03SDnR5WpZBAR35CqmrMuXKeWcz3VUuOzP1tOlxfRvX/Hfi8m1AHAzvsbNVw044VjFi
	q70Ds0dNfj2XuYCJKdN724uiBzygaymxEkuh+a5aoZxc0tz2+9aZmOXZr3R9gt9Q2trI=
X-Gm-Gg: AZFdTZeBTEChEbYgQWw/1xhrxxEBivEI+l+znX6ZpLxK75oG95d8o/9K3QW8eo6bHoX
	aYWIMnACaGqjUfb/B+qIZjc5b3E83pxhiFlPOH1SpoCdeuIBXyoIRGWjA+g5mKUkQqloh80i7eH
	MSpUFdCIvgwJJsFx6LFg0VaFxMBr3QioMGwvytmODdQPH+0VHRNONolWjHABWNFUlowA7Olfu95
	al7L9IhoYZyAedLTKX15Bpk2sAYAMGMxFZhpuex0YuXM2iiFfYZKG9ettM0Wk6q6DBsJWoIrCjv
	Xu7rGmCpE/C2x7mVED4vEAU7+wANA2Syq2L+38sptAoX+namYrX2X4cnn85WMhGRscG2FsdFvQg
	1NaWW/sBOY6LVx7CEMH6F23U9oeFpkoNtUtUzyOsDXHQXs/+tguhQL0VfqyHvBCZXyntekuww6w
	==
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989343a91.32.1797341616153;
        Tue, 15 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989318a91.32.1797341615732;
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:32 +0530
Subject: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
Message-Id: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2844;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=GYUoBSNWMtxc4Yzaz4HS0TLJJ07zvTth2s55ke5lT70=;
 b=G77IJqFLrrShWFyVQe83z6H7rDO38CQFW9IQLnMwRlNhdT47TaNdNID75xIL5U4NFO7WVwVJI
 G5MmkU3y7YXBtKtY/8TbC7vf8rY5+BvbSz1Fs9vUqRjh2EoD3DmMRWM
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwO73zk7ixHQ4
 lWu6uCVMfJDMRR1vwXul0IDuRdcDR4woH2lH/cg0lxM6i4U3N1jwJWraqZQ64nADjq2DAYYvUjL
 JWDi87p7PcNroCy09Dak0+LGu+VOZmo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9OnHK0zB3rgk
 O11dZCKKvyynT/zpW3vOujrVc9aB+8nLtuQMH7zDsz2D+vUnIUOsBxId61Lp9gEn5gPlAKDF9KY
 sLC0/COm7xYdWeZeMSuzLmYWhlMIKxoIxqf2J+qWQVC1WeAxeOazMeg4h5B615KE3RFhy3oxyaA
 3ZQWX/1NlZb4qdzvJ/O1gwjFnW8+SGRUeqV0pXypSJCH3oife+iow9XSshEBA45pBj5UhUDp3Cf
 FeaW2tBscxEghp8dVuJsdCh6rf67u2h1MQ3SDy/1lJbFrktp9ze9sshUuGPAWdxwgHsOYFqyd1o
 2JTzRDId3bMgrhYo82C5izJrSq2auLamINkbIH2kKpy7BHWmTBqdFQrHPDqT9jZr3c2sg+ZLawM
 NJx3CW9+k9RABjgLkTmHpOJqU35MWA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141b1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=f3gVV5N0Pm5UnAVODiYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: O5koOWVQaV8MdrFswjjn0YfZBA8kd8Zx
X-Proofpoint-GUID: O5koOWVQaV8MdrFswjjn0YfZBA8kd8Zx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

Add the A850 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 850.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..12013311ef88 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1401,6 +1401,91 @@ static const struct adreno_reglist_pipe a850_dyn_pwrup_reglist_regs[] = {
 };
 DECLARE_ADRENO_REGLIST_PIPE_LIST(a850_dyn_pwrup_reglist);
 
+/* Gen8_11_1 (A850) CLX/PLX/IFF configuration, ported from KGSL */
+static const struct a6xx_hfi_clx_table_v2_cmd a850_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 5, 0, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(30, 1, 1, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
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
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 0,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 5000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1732,6 +1817,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.gbif_cx = a850_gbif,
 			.max_slices = 3,
 			.gmu_chipid = 0x80b0100,
+			.clx_tbl = &a850_clx_tbl,
+			.limits_tbl = &a850_limits,
 			.thinmem_config = 14,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },

-- 
2.55.0

