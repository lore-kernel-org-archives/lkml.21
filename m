Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741534;
	b=4fM+ADiB/jU2jP9PDUm+48F/Aazy1ARm1nH9ixFgucdTxXKfMJGaJQAL4c+lg9o+kxg6
	 XUGE2euHFavJq4w14Rh53My9ItSZcULs/fXJigd4dU/w2EQ2uWeUgkxsghdKIAU3hfVdb
	 cG9TTAZ9D480vwxTAM3DAloxu1AgzFS9hxLCqc+SPzXRoJ0VQaxhbMdIB2U9wwyHBPbk+
	 Kz3KlnK97P6+wFbi5uFO9dTdLRDHvA3XDTkUwQ6bMdKt5xTp3A6sVEoDJhsq04THlWbTi
	 GbZxoBVVK9DekvqQCSVln57d2wWmD9SAfLDBVlbsilbOG7z/SfIxyOn2HHdp0OXruxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:To:Cc:Date:Message-ID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
	b=t0HGVQvTqwolIjvqJFasqHJKb+P5QDFxEj+yMgnEPaeEhyp8Ex88d0Ei3dadt/ApgDgo
	 78+BJVNss/c9BPzVyUVHHIimMgoLmZU+LbguvMzKjJAO0zm5g1V38pv1M5OEqTiHsWNMP
	 3FXZvRmzuTNhqUsImOtqSU+7Hzd0wxPkkLtxolnGzem+ZghGCDBriweImIRxxRkEQ1PC9
	 FtwR1d1399BdLMVZ1vSONubyk1tdMeBkJ4aar8lwnUxoveJ8oyLZmpnVurP+19vges2kL
	 3vxB90eHisvkykzmO7tpsd3EjxFwkesgUME7fDYWQniK5ZP4etzJzByC7p75PzT0dsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DA3606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2k0PZ2360959
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:message-id:subject:to; s=qcppdkim1; bh=Ta3iFroA9jbe
	lk42Bt/TdcRspgt6AJoPoNpe9pCSomk=; b=d2Er0cF5UuO/8TtXA/gHJ+YNxIKR
	2rJuK4t1C0492jIsGqU2JlfLCvcu6gRJGnGCm3dT26GO39yX1seZLI/2hHkugj4P
	56zg+O9J9ynW87YS4gvsGZd9TfhpDKlFiphEhM+iRdwYhUnw0tlhN57Qven5/VX0
	gkQYj5cDc1c/HSHahBIBfVw5T6aq1NnQggy7DTSG4d2LK7qaE+HHD9YxXJOvamnI
	ttKUoMknFTsu1+rBwjC82QNeRsJ7/ukKVP6OtSKWRvepw3K9LKl3k/3AKL/PRjCh
	fuM9MD3KK/tRZA6S5pjQ/Q06U1jNrC/8aBPW5lNXs7st5NEk9n1tr+eS8w==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj542ehb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:38:51 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b74e885da7so54028657b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797741531; x=1798346331; darn=vger.kernel.org;
        h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=ViYP+pT5HNfmNCt+koIahrQANXtVlULhjwtQMbOrVv8KKm5iHFHxhF4oltNzc6GUKw
         ccT+wfh4sMA3KziLo2tz5md3AG16vlJ17bW+yLX7VvkaHevEl37e968QRi15LHOXn0fe
         IG9XarwQHGKurH1wnPebQs0Fhdqu/0SwO/DW4mzcu7CMsSpYDRdMDHBku7TUVM1Pt1x5
         5BZlMOwS9dX9IND2kdMtAKG9wciPVnNfM3H6vkV7yRO+IRcq3v/SGEiT9NNTW9Bj5Mhg
         x2AJFm8SErFpaJUkjgAyk+l8ou8yIiEDsyBM8BRD9KXyDHY9icJi2BIgRKR9qLkgeyNu
         uDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741531; x=1798346331;
        h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=wIGBvLCEm+uu4qcdYBHPv90FpisftT7QT2i1xb1I+BiLxGYbG4q9grujaURO64CrtT
         ujtpKpSs5f763VL8G7aHhA3+zAwUR1qfs2eX4BlsoEvJ4uy+FA2tLic49o53s4PfDZJV
         51XBYtLIuz1hEh0ArS/FCJ6O8j7en3eKfx5XEHH7hfIA0ltm9w1DqZ7hcdjWOM2oelqF
         7vz/43G6F6twSg78cpbZq22BNxG0BUk4Bwq+RAUzAmF3pA3FpMLcs7rAjcPAMg2tOJMQ
         hNjQePQk8q/57KuXSVwytUsejnfAYPpv071K0z7gwRuAVoXudrvhEStYCUDUU+CN6NJc
         AFkQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ8gCnalE97qli+ihO4BoVj42qiaVnGin85oWX0kBXJL2xNK+Hjc+VxDxUaP5s2Y5F35Sjhu28/xzs28E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4S8bc44PMzMzOAfCo+ZNugfIejJU2LzruVmDsz5NsSsrHhA21
	w1xHweGPyP6RRPJQ09SDmPOTl6PIP1i6EsK66De6z69jL0G5jsY45ODkevogoywCtka89tYWmIp
	Osf7O7p+2HHEICx06MYizj0AOXbSNyJPJ+jUWyNNadU7+tbJaf8wnGaS7D+4FH/7j7n4=
X-Gm-Gg: AZFdTZeAmzf9RMLuZYx1iVoZb3ZoiJAyC7zmViairxxd7N7ExOdwotvhFqBvGTxFmgd
	K+RzCNf3eNt+dn6787ZZu1ZeyutPD50ClLKU4nkcfne71NJIVbV/B8Sm6BUnxuoAWVpiB9WLxQ+
	HxiJIAuoaqfQVsYinXICpVuzsmA8NIL+bDyry/tE9y8fT/WDuFT7mtdS5PEf6z1znUC1MO277fh
	aX7rhNL+VXSAC0GYqpWtUPS9q0JTKIMfg25EkDqL4fLTeqs0trgXXKoWpLF7Hv+lVPpx5ddfGjf
	6xsUolRKJe3C4tdOtmbNQGfhaKHKuWmAngAAMsXRytWsur/2s0CRO2Kg/B/lbVeT+Uh1PMjDBev
	3IkqPW9k+b6UPaKEkLDpSkDEMQigMFiBqGsTgbFfIJfY7dmBkDGi3AGQzB0HhG17ZMAl++r3U+X
	6QSGMLQ22f0ZwhF9L7F4KtcQq6yzVELdqAJVA8wAr00AJci4lQE8D3i0w=
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058207b3.28.1797741530995;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058077b3.28.1797741530426;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm16681427b3.5.2026.12.19.20.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:38:49 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 04:38:47 -0000
Message-ID: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfX/JJW5BT9ho3E
 /I1rj5L7S1EdExEs+I/w6b59XwKa3SgpUAG2ONPbXKi/rc0aJm1oNcrgGzJ/g+xgXBPK42NVrkh
 JlEV70mplAuVqiIG2ieTxKuaGx+IiKq2gunP0TCHPxXi1y5TOlAxs/6UYTWQkHBZseeWzrrjiNw
 iM3m0lxMqvRIq6o9q54DdEnCaTjQLENPdZGGr+6YwbpkvSjq43KqaPhr5H65SZw0SPAiZskQNvH
 CNHI31jXJRGaMMqyfCyQvPP3XnS/MKttwDq7Tc7CWALAsX/DQnYaBUBgz1WEtjZMvLp1A91kyqH
 Af8IIMDiABPU+bZWNTQUdDBT3U3qwqnWBynHbmvyVXBe8lBpG4zMoXkygRes4MMc+hk6iIikQbj
 pzh6uhPc+V5TumwPr9zqaVbmCRa2WDp2gPLi6JBGYvhKRyoD9QmzcTyrFArjAFvOeDC+1Z3r/d3
 PgEY+FBx/FuGQg7Saxg==
X-Proofpoint-ORIG-GUID: SuvRZC16zjFPTGv1Jxh-fj-PRWHDIsEX
X-Proofpoint-GUID: SuvRZC16zjFPTGv1Jxh-fj-PRWHDIsEX
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b275bdb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfX8jVAsKtiMDx7
 I7l9dHbG10ju3eY42aAOEWDZx+MjZG7S0wBimLMr7nnMuvXSsmgYJ5/uut+DFi1KolLz4WWVWxM
 nwjTgwvQfZj1dMpXvwFDd+yRKxHcrOM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200017
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.47.3

