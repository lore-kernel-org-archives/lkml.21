Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611197;
	b=J7h0sgpdcH+0uIMQ+K+gs12DTLSKEwhVy0buDli5ap0gw/D2O9LQXkJV582mtx6dGGjp
	 Hlvt+e8tCC0MhDDGt+2bPPoaI36MNl0flNMnNiVJieNUVG7pSpK0+ME767/3RDghip8zt
	 zzbpZK4yAUPV+i9v8j+ifwBdLUr8DO4T3DuqOPbQMbYeCkjI/Eqykxvvbk693HuhDhL4E
	 3jhW9p+0dxeixxDT9eb0MBOn+4LRbPo68eYV2FsiL95htprayg4cN3eTIQcDWJnc8Fa8g
	 ouO0Nr3J36+QO/fqBkoyQI74zxbTHlEbZDV099SckYDG/kWC3AVqaOO/xrQop6K5zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=g8Udhg4fb2vTukxINk8P5EEMvvtEGAoa8rvGsvlFqwILQijhA/MTBBkNm9fsXRaMMnPk
	 fF5s0APdZuoLNHHgUFPVzdBUr42tre+1P61fXDBZ9MAEsRYlm7yHFcfCYKUULkqBJI2OQ
	 mSZ2QDgXGjL+4Ld22do2bf4fcu/anWtbF7N7lUTvEViEtTxo2Jq9iqt+1t4QbUjKFdG8+
	 ixeunDowUZNt9FGIS7KTV0PoP6f/nBRr5vKWBOMKUFYdIKaJ0cO1m3jC4Ku5wvUw21yvb
	 et2YmimBNqDAZwlB7+hXLHG1aj+vAehKNwavpUS2KiQEZZo6ne42MJr0PuEko7pgH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9567606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9567606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z1LC925510
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso8662286a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=M3qYBW1+e6LVQPuqvDUHbN0ECsUweO0G9bcYO92uys9uTLPzc8TvE/p/aj7LdzWS9N
         VANOw4zoPYljSASfUwDt7bzf4BMjTfPn4Q0sk0GsPIyUNazmULiVG2+KyqpcbmgprSn1
         rCFduaGLOLbuaF+cV6L0vqSebkQHO312e/WWfrV28ku72A5Ko9owKNL8d3mcz8pN067p
         zgTCk5bdGjpieTTy2nh26QvqFnaKjJKaLCRe3JACgLC/6J21KLpVLLTpjUb5JRxG1p+6
         +krHp/1fIIJddKUbmQCK7Ak7uJ+vYu6krwz84ipmq138ZVLYPboaI8bZL83VLQkp0SCy
         MVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=a5xXTERGe4+j/WMBKIpENTMjfmg3jA+hHaS5/GrVhUHGN/bpvQIuaEbE+EixjHh9J5
         A2VZNIyfB23/XQxl94Sh18jPTr0xNlLjHy8WN3JZ4jLdxbe0BK75kXKN3o++7o7d2R6F
         K5HCt1CM376oMdTYLCng/nYoWNpJhZH77tRtbGHSwomgQqBLmfi1hGo7KsvG2Km14Hp8
         /nV7a4x205fCAM0S+T+Rp0FgxP+mov4LWy8G7alujlIRHPlc6g+PQJChLljyORfzv/xW
         62dJ6DUDGIw/VLLiG0dFehXIEM6yGlSWlGG/JwQ095cJdt63bhoRjPC1weB96gmjDYYa
         4s+w==
X-Forwarded-Encrypted: i=1; AL+hErHuT0+R8tyZOpnQVcVj7BBQnAZfOjWRCHEjTmGwpqPvFenuExyHoW3G4N3VRQoCCdq39m4U/aFGqGYHr2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrg3FtuyawkFm5TRCJNxEZj6XSRHf8acxjyzDUjOR+KUcgsibU
	NAM8wA5rNuFZov1r8tZkdJf2haW/SNgKeSYTri229Kj6eMSkEqLhPxCbJjNqERyh1MklDG069SD
	KSUySV1vI64krVot9nhtuAQ7e2hbRVIuRvpwI0Lg/z2ctJgp7suXIBsU7QpOMCBSlpzg=
X-Gm-Gg: AZFdTZfGBiZgasG/cvATLRTFQv4UC+dXSpgZkZqwjoyqoG05rldL+tCfvsnBjmNg+Hy
	G0yYA0SAAxGGQm0w4G3RRCbwYtbxGouBqsxjyWjjv19lBdwcWre8BXTgp5Q0yRa6qtaaxctgyde
	1uy9Gpl1ps958dSoiD/1u0SbmkJKJz1uu2m1VFp/ysArKzRPTWh4UwaYsG/B6yCArLshey/ajZ9
	iHB6sJtNTFAzfWfGvFvYV1aL9Z8rhXs+i1vclkAQmLYgG6iJDvfdsM49A0kBjGC0kB5JvfBUBeV
	hJ1r3cxJLvK+zizsFnxK8bmmpbIzMY5qy/4ajWgrrOMNxaOHOq0giimNMqV2o6d43jbPM++mSma
	DLIgccQy9lIowe5AiDsz0PcHCSZVUEhleiSIduRbk/LssmvHa2Ltkd9Jn3KEMoOyFiCMahiPULG
	iJ5q19yEjANsuey1kvt8U=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075184a91.59.1798611194366;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9qtJMPaZbigt
 SpWuKVeRT41o8SLesFpgP+DP9ym4uI6xTXy5qxVrklYlaWd/Va29sWGKzFVUsbuKd1//+sHkDqY
 kUCDqNAgqpZb99tdFqJPpQVj1Nf8+Hvo03aYvDDQddFxGRgGhfUqrbfHKolpGwf785lbv/RT89m
 lIMD1z62q2adIe7OSav5V1TwgOIwXjyKhElfsG12yv1UcVHAFyFmEk8LxjoFOL2P8LRvYqhUnmT
 SxT81IStC//IJH/VSkN98lxwncQnOO0wXwXO6mkWc3sWSAh0FG1uzRSVMNJ/S79u0JcNcZPKA5E
 wVA8wp/knwOv2I2Sff+LLpUK0DR421vtXg0R+H9tR3JC2eFihoTPgR/72X7LBLzQ8wpv6cw79xk
 0t0P5RktJSBeXAP+BS5XGgyqI/4MDb3mPmfqHY8CkbATaIdUF2gB6AhTi8CdLPqFxHMMNMYTmV0
 IA8K6IQnHO7SN0Cf5+A==
X-Proofpoint-ORIG-GUID: FmNgAMBmxWb6sKjVLasOXtulDwTEpHoE
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a0fb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0+4h6xtyqwxR
 PEIIiCx0kXcJH12yWe9J//nCy4gLFO+NoLGjfhZHfEM2qhaPdVKOgDv7npkQTEdO+mqrD4gZxiE
 glYFdKEUw5aHAe4fddzaSqLttf8J6ik=
X-Proofpoint-GUID: FmNgAMBmxWb6sKjVLasOXtulDwTEpHoE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

