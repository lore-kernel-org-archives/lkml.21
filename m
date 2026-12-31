Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=JRjEjvVPf5DbZd5ndYx4McCYuvfjFLYXgORjES/11YbnagJuj7BEgVLS+42nqja/wXen
	 Im2McxHMAKm5EC2EjqxyAuQDIMeO8R0mH+e1WPLm+p/GCXf3cBaSiP9IuvTWuXr7WWHa/
	 VMmDk/+fhlQYcLT/ZJ6Rafltqwj4y5vC8d+wJGEFJlQACiKwxukXp0bUwOURf+Paqn59V
	 +jYZVlKDg2pMWYz0aWdxvpuBM8HCELFUOmWNeeYqJ3rpIuh7gkJSWXdjpv7x2EQXICKrH
	 Oh48Pc5teeLfB4pStHZIzFw1xvek3yt7i6JnxCjLIHWs/TM2WNHXEcBm+l1rbPbHwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
	b=4o2Qki03ujzcrM3INBzIDpkm3/ZUceuJi/PZxy9b9KJsFoX43y80IZrMEG8VZBli81x4
	 gAs8j2k/wJolSRyerGvHb6HqA6MxCanzMzCvE6rehnM8TBNmwuJMxKU/4WAIPDOE6FkqK
	 Nq7hTVfqiYjZx9PNieHmTy5ys2clziINuMdJv2ENJs4xqWoafP2ky2EjB2jHddp8JLSRY
	 y3qh7U20QHxJmyN9/HA262CwFVcJZZA6p40V6eNJjMhebFuF12IqmNrGNRldhm7eejjHa
	 mZaKR0N2S3lTkPuEUqulAgQndGRdMRgAtxBp1hTgMMKHtxHRm9/hZqdbFcu/E3ibxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978A2606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978A2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZCgC1902977
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=; b=MclaZGzTHKmhoyPZ
	W8hO0ANaB3RlAEMpKXlwsqNslmouQ9IT3KOURse1T4VqbsD7jvGI05BWyDC0voQG
	nWg/Cx5txPHwRxJfSD//zqywQLhBrJvzUVGDHuur3h9ZHvsJDel7sm10HcomrgAl
	MKYK95g7Vnxu+Hwteri/BtizVCvg23HikFakYZLfGndhu1G8rn9WHf9yUfntYQd2
	0zSqhB+pq/UuN+vA53vWGy219Vaghy54VmeFnr8UoZ3HgUNY42A7KumOBUVWOr05
	M6c/JmfwQpRfljP4FNLH7kxxHDoBgPh8d8KrozB9VFCDQ7AplpQzvq7Qzm3Ry5fp
	MqS6XQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh8qr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:43:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so4850803a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713819; x=1799318619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=Ok0vO+PRZG7i20CCO40mQYFN9NYk+dXg4dZL595wjuro70naOrvK38kEEhZEWegpmP
         sKRfxaHxTcPeEfsrx+Fn4CQDFCl3ejxXq8FKyEY2SRA/IG9U7L6Qx5KTuR4gPvG7GsxQ
         rH5vDf4Oll1NFAxLcJyFeU8hEOT2Y4cFq790WB1pL5K+q7xzYZzPmY902qWi9qHThcDu
         KM4tYtzyLjYOAhLRkFoa5eK9t/kAiZY2/78o0LL3n4e9X/rmEmJ5L79Gd36/bgPNQAjj
         oJCcQe4HmVvVPyEWiuJLF1Bjn/+eUxotVbMALYYiPKXNPHj5PLvy+YNzLKtAITimLiJe
         VkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713819; x=1799318619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=NBPC6UgOEKrQ45i4I0fQJxN3a3fugrUb4gOkjMmDX675ZnXKan+0yURpdMWaNbyepC
         u6ssMhRtRbGXhvNdg5EL/ucsLRfAuGBDbAfO3aRR1Ht/bJO0tmG4nt3ZzySqaPRbBC2x
         H/hbo3DtGuueih/Vr4e7cSEoSvgYXF9J2QYpt5QDV74CEQgobpViiCbh5YnB2Z6McQ4W
         XzGj4tlHC5ZTz4IYpIDgu3fUPN8xWZTPNxCJhyUIkzmrDTI+l2gIsm0Ph6QBYQR05Vg8
         YIAOkDbCGYiFtdvukgOl3mqlyqKtS/DuJRo2mzI/AhpmbItLDbNn0Kjxa6FdIKuKZwPm
         Tdjg==
X-Forwarded-Encrypted: i=1; AL+hErHA8S4RvMb4QxTQ9aO5MFXBxXBldSjmT9xg6uKfTKX/CAn+ckf+7TRsxPMdamS2Mte93kXqYnf/l6keE84=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQdDRsSioarxAj8PF6CVI531v0dQw4+NMOUJTiSontGsxxSuql
	K2EEOy+vmYpd413Y+MkC6XSlzrZ3hGkz+kOBzIxijlJG5sh27f1EHIv2tnjnk3rD3UGMO22i2kQ
	Z4jeA8zyO7NLyFiV9r93bQEuvlPd1V9uYGFhfR+HeWLvSKEI8m4/fKasfS1jdziW3MV1YNnrluJ
	k=
X-Gm-Gg: AZFdTZeZ3kW+MDoN2Ro2fSqEJRgAi9P8eE5aUR1vp3Otta8TLuKyjAFIpuPjwXAZrxm
	YCV15C+3vzJffUAsQcnFkIGrhKHRey5EmA9MCEe+jLodpZ95JZs8FjAvUHuvAlwqjT8Fef3U6Aw
	MBV/5k9+N8kpf2tdjIpSntCYBub0i5/JruJDdh7+GxRDAUMRH+CVtVH5XTnAgYDGVrguhupldGO
	nFGovdhhLfhZ0YjacZKfzEC3vWO1VhjKvbKI9Vj26T9UwXLGcCAjQcRm/ONOpV2AKa0FlhKBOX9
	Ffwq/7L/OQYDldJe+nz3nXzM6EJp6Z8Mdaf+ykZt4eTUdPsfO8MiY0r9hHGYQsZWT2FQxAuG0Z7
	jKQpkD+651DP9CTwyb+TE7Y3wwTl3QtQ0AaxoYkoZxMEH/zo3uTmdv/GgclDR/lpzv7gj5GIF75
	6n5RO2QRBApsXeyQ==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432788a91.46.1798713819206;
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432778a91.46.1798713818671;
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:55 +0530
Subject: [PATCH v5 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261231-thermal_bin-v5-3-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=DlJILnnIwPkNc9ycxMxAczmYCMYuq6dLS+tb5ah+uIM=;
 b=PQw8RNH6Uvcvt6ZbapM3moYjGTlI2RT9G+YTe1QPhzR3qLev4vABtctFrPMKfpP3KmmIVcaHh
 9GjnC+gOJRaACwz9BiW4GlDqagL/KjM8gzjRL7ZLcFGB9qP7NAZxAY0
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: UfTudfqNidBs-xEfJkHeMeJM281mkLkA
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3631db cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX9G+yBiYr3ige
 7JXYZqS/73BtsPBqcZ1hTQKmhkiZ2QNzVOLz+3qB4bqkytPFiksFzWAvu/X52PXZTRpOQa5J46r
 /79WpGLPrdwPZUw82Zc+VDR1ZfUm9Jw=
X-Proofpoint-ORIG-GUID: UfTudfqNidBs-xEfJkHeMeJM281mkLkA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX88jXZAfZlwXw
 gCtlTWtd9lI/aDc3dOsnxScr9m+Yil5LNnqJBthHw4QU1gVNkY1uQt21D+bC8+sMMefBOt6aTX1
 MIv3wFonbrJgG4A0d9m3yYpZv4/rRSuhHIdxYcSQLgS6x0/rRs2sEFb8bSAjvv7hEcdaxyG7mCW
 bpg6I6EQxdgX+yLwcl4CgvCRdHBI1fW5z1DAvHC+DDj8hFU2qwMUJikPBpmuNHpU9E4aCb4+yH3
 EBmQQ8eA0YNnjCwrKB0AiUGLCY0rlVUA4xBwo+zZu4uVRqvYEx+i9MdsfVVV/9//ZsrsLx98tZM
 ufOhmNJiGS3oG04onGm4awymOykhwEn9YLC7Gdy+bA3nZQQjyl9jOVuZwZRWwiILf/aj/gGPUt3
 6hNUoGVjLWOZ1cyn2Z0sLm95POf0S/cZ290835peeEhEKBO/Y2Gu0SlNMzAXCsmlMzvODvHlX9B
 WYlopwtT4Onh/ZAT8+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..a5c4eb46ef07 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -67,6 +67,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -246,6 +247,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

