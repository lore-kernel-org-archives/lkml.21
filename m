Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808582;
	b=uCyVE/SYemRUB+IqvnW9kPh6hAHt/Jtwer2ro3qVjm0LTIyLybMR7XmJ4RKBNlg6fa3x
	 TG0h1Fbr1xyf7RBWTmMh5Un2EsHV4y013PzUAYadECWP5WsPKIFu8A8+n6UhsUfthd5Rn
	 duEg1QLBNix7CeJb/a3H9XvTyWwTKspESSq3iMXIh1RsNYjiHpCn2wHSliFRxSHxJylH7
	 5IhSEEN4f3qeyv+IyQrNXzMLIWVIQtQ5aDuNUEz54XfTlVUYLsnt7gWFnMtUGsfUh/Xf2
	 siXKZgfmlcLU8IKjFVWfIeSf4ivZzPd+Hf7PZuj6Msmu18Kl81OnCHKMp1NZ33efn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
	b=LanBP9rsV6JIjsycNpfl4KCxyErrET2kbT6+3e4WxD82gz8jvfKe/UKx4uFwBKUqbgpr
	 weSIVdF+ZOWJVy+HGk/QrplcdGGqC8Z0I2LKw1CVnwFc9T1bdSU9yrLjG3BcXHOVnfMK/
	 JLWZoAVaKza+4TkdjYnUOHnUTnkePEM52Hhd46kk1APN1S3ezAls/EU4e06FEd1shvTBu
	 8RsgcOVaRQyEYBhOVsw+76tt0GuDDpo5rnHJKos9QYVgWJw3L2HFlgoXzo2HtrHBs7CFU
	 SbtSJ8RB7huDsg59rStt/IVsrvAlcv0d8Y3FWz2HAR3AQ0SBtTyXWe2Zru9yRdD6bJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D25606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYQT709073
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=; b=kzmz8+WrCFwtHrbj
	Y4YtO/+god6i0boVK104HG+4DQRA3SfOIIt1FgAIO1ZrnEnDsh6q7PpgAkw8eq4b
	F5ZT7oD7WVSlhA5/nKY1ZOm2muC9iJ4lkDvgBlzbJ/NS2w42hsM1eER+Jyed1Wkf
	5tTityE+pweUcL/e4/HQonhpc0VRNKNo+aEeHT7hU9lYGgrdyCKXq1AUftB/2Lr5
	kxcF0DwZzvH+pq0RbdDhb9kqMkcMI1adQVCKV8x+SLLOiHq0g/CVvrxr62Mn8A7X
	sBfcVIR5U6fx7dQrKJSlnle/Bx5SPCFzpJxLF/CVyBfQi5O5eF/o90puXnulWC3e
	s5Dm9w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92mvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:40 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so7999305ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808579; x=1797413379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=gfSD3fUBmoqTGEMtjzW+JRwVR/UGBNBPATAWgOX2VMz2BvLD3M2ax193r2eGjEq2eo
         NO40dcAAQv0eeazv7v1lSVx0R3Cs/uqQ4SIOr+iXDJ6kAEoWGgxORfeeL3cbinbVam7G
         1JtFv8TtCdx2Bpcs/QOoy17E3/UZoB2bOI8l4zdGu/iLnjFYjjLtrefx1DTIB97ZCTdO
         juPS9W6aN8rvN00cUkkH+V/zvTWhlCxYs5ydS6MKc9mg/z0djX3plAhun4CrCBDDi/Jp
         hl0xfxhCSXu6pKJz6etYXldSdwWuvnCemPDIaXJCew8GyvxqDgGBlpHBflFbwq6BiArq
         v4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808579; x=1797413379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=pM31Z50wBTbNofvCLI7Wng+lK2zkHTo3yOLNppQepHnuC+WWX1V0nyUJ/9wLwoI5Ms
         DgReHKQhEVdmyG9fgjCOxVXvrTJHdDiqMw0MGnRJ+wMKH5GsyKI0sEbaYUrdDffl9aIw
         OUWfMv6p3uNbBrEeTXDVHEVxFRzhy3EcTe8OVbYacjI9VfULNYRK5II7J6H6E+DWd29H
         +Bemkrk/Em8klmfMkcBfSxI8laOFsRXMP3cYB6PSxRuMlNhaVflJe8qrs2FGpbxkwsmO
         nrrtYamNedtTlPdWBEjZX0xipn/tOEJLqb90m4Ex9OhZ3Dg5LjKYu5e9mOHMdx3Acqf/
         aJjQ==
X-Forwarded-Encrypted: i=1; AL+hErESZ9ex5EohOhRSqh763nZxJrZRoptM9BaWbLkKzD9mJw0w19ro+IwPwwi3oBL/YXIoXT0g+DsnK7D6yX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZocVbY+n0KwiyAPu5Unq/J56anT7gO9rnlObRQOQCaiJy2v/
	j1HoaPATldNihMjsbqjt2068IDtAMfyGV9NmQds4ZIQXoXRSXYcLSteDXdUu9v/sPx7sPvqVXEY
	gdljh1Nq2GCdGsVWLutfSLnhDN+rY0FzRFH1AFRLy4jwPL2K812ZciAFk2dlLHT8FtEE=
X-Gm-Gg: AZFdTZfOC1o0RDCT5rde3ZJsXj8ivFyJ866n3+RrGO5JVprxF2xc8xL8G8ZnUGfFtE+
	mes7w7/S7IuVVYSbCVoVYRwgT7nhWwESeh7E0QH6bucsBxfe/eVmFJkJtE309vRp2uIgXx7PVQv
	vlyB88MWWg6qIz95rygvmytzXIC5CZErRbs2ZkxBQVelshyk7J5dTaZty0Nql23GKTM2Gkjqr3Y
	TwYyryPyIWp0GjaGtypzj46ckOw55NocWw/XoQn8WBVqW64XpQaRbkN0evi9jzrUULoeWAEKHhL
	7ncP5Lv6qFrOAxTAVvrBGZWCu58CudOHdIkDDRMMgF0Ginrp4vasjnVYD3QvVXBg2Kn84+VCC8Q
	yy70UvmM47SrvOY5jnpwW+kOmw6yQucvmgKejVYye9NLRBZs5SHaC2eC0GhnXAsbIpCKMQG8Db3
	61SeA=
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17047095ad.2.1796808579343;
        Wed, 09 Dec 2026 01:29:39 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17046825ad.2.1796808578850;
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:32 +0530
Subject: [PATCH v4 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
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
Message-Id: <20261209-thermal_bin-v4-3-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=vwYmeuoZ5lHmVqk80h0qWG19XZnP39VU8XyF/LOm3ZI=;
 b=4oGNPBMKrcQyxRH7lFOqFHy+1yQfwmXYVWphNfmSjP5KsrdbqXsGINHiIuw7fUvt0iRqaVJ3F
 6ghXh1Y3BslB39Irtfg1lDtZL5YuNcnfmM+KQx4xPDAJ/Dh8FdBMutD
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b191f84 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX9M6qFHI6SXTl
 PvIeniLyDX31N2zKwuucfyXxTCUswZH8kOl5RXUcorEWNrYdg+gx1ryOYG05b3L6kU0L+OSVZbJ
 SJ6aSCYdkw0R+ejoFNyXfW72hQ/TsksdLwp4HJtMiJU14CkdVTPr7vn5hZSf29sgRMJJBIBxHr6
 w2bfe2Ay8ZGiVDLgYmWIxQ2+TmdEZ42BF4BeDRiuGZHCv8g3ioVACQScvWTYVi6Z58Yh8xp5NWH
 haf2BBg+yOf1T1tKiFvsHDpYmW3r3CAYg8GpAI3jyg5x9gSoPKj9umpIpZaJKRyZvrMHpzOewYu
 XNJFDyS6xnsb96CjsFjDF0vR7C6U+3bV7R4r6mZq0FK3XxSHNVF4ToQ97EQskSDBxpJRMnNEdWE
 W5THFtbPvjZS9IAAYNPMmAH6zK2MAzdMP2bXzjj/aVvBvJvNRjV8F8dy0L4pNYR+UpqPFumIFG0
 3LgX6ZwZhmlL0iRfPWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwItyaMzDN+7V
 J8wVRR1s6pRR76ir2FqngaYvC1p/8IxI6k1GXY8rZOMIJvG+M/5ciIeaV4sCrQEKa4Czc0W+GfC
 gkcSrwplcz+rxCpYuDKpsT5I1LQxtP4=
X-Proofpoint-ORIG-GUID: 5lbWt6ERlfiSp5niA7jMD6NsE6genGG9
X-Proofpoint-GUID: 5lbWt6ERlfiSp5niA7jMD6NsE6genGG9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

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
index c78074fbcecf..e72d6b8b657b 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -66,6 +66,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -245,6 +246,13 @@ properties:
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

