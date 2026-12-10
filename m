Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=2m52+4FvhR7iZB7bIR+soZ1Miv9sMaIRyxjoZKfqHJN1oYy6A3CyTZQlDyGD/eo/T0OC
	 jkhcWEzZd9VZVBYWyqX62gcitlAsI4XJn/XA961BYKp6lBc1EUhvEDsd4HSLRPzKRoT6w
	 kM3drpPkt0k/m7QqlF5yZyxBwbLRNx43DWkWE5DCBpcDbX9nd6SydYT8zxHGPcZNsPGVC
	 tgNzLQ67ADGcLoLkJPCHNoeMPMADXAmJcHME6w0G8Grj19cjcCNFmewCU5O3syXOuyjQl
	 Ihb0FeK106Vf18eoGCq5eqasfxKyUOVB7zjWuXgM2hYrJCYsGZNatQ1qL8SZvfcP5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=WXjZUxWnL3AyY/Up8cG+InjLTrtRsEyC+a4sB1Imkfvfm/bJivhdV8PjBgUSnNYsUs0o
	 aa1yqTZXLMgVbVuc/Tu0Dyotas5IkTndJyGMK/PYsbXJLsMmjnNRn9oVziGc4D9l4K/Kr
	 zL4yVU3O88qGUalAmCrmq6dHiY1V9AYyA+hNjDC/hzh0BYKzVG71Pb7k7Qj16tYpnBaxw
	 kQ6yuYSkNVOLq9HfQqSIpce4BFqtQdxKgsbnHPvN+qJ+fiQe7x9kyQzNzqxK3K0kN0yvw
	 zvjAoDFp444DPetTUqQkEwq/vYYCmwjlF1KqmTKoDcKyXt50B1Q14QxNtaHPHbAwTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B2606A699
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54B2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so8000575e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=CT3F78KUN7w54BC1FkFOL9rNrRflEsce3f1t6ZkkNkLdUM60MEpm5+0YNMSt4rxqX/
         CDVW5QxysHhdHf4YVAIO3382u7LxzrUO04TU7UQ2D7VBg7CvQUVpExYwyFzlOqom9Wdl
         /hWws1z8+xuK4wMJ/UdgPMM1Y03SK6FWW62ARf7XzOxzuvdHGkPB6KL0NrVe3uq8QJV+
         2oZ8R9p+ziRhDGcHHMrUubbbfnktoJDLxPzHL3QKJ72uvNc/+Mz4D92q3hB3ZaqzEJeA
         0d+kxLZJOSS4WXGE1WCOC2Gr7/Mv4epaLXhr3ile8xSUaQQ61aeJbeCgGnXy6MHfR+RZ
         u5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=XHfupfKKam4RTU9Te5SVlipzz7H7kvkAzYpJdtIf0Ksm3lAc69sROD2dsHx9jbmE6g
         vHzv2OHEjQaKZQRF//EP2B69wAf5V3c6Eg6lahQ2rDgT0nGpdfm33aVXURquefK0byQt
         1HscmX9xDuoCi2m7q9J92TXz9lhrk0Vi0CL/ZQlv6FF5Oe237oQtgiePIfU449Ldp4G/
         gM0/XgnvafDTr0MAb8v3l6JFy+3WyfA6gYqrWysU8gEVCvrJt7b9sjY+8nx7zjKuviwn
         L7VsGIpgpDEf/u2r/Zrn3NC1ibtr1ZV2Bx2vb+KYV5OcYaqSf9UyuZup8yf8xpAKSzem
         L9/A==
X-Forwarded-Encrypted: i=1; AL+hErFhRsTKsQGudmSZdR9qm0AaCmYaQarJqtnzpSpVJBdU0q65uU0EQBr/8rW/6kC5UjI1m+Zt8RamEg1cwQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QOYuKfnzeTqBThKxVofKQRfrKUo2cVczxP8nYJksPrjvUu8TF
	s9IL+Ph2F/o/XVflJNuOx8oVQpwBenkRDmyG47p7PvXbQUW994shgj0K
X-Gm-Gg: AZFdTZeTPHhCmVh/0+DZbt1QX7Tx/jIgd9R/93ozdAlFv4ZxP4g+5Cq646PNvT7egoO
	wC7wf9dj/3ANjYPMmTQJjRoUImKYHRorlEOSgrlCRTz3eSyWjlMklOd6FRzztLOudHGr2eVyV1r
	sO38BoTd2KT6FOi4Uy57GLIN054hk4S/KoRjM9Wb74tTY+ocZMi6Gq+dxQv2hMlQOZ3e7D7gPmJ
	kH/HJ3L88dd11Ju5xaZma5U7XWIlaujXfo9db4PwkKE9rQNg0oHlr0K8/2WHYTLeyH/JHxowWaH
	KWo3kQNbpnRcqV5YZe/QUmZD3OG0WNh6C5KD5yQDkZgo/U4DNliLKmxoj/pppwXHZZYXOi3AwA4
	d2eb3TmFy2uNAmWBQ2dBwD2eJdXp9+SLwfvnDbUzvkipgM9Ng291NDt2HwXRQPCeuJPRXKhihc7
	R0Kzp2thf7EUoKBLWb5Egc9Iju6MaKq2dwpm/c7pTME5CILMTQ8lrU6o+3/q9Rhr7oXaU9HLKqH
	9QI20B68bX91zTZVq3BIZO74VTw0S3ep7+l1Q41e6mAgkt7+JNUdEPxAqWlpAO7tt55iG2Afvry
	x8gEMFvOoB/fEYjvF/ifMTgNRnGHGW7sSkS4VMccDi1l6EHaKChh+trCFVUliFv/heYWwhsXSLP
	G
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

