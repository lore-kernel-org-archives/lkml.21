Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139145;
	b=hV1nV88BmXvVByTe4fBrdrSqjsK8IjmfdxiZmVCUWjLOPRCckgSVl9wvVPiZtBezHH1S
	 hcNkBtvsPb+ZgUFVfHk7YUEe6mRQPWQ0j12TZEpMLQn2dMZ/IpUM06E0OxCtirayN0zx3
	 OSulxQ+yP9CJHgJr69a9pZKbJKJKGuGaM42C2p6WP8XQCdQXXXa6+tgkH8sNLvzBNMF3N
	 eOvZfwzN8Sm3GlJX3ys0VRTyokbvKTZ1Pj7g2DKUn5NIrNsPNJp4FfdFVZiCi40Ki/UXS
	 r/aHI34QUvAobPHQMFXteMkkET9bEeMXvzHv7KeFV9HyilcaJSCZfEZrBy/OJvqGVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
	b=TdQOYFHsEeRUIaDe59OfmdTSDIxKKrE27LQdTmOlz0xJO95kOzyTegcRfoYTVm9bUwRy
	 mO4rmtQ8E52+XaEWSJb461fSZlX5VwQPj7hbH8do+uzgztfvET+tzXzrOr6+1DSesuaX1
	 bXDrEINYrLT9Ja+UXfb1O6oHT6U73BpKprtXnJhPeMzkP/SLxRHugEOlLNYPF1PBpVLuJ
	 jGt61j+oKWPulO9eTfThshROvu9L+h7r3DhI3TONTLT0poLhH3sP4ZywfPiYIpqL9IBDr
	 uh9vLF3rXHrPv4ur5R629i9N/NWMoTcMidMMdx9lY2lA9wo19XTDfvRcSAqvnUFirsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBE0CEOi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54737606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54737606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBE0CEOi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wdR1451535
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=; b=l31PINjXrvo+lxQB
	0ouMtVgbZwWMpBSvUPYNyD4w09lNGT4rz/KgRfucXWY7M6CsMTA8W6ZVo/AV1HhV
	HTZ5y0p59VwlPtx78EiHe7TPukmZ5US+x8DZogroV9nQ6EEM9LkkBP1tBoVWYCj+
	6aWFqb66t/iMkv4N0cKfwYIt4Jm77h0LrmH+22DfqH4T6jXm6rtq/RMJGHEllg2o
	qVIn7pjGxMPxx2wDcWsJ9pXI2q2YpBMWVxkY51H+/ZVwIbK16akJlQ0QAZf0HDC1
	GEjYqOEH7u2C9jdA7VEI0qagwB/pABQbTVarX/Vi07xmoiB9wGEDfCrmajCvSOBD
	S5nfNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so7561155eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139144; x=1796743944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=gBE0CEOiGDuCCPiKxByK7GGxuAe/EmUkh0pI89p1eY9GaJ1dIFLpeQX5uljacAMaGV
         88Qu3MlcAduGpe2oUMxdwf9drHUR8/5ravwWok56zMzY0BGhQytJcuT4e6iGi4g4NYzf
         K6kR11R3GnFMMXlJGRbajkh9gqYVaDsXP9h2ID8m5MRj+mcgURXNc0xaI85eUNdocbeV
         UjQP4+LCqnvqJ7W52Q5iq38sQN98EZpOQ3lthqNRfxZIqqw2d+fO8tYGVbRQsjzVZIL2
         hrqjVVjn6mWcJ7J+pZ2NPyG01Der/6ocHwjQeHJo9n6b21m0FlHD3XEdzjQuHeI+aNQX
         JxSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139144; x=1796743944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=ZuPi6JPl+BU9Zuk4DLAkWFyT63M2Y+xWhBfyisVAtAxqtZcj0rZPxyBnt7QlSoYsbh
         T7rT+URZEi7w3hxZUK3i6DxV/zR7DcmEEA5Sac3lGP7G3YKYZMWNxCvlewYy1Otjpe1P
         ThuLrDVz7O83JruYHTuRLUcaUZ393L9ECMifXp44zPTFV4KFAaRIBQBM+uOXW1kkfDn0
         ohvmEKiUnSH90WLfwWBRKMkK5FiUtbA6dMNydAb6iR2I9YqSJMb6GjmLHKsw/8P4Pd64
         241Gu4KgUaTIjwQOpsn6qhQryQwYv3MGqCvwBkLL5cJhz43WYqE5OjyDR9WT9/uCh0FO
         HceQ==
X-Forwarded-Encrypted: i=1; AL+hErFi6y4OzpFyZhElpFKyXgr2t7UNu8u/+hWgLjum7qjoDWTzNSe1K3fLDpHT3UoyFnE1PgexfbmzTpg0OS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z949pJvfgSuqaO6MV2V2bjYLJvB3t0DdkxLDey4ZvMg2308cUpU
	Ma24vf1GO/2iwpzOQBAlTxjZ3+FAVsOm9YqyukZzTjvlZP8d9PMZESqfVBAduuTut9PQ+oA2Cyo
	NFZXFw2zF9rpiQf8i7MoyWetfIE2EUEvtptGxRUDxEMApvU3tgqMG4MX2cAqcbGlflmY=
X-Gm-Gg: AZFdTZc7aKCT8+2KC9HTOdTxdBtp56sPF1wId7bjtIg7LBL81BRh0XwqkWNeXMNXggx
	bk5hRJkLYfI7cl7RolqP7yTRF6CZeGghyq+orypeyVaigW8AQFVs3EIBzETKzBzAkeOuL1RV4Xu
	XSt8pOQC3X1uWca7WloK0yDZnxdDs2LyTykZ3AP1mQf+WQvWSU42V/U7QyrDnhLLcvUhFlg2m/B
	s+EUxSNhDy6nMvqk72b3UyXUwXgthtAG7FJn+su4A5j1tRi28wOg/IXrJqIgoDxhDQ9yZ/VYFfY
	qjdvqyhQgqg2pbx6R1Gs6qBlQf07/0sSbEB3z5EgkQ4DILJMY7oEdWcQgbwNl+ta+2z+xLrlYsJ
	pR4QEZl8nRbTZEmin3rnMrw7nmWM/qrU0fz1XzQWXrk3DAdmNlylGwW7jyM8y/72AEKGlqaFjHP
	ewoJOa
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999034eec.24.1796139143776;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999007eec.24.1796139143166;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:22 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:34 +0530
Subject: [PATCH v5 04/21] arm64: dts: qcom: lemans: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-4-4d22c4b85e30@oss.qualcomm.com>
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
 bh=+VSfsHUa4M+hcSSIPwiIITvqJV3UFKf+ur2cPyenzrQ=;
 b=m7cPA+B7NnIizkphO5MF/S65NvCk/xXxAMaD78FUSDEPcOjF67h0iaXfdPRZs/vuOUDrad9z3
 TWfFw/ivsOGAeJXKoltVc8tvmra0eDzxoMKLXAUX+TlLnfctNMihBBt
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxODEgASeGqKB
 m5vOUJxxFtu+5fwRCOZNl1RWrMM7fRLo6dD5yL5mKQh1YzAmURbgdIMVgcXcABhd6U8/z64uOG7
 Zve7s2/y3PQqTDmNobPyxRlsyrn5WdANh4JTDrastvI7rjphrnL3Qbcxp0Zu7WYwOiXDKVSGt6c
 9scNZRoBgPNXZPe7w6LP7cx1MJeoHg8kY8kclHqaYsrZb/NmzKpe5wy6JFoo4szCRvsL9DL8YvF
 abL319EzY5Soqbib06opSm8PFv3SwlJ3ryCj1BonUaQP2Ugjgc/99PkIDUKl7FFkeZzWJp0qfrt
 FGXJNGnK13aa6sSOMIFp8Bz33oGDre7wyPL60ffstrvWs3AnUHi+btw/qm/jEaqH7L96vwWsEgV
 AT8mWRE7ojF011BhBsFRXOgC5W6dWHXitNIhH6Be+IBLLkE+IIJkGVHCyEfcRQl81LocBMYKoMW
 HvJxqDtOFyAT3DnDLaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxtJXnUU8N2SB
 YLXEaYur3UBbdD/ifFE1WjkQQoK9PifMRyVKVXSStnZ068sUIdyvt1HxS5ZUjPuZZzBNUvY67bx
 D/3XaW93RnBJakVPGpJ8/pRBchkiupo=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee888 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=l7aLko46fz8fKmaV_eoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: jQdrLBQyRcsEVCk0u23fx3yxlYzu4rxt
X-Proofpoint-GUID: jQdrLBQyRcsEVCk0u23fx3yxlYzu4rxt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..18505d60eae5 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -239,6 +239,8 @@ &adreno_smmu {
 		      "gpu_cc_cx_gmu_clk",
 		      "gpu_cc_hub_cx_int_clk",
 		      "gpu_cc_hub_aon_clk";
+	interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 };
 
 &camss {

-- 
2.34.1

