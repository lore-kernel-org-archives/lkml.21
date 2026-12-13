Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148549;
	b=n2pYFiSsUvtMNbdlhQbtuHLqxoqjRxIJXDtgdXAdmmA8opDLmqLS8bFI2qeVaqCzgrvU
	 ojUd5ek3ukYkrU+9PfEJRNPO/eRzGpgb4zsOgY6cBksFeTP4jDNVJiPXZfzSrFkBJeljV
	 H3/Ce0ZxNBlsfXvv4RZhHCyXvOb6EBPf5/rNdCxy1456HuHv2+hsHemgE5rflY3t7+1ug
	 XVVJXkarJKbTnfYbv4e6Pqolr0mHPVVX3YummW95+BACX2BhKJlXBQhTXOMjFivl1UnTc
	 SyAFGwKl3PlPGfN2CSXepIzqaFuNPmWzBI3hbIRNCLtACq9uKAzeahmulIQ78QvnGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
	b=vGQFaRThqJ9VSA77Ilc6JjS5fg2wKvmK4QznSvVohqqWdpJ31vp+zlry4f0k/0ytJyLV
	 6O2eC7d1Swag05pmTuNOwttOdFi5st+h5ZqQ66JLlutoWgR0Vwv2DD1WEjeVpFhdgNnw8
	 IfdOWqLmsqwni3PdVCOn7gObbaTQrRHxC7udLAf05Z5MjnrAoJ+9WNH+1DsMtdmYF/win
	 xdV17ibrw5I7cFTBt8RPx+8ImZX03HYUIwpKenyLJsIRP/SzwGociuIsf4Jfj1vsAogzx
	 Waeb0LUsKqJEcgiStftN3Ii7FTHzHKh7/4j/sea7nY1nTqnYygrg1hdkTtlrFK1cnBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72200606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72200606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD1RE7a3804019
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=u88VsDkhcPG
	DBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=; b=VRzk9Ie7jtQlB501Ec9/9qTQrNx
	r5x5KYujhvkkgK14nG4LG4YRQab2ABet+VRLx8Fi93nu1m4xo9XyYFkXcv3U1aq6
	/+qROBpHtaNOHdWGxhh5wvNXHi6VmbiiY954DQZTlSLzrf7uYQdA707Pe3mNCKUw
	6TfG9faTDsUSHAlJ5AqSTIYhvKBvDeOWwBb5l2pp+RKiKjYfnHo3zYztHGkGTl3s
	QE7+G7kIHwWNV58wO+CuxWYJuf02NDTCE/DTYnHILbawQiAUFAaMhPF7QU+7BU5c
	GPs/b7DxzkUDq0rNytT6eRIsCNPrIdqITmqe4GfsdsmGxCshrAP2wxmcLEg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqt88v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so7285946eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148548; x=1797753348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=ICCxe2VoqKRT3so84elaV/hqDKlkVH4Em1Bm6p3hQ66tq0+H3wbnStJzmf66n6qstK
         YlzcE/NaiLFpZBvwEnfZLMS1GF9KtxLS4ABNs+wUQFCi9J7sfE4D7oO/rFrshHH2kRC1
         nnAU4FcpqXUwHjPHji7ZA0eN8kqygSzxk5q2ya6AUsnbWrBTCCvzxG4tN2/RIs4sGld9
         /XL8dFvUfk59cO1XOZkXzJKZEoFLfOCuEehZwXV+5b3NXnt50wm58+KlUmnIWOecOqGC
         Rg8pShTZkei/zWzwyx8J3FRvWalGSctk4jk3l1rc1BAXMpN2zLI3LmuGOPdfnqbZlL9/
         Ioqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148548; x=1797753348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=SmtCg8SvcjTjBH4XHR1Ub3LEtKxiya6TuEIftqQZXFR3r4e+RnPO6/mFVHj26O5k4O
         Kf89hY6E0qw2E6JL/Y9zGeYPVzcpgbWpgSzLyKTpcx1fxCWHN4D6aw3bbc2j4cRTC0N/
         L4xLNDtSN+xvZejszMtgXqcJiG9sWFHhiExMfu1uJ2qKq+Mo1zW5tWKluiIhvIclvFf4
         NK3ajrfGb+8XU0mieAxTNrlXta85Z25JOrH331M0hVxIA1/vXTCFHpKRYQvOymRbZd08
         LiOsHokkJQ17wQPHFIP2Fko+rBd/0zAklzURBmHoma0m3mQQWvVFZq6budotD2++cI2s
         DrEw==
X-Forwarded-Encrypted: i=1; AL+hErHLjc4ps/RDNTC/9ZxZJvUAvrgzxzjUdXI1BURdYmBMlEZhJm4JX3YWOPzxIGM+dDd0qT0OHjYhMimKqog=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx4HZLWxFvykdIbOVNV0UW3i48bWUzZy0MIIK4QV6Z/WfoRRBJ
	LwcwGGs22ydwHmVxrnSyGbqyrD3mXcydyDcabpGcQ3G3/w51MHGlWQjXG0MW205WzmEweD0W1HK
	izGAng/sLswvcVxVsEWJBOeMeBEB4ScBwRYVKfkvl594zxYLtXCGOA7qFv2Jbq366pUE=
X-Gm-Gg: AZFdTZfrTi3zeCqLFy90xeiddWLaM46jfTOke+ylAkpP9MrXsP5O1L9TYLbioaTglsc
	4+FxqbXMrMNkAhjG2Bkr2QvalY1syqsSWwHrV91GhyEod5nqUEgg3UpChoggj4HBc0DcEOdz5yz
	nJ4eAhe+YG8tHqny5GnonJEQznckg19kI2F6wx613FOBfV8hVhzZ2Gj7ujSG9KevB/muo02urYJ
	0C+pSch/M+kFWQkherhlfjwseLY8CuXeDuDN0K7POaM2wdyNzeYtB/WrRmJaPaNEB7WQW20vnzh
	wL4o7DHMLThJPvpr+sFJ3iOPg3GqXXNGHgZTllzal1pRKzdmHlly3xBvgVDcS6hNEbRheDEn621
	y7aG+b4vrr+aLmSdrQcfz0lPCFRNbzphfUSv231l9DhULFA7JRebCjEmZUu437AdTkqg4zr4bK9
	yLCU0WW7yoqvnCGgFdMqifOjv/lNuRSRT94TokLqlbbxw=
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628244eec.1.1797148548022;
        Sat, 12 Dec 2026 23:55:48 -0800 (PST)
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628208eec.1.1797148547469;
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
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
Subject: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:39 +0800
Message-ID: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: ObK2h1A1KlFjfdgLUjkzYuDV_29ostA4
X-Proofpoint-ORIG-GUID: ObK2h1A1KlFjfdgLUjkzYuDV_29ostA4
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1e4f84 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=PPyS6z6WqdWIhFtcdWsA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXzxjz7e4TXpGG
 rX+kCedgmKlzSHuDkuFOQk6tRfLFzNyKkiwmWoquVV/Z/DaoLQ4R5V4CSauMMxiwnv5iXH1kXiY
 9BsM9oY3u/1ngUZq4DfYcgEk++y0Gqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+xECDkA9wlmb
 fRyY3fu++5gn8RX2H+g46ey8Sg2XWlu4OCpIzHrbAEXCGdsL7AzUURRAzHlhAgnYJfu8NvJnAQz
 SVzkj0P2VQnPUTCp94B2jeLz51v66JCtfkdtCnE7fJ3NZVduC/iU9x4qLF+rUUUHjFa11lzImdM
 oyym6EP/c/t7XrC1z1RH23OU5ojM1Uu9ZOfBBQqez3zU/MbWDjJGcvpF/Zj0Qp27tNHPkXxO2Ab
 h4comcsgnVVTPE6G/+4wZp19ipd2IDuqehTEtfLsv+0mB6wgd7opW26ouI0NHIpNG1Edd6d1BXv
 auaxuJFuHLAp2U5HkS/oj7htPvZ/5EEnb2vJtQMm/9Jspn653zBMmqzaghllzJsYR0QKR7n8DrS
 jNIx4kBeXxnzukfxxWD85AV2pF2nF9jeSPVc7jVwlG80es9mikTAkD7+EANaJDMzXVTO1ar/uXn
 CxiEa63PHBolFZN1DsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda0..41c892988ce7 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -7859,9 +7859,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c0c 0x20>,
@@ -7869,9 +7869,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
@@ -7879,9 +7879,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x20>,
-- 
2.43.0

