Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139215;
	b=xhgsmc+p58P5xQvBBlSVHcfSy5sJxQCHSnwGtcIhiiu6rvQNP/9S4zLdf8DvLafIofTr
	 divoqskaPv87wSxvfrZOgYz6hN/jq3qttwhJMzK8WJ4AquTqTQWN27R6QNUxKj9LZ9vkt
	 RiP3jsVd2rpnEsFXabFELOfCgRl8AhCZvzUOSnHgtzMLEs/cAR5FJzHCoTuwAiH5Mmbu5
	 CtuHAoBry+KqXg+Jl2L3O8oeYrXzU18p2lqzGJi8Wlghb4yBvA+O658B2otbYb6qGE6Oc
	 4LIykZY68KcpSjZFnLZpFPIkm/IsJ/goiFZuEQyscHH8pICTJBggXZZfT6mjGtiiuuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
	b=XAulF0qK3e6/FkzIqu+IvPpAZnqNREleJADd2SyRwcQMo3YaMLDApauQ2wZPONuYTCni
	 CxxYQG5FCoC58G8EyVvgt5PD3Qf/fxb5onsfl9rCnDP8Q0RQQKzeQtBqrEoPm0FUeQjl+
	 jqT2bWMd2HLNgAQj3WHQQFFiGR33Wq+31CvwaU2q2vHQZmsiqtM/YqRJItazTjGyp2T3H
	 O+mxhA3xbTmOFWd7ChweWr9Uq47NSsZjDlEiSRFVFj1H1VZNyNGjohS2yu8Qj44EuoJS/
	 sy70x82AFt7CwGSf4SJ5eLOo9+l6AzR+pacS1iI4RJi37MmnHoSK0ml+9c8nlpCfE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F98606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6smL1079602
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=JzGBAQt+lVFEUzQm
	IocVMNow5W3u+uqFt/KXi9jsRRN2Kw6hRxboZilSoiK+hbEafcu6zqmfU3nzvGei
	M/lFs/ybYG0ILvyaHKY3JOXKpw0lfj+P1wHJ98vhbT3r9Fy1XNWK5S2UCQaFkHlo
	8gsuywozVd+dl5ixxa4bv+bj59sW+spX/j0I670tG1hM+u/sIGJmrnKP8X8KjNnh
	Vk3NPbw2+Gil4LlH3SxZYUmCykUiVLNVZs+tJLB7pjdtssYGxIWQ+wPicybRvR5e
	dwh08q3g0nxbkOWV8C11tMKv3Bo/3dXxx849F8VE/3Idd51HIoH4/DnSNM0gTu5r
	l5MLNQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11284192eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139214; x=1796744014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=FR9dYQvfc3eAFkBa/Lhy7cGJOD4gEMiSb56kFQab7KRUWwhmf8KnesI09AMWuTsxTF
         1K68mSG7QFf+3XeXHzFN7lu65Ils3Wum5THPKVdQy15CJMAPr4i/nNCBkkgZDE0oAFE2
         XH1Z50DKCgyYxovOhtBhK2pxpeDjPxJ5QPAQ8jsMp8a+GuDpIGIwRV7pXSJYhcVPNJMi
         yFYn3hqd7/zXd4UvB0BFrxuOe0VW82drOROAOu6KtAelUzLmHvWVS+XsXZvnEtfv/aCd
         gi5WY0WAxjR+aYbnEX3X5wuSscxec+wf49jOVc6c50GFAQl9lmKfe4zomM/3aPS/FY0V
         YgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139214; x=1796744014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=gmtTq6E1UYaR8Yj9ow/41K6RLx3uQGFIFv4ToseZlp+Yv5CnaOrOiKMF5RAuWdeV48
         DFublmpsg8gDSct1e5y4vZ/Md0R04DfuKaY83YajiRO8w8JT2tB7DSb1iqT35yBsTUlt
         ElXajgMWv1FmPFBOfa9N8JTPbOPiO139ZVYk1fI7tpdF0tM55Hg/1PzIYZXuie6A1AKX
         To/AA9F1FmE4EZonc5As05kE9NaiTMBUtNRuWjbOOVb2mWyoLeoqtSshz8Bj2IGESPI7
         d+FVDx89HloHwweSVe4ssZXveSOdiGrXSLUsTc6+GO+lvbGG4tkcPJn/XxFExyP6N7Ay
         hnvw==
X-Forwarded-Encrypted: i=1; AL+hErHDmeYg1G7MxCbEOVv5egfCNw6Po2Keh5MEIl9zRCRXnOK1LkCidtCDt5EOaX3H/BnjGMeBbGpkEJo9zco=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dQj9UI5DUwsTtTs7wMccKyUf7My8Fxz4s+aT/OltjPjBj1sKi
	tVp0smqlyojLE2Cm3WVDNJWv3g4aBKrAk8qvF0HYaTpj5rxACTLqPkcaBkRyIs4zjdoBqHAPEKh
	j+dYUVGlHhOdSx63EthaZXCuz5f8ERz6GjaRSLA4En3axzYM9pMncwVKABWT414nLuuY=
X-Gm-Gg: AZFdTZfRYFceQ4B+SF33FU78XRNEnZypiNvMxWmZ/d2uwoUECdReuftqKUvS9CtYyQ6
	ozQhutgD8p4oe6hMZZfJ8nLOUGuHn65Gdgm8s6GNxGBD4S9pd+7CssSGvskgdACrRMUIvdAy7Cw
	ABzWvw2KEnv9mxiwFaBXLT92eUuFXvV4806iFe6UDuxH3ybcraPXf6xwVK8IDZuCCahwNQrpE+s
	DSP5xE7lmpM2s3Oxgh0mAA9AmpwaUTAc1+ijNp/sypuZoAI17nOXjk14J8r1AlmtP7MYYX37vZn
	FEueLo7wiM9lTA+nCv+5VR3Vw3nl1/i8bINsZgVZrRF4gTgooK411Q8aK09vlYspNg6rtqML2vi
	XZWzRginl7hnxaWrhlTCe41xaPJHeumwyCuFPSOLX/pTjgEY31Tt5mY+45aWmhhidP+UUB1QA77
	3CG6/d
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176258eec.5.1796139213801;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176208eec.5.1796139213095;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:32 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:44 +0530
Subject: [PATCH v5 14/21] arm64: dts: qcom: sm8650: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-14-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1152;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=sdwPxWmUJeooZGoKjgEuXb+B6GU9FTvyWXYbHS7tH60=;
 b=rqGyDVin80T2xulMuOAKbPyniG19D5NmK7ZO6s/w2Mqum2GMrJl2NdYvdKXzUorApbZa6itVA
 sP2ynNdHDbhDZvbmKPI8SaIHk1J0SftkCDd7fHOUcjTJdHpjAQ17Pjk
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 9uHE68F8R7GKQrpQhLlCiHRTvTOlcMby
X-Proofpoint-GUID: 9uHE68F8R7GKQrpQhLlCiHRTvTOlcMby
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5SvsRy21VjiC
 9AFhxq2YnDOXS4DKTzVy99F//8LMr+GFMi+U81Nd6FBPe1ZIbceRKz9kzX5ITiETopKt9qKQhp1
 /06Psv1TAZCfsiUpsQCOqNgXaGuCMGE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwzSTEYhtMhlr
 HR4yvnaN+CWNDF8HJb8zqrAsX5tDTky/4P2xFLKsR1YyppNSbfdxT7nxEKVPK3D6H9pbTm7FspV
 4COs14uX2LTrOS9WYA2qRAo5oUMC5rfIZl+uqUDyxe0vziQ7DrBmPhZyculCKGv0tRvPC8NRDru
 sz9hHjCkuU6suKd5BwD+6yaeUit1IAs83N3CiAL2VILeIRvufyPXISAU78nVkiA+S+7GU1tG715
 w9M5gDFDcYWKPRInz1XlTU5wwnycqU5W6/3Zhnfs6lmmfX214jxkbrlj6btIqacuDKU73G21Yhs
 eaMfoXbwLbVsJagBpYAnceGi7aKD+7JL0/rVJ07nHT4rgKnHfmqB/6adBRmiTQdZaiC+Vfg2cWS
 /+PVym5lhWwQ6OYS7H+sT5rZaGDr9OPZWLjyZ10nflQgSlnbYRdd46i0wgiMkgGSL3HOnStCVZC
 W0wpYCoiaRoJ7IYPyQw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8ce cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=LWIT_UWqXYlThNCXQxwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 5a030f9646c8..ecd051ecd680 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4413,6 +4413,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

