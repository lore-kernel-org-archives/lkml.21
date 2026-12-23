Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016364;
	b=XosZ6TG0RydwHF5B7Y4vHw3tr/fKXj6qw/1jCEsFmHh1OwcVBdbVNMOkGVayGHdei/CK
	 6lX+8yDOudQVAnFMtjOBIkTl2oC9rwQ5qPmkihIXxU1lYlCDaskLWzNObgNVoD/0FtPur
	 rcHbCi4h9nEwGGuU1gvDEROruRRDaxJRIVvjwydjJnexxnxnNac/vtDxqoeMycozyGnVm
	 bSgTqvK9EwixmSiFxyo2SYr9CUZvZIVYBm8om6J4fEx0HQCWV45ZwrHr1kA+yCpSg3G8Y
	 TFjitJ7b1PsA9RfYfg6V0KALFVk595fmK4zzuvAcWOjmN+nZr0hi4ZsxplLDKjV1xOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
	b=4/xctfmRk2nA1MrZ78vXUk8/r4D7MVdg00KrwCZiXk/4dyCKDk0UGLHOo7IYR4Fc54bx
	 Mzxsn1K60d7ZpzFUxp9MEIQKB2prmsBoGX/QNSeDdLzvnVuqcpmDJ/96g+tgUMyzcT+ZX
	 jgbgi+4ug0zsz4y5Hi0hTny7xE0vYs2v/wGS2r7/HUF1ZrS/KLdqanrBMjzyqoBYsvtJc
	 ukbmB1PJ5Lj3qPJMRk+CHxLpMwmyt/Rult+Usq8F2sVj6yHoaFsYFOjuUHL9xlWFjcvNL
	 QHXNdjgt6ISec0Mu2e2GgKaGqbwB3kxt4vf30MQbfVyC4m44RkYJv2yOOWQ7NOpgFfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873C5606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873C5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p3aP2160255
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=; b=e3HcZxkT5BIapDBe
	aQaFOyjvVAYIrKBBwoJKSgQqUAEKJXqnOJnXSIGaergq5/el22lu/xw/KoK6/kYT
	55CDf4v++9dooHveEzWGGTX9D/pVuf/jZIUvnT4EtccvitokA7r2Zb65DpxbHlfa
	b4PZhBvTzvqF/iDe9DmP6gd4t8EsL4zxE0HFdqNflewNOYzrJ4VyEG8sgvYSnzs4
	cooIVEH3QJe9nn907E4cwu/jc81arsxjCj73PDPavDYFre+vR/OHFgEBeVMGZBaW
	njMYHYADlJuUd27ZWGS1rA8FfxXQQfQCDk6ASCWvDjSOnR4nWoU84WihKJLKREwd
	lnFl2Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8axu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso24886825ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016361; x=1798621161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=Nmko09+2OOHNcTZdQydTPZraG2VQnrShfqdd/VHOcT34CJJ1C7Weo41Jh5Q9UI4/mH
         2TKRs/t3YQTNfZ96flvUf7zBAWw0Crskv+AQX8bGH4InrRUlGDDf1c2hFm9Bj0RQCqiJ
         JHtCOAwfTwC8k2KQCcXHQoVzaBETAmfDRK1l9Fi5m0kf5DWmW0/hNLSN+e94YctEJEby
         uZgiw5l7L8lKdHvnsxmmMCTMAp+EuFu04GL0psgYCYIPmQAmnJNVPkS41EgWAG2iRj7m
         7MjtsO5ZzMlLNvqPWCkrx0Q/tpEdDbza92VeS4fXgMWGPjgv/QjWawseA0p8e3yQATnR
         BmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016361; x=1798621161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=Z0iOXMR5omwyOzvSk725PRjj8pH3/jGgMLtKVhu3UNy6Ipob1g4cpNT/pIYOXnXs2P
         f4teoBkZtlOEzBtSG037gtq98JT3doPVUyb54yyNv4AnO9GUvZKd1iE+b7OhWChz1PPE
         UgUEKQ4kitndp4Eebv3VfEt5xDsM+dtSZYLgY3Mq/Kz8cLgINdSzlZ+M0iAlW8huVMlo
         10NmwZNMSIv1nVaueqVMm8T78lrg2YGF03gj8Ezq8IOtIiymfL4r3kLvAgRARyLU10I7
         P7wI5nqKk+YMZFaaHumuvgvG4dPOLcrZviREMyymTVmTMQLK/PTUBdxT7X5fCxf05Xmw
         +xAA==
X-Forwarded-Encrypted: i=1; AL+hErFTjRTyQEnzCj5WdcH1+nj2SOnyte/oFvaI9uzMjpUZyeq/onJrBBpqQGc5gQSo1IyeH/LBScyPvhyDwEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5JgXZvhGnQtkVb3yR1a7B5fr40geATzXrNe3O0ZHthFDHt8kV
	dgLxs14fmB+aNfw1uSCP2+J79v1bLJlRdoWowwGV7XUVolyCIUADCXD7sr/8rd35ongCiyT1u9H
	QCpq2hKpBo8OSO7yHEbZK8JaNkjMNyaa9IZ9xsxEu/QokbYukBPV6ezZQIKkj3mq5ow8=
X-Gm-Gg: AZFdTZfDCysQhp55StqOgz+POPx9grAmLfiE0DtbMpCzIuw/Ke+SB+k19nHJmipVevu
	dx5IiI1L/dOdTj3ghjPIJEoejI3eP6BSqiopV4tIJWtNHpUz4wo0tlz4OLn5JbwfF72GPsHxaxD
	PCUHdleafakV6vERIKUrXSuEaQpjUBRDRtaUKU06CJtzO1pbha//Vc8xejAGfDy3c7bb8RsxJ8H
	0JRQiacZvlRC/Xi6Mv5KeY7eFfZi1T4biW2OQjoZaKOAhKAeVRqqxL1As/TsdI3AFjvYYJ87r2t
	u8/MstwLVApOqj4UmGQAcMEdPJANOXObvuLpFNsquubIuYZtZQsPjxSlkgfl5kYkaxhsz5HO48f
	hsZKG667VOM2NZpGUbRzcRzjBkmnWnmrGC9lcuskccmQT/gA1oUf1367bWvULTO4s7djfUV3dso
	BOgx/lL5xeZOJhxs6YEuglLd1qYWBHMJA33ZvQcV6gt2Rw9jIqdA==
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434715ad.2.1798016361230;
        Wed, 23 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434445ad.2.1798016360782;
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:10 +0800
Subject: [PATCH 9/9] arm64: dts: qcom: glymur: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1219;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=hpF9uC40Ei6Yuvoba8YOP8ij05uCRfoeWfmXiFpgGkU=;
 b=abWWM1QA3bPV1sdt31ia8O3PPJoZCrmwqPcChw1eZV/aCiA7CgazYzs+DmkHm1CW1gexutIdC
 qdgByUc7IDOCNow7fI5p06p69iYI8E8OG7LeHvI6FdA1nnA26dXuR21
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX0f182mdQtsre
 EA5ZLCtJ/IHEiiz5jCUc5Vl+E832KZEwreOHGdsNinQ925SukiZiTVoD6y8Z+BNtn2p9obhSw3H
 2LoPi5kSdHdy/VcyC0AEcPbWKUxIBEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX9GWSTL6OSC2K
 GIG0bbZSGVnM7XrTExrqln5UBxiUSfcgtvK5BEcb9+TQeV/6i/EC22N3FxwXixFlcfELzqk88YI
 k2qVrsRegTnbFSn/lfgoPsbUX6m/Z+eiwV1UERWdm6bLRYjS+P3ODBKwx/wSBXqUreU5VG3e4hv
 aV5U9M4G8c/jQ0357on3JUlrQMpYC/4R4Io91XwNDX6So3k9wGtVLkNFWf48xIIXLOlp6icAwzL
 /WxcaceH59RMGDxtM9zskcCnucZ8RQiQ2Lp3L/hGImNWm9mylcuFlj+dQB2ZUaHBUxMNWHORIMZ
 91/E0nAH6mCO4Z/Bok48Yy8XtBLKjYGiyB1RTIM6YLku6E11OS0xGfYGi/IX9LbfFMO1d9IjL8t
 sNwmaSOY5okJyJW2clXvTkMVdYuYE9rCPOa9kkEnTjGSTo8sd7O31OHJCtdgnZSGEfm0nHZQoco
 DrfCoFMoF6pFQunIwDw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b8d6a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hXPkmdopfgIuQXmDa1EA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Sb0Qx8q_OHjM7BnT-8BuFxXQC8sbeuYE
X-Proofpoint-GUID: Sb0Qx8q_OHjM7BnT-8BuFxXQC8sbeuYE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Glymur firmware parses 56-byte dump table entries, hence the
qcom,dump-table-56 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..d9efec42fa80 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8233,6 +8233,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,glymur-dump-table",
+					     "qcom,dump-table-56";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

