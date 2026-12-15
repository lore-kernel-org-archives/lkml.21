Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341564;
	b=vhoQdwPs2+76v3cFIPLUDhrxbVSNUY8Ka2Vc5/+gLa5G1Ws/xFcMA2qAM5GKD87ye0J5
	 J0JAFk3aZwUHy0IXXw/jcOMiEOYbtYRPmI32DwrGoLd0qVtUbX3hEa7fC+wo6Gyg/76Fd
	 fMOpaXe/1BeZT91a4/C5R8kQtp4oOhhi2rKmlpoJgNYgT/sOJMz9wVBf8qWzGuNs4ZC4h
	 ZSfLsB12PV9lIrY7GLWo3pNGRkFY/xovjKSo6Z0cZgAnlpM6pBLL0iQ4PJznXdO0M1oYj
	 CokpauCaiTH4nQlaAv6YB7I5yZVPMhaQdQUvgIV7XLnrLhrWhclrMlhHihDToWTihNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
	b=xZSI9kZvq0sbK02vHjJrJpdnJ3hgLvC1UtyVKGx1JBD8YM17NJP25DyNbH+v3QbnUt7P
	 L9vt7dl+Jp3Apw+mCPsVSxWZkFHzdoTpz1eyCRBV1gGEg7dfDb+kFEhi+595vkav+JfXw
	 01uC/OI9lfbTSshDmj2sraC49l+kEYb8azAaNB4WtS76ZGzs0IRComAbWVlRCSvlXsfP8
	 SIQACQ0qMvW+fDng9SjomIjpP59JyxFekB9o7VQ2JcwzAnLQ9urJJMG7PMso370PI8bXB
	 i0hTkimMAA4nicjPgAZnqcE7uTWMvoHpHtnCZayYBhf7Ux2gKjELJOhddilcg+9QXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF8D606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD245T2573061
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=; b=IvlQ4IMvuOu1OIdI
	zuTv0Qcuu+QELZH2VHKhbzpiYqnwrhC5uTeSILEd6Tru5GZGUqj89DaiOFVH5BHh
	0PnIDEUPcnqO7SYKyU14yLaT655bftFI6ZBtWAJyCn94G/wmWqca9ask0JU6C1+G
	6wQv1610knSs1Mk7LH5tNb4wfvohHtCWQJo/Zge3aqsMBPu2YfYOp2ZC8RgIhSE+
	B0Vdel/zUzOrubzfN426XzdMjapNEnYnSHoNTc8UfMMxC81bBPMKH84ZhGtRgWbT
	dsRRK/FZ09/4bPJP3iTjlFUR45eHDmsNXqsOhcVyH9v7mc303rSq6KCOeZ1hy3B4
	1L2eDQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4250b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:42 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso720289a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341562; x=1797946362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=ZrQ4KPzGbP8DdVS+nTIDGmIL9PcXRlnYuY/iZ1XiTQPAIdmnMcYHYRNy+WAWZ04Ecv
         zRgalmh48N6mMEMzAgZsXimqDq4N8cLXFLZP8+bkLg1e3lT7/qP+WeyPCnJv/oCRFcXs
         8ob2jKD4syPLgEME4ECOlYjJ4oDhu0pNilx1ZkJQ2BVzxQusPLNvA3DWC020Eb1vCDGJ
         kKtLcRpQOzgBVCGbHmLTHKzQ+XyQF+d2BPJg5uu/RW5mHdbOIjWnAk2ykn+ISa9PS8fe
         YM3NUSw5yZGTNpZ9zoMfLv8ZIWuPM5FswNnlnwrpFYj3jstzL4EL261C7ZOxXDF+G42U
         tfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341562; x=1797946362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=1MWLoZoJyi5XH6rpY9yxlYErZADWGIEzLe11OYI+KK+mPTaGb1xvLUH+JxezQJIWl0
         Dd09FOmaIiyklSxowg5RZu58pnZ9QNnA/hUgral6ou2ZJoJYGFKPv41vkwqsfxUJki7S
         mwi6QnaXcu3v4U7ypcLjr5ZNRwVky6n/Z4Zmf+jlO+Twhbg+6X+PU849CfCx52JwZmon
         H/JmxMRDzqTAF6y0DdHNLSFldLUr3rTN+aUJPLSmKQRP0rAW8P81LnWMTDeeOhdY5O1c
         dPcNZ6VbzETRSRR+NK5N4rU8fvk235jo1Hia1KVdbPPLb91FnsvVc7a1J1xAMOfQz7/N
         IgKg==
X-Forwarded-Encrypted: i=1; AL+hErHA+7lRyF1BbNNZBp052cOyHyXsV9fdwHUlJ1Piv+IOOlASBdMGBwFmAEQRk8+seZgBjHE6QZEfx2lDSPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpyklREXi2wsV1o5khT80+R96FNJNeSQPnbCYWHqmwnP1nZEI8
	ScOeNu5oKlMABuXxDFsOyGnJqVle6TYjQDsN0K71LEzkOt3Tw3qD0DeEis0OWs3omSEjhkb3z9B
	psDGI4C+D73ISseiZTOdU9GikExh7jsDDVD+Eko2Q0q8He3YW2M6Qw5geTPDj2ka38/g=
X-Gm-Gg: AZFdTZenGeCCN6jlliRuUwbkjXEMe06rPXwwPeIC3m3FtqpxrlGDqGT4E34j43x4jFC
	HwD1mfo1rh9AvG0OSa55O1M3yleJGGlMov5XhSY7sddX7rTM9RhECb7ety+8gqSDohInh17PoMj
	epHUw6skLBHR4NIUz2/I5VrpUdCD+BzFtyRoMmNXs9+Ur4/drkfmDOWmxlOwinnZ3pDsgm22DJ/
	Stlk3FdqYLqz4qhVXzMX7JpUZOCi9RkgXc8EMI6SXxQW5j+6NHgSUytT0jI8jMYG0ppJY3Z0tfw
	5GZnG3+VH/mOP+eFdfUQV0lPBo+Bh8A4uvnoqA4ljaH1fuKqvA4Quo10bgIqpZHHwUxtUlKayFY
	11EvtIGK+hKAOpV6kwynwtnRuNdaNKh0T1OwAiIEl6T1Ccypk7ffyuXG/Qq25FLMfiYkiLHtBLw
	==
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395123b3a.20.1797341561897;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395080b3a.20.1797341561374;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:26 +0530
Subject: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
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
Message-Id: <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1859;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=wTFwTcUK+IwvXfG8tyUXaWN+xRf88eq1CDO8Zyi/dUA=;
 b=s7Sb/3HZs5cnsU5uX0AL/hO0jbOy4Z1GDlP5fGCkTmid0vl5cYn/K5xo0KzReyTEHux43dTCj
 HFbXRCD7p56A9xj2Be74zduREMF6yNaOLyBCSFeB9YpyW95i3l9nBrL
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21417a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jUc4rl4s7cgFpAEksFcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: pcH0rDuxi9qTYCLtszOPRIOE1vW_Ubfa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7PDr0yMZP9N4
 HiiaWrD3T10JG42jqJr1HuhBfaF43KDKA4Gy6vljTHKI+/R7RvKdQBUwDh/6PjYLvdFjfo+dFFP
 PXB5BOQul65RohiBhfMcvTdZbTwHT5aF4xfVyDJXZtrlofg5Bb82HnQB/jXACW6EqQodmmea1ji
 hu9LNZkhJzpTYgE9vpEwFtu5XFL4PJ4Q/9oQ81JD+H60b7ZELizPODYSNWT/kAYWrnpf7NbkbKb
 0NCAUSY437FYyhMs6RrlJakuS6SGbR3coLR9G0BQ0Eo39v1wJU6r99aR3rDXkiIVhHiF6bdU5n+
 2r3o/NiBnKegLQzDx9GGRFI6LuNyph85dblPx98g9ElwvcE/Nh7F2r33bPWPKjxKMXvR2aBI/mj
 kDDnaQHo5h1k4oa909doNQ2WZ0c8vByT4snk3TkkJZ35dGl9VGR2Y5g20oA+hFWLmdLY3qFMqZl
 G++WX0gWJs6TODfFdvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7kKPQVDRovxr
 OrZIONpxQQLHUsugF7tEIZhjMdFqW5ANiqOjsDnP8sYBcRDPX57ANQEYNbJ3G9cxvGcktJtSwXH
 gVjcel9fR1yEoQQqdbPOA9AHT21HhRQ=
X-Proofpoint-GUID: pcH0rDuxi9qTYCLtszOPRIOE1vW_Ubfa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
compatible as standalone and add its GX Malu power-domain ID.

Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 5 ++---
 include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h                  | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6..31294e45dc8b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -23,12 +23,11 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-gxclkctl
+          - qcom,hawi-gxclkctl
           - qcom,kaanapali-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
-          - enum:
-              - qcom,hawi-gxclkctl
-              - qcom,maili-gxclkctl
+          - const: qcom,maili-gxclkctl
           - const: qcom,kaanapali-gxclkctl
 
   power-domains:
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
index f32dade67cf2..1d7de06fa0c5 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
@@ -9,5 +9,6 @@
 /* GX_CLKCTL power domains */
 #define GX_CLKCTL_GX_GDSC				0
 #define GX_CLKCTL_GX_SLICE_GDSC				1
+#define GX_CLKCTL_GX_MALU_GDSC				2
 
 #endif

-- 
2.55.0

