Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139224;
	b=axsKeuXolj/KSrXycsgff7Vqxxo5m/0fK2Yc7KfEyiGVqrIHBTP7P37hpD6YAVbU8rRc
	 LGeBbClXc9jCRnY4iUIBYK4C3XZuLC26jKKSlBIcMO4XRt5/tuJZbWS0MR7qTggAZieJ2
	 kGBKvdmHI6hI8yNU2wjpcWQuxY2odTQ0FN5QQ8aY0NdiO4rCojtljbNgdH1fdaTHm3vSK
	 u/X5zKJUVc8syBuBQB8lo8o+pPXgzlQCNbPPd+PanA27tKsxKuKucrWdPHhJrE53kutwh
	 ytPIuuJsRngWx2+l4b/tFLdkixK/ZZju6IIWUbdzUVKKJoVkZlfDnGbi0ye2IdcOetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
	b=BVvYL3oCpNsoFc/HblOSX2Z5HimjJJhgxx7XCvuXmvz1gBz7GpdAEhl/vRnkK6DoVVgm
	 45CWUy5nlTkaA9Hvky9eYrlQFo86pvmnCp8Um1MAmqE4jPKgVVI76rBPWJXBIy9T1rgyf
	 8F/6SzPqVBNPPXvaEaNy4G6klR/m4BnVhTKm1uhIjGQs2kkuFhLrJnNRNJN5ZB2YWUNX9
	 hDhM8AO06lMY5chESSC0r1c8fZPHnP+1iAJ0HOQO++y8EMLp6RzbP/ac5U6Jts2KA+I/1
	 Ad4W+Kjy1x3ethuHZBwKs1t2m7m6C0hKcNui/4GVc/rqr2U9xD09K8jYBkFfTZn53aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ED3606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ED3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F789u2749452
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=Me9wcm7zzAFMbV+D
	NRIVpfVx24FEzn9X9Z9VTGXnGG1hZwWm747fqhYwsf6yIiyFmc9z9JDujwSx7fcb
	KwraPvMyZSseNLOX0Qd+Pd69pX9xLncIBr+ZsY/bbrmCg+TbBM0Ocv9SZIeEbRxC
	j+323Zk0tvB5cRd8N/m4sghwD306ylDT0JCJjZ7O+NeYYT7sKqJPBUPkg1+nrFlh
	xpo4WXvv+B3MfmnZiquROvTepcfUj96KjBhsa/tKFy2u51cZBGh0bOlJ1cqAg9jA
	J0pSn92qZ4YmVEY9+wOoMpUcynMdTWKpzBUvyz2ZjCDQeyC2ziyK5SZVC1Lqz8ad
	zpo6sw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33eug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:42 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so15215007eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139221; x=1796744021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=LHkrm0wvf1dV4+ZBblHsYq3s8foJ+WKujHtwrb/0MFfEth2ydIjSkZZ2VHt2LUkFtY
         syCyeqLJJE+icqRjGqpnNkQUMOhuOsWgz//a1llX3GdjpMZmlyzip9hbDWMqFjQIJMvJ
         R+FSFNcT+tpwB2e7GZbyaquHysl4HnOcuy/KUx0D6xcRwYZUskST7G69kpJJnv8hZDb/
         8DcvGprPC+55j9oryPCiBeR4O5sTRW/zCBKKNQLYQXr3VqauZlBFOV5dpFkLxLJe2CUM
         o+mAALz+dKV6pE4FoshfVw0fHrU+ptTwrPt7eRgZJYHsVDZQa2rkaBBFu280tnaC1LMh
         rRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139221; x=1796744021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=WmflzztIQ4Z15dZJub8kwvBuVVCel4p/mqd5A1qxeAJXi7+mWHHrZmb5brcAYxH9VO
         I8t1kON2kPxYfCoVCwDu08PJqZE+9HWdwunCE8PUicxk6Fhte3tbjAm+ILIZXkDS8lhb
         tA6HPKGbz0oqY0NAlLpoPxET0W1aeBW0sf/wkSzweb7t2xgFnFYmqwFqA8TwxhvSluKA
         B4Gg2NMD4B9Kvy4qrUzb9tKZOmada5gMj0YIAtOMvQGyB1OrLYaOxf1M8Y2nuVNITd75
         VLqrEeX7bwX69Swv1E6Bi3Xn0zYrweORIBDKgKo7NWawvq5QZbNm+9sZBQhBjCHUC+ir
         GOZQ==
X-Forwarded-Encrypted: i=1; AL+hErEthdy/+X0wCg0l96/OTitZYyg3saUt9K1d1tdCfq3QBKjkcTLPItjL627YyOyJ8MBsy+2DDoVtarAu87Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FdU6DdZnUIzNB1OVdmtwZUC5AUFco+QsNFl/x6qIkMuLInq3L
	/OzIFIcu9Tr0+hWzXpC51OHR69zi1RHb7u3IBUxtXUAPgIKac/BiD3gXOUOT3dhy4wh7xIVgvc8
	15EtiexgHqUFMpI/lAqUA5yxMiArJ5qr6tSATqO1aJwSrfuqn30kVyfhKOAv3hh51T6I=
X-Gm-Gg: AZFdTZdLnsnuyBUsJjpai7Cb6b0ns8YYXgP1k/cNUOUMJTa+1ERhxxKuCITn+znBaLB
	ARUqBIiepj4f5wqa5yJeTsny1Iw0EVJzicsJlPo8RWHaOoqOyUkB0bTIU5BKMbzyQbTAe6GXPPO
	rpXnbtnCtEcOaYZIseMbDPeGlN01/nB1xloCPwf0t6WeSgimIG/mDz6IXFeTajB/fZag4msilgS
	nD6EfRETSQ3muKRgOBFMN7TdrSd6eb2NDoHg7hJOx/ik+yvvojmVZU+LAHoplX9R47P0dfbsBJr
	m8u7mDjC/PnOp3gBYXLBtGWcZY4M2BBIpfj2oGwRDuv5C//lR6nH0BLPfLrFwDosHHaHK4R6HnE
	QOKa7EQ++wtONubySpgCbYhw+pOLkG8Yq/Gmqsw99Q50FtLpQ4MWjql+lOZiVPnS1dHGPwgOeT+
	92fc9Z
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616270eec.35.1796139221057;
        Tue, 01 Dec 2026 07:33:41 -0800 (PST)
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616174eec.35.1796139219531;
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:45 +0530
Subject: [PATCH v5 15/21] arm64: dts: qcom: hamoa: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-15-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1163;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=VIQW3PJe2+yQkwjAtWtzgm0NEMFUtYJKB2rrTARAoPs=;
 b=8V7hK21Hlp3R6cC4eM/AD8Z5r143tPJSPoht0U5BzCnAUAsYxqL+296H7JvjK1BzKByzS1nKu
 toeGIyr23HUBEhJv/D4XxxmbIG4kJj1ypJQI1P6Z7NGjEwMsewz0PXd
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: YypGnN_pGyw6WQlefHgA4jJmc6EA-Uc4
X-Proofpoint-GUID: YypGnN_pGyw6WQlefHgA4jJmc6EA-Uc4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzqdYD10qOddo
 kIvsqHetzvmig1Bbq7SMdsDBmvrKTqi9tsCrdcs0g9JwIVGGXlMVmJuR+qtPjL1KkWLw6fBGxJo
 dNNz+IEFeTZqGWJwhycO7rR07w370ZaPwowcY2Xia0nJ0ZoTcvM8u5+HF72tZGJhwa3neJbRtRB
 lwNj2UtexMQtC/xTBFlfb6RH2daMbILMxGYriqc3j8MjElTx2sLC7UcyJxjQyXvI9j6cAXzwFfC
 0yeuNbgjdh9CWTysy2BYgVTFePZldo5nkzDnhabckj2TrQC2tKZej0GEouv3BGURVdJjUguPD7R
 lBEwDu0VFAmtT0On4cdgW1DWEivKgwVYnEiiMwjfewhdCKbaiq1dSKZg8UBiekn5RgUw5S24rqZ
 1QOxVbNr9TNN0W780IdvIa3nO9bIbYQNfNXWq5jF+xC1jF6pyx26QEC0cqDTH3kwhBRPYwWOlWO
 MIrtZ7XvIuSbGyFlimQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4usHhvUCiZoz
 2bYmEgKc/Inb39SC7HeZmBJRJhtJwk45KboeJYDmPiZ429UuMWqGW1WUQnMVLh7kBav+xoiGqUl
 XEUbZNwPWFkNP0E5Qrlt+5vq7J3YHE8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8d6 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WAcSZy-hVgrt5OVmuNwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..f5b720d73a4e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -4289,6 +4289,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gem_noc: interconnect@26400000 {

-- 
2.34.1

