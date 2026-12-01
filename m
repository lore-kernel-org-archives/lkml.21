Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139209;
	b=bERKGIXDvDf8VyxLkK+MaZNQU6WVqVzV4fT27T/VdUWiO/Wz8bWDeBIFvhcijvfeYo+/
	 krvZz7ytt2B6X/Cvga8Xuirde9ZV/dc/yI/MBFqLVAcpSaqyX5tboEZr6vCkkiec+EjZ7
	 Z4X2wi2GRN9rYvqSVrRn/kPBP1qyVkIfMAZi0tWFbPY9aW7Rv3QZ66D5zyiPT1KJrzFVF
	 cuM1G9L1AODJVq+/fPhRD0RdkYGXhxDsWSV3tAdPeRACVvPJAzLA8IKdZ5iiB+WefzhuC
	 j7IzZPc2o3rs3TvSkwHrr9js78OnWVzl1vHMl3RUUy5kDui/y11BWLs6E6mae1pmcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
	b=qrFcRbLh/+0GXuJwz0aPsytAcI1r927rEYdSSpIFK4g6bJ8ERZPZPMEOEj5f7Ab54xX1
	 2wU+wDU5byFBIf4K8tZ14tCKZtx4vAqCCvbgGtdIq1Pe8h6rxSdjfoZNZ5xKEWZ+R+26t
	 OyUr904n6DgQWqApezPno6Ec8g4cVhJHdB8TqgJXd30AQa8EnbJ5WsQpRthQxwiNVmlYx
	 /pVuiyQCegFc/uiWLI1sevB2CRru/xuUJs/CAVeMVRv5hIYxVoDQIn8E4pj7Kona7JGMi
	 Ow2yI2m8MgVDjXj+N46KGvYUqySnoQWeI5KyR4dGRhPI/Bo4EMVslqXl8K9yx8KaVVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzMphVfP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFB8606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFB8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzMphVfP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jaN1996713
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=nqV06y6CbphY3Nl5
	cwyrD0mhF32cMGVycoR769uM8QwrmEBXcVSuPB29ZfRPG77L9u6nzpVPAelAXGHm
	JRvlNVcf1O4uPMLy+6fIMlnEjRaewHL4SBSelLABBgTY4NQnaKljXnOoySMKjV3I
	DPfXKmzYhG2vX0OlbvA/A9a3otxurKg0DpDdsPCbfhva3e/Svqd2gL/LthPKYkqV
	clsq+vu3kq8oYJVKAcGUlHE/49Y+9JYTpLlthFh+RU+Wrt3+OHhJt13jk/NlOrnb
	OFvf1RC8EZxzsc3NFmanXuc5lDHNrAc8rclEEkKI2lbxJ4AeSEgKmOumqbnAB5y1
	Y8N1ow==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm069-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so7563803eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139207; x=1796744007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=JzMphVfPcREBbPaB+6R+My79NIeIrtRAUEea9xx+kHN/WZSQrSfo2+p2NMtMt0a3c1
         GSabFQ8boEg5q5VUIupYRDt9VbaJid1gzoCdb/CY4YocUAYOPLCkMpjrTzt5aCMmljD3
         BFQByRSf+kuvwRc4OQ37N1IQREYfb8C4f9nofWLZS72Js2gqr6oXg6Sl319RZG3rFqgG
         GiyQV9vWpm9L4DE8mZldvh5BDiwD2PQkwbWcqb86z+Z8gIThyUXOI8tne3TsugtfcIew
         vHmLPxP+LlbTrJbuyDnqLAJTBThk1yH7FX3C/9dQtmjj/6l5yZVgny04A2bWRgiI0oYO
         AUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139207; x=1796744007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=BCc2R47cf4qBlwnLkfAdA61+4zQbIz6TMkGN8CRfMwlTVhpaBvliotna8wyfJ4/tm9
         1MyfDxIZVlXWyH+bn6xsmOAbhF91zKcvyOs37gqr/qktD3Ar4vgzkNDWzJ0dsGEw/wtQ
         Xcg+RST1hSBjEd5g9lzjYCGOmJCh3w8IstTR/lAKJ1MwBumPhwDs4+rPA09mqqFC61Cr
         VrnEo1C/S4Kkl+4WJI10Ew8quxrk3IU3MOcKcMzNeO/ZLG3b7Q1MJwWhGbtwNof+Sf2e
         pPynkODiwwR8aR0ZTP+dP6+dPC6Rv5ddwJStv/+zupsrDcKcw7GlNXKS5t45ZEaiqQAs
         6HGg==
X-Forwarded-Encrypted: i=1; AL+hErFhy+Zz+sVCpmqGcumnr81nZTqMU6Fk2rGbN2diE61BmZXmtZDMLkS/oRvQUw+EbtuvLJ6Q6O5JRIDJi3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mwpIqBIibB5RKwJSTsrYOqRd7Ys4H40ynwn2S8TXZsIsb32K3
	Xm5TTr/yzcFubkKqchv6gIa3MIaj6GkE+olJ/e4SFEHGNEioyg+zOEqb1zBG5pgc6cMD85pnQnh
	1Ky2Jd8t8uv1kghCS29WK1w0tlvtd8LXHPphJvYKpMigFkEJRqOh+bHqwcrP+A8hrhU4=
X-Gm-Gg: AZFdTZfdL0wvUgKTOdTMeGdWWi04HRQG4laCzwRA9DTCRs71e0s7joBGLmMKCxCL6W/
	gGJ7RjUFsL4ZlqMYntJy1pS4idyscKzv/rclwoMMbPSzwsL1CWe6rTsCPJ0mKPa70hVFzwv6w5S
	weNJePRfyNXxN3Otgk3wdEWNt23wrs64pzmLi+AKV96CATbod3lRu74ji8IpLOEKfDAWbec3rBm
	eISUf/3gqgrfhZLWWttD39d7i/z3I1NnEC9fv+QYXcgMJJkex8N9dToHIz8iburBnl9X278rbPz
	x2xn3iBBF6NnP/9Xr/VmssryXuWJqOGJwFKXbORBmTmbAtkrNGManqEmZT/ggClxh5T12FhmL1K
	/fRcGEAku8KIaTakNvbzfSQvoFMnV8D30AEG98feiFLKU6WtRg7HxltCsl6ar8XZiM6BKWOexk2
	he+O18
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810273eec.7.1796139207234;
        Tue, 01 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810245eec.7.1796139206620;
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:43 +0530
Subject: [PATCH v5 13/21] arm64: dts: qcom: sm8550: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-13-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1155;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=fW1xWJ4X6yPDFZqXWkIcoQtyceU7eS8fGCbg0j1UR4A=;
 b=L5SR48oMOnxRA7m5AZLmRPjHjzmQkuwIgKhTP/FAv89zmZ6sLy4qtpbIxfLCyrRm88yY6znkv
 ltopNyadausCKeNwJfGq2eSUA4rltKm4tRZeUBjR6i9loWdinwrAn+H
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8c8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=JoDS-ckYLr40ggPBIxEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3My50BGTIpYQ
 SnTCFP+ryzi5D6l1FqcpUe9C3L7h52jqmzCEkmM3sk+ZISUYlENVgfDAgwUykyUTnsuQNzoYJwi
 yjdpKd+mBOp8U1gL6nYf/XqOLx+r7y0=
X-Proofpoint-GUID: jmAO6jDdpypXHaiPOyqbXAF7Ur6pd_jA
X-Proofpoint-ORIG-GUID: jmAO6jDdpypXHaiPOyqbXAF7Ur6pd_jA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6O/W7XicEVjs
 zeyWWj0lxa3zY+Lso2NotqvdeILjjPAF2xlfPlNpxwft9DMit0e028kaeaPajH//Jajna3WiPag
 UkUISZ6bId545P7HIELozBW4R7KQUzAbQA5i519n8uRxsUm9xzde7otXM0n/wUUp7JKyE20Ugxb
 H2/acBCV260cAeXPy+lPZGpPqemtuieQ1U+RXAVszHB00jw4ZGRiQVKYK22Q3h+ZbUfJ73n1VvG
 UIBjpZkDBWu0clT1OBcy1kJfG4bhNK+RA6ivIy7WVMHtp9M1i+ic8WjmHuLF8OZ1JiUW+G15Hvk
 EDiOLy2iirn5qx0RIkfevpOtCIgaeUidZXXb2oqeDMue8oqKZKSPwqA/fmKhEAqVu3p4kSudU50
 FRSbsaSb+AGjJbtHJ3pfhcM4kEsn0pWWEeqBZAc7R6t8eiTCpT1ockrB92TaRC90bKsXMiVGeOr
 Z9WPfKsR/yHqGvQ9DhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 98deb7198ff8..88175f084598 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3073,6 +3073,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

