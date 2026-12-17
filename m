Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508074;
	b=BZ76eWvU4n6w9MRMPJ+R8bug4vadtBVIu8XqplEzfe6fVuKd8BcrHTv7/1h+3DWf6WD0
	 8fuNfv/7qZqIHxM7DFJ/pzAt6dSIAxL3FSH7HlVsa7A05Hnrgf8XJHZaHN6KkXTLr/Ftx
	 0DZJkmS6O0QtNfmUZVIcYxxyFlE1x+1pshDriH7l7XDo5w9X3VB5UuE63+XyEbihC+uqD
	 Owpmj7GNnlhyRXdLOJ9idQy4lXSyHP0Gsl4fNPd1DxynSwZuSepJvwdXV5+wB6Oke48AI
	 c0qtzrCxfpgx8Vl1mvCOIJtMqGv//b79Q67k7YnK3NSMdVhqP1rwM0z2vBaANztdgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
	b=y9m9c8jxYsACK+XIXh/DgPIIZCiMvxC1dvyOO4gpw5Pr9ltmkU7p4cZVNZolaJYkWahh
	 nuSz8lsvXOzi0vBDUMHSZVS65q4KOjUulBH7+5VzAXOepfy90ML5vogfndLWdc8XDt4K0
	 6C9DwmwelQ0KFRtn4mzHkNomAn4u8YSgqoei5BItwL/DEWfuY0XYYX6irrl04tavf8QJ7
	 sf6+/NvgFYB3JnoLM1255RXExweyaqJy9l7P0WkecpwG0d79y0y+CPFo3/KaGGYJoGN+q
	 lSR+S9U32zsivbqJuBpvKmd7DO3QymTJMeArqYuDGscrcItMbnCVYCHt0+lhjqRb92Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED15D606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED15D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQiNZ2376336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R22OGf6umTMSCYiXJHi2bf
	/6HYnNpiNNc/R1ZEdLlL0=; b=bgCo2XmqF5IKNg0G1fgZ95E8C5qeW4LchrGiSN
	9oxo0P0GfeiCGANIj97KYEjXtueYd8Gxfvt0bxCslOdxk8d1a/hv8jlCj3tmftDA
	SNaBbwwz+Tx9A4+cUOgLB9ziHk2NwvfAvOL1dEk1lzctuX8T3K/+t7BxwVOBMWJ8
	oZGYWVzM/9XbmF5JwiP2R5YCH6rV6WdsU7u3HeRPbOPaI8A9M0PEEGsaNS4dwhVh
	BuuUgHnmilxXWjIViM0kdHoWXaYmJxx7BcdKyU0rrZsO6l+OmSVpsI+vQEDcLaDy
	3s5pAkscKJMBzcCnacRIZK3oDySXfP5t4SrOmVOkPmmAgRRA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjepy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so7023875ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508072; x=1798112872; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=BDJGXxH1vNTuLNE6GVz/fijjGjqScTJ76+EIHPbTzWWPMsvWl1WrProoCl1z3dnipg
         7VusWUNpzNMbHiGX5mrHIuCqykrCbsmiRmwLQDM/gVIw1zlRS4sjrq36MyKy2JdThzAI
         cnaxp/hLRfj+KBKv9x0iAxHvuA7K9CcC27493x8dmrRX8ZjUkdrmoAFxbjfES+DVAp51
         VVocmQLeJZxi86z8YTG4YFWeKzdsb1/uVxfRVIZp7o4AlMPj08JNQX3ONz5VE1WUPOcB
         mf8GoCgRAq4LUH9efgnHGaFjAUUDXVNFZvpJOu1DXNFVNhjHwhBWi43cTFRsJ+Qy210Z
         UCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508072; x=1798112872;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=IeJPTXCqh6n4jhng/TUipQ5o4yBB62vBVgrqwOHKVUeq4ztg73SIePwS82+9ntdocI
         NU4zGZ4RjNyqAYjjwDWbpbUtz9b7GdNy8sPgWvFMkDgz3TJZJ/EeikzENjvPaX9LRcVP
         iAyuTSXV2Ec/aRtTx9g1i11mrGvXyS5XNn7vcuVyCvV+gweUDFgK//tuz/iz0j5gK0Pa
         w42HGzfHuLQS4tmPf00oGNyzrg+alIQKsQhZ1gWwkEIBEXjStPKfZIV0o/+fDQcuLLGO
         ihnqZ+GUtELqgV0wfPEUdyusBxgRHhGOl3IWk1xFOTciJnTXTDNnii7U4sntPcZS7z59
         KkrQ==
X-Forwarded-Encrypted: i=1; AL+hErHtJj2eaItxneq2HjUleSnuxA3giYZ3saKKnMKvFg1wba+61FNnX3Nrcty/8uE4xFdQ2NBSPYtYAuMIIBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzcZ+gWvhPvA3Ywn55Kq7hsQobVKLXFL1oegZzVZWAdCH3xSwl
	9nY5GCJXphER0TVUlySJav7SmVUJsCRLLYwaCyz0Ou0uICOshdRq4eCCQoyZN32VyE1IvbWtJAK
	xECn9RvCA/DwPHCVUynGX3accz/XoZw9/J+SJKLeKi0jDVp7kzM3DSFQEuV9xLPC4qE4=
X-Gm-Gg: AZFdTZdtT4lkANbUJ/tG7WMQaScG3OMmgjyL5+6jhAr/+qorwGMkEutDV4FdZRB4PkQ
	StGe4qbZD7r8rXvw8JW4IHyaTwFovucVo6/pq3x/DZxsWwit6dSUqZTT8Ds8wEG8siMNNdyleZ0
	ahbasVYUDS4qNZ9475Z4roKVJh7hF+ok0TXr7nIRakJcXswukjuTE3S/DKimXHs8bzWrNwkadIS
	ugsvSBRdALxBcgSPu/3fePVzxVTJLkRzHdVTs8aj0Vn05ZHsIkv4HEpD0dPFiCGuYmF50Q1j4BZ
	W2NI0tPehQjUbqSnC9vcwWsEMxYLCakxoNNc/RGynkgw4npKGQtVkZKeFO/uXCPBe8Aqv3xTOMN
	59t7PwROauC6n12+BzkOs62pthMIABNUR0WCBeIbFlLBLlsWGWQw4IoBh7WMk9BmZULR7arjdwd
	vilHV/l+Hn/+9Wp94paKjq
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092247a91.58.1797508072388;
        Thu, 17 Dec 2026 03:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092231a91.58.1797508071888;
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm16247391a91.13.2026.12.17.03.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:17:44 +0530
Subject: [PATCH v2] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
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
Message-Id: <20261217-ufs-mcq-msi-sm8750-kaanapali-v2-1-3c3c2c46156c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAN/LI2sC/42NQQ6CMBBFr0K6dgitUsCV9zAsamll1FLoANEQ7
 m7BC7j5yUt+3lsYmYCG2DlZWDAzEvougjgkTLequxvAJjITmZBc8AImS+D0AI4QyJVFnsFTqU7
 16oVwFMLkTSkbyS2Lij4Yi+9df61/TNPtYfS4ObdHizT68Nn7M99+f6ZmDhyKzGb6VFmZ6+rii
 dJhUi/tnUvjsHpd1y+Z14Qv4QAAAA==
X-Change-ID: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1697;
 i=giri.goriparthi@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pl0xFFsViE+IYdfePL57Ftm2x9yZw5wiF3LBOLEkK3I=;
 b=owGbwMvMwCVWK/tGvsrB6SzjabUkhmzl04+XsrsmzsjgPnTvwUKngm37TOw2WZ7/fXVh+cTH6
 Zln3s7l6ShlYRDjYpAVU2TJXbrpnemBjLxdN/2YYeawMoEMYeDiFICJ3HvF8N8nX6W/MULpT0Lz
 tcMzdA4vPZOn1c9Teed+aVlo/XOrVXaMDCvKn8bMfcDWGHdjVvD+Z6rnDr3WdJ/g/+vXBjfJg6l
 8i7kB
X-Developer-Key: i=giri.goriparthi@oss.qualcomm.com; a=openpgp;
 fpr=6DA5B2EE35C0686EBAD94E037D1DEC1F7A4042CD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXwbEut/bPGMBw
 qF+AjN27Vi41U+RyeRZ6dkOL7kVQ6iCIPzcBcRFXDPUzQmuJukhKgaAl+RY2WHQhvqTHkgTs1Su
 49qkWXY1gHU9qRcIHN5bqa5iHoranfk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX807AVy5KbBe2
 L8Vccs2+senrbJdHpj6VaASxyhjczFICjWne06haz8o4PYUbx+pVPr4Vs8GJiXdNMmreZFhFSuC
 modmf6m7zeMIH3zlmK+Anw0dhZ9zbbrIy7UeP19SDzFML84MbgxnC/AEY7HGPdZPrJVU9pJTKCD
 23Vv0f9A+KZNXV9lgDgsNrCjbWYupMIst7CIo7D83UeT8j/aWsRU7w9CjcaLel2m65ql7P5j3d5
 zzJaiuuR1qWvNA3Bu3BZMlHcm6SzNeJAGbZprod3KRnQiaerZsUrw60QBpKZ4qpWh/Q1iyvIiuv
 6NeLinaPU3uWfE4j946s14q16MM8omxa2yC8/LNlAOPDsz3Za9qtHGuvSIQhUhcv8wN3lzOGwpR
 FGWKBswUffl0CNW6Q9B4E4u/E5GZkinviQJQyTqHwUrYyA6LH6xjI1Lc1+ikz9QAtBHWP+4VNcQ
 URmGYXjO3tWAniQU4Yg==
X-Proofpoint-ORIG-GUID: FHB6dqpfLLu8ZjL8sWH0uRC91LlrzSP3
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23cbe9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=4Ipm73td55vxhAJ57gcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: FHB6dqpfLLu8ZjL8sWH0uRC91LlrzSP3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

Add the Multi-Circular Queue (MCQ) register region and MSI parent
configuration to the UFS host controller node on the SM8750 platform.

The UFS controller on SM8750 supports MCQ mode which requires a second
register region in addition to the standard UFSHC registers.

Additionally, wire up the GIC ITS as the MSI parent for the UFS
controller, enabling MSI-based interrupt delivery for improved performance
over legacy level-triggered interrupts.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..beb526055824 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6130,7 +6130,10 @@ ufs_mem_phy: phy@1d80000 {
 
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,sm8750-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -6168,6 +6171,7 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			iommus = <&apps_smmu 0x60 0>;
 			dma-coherent;
+			msi-parent = <&gic_its 0x60>;
 
 			lanes-per-direction = <2>;
 

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

