Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429209;
	b=mn3Wojt2bfHCK9raAM7P6igVBJEHcL+LujS0uION3Kuzq0nqJtqt+FLjn17YW+NiJ/Sj
	 NYo+iA292RlesK+L0EPe0RbpSGezvaBKlfw8J1HeSB1MJXbCaURjEZF3A8Vk8UF5/WFRh
	 KKPkpRxH/SbcJrfHZRpSvhzjFHglG7uIRTv7zb+MGGpdZxYSn/nbr4uDNHVUEgO79InfS
	 JQmDZ5GCIRWGqd9yRmQDL6PIg45R/4bD04vtaNKk9Ef1NRQUwmxY4C3L4pt4+IkwEGK92
	 ZOc595eU8Uv33nARPLuzrlxxc/nQa9DL3RDlBGhS7IA9t4CIbNfhGKEQaUuQVylhKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
	b=T+daecV5BNAMMibO9sDzAKEAtAN75kvrGZiaHOaxC949ppWQ+CTU9Tyo+A2Zpji2pjsS
	 zVSvK0S3uRr1qpEYbHRUdhM6ca1VCgQZ1QIXf5wmRgY2Xf4pp1SfgGweKB9h6pgaLBQrA
	 4xeBBX9M745WypA5YvT+axenxnqY5DzCj1rj9u2YVJULnlKbTL+7dOnA6uEyPp/pI7yDT
	 cKNCx9Ywi7COyvptDlX3/n3/DllIQXTO5KNFrLNU0FsOU8NT+tUZInB6BBk228BjoaeMy
	 K9wIr0cb2wm1+Wvcvpvitotop/awACP7vVK6UclIikiLvqd0Z6AxkPP/yIxfjQ8YoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA1606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFEL3909887
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=; b=HlggfccUasHTGgpQ
	5ulCqJUQ2y4zwYcocvBzLXDCWQL8WWIvJRoa1NRtskvKdc+1hEUmMaNjIBOOCJrf
	W4QYI5JQ7qBG/aJagazafzQH7zE+cpysdxXxpXFk3HAMmVuHMLWrGVgUm/JQhgTk
	/3zgnSaMCTL0CUCsL5RwUOOd0v57o5INKJN52wlxMCVw8gtcXqwnRZLziwO39d+v
	3PIGHbZ37SGFe93k02Gb+f+YysOukM0E0onUcUDWa9qqCPYrYG5yyD/WtD8sT0mN
	HOTOqTDscT3+MzJ+jn3hehPPgmFv0UDn5dvJX4BevfYtihWmhF1hm+YU2jCWOMPn
	43u4tQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh30h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56022179fdcso33984741cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429208; x=1798034008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=ilG72+086swX8Pk32bVkv0WoXJ978HizpUcx4LwnfYjv/Rj0Usg0VlWdOTrpgi4vGC
         Y/uZDtA9S+OVMe8gCF7T1u4pbCz2nF3e5SZ3eg9RI4EahB4fpeoDOJcvdUr8SfkXw+cO
         gtulW3d8R6HhoRYyeJ7fWVDqW+cWLgObPDd9S3B0BIfvZMvQxFosNeaZd58g0tHVifZE
         hnNOxA1zkS9YNKRlFoTj6zh4bctzG075e7zwow9BPMRvYBP7APOfVIB6CrMB5pOJ2koP
         vZIZPwfR6LUdVKJdwValfDYxmKdAKMgmI1PjvmwBPclOORmFfb9RUmlTc5TKJ0mDc8IU
         8Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429208; x=1798034008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=mDzHRgEz1q1vUKy9uwYc3gWCx4ePzzXrofYuSrGxEMl+Lc/ZKR0GmNeH0XPnlsIgbo
         vhMxU4n9T5luTRepGNCIcH100FOdGVHvSJjKQ2LgG3sIw2GFTlhg0uXlSChUAmaCI96u
         T8nK3Tbf/Ff6J9yzMf5mkUw78GxiUEIUuWMZs0zp3+l9/xO+Tgwn6GerZdlCPein56J6
         uGa6cyCelvLQEbEQ9pJ8gKdMyPcGdqR5Mf0XWITnNGD6LkGtlD+znC/DTTut6ejvY8e/
         I2wjba6cRFYBJbzcwrm6yPX7qXGntcZHqWCGMFdyZmHXzB5BtNwAAypsslPiDIooL1fM
         nbbA==
X-Forwarded-Encrypted: i=1; AL+hErGs9NpQUwtHTEOul8SHKAc/sMj+tmJY/ep8zHDdlv9tZFn5dlGskoFZ2wd3o4Quai9oVDpEgVmJg+tPEew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgOv0teAtVsJB2c9L2d0lEPtQSsV4zGyo8+aYojiYOxvy6tdNg
	Y0cdEclnZJ2NbRS84ocrLLvlhsAJKW6EUUffhU0jWPodzAcvd9IAm3rK/RutfSyySZa6fCSHDfW
	A4rA3/acbcpxjhv3HYVk5qNn65pwSUq44sCvnP+68RnsUHBe1LwdAnW+7NaO5IQylMIw=
X-Gm-Gg: AZFdTZf664JyRCkm3L1TSqlICyQkRBdhtTrZO0cEE2y1XkqkZr0w9nAeqWc06h2bI7H
	QW9LppJI7UzTnruPsmDwaSNPHJ6vxD4xENQmf9jn7s13b/Dop3y6q23RJu2IDGUHxfesVXJ21A4
	YrVNSnI2NPqvqGRQUqq7mYQohCBPipl24L01eRUzIBIMdzHmUj1lsaUvmdoc4F2qsG1P7litBCy
	hhblc0qC3pmiPx1gNhU0OIsd3WoHQhGNSYylnSy6Tdm2TUJq/yEzcG7ORzUZMz2HcECWzzT1I9q
	ecllFIXtgUyRFascOpdPbUm7V6GmYoQpw0ac6QD47cK7AX0woP32w/Q7Zdh16IRNTC+RGjo6W6v
	EFiDAZyzGlkEyvjwKmgtIIzscLdEwRasLv2mAVcrRU0HJPW7X4mXbWXdPJA1DtzrPGG1sI68fn6
	uL2SXZ3MlHH4kMm9F8rElG24yIix/+Y2uuc3qFpnHL38GO9wb1g/am4U1Z2Ff3iMHTvILkob4xj
	A==
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43615021cf.42.1797429207831;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43614491cf.42.1797429207224;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:09 +0100
Subject: [PATCH v4 1/7] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261216-seca-base-dts-v4-1-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1799;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vL+sZmlm9BcJgGS14cozkrZzkCQXR/ZvwXCxgz7k0Hw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSvB4z3g1jd1b5lWBz1u8XI1abUT/Tvkb3S
 XZmQ4zSk0WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w1hQD/4vDR6Cq/hUgovMY3ESO3jd7DuizyjEgEHQlfyZjgPYwLNgHzxVSwRX4tnb+Dcfshynv7Y
 9c+1PPmL1OS7ENEVtOHCfd1VjIaCuDfu4YqT33nR6nzimJf8GlNMHJKhWSFzIma8v2aZYZDcJrd
 /cRy31/MvtzDBvVHfzCp98aOD6iGRWmiTK9ti/EqpMGzuiegYrWL2KfJVPV9Ia0yQXA7MFor71t
 +woidvOT4LskAZF5T8zVCKvN2ym5yGZ94dYHf/NKkPnT+SriqmZYlqSi3YD0UyNXmUl/OJ8o863
 G9FIj/clOZOFEsdBrpxpaNWfmygPxBkQiz2jr6FAL+GnJ8rhJ209j4yzjPi+GPsFe6ulnm28Btf
 6UY8wh3/Zj1acUzy8jsZX+8chIHtMxNRqa4c12BXkcedBD65JB99+V73bNq4HQhKI3FFFvS1haF
 9S8ScMzf8yLauvfS83yNvSvRMkrgSe31/K0mAGG0cAF7TCFbn2jQBBvmAwUyhlVD0q5VadNDBsf
 0ESNyGRQphBldp7uJY/dDDsUmCxKR5UTxJ2H0//OQXgWogbMfFhjCk8xNUFCLyFdsC9phnhrWpl
 mAvpsAdhTKlhGJyaDOCDBbs+LKSnqssF+PJsljoPLKuFNIOCsWGCtNRi/923/pr3v7yWqurk/7r
 vjb6d43cs/EFBEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: BOsTWSn-MXtU9l3sB4zDHkgdDfnDSKHi
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2297d8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: BOsTWSn-MXtU9l3sB4zDHkgdDfnDSKHi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX4jXVVPT2eiU3
 O6P3qlzYMJGknBlohOkE6ZL91r0VPeyMFErtqJmJlBQOv7ao2lbZb5iBqCxVLJ4pMB0iguq+kfZ
 0Z8Gry8jeLV7SJ8brkv3BryaqbU2sc0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX1ZIj2IlwKBX0
 VWc0CuKQEtqRWmcLFMyxIsims1bFtxJ4yW9p7iNY6f1pb2nMkreX74iNs/0Bk4aTKiWMr526GHp
 ZkTywwxWr6BZY4SUCIx4nerX6Ufp2FsngkLgnBTnnbaq28LG6XQ02waFGx3uzhDMdyJG44RVqgf
 ky1cyEAZbc9KxJOLMRieKAfXArb95fEglq1sJV/reuAteil3fYywlzvZaVIBxRgbC7fJhgUqQ/L
 ZSHW1+4m5MpF6DD3FAMsC84odCH63glfX0DjJaiMza/I+V4CHssYbMigRX+CL9ppStsCw6E5Jle
 X/YjPYmPiF9ojJKmK0kkmabNNwLUyRyHzAJjABUFjmwg5tqHg2OUvLjxreLGApFVD8+NH5A2x3e
 ik5sdPxHlz6jOePe+lU7i1fCEEuda/OLN91YUBDIvrJ+jn2W6Het2QMMv0aljnftYMcvTqzHFWR
 zY3w9Mi9nDrjlpmU8sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

