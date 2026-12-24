Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091865;
	b=1cJrOad+JOR94P6KpAfcUTk6SZC/5/gcLuMwltMnJqWRAs2iDp/3MR0Za5a3MEkx/Uko
	 9DF785ESrI8PFvOH9TsgbLV/wY64dFKvTWfP5irJyCGZsHDzB1MxFs+ve10b5E+mu5xE4
	 p+jTbNk5SE81XteTj7SnjW7rF3M/jdEdR+h2ER1wEsncxv+xzVvkpnCqpWxCvz37OWb2D
	 oQ32MNjzSwW2X/xHqe6iQCYGILvh1HCav7DOHkTbh1KjpqBTiiXn15hw0pP3+bF9xA1Jz
	 gLDZVs+J3BtP2ArSoivhUshiUbWesXKhrETijDEhqJ9MomOK7QOIhgpwDTs3D/0T5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=NeOL7kmLHhJf+xbqXUBXuoclr+anjkJrNQTYj2SGzlqaozod1uNiKnu4tqvYRt4HL4Ow
	 tfDLm5KZnZw9r8XnzvWxXOexsezAEQ+5sohoOZReWoyGMCsgHoRCC3OLhP9oKjhT2/ZpM
	 2YQQJn6A7aWRPixriiREILLDJpiRzMxM04rxRtSlsNBwSmLyoXZPz7XaVDvDMhKSJ95Oz
	 4qydWFC9aXXMC5VGDxz4itXAy8TWFGv27KOmNXvh+AIMuvVrQgNW9h0NxRqkuINiKNjC6
	 ZFPJ76R/reshT4t2/L0Ko8Cv5Ge8U9OKC3GDZvq+Ubu8ZT5lwe3L95F/VnxAYWa6E6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCgMeLK0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A66606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A66606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCgMeLK0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Savd274595
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbbw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1899865b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091863; x=1798696663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=YCgMeLK03n/YfXwRtZf3QpHpVVVNwmqMvY57Hb+IaiUisWVZ6jef4iS5Jy2mrrcxUK
         dVZh0oHyv0z9R+R5m7cn80AX9TbnfnR+OWji1IB8SLOqXNeNgO13ARq2Sz5GgzMsYCNN
         pzZJfrEnTilrb6hAfkblC7GqarsK9oE96CWkOfXw1cX7/DNfoOa/hMjxq1YrnSLaDKup
         MSbnLGh6Q8oil83viuEoe29kmTSwpNyt8QLp9glU/PMnNXyB+3nfSo0oGYPrwrYIUDQe
         AMxii/Ea1z7Wr0WEoj/vZnevoz8DKWb+3PjHIEXqzoxH09poWYe/+akrYl/GvGDPTIRg
         ZNgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091863; x=1798696663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=WQL/oHuZXEIFZQvx6c5o9jpD8fz2SdveVBmVvDzresh1adOY6y/BVK3IKZepvgk0KR
         dkQBh7Ep+fvL+F3gKrM3UFd8i07QqDi43hwFBiELRN0YGzDHG5r8DIQ1xdFD0cb7spBZ
         kHA5EWmIIxxczWURiREMQV8nQlqSJaW3pfQzHkSqx/ONIDrEnwy2Qgea3PTv5zWiiIvI
         FLIS+ZpV/kgri89zOa2ijIM82Gstmh4J0nLr7p9M3ykoRsP5JVhcZVYHsdyWl6A07mXA
         sAmS16xHepJ6kG0ON3lWt2TfxD0o4oFx90S+qbzL0pQO1A+DENePNlk4DlRTnN6nRZ6A
         AV0A==
X-Forwarded-Encrypted: i=1; AL+hErHtqnYJHwG9YmQ9QcVhGQf9/8iuuN0XsFNEXQJs3PZ+JB19EV6ewheDKdQ5yQ+WqnbDdlT7vBa8ljU2CJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvEVDjwz6mokihCQxbmjvmfRcZ64XA9ajA+5QvqgPA0yJQCPFe
	GCrLRNAeXJtzYjd04OPhjVmBu0UccOFp+Jh/AVzYd3rkZZaX/dM1EqzAFiw6u+0EeLAlIZhsUDY
	d/AFUAR1hB1SfsaWihGC4Rs1+OYoAz4Vvvc1NTa3HEqhUj59rtRf5FjEk7fv1MoIHEmI=
X-Gm-Gg: AZFdTZdjBUiwIagZmpyh/8ujcgH4zJcuy7zWPrP9iIDCcHlGxtS0e9mqIpHagCpbc9A
	znEb70oNgqOg4HqGZmZiuBIiQ5dhRDAIAMUgNLB3iyvhKpLP126P5LK2daw29B1P0V7b45dSBd0
	reMAdC5QE5+4m2H1dprZMcTjZomiyhadaxYZ3abWhZ8JMTdLLrZUZtp9wDV3eFvM3JPCtDsrQ+1
	iQzFFf3hX0HB80MKYUf9vrYf0hc0R7SJQkommQDpCIydEv4lCr/FCqm+LUuNgBVz6lhMlEjX5zb
	ARY+A9YAw3N+O4C1a6Pw3iHyfI5FvDDGAhEh2Hyr7XssgmnD3SaTh3zTywKhEZzvYQEOFBh4OzF
	WIZE9szNaaMCl83ZGR+dFXWcAfqKW+Ayh4WxFn1aiAKR5jiZJxz7X84N03BGrncPyaGqGx9QQSR
	nQjpgRgbGYIDuh9ZY6pNU=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286433b3a.33.1798091862580;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: i95_dbwrwtzkIkdBUnFp98UMMiu-ar-i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX8Y+TWctwkTUS
 GoRoI6uebtmBHhNJmGXjLGqaNILeM9Gq+QFhfdQr3xFAQNBz+BDcD+0AoIa2G5YZYrUiw3Z7LBe
 +TstbRcVBfxSzNh3sxwuvzFo02VVXTI=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: i95_dbwrwtzkIkdBUnFp98UMMiu-ar-i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/xDNyucPCc0i
 cDtiW7DOtkpgjKcZbVKVRlBg4UlQlws0eXKLIEFwCVb2Vheo/GNm4xqjeIYnDpBGLAjIxXGipvM
 32pUTxqzyjZPe6TcsKdIfQ5cKNBMAYc3Lhxl/ujEjdKVJREFO+dp5u+gArBVFGrBIGxU/HwAmjD
 2rn+9lhx/wDLN8voN/pqzho1ch54VNqxQO/QGF62A1J5z2f2Zjq5NpspDpvLIg8eUKPoQYHUMRa
 waSsVYzQTlCfZ7FMUqshyI32mtYcCz2H9NokDGBv1m9pxv59NVdgxHqeS5kenREozUerHBZhQUw
 iE3JVcKProAEcFbRtdpSwDuKJ6FLNFEcslnsur8JSoQPqme9ldayc/UbLebwDbiqEmBMm3RpXna
 3oE9Cof1sFAm0pbHlHIwO6TXJSPyqj0/XhpuYnjJPLFGMPaSkPIOoO7eK+xzuw9BZmdMnZ02+4j
 UubpAp1qULiaJnwyj6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

