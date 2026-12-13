Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156270;
	b=mg4xB5Gjsj3aG9Tfy8spueZe0pq1Np89DREEcX7JlCWPjJWbOPMDj7mkkVY4N7FgMsXg
	 1+sL9HwaLE2VY/s5Lu1NA5VTkfzfrKdgm9SDa7S8OSzTUD9Br9m3T5Atnx9tXqeoqbMp/
	 CxyxsWzo3hb4Qrs1SwT+4SEHsyOdgFi1TdLMnKQyLVJZ56m+z0hMcvtTjDbYJ5Vv4YX78
	 sPrCPaundJOnfTZ0RCZ4c6eIGe8T70Dl8+QHd/D+1f2bjb6DzjvXCWwzHVJpWJJ7Xt1m8
	 03tXvJUcIm1Yqb08y0HDD4UoSk5z20VXC7qepyyHdbRLOTQtVZOCLyj7jk0u0qnIp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
	b=3e5vshVYlhFCTQD6nVkltGw8kNNZ+JDiWWb28LZecuu9RUzX0NMKXugx0upHBTJUr5/U
	 lLSZ76lTh5MatENX0l2wIy4dQgdsZQ31MPqTWkwXwdzqWftM6jcQxieVFdTZyoZzAzWTF
	 CwaXQsJrQkp0qFQ7AV2twVX1R8StQXXBt6HFiIluDsK1FKSxAsUJu99x8xogAEInRECQR
	 MaaHm7FnmIWs4U3yeLoK5jUnCB+rLwK/69d1f8/il/8IpVnFt25R6NH+O3hQOOiDzoENq
	 lOPwdiuXHGntnjTTA1WxPw06aavFTZuB/QgXx6wkT8zrjHF3fKmTI3MRKSPkXTOBLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6555D606A6AF
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6555D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3828505e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=dwRKzJ29xuQqwFN6k0OmbHGTyYUi9WdxPMtVdbPs9DTql5FbjAOC4YUQV+8LafAceM
         CBmoHl7mqT+rRwueAkbl+dSMa0hEOQE3dvVTQWx2Oiu2Opbj952H+4bbL8FhZrcNaQYc
         P7hyIHbjjOOkgpJhFq3n76cnc251nIRKkyKeY3sGySimLpJDKD4oDik3a4g3vPcS6hlr
         D0r6OuZxT00+U8jjoybOy+u8IPG1ioThpvmYnW1jrnKJNcrOZUn4yxmhlsPAN8Uf7S86
         uLdpSw3I6cDiVkzE17kJkCue477jjM7q00X5TV1LavC4ptxBo1jHAutE2R9ivs3DKg8y
         aGzw==
X-Forwarded-Encrypted: i=1; AL+hErFhdzDS5fDvtAQcxUZUw2GSTbgSLPobJAX3iNICk5EmAAL1otKBIY/BZFD9zg+RQbGZJUTetOTUSXgW9mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/L8Bvex3A4lgrp7wyk2Z51EyRVaGViF6NAjF5HkZd95x3e2IR2
	dOXUwu5NkddhaASwIGZpbwWmdnGOh6wrPACGZsf20uZOnum6mKFx8OzU
X-Gm-Gg: AZFdTZcZKZLswt70j7fEY9URVXcdFl9Fe6MOdDbf2zrkXQ1HMyi/BeNK7f1s0Rj5r/1
	IUtApBtSpf6QJi+jsKr9tPpctuabprHXdRdKEeqgL1yOSF/oWwDnQI6yz0PYX9W7tS0yGKx2LPf
	H2Zqn4ukjxetkUQCCG9ybRr3lm7QmP3As6TBAwquhZq+GiEos8sKTJgII3oNLuA61TiUK3sFg6x
	kntBjQXdHHNf33TwExWeFtKfUcO5s4tMIIXjDgBaRuB8/e7EqyHznMU2rPV3BGAudkSUmfHqZeG
	yn/3fefYkoGUHOJagWo7sRKf9H0I6p/TO4/Wsw0cvnIjYxGHMMunD92jNJuTbeXrNbh1+erGevP
	k3nBtydabTGuH0jhxK+4OYBm/AO8AGIZYVgsV54Dc3Pa9qJ5rAy4V795N8kLG1NZ5BfVRbK7Bah
	Z+yYIs7RJSOahS3vQXe0CT+AjF/SxtBciXZMxzeUPVpoSKbLQjR+CcM/oDT4wpiaCDrBbwUFu2o
	wjrim48Z8gKDtdykMnY+qSzZdAQmVh4gweAnbUGF12dlXdlGGP7gVG2UMDA5v9FeeQkZL9UumVT
	Sp3fOXYKcq6Z+6gqzhEvt2Cq5G/tDkApKtdmin9LAExAS3TDKFBykbtd3qKWC6SddEvddGt6XfR
	6QNUYZXMP4h/kQGbLvO2A7UC8
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

