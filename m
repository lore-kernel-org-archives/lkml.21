Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599355;
	b=14WuvKd5piewr01/2SM+JKOZecyGjtbmxqiAND/wjqDDliw8GqUxP54Q/TtHMMdnICH6
	 UL072ilv3uv0GoLkC9DDXM03bEOolbbguU8sCQ+5JgK2d3c6rI0UDTE+lvNeq2WKUagrB
	 KirT7gjDSEXTAjzLvZAXNdHeA0VVSxuXOw4bTCJyLagZZhgCb9ZxaOn6kARMNFJLwzSaQ
	 /0i/yKi3E6l7jOln2t7uc6vKEfjc2mu1imck7UKw6xVqMm8mwaUOLE4fmjgpTFn9WMvTs
	 8CBqRaT0WdPktH/pGiafWAdwdVCLpSEdRWroo4QyEByZ/VEMeoymyiH63AiskjbN9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
	b=kBGp+5foLbzBFbUjC7OhcgahxSROho/1XSRQ81BV8gSHy27Ee8GCT3qWZqR9AbRwLG0V
	 WH4DqvxqpokhnalsxvH3YGl3aG/4ZrKGrAMkT4ti6D+uRz1QFd+AuVWlHrV0IqxFfF9zq
	 WmyP4pHWcGQZw6ju97wBTSaKadxVu9EUAyV8Cns44sAZLPLVnsE1oHvER2fFGi+Rf5Cgf
	 +bYyLutiSfuPuqqoVUf/pf7t7lmRHUhGbaX8G1vDiO7ucbwmhTuDpo+Nmn6UOgrWxYGvb
	 +zbzh71kRYksVhJgzYkTbA0TcrnZixvCm9v3aPiCQ9R/SBSV0LLh/znc3FjxUBNijTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VWOA/8bi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHm720ET;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144E0606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144E0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWOA/8bi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHm720ET
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrnL2075049
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=VWOA/8biRCLF2Y3p
	j3+k9A+S5OmST6BJOUVPA+Y+BoCrNEixePsp0iAwRWKdi7un+XsGc4Qx4WIliaV8
	OOFuJhTu04j/jOWuBYsKb0WXqCSi0U/urs1V72jKALAZs1KlaUI4Jz+uzuwO/8m5
	Nvsz6rhM794QEOq+0QIT4Q/k0OKJ3YaW7vGoRWY/LwMgzJd0ZiS4p2cGPsR8vtQC
	zw2G0b1l9LUCPq1DHmydQEZ4XNQH9klu5zs3VwmytKh5tOdgjYbDimJ43XrlDUt9
	CBQt4LA5nrLEtAH4dtFB3LW1pww+VFOcxpVLYW39J6c4Fji3A4uOQRpyV1qWnjaZ
	MEtbuw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5afwv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2283d705fso467943b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599351; x=1798204151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=JHm720ETN6Klis5Pbl4BRqOujzvrC3emEqNhYtvpISOc2uroyljHSE+ziCcKE6/RL9
         DtPzb2cbqmZYu6gcovhluWmPDfU9HGYb5ceZg7D7ILCiEs2alhPke7f9rFrJA5u7CgnC
         XtE9aM7e8bXyy9fcrwHhiINQY9PN314aevnGGbLyVNOHZBhZYQ5QbGQOAffg/zMmNxK9
         ZzfKaryNjqilLN+ic+wQY3h8nebbJbRZwdPcFV5a8drwFhynZsC8PevXkdT7TctctTPS
         hWwvVUOu3LolomGLOA0hVT0pbR8OHnFI5Q+rpIzW/VM7CrNFU8gsW+fFEg1MxIif6vd/
         mGFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599351; x=1798204151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=a26T38FidYAX8I+h7c0dg8BMA/d+rQyCCzVoBsU80HxuYhmJwvZKCiMNeuGoUL0CcR
         Lv7E2D+R/z8kHr/nGe6M6dfBZ6q5OSByDx0zVGBtkXc4YbsidvqPvNkz1Ursio4WWABs
         M1215AtqUGzfD+fREAUPx6Gtj6hSSSu322qODli83GqbATzPP323qq3SBA4zPSsIFBNr
         uRrjdymtyEtDhm49ea9920Hd/8n1SItbZb6q1ug8NTWZXfALPNMzQkFtgGk1g9Zl2Ylx
         dlvzX2xT14sOKGIQsLlo/betvvk7IBXAZrG5kYwSsVHCHqGwucUzAKZiCc+b9VrL/Srd
         PBoA==
X-Forwarded-Encrypted: i=1; AL+hErGF1oaO5F5nOaxUvOejqhEozQsAsaWGW+WRxCAQNNGU/yo2uKyAyuzmB2Yc6ievp1uKQpxNNR4jVoB4YFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYPGw1895MDYTpCOxM66qYv8IuoZfI0LdGSItCI3xYZxFhzJui
	iuFrYh5fBuPSzq7MkqPI8oLHMVXi2j6gm9atCxtMcsl2EkTUyzz9kIcHsQ2bR3+pLCuBMkWGQp8
	wjdSC0yqxDDJgiH2EzTIsXSiZXHIueexI1B/7GagkB5zg14PaPn9+iZ/YtTXBRtCTPCs=
X-Gm-Gg: AZFdTZcR35k7IyG//b3jPd8uwYhyGW5eU48YvPj+nsi98zP+992ZT4PVhrsjFJ/OiQu
	vDlbW8lc9i3CUR/Teiwidj1WwPrzsitiPexUunsDAmx96u7tDiFn5iuCjaD+KDPgcAT+ho92nJO
	UmTOHJL8Hy+hOcmjJznQNLKO7kCBXlnkbl2yRrYWuZ8y7YW6ABJRAiMv6RuDIWRPLedtyYyOCIJ
	DsAMIfSBhCQzTyJGbivdpmWmG/Yf9MYhP5ymcCItEcnOX2BYQNMozbJE1uriPqJxOLK8LCPL8Sr
	pnC7qQmgnYBiTPtUXRqGzMrZ8a+kEZtDPckQ26JZYUPo7vc9/y9MCuX0PA2fcTEirR2j7PGNlYg
	Ktc9xVGEFWGkuVRAnbavHbI7XH0/WtrXPJWSUX/GbT8EINvnk2lCKHBtFnzgGL6ucVyF+pHU6Md
	hTam9FADNxeBY=
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462242b3a.18.1797599351493;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462206b3a.18.1797599351001;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:34 +0530
Subject: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=ZC5xuc2ElsKhKXm41ptB/+JUbS71ki4ZN4lrAVwq7mvOGWBL8REqb7u5vcdPGot72Mec0A9VX
 OmbKwG3QaWRANdunFvW7WF9w3//U8StrBMYcjKUyA+RaitQwEEkdhhk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX84pl4cOEA766
 SUedH3n+mU9ciiaTXUzl0nadj+656nQ7aS0Sw0TIEjhmL8iX2PQrkZGa8b6PfNqm5GT4T/dAdYG
 3ztbzidRAIGynb7VQSKn++sXLkToN+mV/HkGzID7HqSbVIbCxJ4yJNTSYOpVuUAUyY5Gh2VnBR6
 V+nOihPWZkUvckmXno2U8mrr8nG97DYpnhbwdBi8b7BzdiLGVrYO4YcYoJCIyU75BFRF5xC6Vhj
 nbZIl7bI2Y7bIL9CniCq+9Q1x3WsbUBI+5EVr85hEGeTfuOQwWcIP23uEJqqAbSOdVeP5eObm+v
 g8104jwUybubtjKWrxqyerfwUpMkD3Lqc/PlR5tcfaASa6AwaLWpIB3Kth2t/2FYCWEgozo1s2f
 TtNOT7r6epHwQzu9uLNZRdRyt8ffzxazYvFqMN5oANkFNc8YlgmidUDUlNSf7CEpNcyjoN2brQI
 JaY+cFdZKL8c++BLC9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXyb/8pEnUibWg
 0WM39gwxBMnjxVh3u+czte4qpKfFh8LMtKgyQ3X5dPHfN6OjJooKZu+p1oEfLV/epMssKAmunDg
 MKuWI/inhO/EC3IZn6/yy/KMroQUusw=
X-Proofpoint-ORIG-GUID: 2aXY4oVXj19rUuyMqS37Od6XphWaYyt0
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253078 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 2aXY4oVXj19rUuyMqS37Od6XphWaYyt0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

