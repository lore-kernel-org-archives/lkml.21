Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148522;
	b=neOSpnWf+RDXskHD4f3Rld/+5NNI3yr01Oi3Thq+rfTeNrBkGX9R2JU1aPJWPMNpMfwO
	 +VSY3B67PCb641ljEzMt17iOVsRsTi9kbwFKBFwPyPnqwH+1DmBcsrVeO94NEr79qv9V9
	 2oZCyIYfuwKOiFRieobnHOzqJYsnKZo7t0m5gYjqDnx3GPYaMOe+TeEQC+cbXsIYMZh0W
	 AlztB8SNlkf7B39kpTa/AI1y8bWpaZTuVpMnmU2JJn+RqUGjUnqO4du57n/TmNT0O3+kg
	 OSnvh1OpODcvnxjAthbU98IXVWSM05xVS82H7Yb6vj+Xpv8nQ7bZOjoxpKWAmkSVeng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
	b=UqKJzqV2zwGsJp8L5n2XbjTcJ85/pc0w/pPbNTd72nFU95yvGbuSJfK7+Ld/Y3o+yCqN
	 gCIZzbqZkF2RodX9Ej9RRRA4n5hE36dJeLcEIxK2PHhWG+EpZ0yTI3Y9cLSRK5yMCADhq
	 KK9iNdKI3yqaG+T9poUcNdHDWcwhq3n+HoXW6CCayeCcaNEaHrC/jU9BCzKjTPEivCdMj
	 htHSbDHvn9GSG5p3hpTbsMEAD4J6QUmqW9TV+4MdYRhaq6YQSq3GVdf8P8t1yJck2oqh8
	 RphvsTF9i9grNMYo1mB3MMoPG4ypNpqQLDev4YWEuUvxZ5FzsvGWWhywy8hNOG43dkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68EC606A338
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68EC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIanCv072465
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5R1Es1ftpwY
	hQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=; b=W2VjBjFToXEQeb0Tnx+ArzwTqLM
	SaskOIIhVOorOg535UNLQStGkvObnD7EJ9YTiLJ4l9mRl+FrYWRw6Gv1HzCkBIG+
	7oyrGlKhVuIBvxxF5UBPoYtSAonTayCRHFqxtr0ktCcVbPGfU/oHyrNESAXBAVBt
	eLYCqfi2BXV+bz7T6308HnLKc+ADPDZF4wo2NqyslFBiXN+u67jtkQjhyngIf+QR
	a14vfhfpYhMbpO6bCMm89Yidf8uRPPWfpmg9v15Mntyjb6aiAZIYmG6xybolwvnD
	Qr0/Y9nO8boYNwDJZ2qL2c1AV7wqN4YiOExv2UBnG+xC4Mu3fgsJZdk1/4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt885-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3685164eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148520; x=1797753320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=AuWNovdiHYPwGJ/aBVUtAG7lFMs+ahUgL6eT3platdNN/s1S3Ljhm9zG9dhmMGmZoL
         TIfrjLhtXJWD0XqY2dVH8Bt7Qsp2fsdaXehY2e6DTVFGiYP4HVxcayJIKkZo4x+/pdse
         zyrdtlt0BznkQ4geqJQ8URg23Zw0WCEfNX7Pg9G6+Y5HQFFLYQdKJPPM8ig9/us/EVlp
         Q4UZw830L0nYpHx7twD3DWAMQqXg3ImfiWKP6LuM2Rlquggttd5fVqiT37JnVUURF1Ff
         z/lhUK+Sr9JnWD8QuNDGts3UdfuGJveMrFA+dLBpYBjafQTaDLSCT1CCwQy10mXH11LD
         GC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148520; x=1797753320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=hgcniCdTz8WhVUUnwu6bKOQ0QUl+Ut+BF9TmUSvrwc0qhvju3+vRiWNO98b8vCOCY2
         wXYpJNFBcUdQa8g254dWyDphBYn8tJdbcrViSB0dK26ghM82AoLPtZRpBNLO5dgyQF25
         R3FOf8/gddr5GEsrRTc0M/Wl388J2Yv/Js/e9YNvEFu5yKdandlG2xVQLyezJYwL3cBP
         pkzQw3AbYLaI42Nau+D1lRbEhFT99rbxQrAmGFVyMse0C7LBrVwNOPA3wc2qyPvKztxH
         rR66FOW//eNrcs4EpOD9tQ3PSrtoosFBZJN2VZcceD9+vf2zFVNT6oZv+Tp2LFvI+fCW
         7V1Q==
X-Forwarded-Encrypted: i=1; AL+hErGNsPN3sj2dVHv7uJBKEC8lnxuqLyiulmErS+C86x8VRWh4mJSPcPtnONV7eq8njsbQlIpZWLihJCZpTtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTWQtWZyW8QkwnbynEZg81XMJYswmacVUFINt8fVekMJxq3Ri
	+V4+4nVfFfJwfGHNiBvl3MRILBFvHuiyG2TTtBo0wfIdOlp6yl7Z9YCLfkK4o4W+3UGnjeJjGAz
	aLtfo+Mw25AkjPUOwvIOcvSr3bhL20GO4KU/2xUjn9F6M9GX4vXfd3t/VuvaALOPDBpI=
X-Gm-Gg: AZFdTZczddLlxH2hJh0+AD/eNIwrsme5UopSavxnwUQgjA0MB8Kviqbko6ggHD+ko4L
	qC3ZHKxsDogSqxFViVn5Qcunqu8dgnno2GF4CT4giobDyLtSuf/2h9KE2DjMNKCsVUD/jiYSNHg
	L43bsnxpiuatC9jdKOntUm/+XPxMsMmVzQ1jWyBorEmNku5SLed6kLMcEsjAoY5nlrZmClwTSMp
	6eoe8eJS2vefil970OlnN28V8mWzjDC/c5iAqkMx7moVLnMhXDsD51GB5iLbFlwyyd5aYH6FTIB
	3/gM4fsauTzrHRZQU44YEGFypmA/7JrX59kssionx1DzbL9CBz76Yyt3Yy8SE7baG5nMgshYdLk
	1YdZPKJ8B5/FB+oKFE+21RJOBM1e/d+OkWWdNXWvJbAeldzxoWlGI1wEBwtp+DI50PaHEp8Ai9K
	0STjeFGjdB2YNFux5z8VCPKa+B2KOSyww8Dx9i5uVLnGM=
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317959eec.18.1797148519773;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317939eec.18.1797148519317;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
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
Subject: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:31 +0800
Message-ID: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/cYo1wU7UiAV
 FQivgzeEEWfG4k4WAiR6pppuKCsJVSpUxMQ0IFcEufN2k5CxuR/ksVUhDrFJpJ0/RYyx5NV2plJ
 /A9f6piKmk7AeyN8haA1BbEG4dTy4bQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4M3VZW9VRETd
 x4vZmKMHbeg4oGOMbnra3NYNcSw7GnLe7XzpoteUEHUhK40YcIdtovErD6ILuAphAvRFWFNY56V
 zQT21AuCFOZzadfvVaSga4K/nNHiXSM2zL1OUEiu/bpRhsO9AzwOT9CoJVdeV5rGdj+Z9BIGYYB
 Q3dGgol9f4DwlUXWKoFYcGoYmmLzXUuKQNowzMWTzR6D6iayByCtsvZotLdjDZnNgkSZygB6pe8
 SPKZ2NOJZQPmLKm859ajbR6qNCkn/QmP91AmfW7nzdYwcG3qSM4FsLjJi/DuKeFDq+ITTpxPttH
 gtkC1+mEth0fpoEy3QqrHJxoQne566TnnU8G43O3/XFCbxiz154kJs0XbNxMWu8EY1qztmVQ+hE
 PTskRoBR4dYuCKolX9HmQ0b2RtwmDld7c1mmii1TMHDgIKB4VPtiu/pxYM8kAj1PpTnYoy6j+4F
 LC6FZh4kvnEyK/qk08g==
X-Proofpoint-GUID: nGkgRs1_99_-TROo33rKkY0nlqNTnV-5
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e4f68 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=WOXUIq9ts81PG46Sq6UA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: nGkgRs1_99_-TROo33rKkY0nlqNTnV-5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..f0762ed70917 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -5552,9 +5552,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

