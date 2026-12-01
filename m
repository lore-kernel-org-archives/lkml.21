Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139261;
	b=G17b97vajcFFcVc5oBNk8grCW8PCNY6Xm9e0a7wY71FkvJW5DkmT51+SzkP3aQY5nfrf
	 k0pbT8W6QJmOiOy2FmRTCbaIzUzZTVWK+MLWoh6enxDu7IH5+LMrgh82DrTNWbGMk2IH7
	 rVDnDSEobwW+8h643bI2xn2vF+9RubsUSZ8ZWO95gmECt5S65BZQSIgQVJuI0bygG49xp
	 3B0h+LdT7HZ5a5vzc6Uky3UJBXd4N+ru9jH2rRDbaLyuy/c5KgWyn6L7k+3aiTZ1uD+TO
	 o49e9/mMDtAsIWw6/smtiwoxZi0ERoB0oDMMhsdMq9+R5DCxUQxOTsUOBfZ0VxBg42Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
	b=SGy6gLrnoPIpMXUHynWJMP/jYaO9o2WVPT0nZ8bgamHicwfDXDr0m8qEB4Bk48M1J+PS
	 vQMDFKWKJRFq0xMUnHr9MSxcIxihzp+ngnbqr3Bk+ErJ/Hp2VrOTAMMhk5omfnOuTEHaO
	 DL0B6AvtZYpGdYvnLXbBQD1GcsZE7TY+TxCcw40nc/I255Miu+zGkcfixeU+Z89o532lB
	 TnSG7yjGLfmC9HieBYJ+AEkTuJ/7HVbWVjN7QD2VTvHOsi3gNmdxK847uu2rmhJ/A5/KL
	 toDCj1zIk7oVLUDfAAUYpfXMqyh7aC9zBJjBuxB7jyd7ogxBAGtGwWHitHBinbGoTCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4799606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4799606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mbO1575205
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=U1Jdcllfl9nLbESK
	wB9sZmo6NdzEyoDSeAWSLqHzqIaOe/ztjp3hIEXAQcBQJ7GHjT/YgDRTRnHFAk9s
	P2uR66gFjhCN/Bv56q9Kfw7ONGZ+mVvXlUBtuJ6zDQpxMPnzZF74l6u6nNYLd7Ee
	fP6yLb20j5UJqUb/t2ZkTRsr9ZrBQINKcncfrqF6lQ4Fo/p+6YqVbd0mJecfs141
	KqwSN8CWDGvXikJws1jqRtAy4KKBdq2LXrA3/adeU/ZpK6y4F+FqpSPdziSUBDTV
	fgd9fzqYvOHlCowpM4DQeo8UlgMxR/HGvapHHddY3KkURwDAXavh7sCiqXaL53Fi
	rPFx2Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa224e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:34:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11733894eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139259; x=1796744059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=DwIBEhTkae0CX8LRScq+8GgoRfUaIo5shB5vm64HtO3y49bswKHGnuRdoU2mmTiozg
         7p7SkpmW+aKBszJEyH2fkxJYX2juzAtBiPNNS336hUJBdVQMAIHLM2i8qzjjgLv6Saiq
         fw69/nD4DxFuyabhLL27u18EXYMkApWZVVF6j+tAGwwsAqy9A23SmgWRdDnwstV6bQvn
         OPbiZx37iIR1DvpnzX3CjZj+Rrj5lPpcQeP0EQr4D6JgRyaHEl/QfAO9Oqi0Qc80jNqJ
         AX5ubIEYfVBYbmWRnqagJGFwv4gc330Mqq8OjZzjVHatdwT2g1eTrKLprrBVRnveedQz
         ZPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139259; x=1796744059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=NJzKeUuNHQNWiVSbI2eCowyVWYJXc6AX+E825eeiMBqpd6JahX0UI+HM+paVdSpg/A
         SxsPB04JL3II0EvJUOh6B4lnXvAv+r49bexhh10AlAO+a8k87Qj7vOJwpQh+RRd4wodh
         q5J3m64+6s4H42+kh2WmZVVpQL6u1FyLL+uISqtZhhSqb3yrttoaemJvoqMJ7Mij9c3P
         44htij4OrNIxQkmh45cQPqrQpBbBxgBWvph7zYc7Eg9fP3ULqzdmwU0z+IIgjNwzX52a
         FUi5iIeiZJMaaAo1Cu29xAmI8IAXqB0JLU8XchCcmgwGCuzG4/6XLZW5ZQrPEwQcnYue
         F2Mw==
X-Forwarded-Encrypted: i=1; AL+hErFWxqbYmd+TpaRAj87PJBiX/FfL7WZqOGeejIafBGMx3MwKnckX2bjZHkup6hcnOjTpZjz/PU7noH4Gjng=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dauBb9t0zdL7KHiOsHSlNDLCQfljCctJ7Q+beqrsgaCKrQnVh
	EGk1IB/KQ01Zqzr9J9qAsC2/sGJn3PbKxJ0mawLos+LgBoYkfe3VcY5FP8miVzY8efSZpRuq8oR
	6SIAqlUk1XM9YZg2a5WqNXVYHv0pPP+851b8fjyU9pNMLDiUASp0gfjJAsHTJDqI+7hM=
X-Gm-Gg: AZFdTZcf+F58Ix7JZIRak2qT/JP3WPko0GSRYfa8SvTrgXKdQg+hS0otdEHbHkJ8279
	XjjK1HRwwSnTlcO09FXdGj7qOyuy+CCzXRAnq9b8qqVNEYABxFzoEzqlRoC78ClTVpdrQWQtYO0
	WDjKduq1yKCr525aicPohQycd4ckw8lLyLYabPJFMI+079muNzNm8/52IVDTCIAT+3whT+C208O
	JhUgBCJTu4TcyOAr7GOQWfWXuoh3xpz0aR32pTRisIw82Lr/LYs1UDKx0+6oz/ZQ00jyGch5Aas
	4lNN0Kz+NfvEu0aWOzjT/bJETa3Js3rsktuRb2g56LEi4vMpiFA5KPUcbquZGvUZCDhfphQreLB
	+Z6MG8A9iBYPsk7Qk/OAjiND33zICTvXPIZ3YYzh5NbdJhX49j+JsTshiqYFVOogqcx8RhC65WD
	LCkrNh
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740066eec.35.1796139258877;
        Tue, 01 Dec 2026 07:34:18 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740003eec.35.1796139257989;
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:51 +0530
Subject: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1058;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=916HZkghFAP93rS+Z12/kp/2/Tf4T1g4q6fUmpx0J94=;
 b=BvmPZfGMQLawjI3b8xfo4+qAdPz6MuFanP0GZbDc2prxtF/TP/4i4tt/Gf/oDePMpWGAB6Xia
 2+1qXlOK4d8DcT+Tf7xQLqJMasJBswCKMWpirbOAScspxoo0+45ifYF
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee8fc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=kG0iW9uiJ9BVmnksB5QA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: fzHyOugLI1oRdsEKz6AKxh2Mti5G-IxD
X-Proofpoint-ORIG-GUID: fzHyOugLI1oRdsEKz6AKxh2Mti5G-IxD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzQKx00xyc7Uh
 20NqDFdpwB6mjF80dCA6ndB6Rf5Sb6QDGmemyBUt85Nw1Vn/cWnipkycZ0hvfpRFZ4A0h4XDf4i
 MLp4bL7euwHY4YHw/5HVZ4xVWNBKoEk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7rwE+0ZOSk47
 DOrZQ6Q/nAGGZFAVMT9uHyoGsNyZ7iUbHoGNMzYptUwqvdGOWnLChATe+KTdmJtVOGbGLrQK3x9
 Qs91csidQR5c7KLmM41LDzskvK758+6OYDrYcv75Kd3HY8VtvMrCZ25Y/0DssEDuGwS5HAWRmYU
 BrcdgajP5KYjyGaOAL7xG5WkzkjK44DFYgqmefyBB6vglgjCqXvD4gg/SSza7kHVhOGaEMrKhmb
 oI/kuOib18Vv/FhBafzpbDY8vuRjuoPUX1PC5TUj7QhN98LK6NQwgpG2LZe2Mr57IANuZIxZctO
 rx9gKjpNOBdX3wV5MqH4TRfYTbD/VS0MoetPqxHBY8wqlEPqH/4XPoj2oHvph8WSVahzJSCtoTg
 lXPQ1Ob+EqbuzMS3LlZU3N6Za48MifZhPqS1IuEpO0/AZVG2kmaHDXcGbuwK2ju5cI8SuZL0bAg
 bnrYX49HTkSIxJLUWSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..026de638ddcf 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3410,6 +3410,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gpucc: clock-controller@3d90000 {

-- 
2.34.1

