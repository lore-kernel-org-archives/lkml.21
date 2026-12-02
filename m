Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225256;
	b=Ehh6DjaY/LCbvi9dF/k0i7iCoGAFIf5WYy9/oTI8ToquKbRe9pVN63s8rNGvB9YUr+gk
	 Z2s/t/L8NK5pqhraqhZxZP44FnY8+wlDHMmBzWEcIXWEKLsW+5H6iAnpR5q3/zsUR1UHt
	 fByK0Cj+BCzkBrVSM1PYWUDCcCquqDui/d33wZJMtBkb6fuUThnXUvtEEuO65p1ltLi1Q
	 nZUfuxE1G+g5qYnc3zPv17WF0kdEJflsrKBSnCTFXNmJ/JRBqg6REZAV+9vys6eZyWRLg
	 u0xdcWZ8qjxK+S0PuyLQk9vDu/XWDdq6+ozHn1K7ok42bXXW/vDstRjvBqcYCyaPTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
	b=dAomDJPtIRfO6qfN5RtDsFA/RJSrfPCa/EnTziclCiCC3bT9E3uWFgJ0CA77gWEEx2RW
	 zpLQjuYkndVjEL8gLSKqlI/IFk97/9yJgxtUoZY9G63YXOIKK/1eVzRKO0ZNKmxgRwlDO
	 zkRzK6CNOTYTb6UhXaw0HBKhcEK4a9ss+u9jePi8jnihH7tmaYaYUtRkqNUuZlc3esbKj
	 tdzuv7uRwgggF7WxVLnK6SHwQz4FEh9ujTzZDpzjFL3Ae5Ym5lHhkdUK8GjhTwei3uEue
	 SBLuALySX0RmevQDqQQ5UMGMHUN8pJP9WhxqMWZob/a6/NlV6VbCUeZE8XaQHZc4E5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGAMw0N4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45238606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45238606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGAMw0N4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQnKh2604922
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:27:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=; b=aTU4N4itGfWRHMht
	NmA8sN5Ya2gVEPy+RBtbKKyvUb9pxzr+VIygpJ5XW3SHBiM6uD/kqsZc6qyD5sz/
	+EUesV6mnqYRq5DFZDrrnUsR4HeAJ5u7YxW+BsceRZ5vOC4ihwUMPkocrv33Q2Z3
	7Q9brEEycA9vHOSEas72OENFXfb9gED6jKJFTGbBX7z8nFXX796EpR/gnAqKIDf0
	ZAVYkdOerhwySmCUu14WAyTT/SOgkBeJMJ4yP8/FloF9utcn4jVxKZkiO/9+0wYf
	FuHeVURRJZzKHHcvJc+aVQT2Lo39MHpKCa0TTzj7zGeVoNJgTzO8YlnAzjIqOokW
	BSmgxA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h1pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:27:35 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ec3e192929so3191257e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225255; x=1796830055; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=SGAMw0N4Nh0PAqXJctiA1jXSulGIVDfDwUTaeaGYL5c5T6/FWhwrMGmwwM3mvqtgT1
         NbsSpZf2ITfdSJDR7SldvD8OohqmnM7I5awHtJ2uvFM7oHLblDMWZEEZhfgHqu3MvFtM
         NpZeVM22A8z1YSk07HtqPg4oib5fi48E5zQSGqqy/v2/vILYeloLLV67YtZc0QQ/Y6Vi
         VXt9YmJezob6OtFAeQMZ3HpRUhrapoSIcLfudB2i/xwJYFfgnwVybIOebdqr+aehWvpA
         cYYiRRiiAPj0NBMpqj5Y0t6NJWalpY7djb44/XTokI9afeRNTBW7Jcbs/lB/2mByKxPE
         9Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225255; x=1796830055;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=Mdr9Azr2Cah4zd+E5S9Np/jL4OL7P5goXfY3dR/40GR5TZUae/43SnPDC+enJL09gE
         cKNDEGRaNnHXrH+gi/ZTxCbPPHiGyJcA2+CmSpkU+J5/x6G9BrkOr+qXo7a12vpZrtho
         yCmhylRdAkf/RI+HfYnHE2VvAKU+SZCDx238G7DcqHQvBgQc4DM5VaLjNzT13x+S3dVT
         Ajpg8kMWMAR0dIWq854HcCQpzxZ/jNUOZkj3QR2XldP+tuu9K/Q6NQgDr5DVfeThwjJ6
         fHdmEOwnX2EKqhnCk7REKBs62MeP4IKI8NJce8cCfduhqhfYBe55FKhFJj1Mb1kCe2t1
         FIHQ==
X-Forwarded-Encrypted: i=1; AL+hErF6DYqKRCDECSd8tqKbccWGCL27u6KZ6m4bnsfdDtkcAQYs6aoUlN9lKgG1jnxNxtDsx20qVJjZLDO/Z6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dT0xtx56IqDfYeBDsy62yW8B8pC1A4QXKMOCti3/e2tcOdI4H
	SjhkeHMq/PLzm0VxQ+5gaDS9kfcxYO3DOu+cSNgMlFnpS5HpC1RluRkUBO3rpQ9whRTaHMJeYWU
	+i4/z1Jpd7p4PiR0vfW3cN6MOG/6MDWPgF+yapMTyAPf/oaq9qf0ajrwhbmtC94NQeYA=
X-Gm-Gg: AZFdTZde29XcpUyzs3/GAW+7K3sV7QY8JaUKQV/f6ucRZUtSr/lQXG9KUnamfuW6sPD
	m0cTIEqjXulvxCVfvOI63Ie9Wq74+5otC1mu9JAyFL3IXL6BihzR2kGWG0EtMe6Yq5VAhFc/ZT8
	1rcUTZFyKmVkL4olQABB6wtduSGWhBwUlIDZQw8sgW939BjJQvOW/0S3LW5ACtSXCtORAa5ZqFX
	JAJwYS7FFsoCmZHd2nMXP21Nan6LEIvCNLdtObpEUmE3Y+82gsGaEfLDZ+72y/EqxycwfuGc1oD
	qhIgvBXB3fR7TcN7Kwh8ROTTOCpf3yX1HmRrhWDJfgFcjYIwb3iO63u+VZysZlLjWf4iT0YCf7d
	pKUCHUfchgYhxyM90aajhxNnwiGPFs/47AdMNdYQ/KFs6IUdgV1p2sn3ht0Evakg5vJousGyLhX
	vaC1GDMrtY/p0SP3xMIDr4GsZE5R7B6xuvb8GORLc8NQuXy5q0jUpzxOP7SLF64yg=
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399912e0c.8.1796225254571;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399875e0c.8.1796225254096;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:32 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:27:23 +0100
Subject: [PATCH v2 2/6] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261202-seca-base-dts-v2-2-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1401;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=85dL9joOPvox5BPvK0T09DwSiFlA+b3akGl+tkGA0ns=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjfnCHYftSj1bAlIfWB48V3dc/nldTVcCp1b
 T0dzgvpO6uJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA43wAKCRAFnS7L/zaE
 w1czD/9cW7SPqUlpWV+ADwHqFocoIx7uD+pQA/a7AWhQJxK2Tc8AHluypEWK/bqo49Vb2Vdy//S
 +A48xKuprB0jklGEZYwSof2S7oDZrzQOmwBIgVn+HKR8gLtJxzYpfgX6ZF01kUNAQpLKNGxLu04
 2wHbywb4mQW+tE0vaWeSL6sMlAFh+vN6a69kraZNyDvqoi/2VJEqN2g3utlWQNmKQ248bnbIJkM
 FV2ny+HtUejZv8zf2DdkDakGAhi5JjZqgcRjjGNlbvGBGX3lKI9wKkf8W+Bznr3X0ziz3eNAVed
 VU2xyIc4aCXcRB9GjPWlLipeakEChqfHoB9k2rkfcAmqh7NH8POM8zjRETF4HswmJ1IeXSiAk96
 bmWtuiPKDD7A1bQ6PLrBoaL+xP622nBlpeDgUBeILpjzhYkcog6Ia2ZBlncRxGQvEPK7Elc9upt
 IZbiLCVTeIAI4t1M7BtxRmCxbmW6PyHJ3MqIgr+qmGkA3VEfpYf4dmA6mtRZgvo4j1L0k/tlKNI
 Uj4rw4eIVF5jCEfFg5abYVSLrkNpMvwZiIBvV4KiZa5yGsH1geAZ0Hb8xHKpmUg6nI9uS5LKSXB
 1M7zrsGWnCYL9B0Hg25pS8u4g2nQikUmFMjHmHQ2aCgbMO5YYpWc9wEzm5H2sfh7rlXJSFu9/zT
 BunuHFZt6qnrYhA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX2TbpySjASGrQ
 Q1XsaLyiz6QKyLWWjRighEVfFhczGGJ9fDBmlIdqLQXaY0Zr1mmttFHoGj9De4fzlcihTo3/pUY
 pO5ncRTHKCR8djwyd0ZGUDZ6uuLLOi1cMYPmq/jcVEAFudWqBxKCZSqMgHlSL+ta1x8cej6MPJB
 yuj9nmyL4IttMqZDDIGiaCLIcpzSbbwyt+7R7DP1tYiRIhIxRRrgHETTxouFRlDbiFba/O1mD3M
 6489KwUwvHWzGjVLsV8+4TQDnn9UVgtOPgAW3nFOZiCEDxkxnmuoK7UDClG8vkMJpx10AJtc4LM
 0G0K+lR7Yqa83TyPZUPXauadEw5ThQOQbWWy5r9kgXooHjuAL468lusM1sJdPPt5lZXmc3lq/8y
 CBEnz1s/Pa6MFXJy1q05saVJ3z9XWiBKw3+RHWi5fiefJ8Kdn3H47pK3mA1IHU7HxMRclcmEKCy
 SPkMwwZ1kiTV644X3ng==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1038e7 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=6rEN0lm8o5hhoSTNVrsA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: kXKs2QgIsw1NWWYgjNDcJg3GpZrQRK-F
X-Proofpoint-ORIG-GUID: kXKs2QgIsw1NWWYgjNDcJg3GpZrQRK-F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX7mk0T4vQpnRz
 Z9vPfPlddKuBEh3vkcAOvk/wpFbfK0+1fackRPyH6J+jXkixFsPI8KCAewh71pg37t7mI2NTU2I
 6GGe+Hqyjkh8fkQub6ORrZeaCcsYb0U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the SecaAU GearVM variant of the SoC, where
   platform resources are managed by firmware through SCMI. Its
   compatible therefore uses the "secaau" prefix.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd949e988d21c22769414f1e90c8b..ba83779814e08dc0292e0f4de014b19df1bf85a9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,seca-ride-embedded
+              - qcom,secaau-ride
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

