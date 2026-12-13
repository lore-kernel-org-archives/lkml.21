Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148553;
	b=uMQXhC1SqEKqPDOUjsjwBLlR1Xw6LEO8Q3Ex43hjvHY/4vxydEcKC809s5x9Lh110/iI
	 eA0S+pH0lnd6KguAJ1c/EiFLE+WBYW6rUssDgO0TipCOUjxy0o7Gwp9HXTpZ03RPUvQqv
	 exVQX+PxQCRkqNzcLJe6tuXBr+LXHrPtKMRtfxKOxet7FrvZq7yqyC8tKmjzfEPK0NrB+
	 Dn0d61Bs05jE3w7dlKzzKNqngNKlkAmRgu3pRoFeXU1ENyr/WcxKT3GGr8sGtK0p9bGmd
	 1wfzCANDfWjiAl/DxPVQPRcspcoWfDwQngjZTnhwr/AvU85v31fR+7lid9W+mCpW/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
	b=JrVblI7Y+BnGJ+m8FD1QHaRCJSKOUu80WZpCElquUzATXZ1LWCGL0y0g3c1Y0WfACcmv
	 5ZxnFF3u0bpouqwSRB6zd+waLvUiOM9YQFev9dKLXmrwdipu+HoNMH+Kr9z92KvPrIHCr
	 vVsrmcI0JBJbYVdWIc/J7GEHQqKUg7YO4ijYrm2rpeotXy0da+YAy3YOKG5JGIcpdHDty
	 zpM3kGWzRWqghCKBOAtxJeNHXbhhCKPkNLSvNf5N9sjrDl+k+wdVBSOs+3TnBEZljchj5
	 1Zo7d1lz1txEb6K5bTljXOl/Rt6x8jzArOfw3eFphlAYUAKGyqzC1evYYivichYaRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706B5606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIagXp1647535
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G7IF6LF4ttL
	y0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=; b=ZiKw4z80L3PgtefK7JV/8MsVrKK
	TeW/AKCbmJ9fd7J4cDBPOoDKm71lLNIowNxtXq88B6Y1yXQsGeBbKL3rg7V3CG45
	o+M/C/P/+Z2s1bLY8fQW7a58dDvTz3jVqaXvYYZVSPlhAAqITyLcztBzMDI8RL3w
	Sp6tBX4Wb7lB1uV2z30d2N84iMOQ9leRXErpkyJlvvEevYk+O3getYBEN0gEB4me
	kUuqSaTjLakK/wSMaXI15gIWnksDJjSo0ZNZ2EFHA5z3sN9f6isSqNJi2pHC9YMw
	AimVxWcxt/p3oCTGtrmAtN40/0Cpn70pyUEf5NYxLDT420q0FSQmx6teyHQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk627qg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so4156246eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148551; x=1797753351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=GzE9qlae82p1l0qwog9HWdxobE0OPohgG1SHNsL3T3YhWuOmuXr+IGv3tYXfR4Onxt
         QKA/MmLgg7nTdDfK3/1zrZND3yehmtY6PEiRfYYiA1zwr8VzH3UTML4Y8a4l1bDOIIgv
         0gs63Vvrd7uU9GcgActVNQ+2oc9DLBUjWXyL6SUQssZTZQefFAgc8v2HNQwu+zSh4irb
         DhbcoVOkgs5wis3yEwcPtN1LS+ASGj7DfMPsko90l/8FYJVmiwLiqhH1ZzCZ1UAe4QGU
         cNeuZeUodq60QwXUK15/uuKEXkBQ+R1sbR83BPp0sK3PNO/AUrnRtvk6niytayxU/H4q
         3x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148551; x=1797753351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=deFlMBU/UE+5ckoaqmG88hghYmR50BocpfmGIoqR0Lu0nGE0rzT3AtsIVPlXyxTZYM
         1ZCVxRxLTstUIPeLHJATa4rAeH8QVn8Wu0+xZMlGq+btUeWQWyk5+fxOY9YN32q6AJwA
         1oeQHCOVQ8bV317P8grP2/Guruje2m35ElLtMuKkI+uIu64FXmTaPeSLrmZIVraTJjO6
         lK19oxTZqQHK1/5gUdoLQ52p2Xnf1s4y5VZRLINfhLKwUysL0yxaJLsmxvWC6IuAOsfl
         ktZ7R/hbJiZhJnX481U2M42nAnfVtK22pIgz3ZpI94r/L7Ivb2dXSxL+K8HZxXxzZq0/
         KGeQ==
X-Forwarded-Encrypted: i=1; AL+hErHUCPUaeGpX8f/kaqsNeE+/hw7wJ05lwfk4FFQgaIy3Pjk8A6O4kD0tj68a4PgNonZMi96XeVaEI/obv20=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXY2PlbNIOlduE1WOfnzR0re96e5nt/5J9ETLO5ouiTkYIti1G
	1SDNZpc+AA5PiYZilem+PeqmnLf/8Sp+o5lIrk7KqJZgaFHAZeI8GavZhHc8PMz+phUm1xbSTZa
	OcclCs/Yrgsv+wcQWKf70MbdbxJy6PvrgAZT91R4+SR/WM5ldMh52yNdTs4H1cPjmIY8BK8tCA+
	w=
X-Gm-Gg: AZFdTZeESR1nY6kUs5uJvnFQQCPcmZoyP8Nb5YQwETeU66bUYY9uQYHRc5jdRDzvpBf
	kdRdQ8L6b1m0GW7uJM87fsrQQJdXKnYVpztarNVbJsIio79bl8+e9RwiXYSPTWEJsedt5WigNtx
	B8mKnphshXLlMoK/6regOgoJG6RCN1N2V8n4g6snsOnKJ1Inu47kIAmpHWThSek1/K9OspAwt+H
	wxd/DWOf9A4uMooQnAxy/5YwLpOMj/zJb/eBTPRIyjgeeFVyzB47KYF1ol5+FkWroluLgfMf1gr
	E0ebgOqVamJ2NU8grj6F5aLleCzCx7Ps/dLg9a523Oh9NyvmgDld5oSkuDvraDmzaPhV7+2LvYj
	p51tuVs4cBNXRDH5/1K+4VuQZOr8zfUUHVn2JPPVgAHVgFPC5MkJERmt6XwPzO6xGS8AlsvIxsV
	4p+tKm4xCu0wKJsIjzyyNui/IR3tJX0VYRZIq5hwudgcM=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047212eec.4.1797148551382;
        Sat, 12 Dec 2026 23:55:51 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047191eec.4.1797148550899;
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:40 +0800
Message-ID: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6q+MIeaKBCLT
 paNfMhnF4v8DBMRHRsuouWcmeGgx3LJgW5yyrTE2S9hjqllUPC1USMnUed5WQRaqrr2dzWeG/b8
 3fOv9siEA/Z/t6LisPUFcHVCh77dLz2OYbDCmpPQVN1tC9EMe5EzX54t7rp5AFzrvih/P4vowak
 stJxKKu5dh+xA0aaZokMH9FaEpXtGlGBWx/M4IJYHMQH3rG4xXSS9iwPQS3jJ22uipRstjhsQjB
 3fjoeook76KWa7OA5FKzdXtoboCatNq6133glbYdR0NykuXvmG1kzP8cWAy7Uy4KrVk+yNxauAG
 S1eZbjz9SlZlXe4Mf77abhBNrQyAVMx4LemhwkalpFPAOIXWnTGAPK4q9lw2Sv9PjGONC+iEpOh
 Dwp37DscwADVJF4PvRuavvVEl9OR/mjBlfbWdvJLTaoeKaxQxcaAuRcsklKORgIVJILCY+pc1Gm
 GhHbQ4EYoht5+P0867A==
X-Proofpoint-GUID: HYi0zugK9bd1e333YJK0UXcSxxVgofFb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/ti3+mak0tuQ
 H7mkm/aOzvj9BL406fdFxbQKXSI5kuL5FRQ3/M+E0Kl41Ol/EHSxlZAkTLT7mJzlh48JydbOqW9
 f9xSAWvRSi5LolvNq3UPuTUwGaXgLL4=
X-Proofpoint-ORIG-GUID: HYi0zugK9bd1e333YJK0UXcSxxVgofFb
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1e4f88 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index ee2f4659be2f..cbcaef586ad8 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6503,9 +6503,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x0>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -6513,9 +6513,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
 							 <&apps_smmu 0x0c2e 0x0>,
@@ -6524,9 +6524,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x40>,
 							 <&apps_smmu 0x19ce 0x0>;
-- 
2.43.0

