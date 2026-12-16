Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436237;
	b=wt4dPEFDBCbjCRYr3PEBS5kIu4srtkxivS7JtDZsRc5Yw/4P3y/en8IDiGuvPDV3NszY
	 2PJWc1toxdb0bDV/xIZVo3lNjt5dWCsNgu1q8hAF0q1/nZlYF5ipxino8LHxOHaoaM+1U
	 LjgfBo0jNdOtiHmYlP75NN0/SsCUwgDFj540IqfR0K3d6mmCVzRBVlshjJqUcEFoxTnHI
	 TrApSkcdZB7J79NrNTvziZHhKUdVv7XjymhVku3OA1lXWcbUYEPraqubTnuV8irBkJHxj
	 znFUG6lheGBptm/WXo6XNNxCsJZ8Zecns0rwLtRA/h1W/DwyKS6tWaCpky+5wi7h4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
	b=3qQ8k/g9b8CWE/O3uFk5ALHdNB7jN+dio3qQRi645CHn+pnsxLWfb3G12j20AWxzskhg
	 7R7bmXf1O0+YseuuBNXuIKPAlEfSlxpf/MzVUhKNRLigAKIRhQkYooJUDM6ZpDYSH+2N7
	 7CqmPvGU/M43/U31lbtIhgiQ0jxcEyelYHisgKibZNB85FpQFFGNYPFrG9F1OTjbfjfz1
	 i4Td3O6yFGcGndyNk4hvPYDWtLlbnn4VbFj86BcY+KgkhhqgN6/UMu/dajhO/s8M9mcf6
	 ntANKt6LXsXXVlNJWr8XhaNdkAZ9PJlqd1OD3KCpG3D6lQVaivyDxmxF6Al0/l3gDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D751606A6A2
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D751606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso21460231fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436235; x=1798041035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=rWecPuVIf6q2KR02rMU7eWBVyOWtQy7dVUMBz7IE/i6RwAUaW1fpJw94Wx3kcC/P7w
         2d2imdvrFxrvyYGp39Wj7Q8Evc3cV23aQ7zAiM0+rSKwcdH7iR+e6SoZsUs4hM4Fkp8j
         Ui3xTeg/6xnYzUqRdkho0sUZ3zGSsU6DtL0L2Yj6odVxk7zTEULKP6XELU3gD9l/KjuE
         gDSV9XF6AtBoLgMgCV4uzhErP3Eja9gMGxwHdHcu+EA885vZayRhIt/U+D+UlmdBKJmX
         esqyC6C6lGBNIA0xhdwu1lhcQyavyY/jkGNVy3nUTqnjqZ0ShpQ675niBLCBfoVTIJEM
         ZO8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436235; x=1798041035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=0eOi1BcpJWLB7wRbiALG48+oCNtdoGhtKlBntEHQMWazZoSFXGh/yR9+wmbE8+X6O7
         xnZPvfuf5UxwoHYXsyg2bk3ZHeqIzvqSm81iKwBW+0P/IJL7RDvj6nBpNyaSo3obpMzQ
         4Sb84g+RBzd2ZzUCOOuHr/touk84Z2qLHrUnakqRtXoD5NFa6QO02Fl9cspIzNBVrzmD
         qhhE/7ENoMIoyA7Hp8q/frYzGzEnyCXtLxtGzrdSRJ9KRSAeKnjo4C3tlgXKLHSHUYzs
         fRx5b/6j7e8aWDemY5NkuHvGe1vhQrzyzeSJ6mJz3wL4ICJF/a3bVOIi8tpebWmx1zpZ
         oEAg==
X-Forwarded-Encrypted: i=1; AL+hErFH4Pm8O2bBTyedHHJttkqV+xCNcGiHbDBTlLMgjMLm8+l2keSSpBS5vJW7U0cHs63I8TWUOqLDOQSMmkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1R9MnmuWmT++HO11LtYasXLXCzlTV4ENkBsywNn8U8HlM1hOw
	noYcWNVuYrSLp2Ri2yS9RZsksUiQAZaObfPOGwdLeRKSYz6vjL+WGyPj
X-Gm-Gg: AZFdTZfZTx1GpyX8jhUH42H0rB4kZA1ZT6j8GmvIZW6y2z91YUbIMCbB7W4K/RjANyk
	UyIeliMwlF/0qE+d1f5mRKCb1/A+TILJWmGNu0/YJRyl4gzOs/Fr9dupL5/V232NpOLrymhsc3w
	SL69bpzyf6oNe6MZGgrbSvkPNX9c1BSXAMk4TYMtiL0s7VUTM6ts22IO/QmVA8WAozzqEYz0R9V
	xDyb6zro8iDC9cOQQn0mIOeovlSqxD9tlmZywKEGrtcz4VRIJAs5yF+7e2VMDo9QYs/TbORT1sK
	mhHXkSQDuiNeJ5mtZhTqm+tigiDwyN2mhrEMFLM+6/GiQm0jN9XcajRYp5E8QNBacinvjKk86Kp
	TLfguW9nuOmGGWL7U2aETk/8OWnRp+Z8bzJ3eCWHzOj7ogO+imLlX47/Q/Y5qqE392zYdDZkGjz
	wfnriCp2K7Jjm3W7ijN591lsrOxtmEQsEKDpydHXANo41PBDBud28WY0yR9OCTZQfUlhiGV1jhk
	lEW0N2kRTPA4wT4mTvh+KiEsRJQJCgUvJcbrQEGEONbg8Gwzw1FOINGZOZS/LDWnpwkjH0Gtfak
	zMl3QdOd0huIZYtXhDoWjivRCMsYdi0hcLrXKFJvcKQjx2d3UTrKqcPHZ9eDEFVedWnTZQy7BRG
	ZFFF4lDgqrrbUFhkCUnkX2BLz3y5KPpe7OkG2QOGomU56piNeR7xr
X-Received: by 2002:a05:6512:3b24:b0:5c5:5377:d98b with SMTP id 2adb3069b0e04-5c55377db63mr475864e87.21.1797436235248;
        Wed, 16 Dec 2026 07:50:35 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Wed, 16 Dec 2026 17:49:51 +0200
Message-ID: <20261216154956.405944-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

