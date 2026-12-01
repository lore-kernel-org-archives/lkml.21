Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139154;
	b=1bFQgorNOf//frKhNL2PmjsdmlAzd8gteg5N+2mk+aRwgyyndGtJY98uGm05oBy1/zJE
	 hdbP9DJwWM08VvBe9odESSFwHsxHTxISVnVNdwxFsznqezzYnAKRnptPdaKtVdY9ILTFU
	 //oxyRfRK7KbQLrHZ813Tc1giFbhCodB7Cd1Q4F3qt6rGRbEFfBAiFkHmTU4mi0nFvcBA
	 n61bchfE0a5sYgd6O8/oORNt7KK1YL6WgQsv7QuAmbdGeyINsd2G4LgB+vjcUs/l37Ybf
	 1LmkgbJWQUTds+JvEW5A9KRuqdnU9ZTC5g4NF3a6bt5lEWSM1en7fE3YqO4Z+8/H8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
	b=OhhT00Z3jW+7kvREgE3+74s8bE8X1OON8roRNhCwj3LynNOHDUhRjJt1K/FWFQZzuivt
	 ITtiiOXalvS976/DL4rnDswDqOCSrR2gepWHz7o8gNh2pMMSZkuDEZ0u5H1EHOqcTir0q
	 LE/DbYq6lAQ8ahGFfjAEnj+0eSEqmmQCRL8S6mHltar5gdNPyUb/2WrKdIBzDFfl0OHRY
	 5NEGLDNOmD/H/QPXS53I3rFAFVLyXBTLq/qucnyhDPVGJELd6a2Wx+AFrSp4B9jHmAY3i
	 jesyKpWvmpRRhBm1TMcBHqj4YGmaPnvoAmGGVuyTaPsGq2Gz5VxX7BVj5xvVZS4Donw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6806F606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6806F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mZY1575219
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=mKQFD6EePPC5QlTp
	q/+pbTkYUpeJs+Gn5bsybVtehiYVTj+Bxx3c94qrf7o7t0b+MOM5FRP86WAe0k8h
	wykIy3qkFhVTvhJ70eQ/XslZ9Awj14qB7h4jUwoUU/dmNsGU8Olxs95GzezuNOlP
	X0lhiDzbPOUCzw0tixDEBYQE0FKjX/NMfeLmPSTP4Ze5DushjPWVpYRkLOBCiPxH
	gwMYVPipJxTNJXtNttxmtbaYLaWXq6QqJFIusXNQZQf6B1om6Vsp3yeqx51vcLHN
	AdsrqlmvMMfS8RdAlsOgzf+FA+57am0erDaJNCsnjmcQQD0/JWN+aC/CUezgjIG7
	JlMn4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2242e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12916272eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139152; x=1796743952; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=KTpTEitDREzwrbuAXZeQlFDQEoLU/8XpwRssgANMndB7JT7w41BpqlAlPle8RyDpGH
         zD9Hbuir3DJsj7Gir5fG3ejhlzwg4UwhLOv9Mc6lHUR2RIlLMUnrG3IXOizfggrJNOA4
         UVjSIL329W5QUu1EMJM06qozwJdYzieHxqKJMMHSw41eDL7K3DftIdQTepe+Soq8tzLp
         YCM2HiLH7e4rXKk5+5cwdj/+K645avgyYrutZqw9s6ejdMHE5EgDi8ILHt357lXB6whj
         tml0d1yqXOmNzGIOMBMfoPUGgALnpoBz+9o9KiwhjHCnpvk7H9O0VNSo5lkc/lOYiFM+
         1GlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139152; x=1796743952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=JyaCTaXFOaCuZwl2fSUHFmgYFp1PbkcQEhvYHF2CngvLfLGly/oQy5aJrBy9wgWZO6
         ZCHwyEQYwzDRTPbAJkb/F7h+q4ZEcETfrpVVVydnfOX27BHYvRuJQDV55vFqVb5uklom
         h6pxAG5cPUwF0rV+Xj1dDKGL+J0VuiJYmTfBk03E9/l7mu+KrkBWL+T2uN6K4bGagYYn
         aEypCDVMLhQQx/fHdsUBkD/Z7wyGiir4smBZRrLKMfx3m56/WoxUKDZh0lys3EwMjUPH
         x7ixBX7Wy1Ka4f9AU1hDvMDAI6ZxvFHoARkK/DZjRVEV/+KFgUuBGD5Pe93DJiDNML8p
         lUVw==
X-Forwarded-Encrypted: i=1; AL+hErHE+d0Gtojm93fc9W1T15v1EtHovYqh6Jk/+duscyD/eFUKJrkHdFy3RZolCs73IspbAdR0l9IEVdp/M1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JrGYgMQMi+sAhKcUJjZReCofTEOQPP8C/QP8O83t1OA+QApsO
	9TbpqtLY2AZv3Fk1+es1Hw/PsB1dUV6kPcYRbXGk3abGiR5JFmHWBnEmzZmJi1j3ky3AMO8MNd7
	ulxKIT0bNHNuMrltdOgGwneUauUx+2Pr5y5knMumKmm+kZCwG/QK37zH0ZxFG1kJyApw=
X-Gm-Gg: AZFdTZeN70adfi4X1SEzAD5LtazAdqpHwWtm51wPJeUUR3bh6ZHobKv+2Kt8wJRJh26
	GbfhyZ2Qq0IUD3r+zf/s3IVncdNlor4f64g5PlPQ2c5+tY3f3IOR0D4BVkV1YL0e5Lnlwuyvka/
	/YK8g+iupIreFDM9ZRVoj4OoZY1o8CmmWgk1VSIakDACYn8RtVksTOBpcVsWf4xO21cxHYe4j4N
	k5ArSh1gMd0l1hwj5wXC1enjLR9kbPDbZAb7zfJMINdkVG+iJJV5k8Z+ZcTT9e5ecbonbNUIJsy
	6BY0rZb4c8diyd/pueJ9YMFia7rWtmIlt/Q+BduDxEJYG4kzs7REb+5AHMS1I837OY4XLZnv4x2
	8BK2iNzEAGBl6YKiJ4r87j/hS4rX2mtncvpPRzWIDvWvfuEHyrKzH0sNnMOz6Yw5Tc+Oi/zPtTc
	frnKUC
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678676eec.11.1796139151601;
        Tue, 01 Dec 2026 07:32:31 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678607eec.11.1796139150561;
        Tue, 01 Dec 2026 07:32:30 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:29 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:35 +0530
Subject: [PATCH v5 05/21] arm64: dts: qcom: monaco: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-5-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1132;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=3LI0tNgS2HRpXGaYqI5/XtulUI7reck8jxOfAKcEdvQ=;
 b=f1URGPe/tAeEPTHFg6VqR3DofIYe/YR7Iql7n9xKYVLAi4odHfDFu7WYEK/K5KSQ4QMK+jxAI
 yeK3gA1rMIXB5Oa5Ro6F1clMdPsaCT+oV1OLAdKpSYJoWj/ssTgELpa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee891 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EzTgQT2ADBj4VUy-sZYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Sc7E2f4xJ_QuArS4kv8RKoiXzMgeXsgy
X-Proofpoint-ORIG-GUID: Sc7E2f4xJ_QuArS4kv8RKoiXzMgeXsgy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0VuDapfwszTU
 U+WWgbz0k/NNVEuK4LDjpDaTjD1njclGyVAjQCnNdZ3yQ2ztDaw/Th3QXCHke/BuOZiMDvwGSwz
 nskrxYkvdsx/qWTlsFlz/LkfRWrP9rc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0AHMwNn7280f
 Ri0Y7acGCg+2zumSd9igCs14zdl2DeS41B9d/JiZLlTg0/bXmdZk/Ejs7uhyCq5AeE+5ye7Z/ut
 0H0TaF6H3+B9hO+x14RoVSpOXcGnzb6ZJrffmymo1sJOkjego6OrgOt7PCXmAl99H1SVbuW+ROs
 tJfYt57vtLEhXI/7M3YS/MMH5oFq8gUBLrqD4PhsjEBJSvcE9FC9D+OimqHGkIIpitx+iMcDT1d
 cGlBKwvHh2l/k6ranvuhU96VWCIzZHdKq6ZoXvXsn5lehwqUj/3PjJAH46onvsnuWIIGZXyqVex
 0chjkWFBk/75TWbsFhYvN5gfeAYgWVfcBnymVRpR/ThRz4mC6Ljv1m54t90DOaAYtTFBaeuTgkC
 Lammj0oQtM2aghChf1x0jkS0MgAHFJbcZEl1GyU1H1SufsU7V/jpl9ruzABxz8nrt3XOmLGzZ2f
 ycQnm/NCDuyT+Cup88g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 3541313a79bf..13214aa77279 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -5113,6 +5113,8 @@ adreno_smmu: iommu@3da0000 {
 				      "gpu_cc_hub_aon_clk";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		pmu@9091000 {

-- 
2.34.1

