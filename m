Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148533;
	b=tbvLktVJAc4hB5OQvKcZtk8YnQsdqC2A5pNcaIgD2OKXCzPllIXWo0TfS6e8Pa1sAzjA
	 t/OJfCDNMuaKkvhbWyTkrF2n9fGm5ORsidOZNpRhQtKEHSTuxcJPAn+Ms0N/sDcoVVNfS
	 F1HLyR7n2ICX2gXnX/6iPS9oGTucCTfPwO3MHNv9nLKFmk6vPfiFNTO23J9t8OoBsRp2J
	 7fpDiKFwVJkDcwpulFOZOeuI8o007TYGYjwj+2oENnMPLBO0z2xgnehUgDvDwtK427xY5
	 /YtlMuFKrdmsewHDxYTJVpfedRz3X0l+ShciU4CMqCINVsCyBMos5jr49Noz4pM3eww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
	b=tIqNdkRwVYXG/+p9/nSSUpbxwt2YO6MbhEuEEBWDl+rwXEa0VortSX265fXGczdrz0Tn
	 IvqN2yMhk6t5zGq8LaQX5Q9MPayml1NpGb3W+S4xurnDGaVxibDcmPRYrqGDjFUhTPR+i
	 Jtf8KhvjKjol3bhv4nZNXjYvcE1/hKQxWZSW3dL1TfyMXS0ARegELC03VEd4O+lR3Jvms
	 vBCVZ7F5FX8lyZbA1lSN/Jx6h0JaF4fS82ESdCVP330FYlx6A3Mfp6n75+GHfdcCAMGVM
	 U1vmS0ScyVe1OtfMB9cprI1mP3lhRfxkwv0jnf7/bTRu+cQRkGGTeiBJemmNJt8BYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VaZF/b05";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5FA606A686
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5FA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaZF/b05
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbVeA3864462
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=aF28VMOkARv
	qpJLYEot6fS54RbfAXPxbeDiARGMHcO0=; b=E0fLQQSTMedMRwrgPTnWRgSelzX
	N86nSYfhfbBYF1aaGd3a/DEwBzWI4Ic8h213FCoMt2rj5YMeK7ciACgFzDpp9HTA
	JI+oxujBNb5hsmLnKiaHKZUZ+KjXFSWr9sRb0sdqhBmzZJWWYRezOKKsq5qRHGcF
	j0bz8YWgMBx5ET9AWg6i/9IXgN035bZDT0K7qkdGNKvLGQiOPZ6lmZxDApeB6P9g
	1lysfftmMUobymCEh1MGre7TynwhNmQfntNiAd3YulgNUm8Mu3sSQZvFkVu3fQ4o
	uDD/Hf+OadavyBk6qt8gD5I/dpHWGApY4+6OW042KfEoB5bVz85T584TqCg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygda7v5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso3065701eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148530; x=1797753330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=VaZF/b05YkCt62+Anw2/VLteD+ZwWwNn8ypTSRWJlR2hF6BB63MS2H2n0P3QDjcKXW
         1xq0H9TzPL0CdvQPKULd3GPZb/d87gZIuC4AGarpjnRcTr8ywDuTEErB+In4Q2fMecjY
         kgfBccK9VTXf5WKVnWrKI4+SXKBROfbIS+WiCP/APPuSq5/Wa7RKghvMJkiqETLforGX
         BUT/IpGHM0+8PyKO/5Y6rdmD/bVZhQ2MpxUS83j8+PqA4vkvC4GXQ7TJMQ+vNUlGsQgJ
         Lug0JG8pJE4aYsrweXs409vkrHXURhgH182PV0LqVzn4aY5GPDZVHNfpiTOG8SiFtWOe
         OoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148530; x=1797753330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=0vprX7D3C6vrNDzq54wFM7a4lIZ4fPv1G1Xf7dgEzSyYQ26ChwU2EDmQZI6tlWoMII
         9aRgXMvdIG+exAURVFYmlWfVuvUsiVtsa3NaRfvbJ09SKl4YfcTQnJKPtSfpLb4t2A6J
         IKkGsVOLCoTo3mvIs/9ENCjtm8LG0AeOxhRQFvofiQYbOusoWqgXGtiVuuD7Q9YL3ZYW
         moe04jPUYGevmOj9ibfXABjoBNyMxaNPlVo8z1MmMFbRl4G8/akeSGZltcz1MmLxwNm7
         5rb6Yngwzfp2cnZtlqKZaENJ7VxBJZOzCCC2mwcLGtN8gWO9uvjse4SJXTRDh7sEQm1R
         JtqA==
X-Forwarded-Encrypted: i=1; AL+hErEgAGKm/by+DrjwAJwiPZi6iyKCP7T3wk7ydM+ATn5y07YxNcBOZ0p+0XjjA+GGtY8CwFSCQrLO7LXTBvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Tb6ipMCppJP6G0zZtSOIQldhioLBcn1GeMJsJz33WTcVKp2h
	ROkLY/0sskbmUMkFPsPpIj9UMHC79kYsCTIVDJ2y2a7VpL+6DWl+tRCW7Yj6hh3KBN0fbgqN3HI
	Xe7IKxcRUukGhnMjc9kpu2MB7PANbAoiSYEMCQU7qnUuMrDdq8xmMJzIDYrdz+nZJHP13bGmF0f
	c=
X-Gm-Gg: AZFdTZdoaEhHCCqBgcbrJtiCDE0kK9RQyO9yvmmEsfZ5iDL7xO3uQembC2nztJ2DZWM
	49L8PLG6ko+9R+xdsAJoC/Oovl5QATUhKtyxytovyEXiVTLMdQP0KX2LTWPMYqBm3KWqRDfSC0d
	sYKFebBEyzafh8nD5Ub1IPtCA3kd/ndZFtCXHlM3c4+3asMLXuakncnhkzNil+WwpORsXNmNu8j
	rXKn0vHur6YjrzNjDBciUyJ2Orw24DGKMzXcP9ExrZiExxa7hzYgkjWkzePXbMMiZIXvlu4/D61
	Qc54b8v3LnS7FNkpfPJgJEhVhsapFZ9JWPATigZ3BJOyikaFbk232di/9KLvLnxps5fE+RpuOT7
	b3q/FPX+kQcG8A3GHYSU1eNW+5dpUs8xGqtslfZvreZK464Z/j4qbOZQClmFnt2LInkhYHJ2dxa
	cq1R8FqmFfZAlWXIs1+bND0/k/+lw9g2XgZVdBsY4z4I8=
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166636eec.1.1797148530147;
        Sat, 12 Dec 2026 23:55:30 -0800 (PST)
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166594eec.1.1797148529636;
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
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
Subject: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:34 +0800
Message-ID: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxXY1Eh69VD4n
 TCmyDexUAXwC2Y0WE8k8m7bXfwPrMnyzTZ3Fh3wQ56IvEXy/Dl5cJ5l4sIz70U8Fz/Qc8W2obL9
 RBM2kno7zlV3oZEgMaXP6LKWiyKnMkmZ17HCtj+xYR+cUuUd2V5xOqskF6NpuW4y0ZJgGzcTNY7
 CwXpLF+8FX8GPHQa1q/XFjuzwoDBJcyyIi4Q8qfRMnohooMiwvmdkA2bO37K7WXL+IDSLUISYhs
 nhPx2c/fI1ZCm9/vK5ugbC6XGLvjLcMHJG8HhzvAyQceKCfFlUnJfDlEZStplDkXr/9WM1vFB7D
 OzdXN3FFQAxOnR//6H1YrCVpcL56wVyfyXQ1JS0bl4rhtjK138bh2uL8XW4olz3fqduC85wVssf
 KF2hbtB9VnvdO2WU7nv/j2lEu9qbP0aOCXGWojkQSv6wdE+cJOIS4JVzF4ubfhaJmlH5vFiOQWM
 sm3UToGI/3NqhqyZ3rg==
X-Proofpoint-ORIG-GUID: x1TuI8kfaOSSC4dHOgtpDW45XAwfSQlQ
X-Proofpoint-GUID: x1TuI8kfaOSSC4dHOgtpDW45XAwfSQlQ
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1e4f73 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/L/5TAwSkOdO
 jz/s0VKVlSR0WAHHv6S9V0o2582+k7BYfpSPPPQsBceqlIww405ajD9chC68H3BUOE22eg37PED
 0OW0ZQ/1y+KEt5eYwjO0CFqBIBKpU2Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..177b5630a486 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4545,9 +4545,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x214b 0x04a0>,
 							 <&apps_smmu 0x218b 0x0400>;
 						dma-coherent;
@@ -4668,25 +4668,25 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x294b 0x04a0>,
 							 <&apps_smmu 0x298b 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x294c 0x04a0>,
 							 <&apps_smmu 0x298c 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x294d 0x04a0>,
 							 <&apps_smmu 0x298d 0x0400>;
 						dma-coherent;
-- 
2.43.0

