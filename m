Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528089;
	b=SIBEYx+W9WHg6pgk7g7phhKNnbSvkVUnlf3GsUWSfkYJjZq/JY8gz7sv2j6Kt6g2ujHU
	 ZyedpdwWr6wBQhb8h6LTtMYkWDD156YNJfBlSRAxv3zg/opC9frEE2llxAee1ukbsqUk+
	 lzW7ohX4dTJ29RVsTzcPBvjLZS8do7ScZ8jJmLlF5esmpHY9N9mk0r71scp/VAfRjUyOF
	 3vp8oiBVMTVv5kMA9ce5TFunApHtao1yR0VdQjTRRhmCfVC+f1VU6KCduy23wOVMfFtbR
	 iZPasIYTSRpYU5GgYzw5YPEijnIDXDjlW9Y60a5aLKg/dgx2kHqsnIbayNnhJTzpnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
	b=YHsPJ6sqGNjkeqieKNyxlvwcZl0GVaBK+GqyjJphwmpo53iDneDpKyFug7p8llpq/ZgP
	 SHadBRcS+jVgzTYHekWk69BHz40ZZ2prVhCUrOCQlhdzr6r2Txc/GR4A0fkcqVFs27Xzl
	 Qx/qMyzutAMOlfa8BB58eqWLofAfe3hUjeiqOCRLKtCfF5YZCxYbk6pgU38M5wdTi3Aoo
	 4OOFi3dgrzssFqSLyK+7r/vmtbi0nD5RcuWzLMKNNm3lcFprikRYEWOZxcAuK1rPdkSiZ
	 IxHxvR1PJPXO+IOHbIy7n84uovwD/J5jlPx+w2WRlRCUPuDBrLS905Q4RYURSf2Nfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EC7606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EC7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mGQc3220709
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=; b=TR9h2Y5fiStmsmI6
	rG+0lEw+vAc+oBlfHDKqDX4u3HPvDYiYF5guR2INf3+x3HDRjR42IKJbKd+KaB6+
	mMNLS260IGtbgZaa5qpJNECN5sxbQTdYU3vnZCJVxsOLcz2GEPzxscMdmCLB6N1N
	fEyCII8SN43GXmBlHoPthn7c/jsAX7PSC16UhTuDZSl89GIWygz4rZ2TZmlkVu/u
	OB+t+sW+rmW+UnssizzW1Dxj6hHp2oYReN0oCVNjO2DEVWuH54PNKXs/Zmw0+X3u
	3kq+kL7BZVCfIfDsJktHgUL7OYajgx3JfKSSjfCQ2Fw/RGA2SRIbaB01SiqHHSpR
	FXIR0g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn31c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso3496921a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528087; x=1799132887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=UBjYf8ofuCmJrWfD0iM0bSqKWKh/enyZXpVTfCPUi/KanraIMnJnN+roEs5bahQLMM
         miY/ceUYce2mS5YLFMwy0uazHZ7I88Oo27Snnepjo3usZ+lr11gGK4zeO3AuNxad7t7J
         JrPONPRMqnIjnii41k8S1amGgz9EOHC7Yfk0SwHJ6fUP7jqtTiGxnv4XiE3xPFfHI9/7
         YeLA4ls80FU5pvcs2taNB+dIwefjwMKLNtlad+1DFn6X28UK27ZS03MzEHtlC3NSb3sf
         BaXe+Q5I+k01KPh/fugWDeERwKsh69lNHcLfQp+F4XWAT15jVNPxtAB8Ndgn62hp7ypc
         pvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528087; x=1799132887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=ZOwXxZKDteyrqWJcqyzlo0d2lLccV1K5P2kZNHzh1WWs5PUQJ18ekY8b8PPUEUd6FF
         tt1izaf0Rw/qni8/wcC9WgrhS1lGpxUWZMbtpnHUG4cNXK6N/OJ3wnlZ7W+izhS9yJ9f
         pKp89sDJK6PRBnLv3RfJu7ln6lGsunmjYbq75pVJ7LG0jmDh6Jlf6M4iDHxu9QWJnr49
         vvHn3D9cxhvDOoP43pSbw/SrHGti2s9YkB9FoQNejkVuAbXGvtGRX6F5eiFZAQap4BVO
         tKXNMsY1/ajR5mGHfCUFZAq816dfir0/LMO2gCMAPJz8rOzrsKKWaWwDwjsDYD2x0kn5
         4xig==
X-Forwarded-Encrypted: i=1; AL+hErH3AwFWYrKwMlMOY2PvUUtYZlmFCBRsZzReircuKEokSAY5AsKhmn9rnRORnpj/rMn0h5mcBtwoi9nv39E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh6kQRlgL1367UqfFRR4uzGg6xWtW9VxNMi5gHpj27OOaHTGpM
	IEusixNxeVCXYzTGgkUwAe9nTS2j3QCRYF+15kPxgSqRvvdq8O0ykXN62LAi6AQ0EueCrx33KZV
	KmNa/jpYTPZjkpkAOrwZfbtpLjX0Jf+vgpU6kJF6opp3JnQqSWOUKmFmTIxUvjZUMWa0=
X-Gm-Gg: AZFdTZesluo75a/wFzA2JbuEdM7f+igDtPU33PHbBr8HIUcb0+56Z19ksdECgho+yzk
	HGPeyw6APAfdifJ0sXoKmA6TkV9AFKDvif87618OfEAa36ne/PXg7q+WWY3Ph6lRDQxMjqSw4er
	ITM+LAtUTEuJWUd3S8p4J2HG/K8W22e+NQjksHrYpNJysVWlXahv8RTdvlznHdP4PgLZ5D/WMDK
	bnqSOy5zfRdvQdnYgyfnOpmvi1E/f9SPZzTQMHSASFdzceot3FgdjNkY+yzuZTt0MDSTCxDiafJ
	2p6mVSZa0Dt01pa5sC5YRYguGOJkAqhw47dt7K7W/Duoi3wGUoetKafifGGaowyPwtFAvl1XmN8
	636sPcwiinqI+Omkc38GhOMRu1K/SmTJw6h+vwLk8iulLJwzyIiqA5HjSnhr6LVnmrEOaSsgnpO
	EXul4mtbjijsqHrNP3
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685766a91.11.1798528086844;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685739a91.11.1798528086320;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:22 +0530
Subject: [PATCH RFC v2 4/6] arm64: dts: qcom: sm8750: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-4-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX9VUCocswEDgS
 NxHetnSq9tIkeYmPKd0GS/xs/TpIPtBLKx8pNkynyHXi2LoDcpSHwLLXuTPbwI2jcynYoG6ikrX
 J87KYHEGwFAyzmwqqB6mI/45Frv2DEPZbuRXCx+NdrcBU94baR8lxnEbbntZI4eGZ05kgfBgNWL
 drTvJ3hK30hQSMm8Fy0FTBoVm38zWTuIzUqhpvtTn9ev6fckBTjSohPtLD/vZ3df0P2cvm/Xeh9
 MakFs/1pP8KHQ84MzBBjWZrGnMdoySYJ7VHIiuk8elf7CO2dDskK8H66R53OF63bnoHcpRx5EVW
 zkadW1aS+TMcLPYxHT4CKkm4Buhod2uI5Suewhwp34KbPvgiIEo+3DeTOnMmDgseY1MgUIECfRl
 +JwjdbqInUMtJwRh6kJnU6M8dqdCBW+xLTTwjIl0z8Mt0WlSlARxZuv6G1Q8oEwywr8WfKsCyFx
 LX2hgc7NNTeIefsa/eQ==
X-Proofpoint-GUID: 9gMfepN2_NoZbwiptbwuwg_aTfom3r_p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX/63OC3JEHSAa
 8WAb98rzQ15MoECsK+xqD5YRA3L3xwwncGoq86ZuouhJl3FHPrklu6bfYWN2SsOGNcmA7LRtXGO
 bxwraQ+Qe6hYj665x4pwSLH8SNsu4og=
X-Proofpoint-ORIG-GUID: 9gMfepN2_NoZbwiptbwuwg_aTfom3r_p
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b335c58 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rlOcZcq0cjlgI_RYL5UA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on SM8750.

The firmware-owned diagnostic buffer is 12 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..d467a50d0940 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -5777,6 +5777,21 @@ tpdm_swao_out: endpoint {
 			};
 		};
 
+		sram@14680000 {
+			compatible = "qcom,sm8750-imem", "syscon", "simple-mfd";
+			reg = <0x0 0x14680000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x14680000 0x1000>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x3000>;
+			};
+		};
+
 		apps_smmu: iommu@15000000 {
 			compatible = "qcom,sm8750-smmu-500", "qcom,smmu-500", "arm,mmu-500";
 			reg = <0x0 0x15000000 0x0 0x100000>;

-- 
2.34.1

