Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148547;
	b=EERKPmwiqlnr7WpVnSnIxq0vcLsFTh4R/2+biU4cvny7jFBIagh5xk652pqTq9FsUeX6
	 MlafCf1MeuUmDYmF/hmjRhqJRPLrZuekyB18hvtQF7aGXT1k8Gx++f3/JXNWMqJYqPf27
	 EXGFi7qQRPunMmSzGWhnCwX2g6Pi7OOuL29eznN7nbWMFaoYugWBj/QXjirPWvnfokDGT
	 sTxTyqakxSw50I1XNa4mdMYt/z0M/9BceaWyTFXAB4rlwke7RH0AdHWuTcRQYagiwk/yV
	 01kAS8pL+lUbm8OpYUv9/ErWR3ChX3hXunSiLV1yuyByoK/+NYETcrYuqOUvoDz7/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
	b=gegoyIzwSSGtsgmK9G7rSzJfaEetPDQ/82epQ2YPl3TnqGNfX8z0YoGvyEvqqRfhiF73
	 wmAR+s4Q8kkY+ZRE3MAruI/jt3h+pjx1hxmLbPnF8o8BZNbKy/f0tXhfzXKo9X/2m/vwB
	 rw9nJzHHC0w4xPNZCqhRywxgJ42FCf1vCfdDOc1/tQBnOFU7feIbEPGc1XFCh/G0m2sox
	 IdWRsV16aQcc+y/XLtPLCx+mzSdwCLF1FGVIYX6egrHP0mORa6sKfKdJ9QT1HY/+Ja/BO
	 xVeWddV3sN3s/8gevhNiW+1AFR/QOaS/5CpUwTlJq+94RZ5CwpD0Q8BUqgBaVbWaLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S/FvXEc3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UI1vex78;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC17606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC17606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S/FvXEc3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UI1vex78
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIanD5072465
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UWcpPRPqyni
	rg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=; b=S/FvXEc3R1rEDtQOAu/RW9N4P60
	Oc02AtA60MFBT1rdIF9RtcjGs8BDrF1sHwjbRTqTqXNgXp39IY9K7Hlm+hCN1QcL
	fDC1LhZTBB7m2hr1XwbXDzlsjJlzrfOn3oXE7hgLxQdvEF3iLpnicoA7S3tVSx/E
	v2xke6O9Fll0zrHaJxWqxo5i0cBgpWSm554abD77EK4kJ0/I0ipkji2MWrNijf8G
	nhkcq6U9J6KAukCMQl47xepL7XYWkbvqQpyViHg+xJtC89kHSbbpRs5NZICk1PI1
	bFy6HuBNQtVJWOTcdO0y+saWs5i7m+Rv7b+A1z+Yju33rq3R/T5Y+9Db3Lw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt89n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:45 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9109379so3639005eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148544; x=1797753344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
        b=UI1vex78x05Z/e9HHcgT19eYo90WpBaQpwVjk8cZXzFbhOn8CxUHM+/MiAs1tlGpsY
         rWL/Jdt5Z6+AYhSFciONhKcL4251a4aSXw0oaAeDokB4QHLMBhYqkh2oj/q9lz5YAPSK
         eSQvK9sQrOiGtJpOvNKDdUAdRt5reEMl3L0qjR6BUidy1rwZNHLL39n8lMFycchS+GVi
         /QrVXmQdNv3WovXYzOcKYSUcyOND7kmL6PMXzedkU49KE/i32+gLfY9awiSGNOlW1t+n
         oWtM8tRFusJUQoy7CayGkD/NGSFRZ0CJg7CVrRJwJihOlTIeoF+whYfExGWjD44Ot+t8
         Ss+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148544; x=1797753344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
        b=Pdli8Qv3u4ZhYePoI+utpZhektQAVrwX70RgZhBg1vAIz4WIFQerGLfwcAZTSBKt08
         iUc+3OdVMqHmI3wD/50B0vk3u2IEYo909jtKUg66bCXhRZ60oHH0yKl9DkMBBVXpQ9Ig
         wb2LVnC4f/agswxvRp7aHgdrcczdtsfSz6nJC//xWRNSEHhvb9D0gKaNfX3o2QfqHl8G
         nVMypJ5wcqXITI02M1knq89QbqUsAqcDQOVIZ8cKjzLu2NtkU0z6rp8/ineJiaK4B4HR
         +Eg56FRWlrACnrfOd7C7Xc5ovr/CMJcC0BUc9eb9Gb4KYsPr1AicmYelKw2T6NdbYKfX
         YbMQ==
X-Forwarded-Encrypted: i=1; AL+hErHxTUgowCB7a8xhyutY97/5rlYxMMozuyDfrCA2eqXKT+xRPrnWAFmPIfafwAj3A09yVpBtU9oQvXTMkhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7NaaNyfiCiBTDfRVraGmUzHvEwJ7TzLBI5sR+CTEb2D3gtwyz
	pwD4Xk4exfRXnBQo5j8ASPfuwuGXNQIfGbvwxYn2Oyduhbe3s5bYgxJDIbQvoKyqqcgxcbGSzz9
	yZ28TcP0B7lyh7b2qk0sFXOdVVDQGqPa2epO6uj+4TsTKpAOkEGbDDZyr3Bu/F5usXvE=
X-Gm-Gg: AZFdTZfzZiAoRu2pQTNeXJGJNE0bu6+Mys+tCWG2dA/GehlL2iidtooJiq01Jbw0p0w
	AoM+4DQvS7QHACXa1leGxS7TYjEeceXDzYvFaxflrmDcZo0+rjVooqYkWT05QMYn2SzWYTKPWhr
	3dyw/0DMpUaLnuJE6B8HmlGZMolFZaNMaLNAJstekaPswUMf9fDccg0Zy70PXRGfbfzRX24yzHt
	kI5Tg71dTJjbkkjFj1y75yEZOMq9EPt3AL1QjSVyXL25BhF6/Zs0ceFIr1RqR0s87uDhBXohlYi
	ztmLUtvOdqeyWwuN+5RaKNdlJOg7jTrhKHGX0+ejl+0pknVL+Yag4l2FJSn2lZUp8QW8OEL7MqT
	RmintvF4+YteMLBzarPIfOc7oY/+NvZ6sUduI2WyDTDc7cV111Jicp+S8wgSQpjoeZyOyP0xt6h
	NIFAoua4+JnBssnCAVUIWj4uLSSFuTJN27EK2SDniZy8I=
X-Received: by 2002:a05:693c:3942:b0:389:cbb7:257f with SMTP id 5a478bee46e88-389fc9575b8mr3371394eec.26.1797148544621;
        Sat, 12 Dec 2026 23:55:44 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:cbb7:257f with SMTP id 5a478bee46e88-389fc9575b8mr3371366eec.26.1797148543967;
        Sat, 12 Dec 2026 23:55:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:43 -0800 (PST)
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
Subject: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:38 +0800
Message-ID: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX9vs5X89VZgt/
 SR53Y/nLJwEUSoId7qURV6CVqqa6gkluj96j3VxEr0HDOORCaY2kJv7Ulo8nh8UDJiwH0uBmz9M
 YIFase2Ed5YjCOtPu03QqwfKt6HCV1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2uFkqJeGV+Ks
 KV1MlcG6TsVjC73FM1CXUr+ETeJkienFTihLk7ZlRhcunKWniIMPDI4vao4KktGl6oRydCmmUYM
 WJ3vtw9YLSVFOU7WJspcvuFzAVKHh0ahbcklPkqZd/Bv6UV7hjcbV9jHssZIfuQu8HFSmnPt4q6
 fX1LemyZpAXLvILJ11KjjGk9U2cYNQuFuWSuKiZGCtIRilVvvTi6y7jdjolyHmd3ZTuWb4Re+zm
 88YB4TZXA0AWT4Dbl+RfS57fZrtP3HcNtlnGmb2lmpMOUIOECT1Zvqw1W91FlvLVSNDE7UDnRDa
 8INjvtuSWoOwEzw7rkONYO3ktTbZgFNEgOkH+dJI7CElIduOm6wjMDedYfb+r4cJDsxivkrTkXm
 3J5tnJ3fT5jB6670DQceGBkpWhQAHcC5BXMXkE6UiPA3UTl5V5DxUBrFW9WB0dGvB6G3HSBoiKt
 SmfazmqtPARD0EHu4Nw==
X-Proofpoint-GUID: f9R1jhYPgnKq7ybUDEqLPXcp9NNzDrn-
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e4f81 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=pFukVYpJP_3fsnqRxEgA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: f9R1jhYPgnKq7ybUDEqLPXcp9NNzDrn-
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

Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index 0fca9662c64a..5d96113353d9 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -392,15 +392,15 @@ compute-cb@9 {
 					iommus = <&cdsp_smmu 9>;
 				};
 
-				compute-cb@10 {
+				compute-cb@a {
 					compatible = "qcom,fastrpc-compute-cb";
-					reg = <10>;
+					reg = <0xa>;
 					iommus = <&cdsp_smmu 10>;
 				};
 
-				compute-cb@11 {
+				compute-cb@b {
 					compatible = "qcom,fastrpc-compute-cb";
-					reg = <11>;
+					reg = <0xb>;
 					iommus = <&cdsp_smmu 11>;
 				};
 			};
-- 
2.43.0

