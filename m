Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148525;
	b=MEPkwTNHZB456yPX109Fjk1VzZ1FeXcUIgNzO5EimWKQtjdx60VwTn/OjgNryg34nmWa
	 8G61hKZlahC0gOrTxqgQHH6TsLngZ4w7WLjMhVdAY1d2suOLOcIzg83DdELOteQWoO4v4
	 Mt9zhgXBkdUbwiG0moFdAriH3R6BplgIxFHkvWNQayohhIvlF0zW9guEyfdpqnOx0DKsB
	 DTLTtyCeh/28hANkD77oTv9fvMUECmrZFLyRn8F62OpCKcVfd5f7PQRmITAH+GdKxzAE/
	 uDbSJj68kZ2q5+wsroDCdWcC15ujb6lsJKuKW+kZYDBe8TspwZ8uYsHIGqjjd07a+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
	b=zYrt+v4RDmbIRQVpuQR9JY44feGZQKhe9yFMSlzyubrtfp8IAB4Ba1TqXzF5znqf4Lv1
	 yujcgphsALzQofJ5TsrgzMO52YzDeACmTnTL/9ohcQWwJjJjkJELaZEP+fqHkwEz4o06V
	 7StT00VctkUDQFn9f+/MhokV+Sd5KgMMLfhp/lPZaLkfhauW5QcKnr64GxoCtS4z+1gX0
	 Qb8oFMlM1cDPWRpuTySRYWfvN42RqM2vF812VcwN+px7mMKwku0yZgSiiJdykRDO0vFon
	 SytPQVfi+szXmoA73a06sJTq1nA9qAJqTCmN43HDxCQ3PL9BAROR/Q7ZnWkGokZ+SLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5D3606A696
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5D3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QxKGyzg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YwOWCSig
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaLcC826109
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IQxqJT2kCw5
	lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=; b=QxKGyzg9tUGzO6F8ef+swg0LKSx
	RDBquvnvlBuBAeodFfPov0RVr7i4J8s2cHWQz662jtvI5SllfejDx9C/bKSYPpxh
	6bkB2bOvgn1mDbqi2MKVrRkDCU+5KhQmaYoilvzKx5F6Co9n87XS9l8jjFaCLquj
	wbiox6IkMOAetIwpst+2IcDNS3lKvyilX+y5LJ5uL1Wa4PJRywxe9z1Ct2/242Ey
	EBCsBYV8LLKBsE9p6jC8BXPg3m4nvAUrGjPL9uirivrNl0l353ivzueT4q4xbHds
	srssNnOY3EwAuhfkFjhvcIduw+VtWOYuHb2RADWvq4GMnLE6IBdlwwnxDiw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhaa0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso4131424eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148523; x=1797753323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=YwOWCSigaZQchNa2IFCxuX6sxjjSudrd933r0/+ov0C586vYIquQCNTKYy7UbJx/qh
         jfZFnwjcvX6lCpfwhaM6RvOamXHNHiMTkCu5m75LpVtD0vF9lxPGHiL7aBDf6wFwcpOo
         zjkrMC6V10rnTQ/0c+SPCd7YD+r9pmXLP4tPQxoblTJHN+GYFG2LhLfoRjiXdYmjHH06
         DXcmNZnrE6FoaPnbhAXSy1DfseMZDTS96HoD+v4fOEi58LXBOpdd2TpOqrA06SBf0QMe
         qJjH374q8C0hX4IQ65A53F4NqKNCxL6pYe72KHuJWYj/BQpCZCcNv92xl0fg8iTaXvwM
         2vLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148523; x=1797753323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQxqJT2kCw5lfLt/kp+omK8gmSy1Ei914mfhAgEF+Jc=;
        b=U4LcCD/Fwu0BmaM5KP+pq/g/Q9LjtlXIxuAYkNh9Q3knxPt5xWkby8BvI7piyZKfT5
         vAcYPH4qBu2VXLd8Ieu20+WUrN8Nv1Af8D6s8hkrUNuhF0g09FI7E9h936if8f4yCnmn
         CzTw/fOYW+o66PQ8xH4enOcyoIYXDCNKwCivMeXxdDJRDmKWVrzeJcrLuuuz5uBJFhIg
         B0WsB8jHVtHc1H5SRRdxcxprmRVxXlMmp+5Gtz6BbvSXIYCCF/zLMEQopGEZt9CV/dDu
         hR2MiyT26yWC1aEV/AZykusjtuoAPWxSEYBZh5VAYP82Aq+Lj4CWNrbAOyxo/ubtWdrp
         TEjA==
X-Forwarded-Encrypted: i=1; AL+hErHMarEWwLFxScNDN+ogM7czGL0drmf6D4teIYZ3yAPFHfH3Cpakj9Y3ww2E+cP47/FyChVa84481QMHKw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx8vLiVEEyxnSKTWd2Q+gKmoQ8/f288rzm1YfiN7jfdrJ96M3W
	2pVpnqU+XlqqNnBfyhGJ1MvqfXDDl3lXaOL/8k9/FzU+HJHmSjy+8Vw3z1oyYC0t3533blIl6Rv
	EBbnyDsXSjF2eWtuv7X/MwWmFujwjf+qx8jueDXACZHwpSFmGb/iIE0u2pgi+3zzZoHo=
X-Gm-Gg: AZFdTZePWL84CGQoproU+yLIf52YwMh/rLbyox7Qz4ea5HSq1qZ/m0p9HgIyyYF069w
	FXSyht51sts1QNpnp1HlZYCO6/XS6hiB0MKaK42aBZspzA3+ZF7COrC2BNjLDczhvYc6PKuvHrq
	i7q0/kb2OUq+BfMhRvv37CB9QHKnWe4yNZjYgFuDQ8hNxaO7GNl9B3OpWMEKe+JsWURNPztbSbc
	I/Ea8Cqc/ZOfCjE/s+xJg9B1IbpKC579Wj5B5swm23cIiCDu8Tn/wITGLGxQfvA4k5cNG5M4yd8
	WsOChsxM9GvF5z4EbSSP06rEPhJt8hah9+XwLNbrudJVS3VivETW1HUUJsqbN1rZImSOgk0n/Tj
	1gwNtmqGTSJftMbzmcGrL2s19XsiqDoZF7dfcEGwQLFtg8K++98JSXarhpTE/myGkLrgN4e6Wn1
	CUI8JUeGFjdmO9MBGM1fAyLyEhyp7UAIQ1zZG+kHQfHHg=
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374315eec.36.1797148523243;
        Sat, 12 Dec 2026 23:55:23 -0800 (PST)
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr5374277eec.36.1797148522749;
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:22 -0800 (PST)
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
Subject: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:32 +0800
Message-ID: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX9//izXEmqH73
 wIp8xJw+4hqWn2AbboaP/vbJy+7FxASrr6JgJ0zPhq6n/F54jIV9UsP/lWsXfPRJch6O1Dbeptg
 xa7Z2ilYaLN3i5NeUWfS+2GkgTPDHxgPbsXHKsnhl6Zagc/NYsIYo2C1ll8/dkekCkJMcyeod4C
 MnVWwEg9lYjN3isdO7Mx48+ce9FrFeBTHteOEeTnHQuu5GfXRx+1of1I5YEA8VHje85KM1FHmcP
 zHX0ZOFjk/v70MWoCSj8x0+ui2IFS98N1aK+WCP3OkODjp8RXyjv01agR0QelEl5UUFp43TdBFp
 Xk/T3DWV+fMDnpujUCqZnZ1jGutjKXIj9Ry2y2UFE0EnwHHk3AlEsGrz7ZCd4yJu3YWnQ+E//vD
 /hoEqlDOJxHTP61yavHAvcHwSmXZdkvQMZN3nSIWqhgAVZS4u9O9JG1neJNyyLN6kskgHTPO4cu
 /GDhzXH4B/364MNFvlg==
X-Proofpoint-GUID: 6Lcwa4q2XyKSzVVRv6xzzfFJ-8W0TIp3
X-Proofpoint-ORIG-GUID: 6Lcwa4q2XyKSzVVRv6xzzfFJ-8W0TIp3
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e4f6c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX51y2vYqgzk+r
 AVyUxi/rdjBkGDdVZ8D4yC8FsQZSb4ofJKl3UrswDHpB0IuGmmUQYID2vMcZ6ph7U/GfLeneXuh
 I6RRbAsYLPP27ouHdWtgLo8ZCevl32E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 9717660c465c..3138ec79865b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -7340,9 +7340,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x00>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -7350,9 +7350,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x40>,
 							 <&apps_smmu 0x0c2e 0x0>,
-- 
2.43.0

