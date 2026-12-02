Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199309;
	b=PV9RB4giEF6NuE2NdJhqMKF1YIVZqcoCPnAr0+wZBE5D6v1b4mS3jx5VXffJptk3zokO
	 nJn7PfKL2VFbzXN4uhk/q2n/ywOeve19LajraRgeAJTXYzSA7DYNOBIGRkj0DVh/aaW8m
	 CRDjyGTd+GezbxcpdNJprgdU8pfoGI1psngkGDRJK7so0w8onyeVzsjwKeyfJykVjUV8a
	 hvbh83vYhzCDgItvh6YBqH907/okLkUaNgvj42pkM6PF5P+cGAPNYf5yDzm/OnB/I6Tpr
	 5Tk/b39Pw3tC/YUomp1NJ7zvLZqI0s1petQUUr1dksFVH8nlW1+J4kEw441xnAKT1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
	b=G6KRBb6mJxVX4WEJoXvGFMkgfcHSWuxmpn0HfQRAv7PT+jW3vatCQqHEaZYmT298NZdt
	 Ak5nKKPIvknkoh/Qre6VGSflXHp7WXjPkwUQWGIvWbSAMp7y6WTOJZGdphTtIe6Bh6ApZ
	 LQzNL5ZBDF5p2/Qg5Thc7lwmJPv33Va3GMd6p2lLl/Eozw8bivAfvVTu3RE8GJuiWYmzP
	 UHBSeb33rgCdp92VLgnHSS6EuS30x1RmT404PL35GzjYYBs4OCFxfZ9rS9SRj5lo1BeH+
	 Jj2KPPrx1zQaFJBwQ7e3rAGDy8UN6nFfZUorCgMIG5/7bSv65y/RZtZz+s3k19lTbBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BD0606A6A4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BD0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2uH854623
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:15:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=73VLbFrFB4O6RDgAH5B6wM
	azlrn+OcvjNvoR+iKCSWw=; b=d6Dyu7ZUR+m/nYgEmDkcK8PtT1SVvK/9MxOUsY
	VHJqzZCizCpzhEaVMLuInLR5ccUnAhiSOZ2cbRQ841Gxo0LSfWLMZjmvzffoiYmn
	LKauu77s1Mji55LZcl2dIs04tLb0HgF+MtteCNbj2lLkcfq+44G5BJ/pCeJ2x4gn
	vCHfR9VUlS5keZ07nQQCpdz7L1LiIP13IC+nDynzx8jmlnE3aWDZEtG4SX0WYhwQ
	BvqQB3LLdRKGTK9ygM8T83xLNs64Gg6H12DY6WkegNcmYvpRNEPxyRChlpMo6U37
	4J77XDeRabtViWzYSHN9VAMEOiGoEnvHpaTxIIOtvDz0ZRgQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyajcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:15:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so4471598eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199308; x=1796804108; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=RU+uvuEqAF0YcmoeKVi3TBQOhxGs2zkuQR5n4Nh8DbtlFN2TIgqmNpicPXgJmf5NgM
         311mQupDq4K4lcoo3DXm3gRQNcNS2f+N6JcKYh5Oku+v8Bq1bADPXr6Pzo60TNni0V8z
         lff6/SXTCQkJx00k4OEsxF6Wux7O4QHPY2GmgwK2dmuasfI0ESC0uuPIlN3Fzlr8YimG
         36gCNerDAgQ1e2hP/+fUUGDmn3zbC/JOMqraIGJ47jB6iuDAzZlE3srSjgvJBP4edjkC
         OROfBryyHdISRlnkZ3wZLLW3jm3sU33WwJacazDSaAqbdOZGIxZ1OXnStr19BSLk6T7v
         FefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199308; x=1796804108;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=OPeBIqMePYSeSapDTrwgHnwsTva03ZSw1pwLxZG5kF3MWeRLTZImEn764sc/Uq46Cr
         znaZLvgDaRyNf+/LW5xW473JzJzo/VbylDojTUwilPFj0ml0YHR2tpDB+twOdQRxXt2x
         4qrCmEgze19rniXKQLG9Svz/XKZeEunWh+omHgCwcQCot4LRpgdimVgk9m8I60PlEtT8
         edztsWZwIn4AfjeEXNBS/ScGE5RHgUZHtwHUJgVNJHjCVUyd3KsLzlts2YAfXPxDhpF3
         OhDmI2oohXoPUEYNMVx/hzjqiSaLvV4hklK3ENn5o43d6Utjj92Zv167lgDjYm2jXmNF
         mPAg==
X-Forwarded-Encrypted: i=1; AL+hErEcGKAfC4itmM9WRQOHZ0gGoKlEpeoEAcs34YnDFgjNFfm3fqJ+MtJSZBuEYFu6/Iv54R4smWSziVG8OVU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9U5Pg4WXkA/LyVX+f1+j3E7J87sUoa+/3jTChVykrTBTJGkbiv
	B+1onBQVKS7i5rc+h/cNwnQj3zO5tE209sJhk1Xi2JuEYRRWOZYBLVTd5nd22FOrvxkNaCpLWZ1
	+WBn4nrdwnRnMHM9Mg7HemK2zQ2d7QdgzbZXUeZJarOZneTMFhufvSoHl9aEOriY61DI=
X-Gm-Gg: AZFdTZcbbsGqVhfS0lPjv0HwRk5yjixj/x0Wc0MtbrXgyJPYBtTh9W9JM3F0/mkfxGE
	1uZ2js+71WQ2v+c7lwD/qv6GVTXRJjorGk3vbT7Xg2TpUxvAhOFUFqq5Vz52VlpHdrMk/jBnSXJ
	8LBj+7VmHo0fVZUisw6EBwJPvgI5Wi3JZINjSPJO9cDTGeJ8hV8eMwQi2TzosNLrCa7wOFYyT1p
	NA2ZPu7s5yL9CRzKUR5u2KMf9LWqqHdYJIZLKxjFwHYhnC0q8CbDr2NfkfRWvAuldalg+Ab7lZ/
	wgbUBtRQ1VenThxL8mZwRv4GBAXMrca/j4HsrbQxI/HCjvVctFw/fA+dnTEwJHHLc778B2kNfQJ
	RLQxRCaYRh+5y4fIT3TzNcFXMk5p3xW3WgCvt7JIyJcmwJCYXLm6yYHzJC+LhbTfV5NnYtYPxmm
	kDrffEGXgnNg==
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36037003c88.4.1796199307735;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036968c88.4.1796199307204;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v2 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 02 Dec 2026 13:44:57 +0530
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIHTD2sC/yXNwQrCMAyA4VcZORvIogzxVcRD22U1snXarEMYe
 3erHr/L/29gklUMLs0GWVY1nVMFHxoId5eioPbVwMRdy9SiP2EZDF9hnnAq46IYxWW04EZNEY8
 kdOaenPgOauSZZdD3b3C9/W3FPyQs3yrs+wff6qksggAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fd38c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=WlcqR77dd5VvDQ4quV0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX3XFPuOlebro1
 VJqMBVAWJCGNehFRlptJsqBuayTJIrpUG01b0oTkIb2lingL0tRpmFqsvSRX0TDLZ0AwtDoiCU+
 fnyV9Z2X1pLv6H1rkP+fSj9B1KDW3kU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX7ukr0eX5SXqJ
 7jpoqHS7DSRi9rNZakKEDzlbykZqnvkIgwVfurBH8tlejBeLLLSPGfS9j6Qdulcgtok32RkUe/b
 rbY+7tejiXBK2BN59+IMyQplWSMeeCKzYtF3nk22zCxVsBtXNLLWx2hs7FuE/0VrPB32qXJg5BP
 0FGiSCGWl7wHCEIxXItWkt7/U1h3+E+m60m4Fgv+AYChy2HrFTEvYuJQFxXyXCEqkdWehY3XVM9
 aBo68xqnW9UDz4pmgxoF/4S3v0WQE4bpqBp6DggRdvEfnlJv4ItpRALueo+srf+v2a5dtZtqnpO
 ko3VqjXfaU4FJ+AkgNaokfp9CQgLURuBK/eQPcJzsZluc7TjhxEssUnGX3Q4jT4/Z4h0s2WEQMt
 y3YecD3A8kRPPQS9MAnVvZj8P4hBDr80GIYkPoVo302Jum8DoZUXYdjK9Gb/jshm2UvH+OZTilj
 Wunh2RcHp/v2TNWT2JQ==
X-Proofpoint-ORIG-GUID: lJ6-R3t_D1ivB45Iz3MPz6VXJydCnFZl
X-Proofpoint-GUID: lJ6-R3t_D1ivB45Iz3MPz6VXJydCnFZl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET 
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (3):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 24 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 2 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

