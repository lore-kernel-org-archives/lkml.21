Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139173;
	b=yHazoy7f1uxAaDC5q26M0E93k6/TU7qtlYoSNvZ5PRW+VZ+eD7izsSxGz9hIhg5mqB2b
	 cdARNe0qrJv+Tbht995ZsZrgSrLJwWGxcWUrnOvzRqtsWbViHeVqK9OZsArw+oUfNBuU2
	 t5yAtWLxaXeugqIVVjDX5Hjy1RPZQ1fu3hJvPITSgKKWhgqvAnezFSn3sWBpuRqUa+0qA
	 tIm5bzZysdb1YnjBypn7BI3dTthHmY4jLdhrDdKoH2pjdaWFOLurZlNXX49VYcRf1Xtuq
	 ZP2Xt5TwxCuwGPMvosLc+vXPfovdqDxCsJYF+y1LC3ySjIwKgngj+JXtMNp8UbLtDEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
	b=5UI+wlWiT9WzvP4v04d4SZFGhHhiKU5/bqEdbCEhGdhanGJe2uf4HILI1Bk/ftuUEjM7
	 R7kMszPSQwBCohGPeEeYA+Fl3uovA1KqXZ4eaAdZHoSATDpNYQL37LqS8rrhToPlhjVpY
	 Lzr78Kuf9qUzS0rJqRoJOJl6O/SyqdrjJVGmPHMWF3iYyavp+sB9acm/1ovEpS5/VHcCG
	 ipFQhgYjQfsomorpgiwjl3ixFDin8lbVDBnOCgEoheICIsGNtFQAZm3kPb4/AWV2ojfxw
	 AlKTQIvj/VSqnvSzCa/E4iK29v1O1/Fn3IOozLd7K0+AtQrnuB2kAK6woDEYKMNTgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L/2/X+YP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3QdHFvq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC5D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC5D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L/2/X+YP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3QdHFvq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7WEm283864
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=; b=L/2/X+YPD8JJ+o7H
	ueh+KpguQUWn6pykUvkh2bJPC+S3GCaueXsBbiMFnFY3xcMe1+nTRxFj6taRHlyJ
	O9zJMBKHxIeOI1KLrwyK6bgZUpCqh9VSijPhs2gxHaxDtlnwAjwgQ4ctFkTh/NN4
	0x2oAdE9aGF6oTAFZHieVAobm57tItfQN4leOgDmNUK5iChVygOJ3whDDSxMJzZe
	Vt6z1Rw5dca4icmshLAFE/zLYt0bMCCjLW/UMUCe7GjbyWoh+8xe11/moTlK4aVL
	a+jOQ6/yMiFrOys+PFDa4AJ5ch+ad+mhBU1rx8Baw3ktf5qom4kn1PxfoUTyGj4q
	cc211w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1tcy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11283745eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139172; x=1796743972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=V3QdHFvqeJjqiF2gcY3/QFWjRuyLanRE7+bnDm89WMAGtw/o9gLKOubeZP+7aqEJS9
         BU9nxNclL2Bd6iNHK7ks4hQdgDxSruqWgYGYCQAo8i4SWrdugFd3wgRGRztjXPwKfZct
         Rt8dg/DlPjoZdCVGCDJO7qYb9L3fCn+CvCweSQoNWbCJGw4NHdkY2JVSU1qvEqKCGAV8
         6nw0SZrZ88dGDq5fyAuHD7Zwy8+WU/iz5wVA7dJs3bkfVYtm20eMSQLzxTRjfPsoWGVy
         yeVntz8WoYEdcB0YPpCq584Pj0NVuiBm/opAb3WET/tWS4TYbDTNaWazur85RIXQoYOs
         ND6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139172; x=1796743972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=L7xpwczyqndHI0LXFQzjHu8oHeGo9GxUs5aIKs2IXcJngdXR0KbOuTHH2P4hMqV1Tz
         l9sfGqpXiFRi5HxLXVTixrMu4DMPiHmWVCBOtRBZxH7D/O3y8+kuvSA/GhsQxVAKDLAA
         yemdJGIMMkJ0flxO+6FCTxIxFxSLk441ttckGxJR0OJVR2YOLLZCKeEFn/CrHJRgE272
         DQRWdl+2YZNdfokq4idge4d2WWF90bktmcZJQ2MMn7RSmHQILXZWBKXeJH4Rq98+wLwI
         61JyA92XDf7x5oCB3OeLOuqsx1CwUg8FiVFuSvd+GiAbqTZKPgl6tp95vepWnmvPQqAt
         qQvg==
X-Forwarded-Encrypted: i=1; AL+hErGgrO1JcST8Lgk/Gt4YOceNqz4ZAcQzKKJ7kbR+Fru0kHyf4t8AWn/0rbClHySldog558kIjDbIkm1qZO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bbzryNlGP1PUNOeuNrQcL1Sl3S3ZzF/aSjZLWBmA6bkRPJqLe
	9STP8DCvvEbZJYJaJ1O3tLPwcVQryrfsvuxzHoPImmNUEPTNFiFP3KwdLU55WJrjRAlN872E2XL
	ToaD1G3v837IBOSITfj0OtuFLM3mkszp+5n7NlZW6I3dG9DCaDFfQiNnCOY6ZYr220MY=
X-Gm-Gg: AZFdTZc/ald818a+eTJmBIAr+rQmIRk3Z8rdy9AZuA1new3Y3tkEIucV8LdgWwMDjtt
	vgwuIaHhCdEtwWq5VzgqfhygefSOHRb2HjbyWrJxwIrRKgn1a1OfhcB5kpJDWv79CbFavPKjsTO
	hZ8NWhFPfA7Sklcd8e0PdTAlU8OR18Uf+HmxtbQgMVzRoai1oUqppKSHw6YGvimuXjsiZAkmMPB
	+Q8WwOxr54QbSCCa2vvJTvC2DHR0l+YEL6mqpLHbe8mN1BuY/Jzj8uo6/G+1xPKfgYgHpDrgj3O
	YApDnPT9figlzcaF5fBgd0KsREW/3EZVnBytPCyEVKZjkeaUmRPjFugJeKA3BFrBfcZ3jTVplAe
	C+fLFNDBzcqZrWcOOAAO7PtKbQXFabWUblV1KO0WfizQAMKWS2eZu5lpO/VeskPSZTS7zjFl6pE
	AgXXtC
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595217eec.9.1796139171518;
        Tue, 01 Dec 2026 07:32:51 -0800 (PST)
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595196eec.9.1796139170826;
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:38 +0530
Subject: [PATCH v5 08/21] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-8-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=GbBlFzcl0RbfTAgNexak/oyEDWu/ctyD5mqyQhwg3ko=;
 b=3RahCnBuYdgIbUKldEJGWwnWw7cHX+uTO5SHJSGNXbji+LTYjwAgO8ZsOfAtdzaKInyKP9C3w
 kF0XTfI3zaqBL62tl1ffzD9GnllOL6RyTNacA6EMtrOXfA9nAwqaE/s
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 6j2ynBgMw6RFKvkqPi0O3VCoPA-mYGT7
X-Proofpoint-GUID: 6j2ynBgMw6RFKvkqPi0O3VCoPA-mYGT7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX99z1rS9V2ctc
 8ed+h8zerXwQ7TAWbFpteA3vZog+BoJdXzTzlcb+aoO4gOj8vqUhGOQVql+brEEHR6+SqrzrVUA
 ypaik/LW6XoV1/29ef6S59fiYBRqNHzTiAMyLhW+OsX2Rt2BBscOmTx2BEB08HqHj1HGU+y6y0l
 4fT6ogdjc8oiCexOCBaVEC/3lsouFJV9/F7aKS0Mnf4VXCWXvgCaZ7YpX+KOwnQIw7iMXci6b+j
 SItnYUJnqlJCLL2L1avMzrEHND+LwBNZQF49Bu/pwHhI5QQ1ta50F03EmgtUz1cv3Md6d+9i4Mn
 Nk6z2VlsDIsGhBLDw+CNrQ/Pxw0vgAuGEY6rKGaT7fZ+zPFyz1U3L9+EhYYFdXf137w0kFBYTKS
 tteAILlyh8o8UdDDI2XmXtVW7y9deWdT99aeJ25fZq+xPcSZNKOSE15c5yYsrrcOWFFU0BdW8JJ
 aXHePSJo3+PQ7V38j3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7qfGUPBTIqcm
 w8GaVPTrZ3dNqg2CYzjbQV58IGq/PiewM+jctznyUK4V7Qb627WevOb0/6OGmjJA0FgdKQqiTim
 wmkXnRZZ9LoSZQrrlg03W/NcEfn9fjs=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee8a4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IeQ55TmpMpvzCWFLjAoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..3a368ef7c22a 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -3089,6 +3089,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		slpi: remoteproc@5c00000 {

-- 
2.34.1

