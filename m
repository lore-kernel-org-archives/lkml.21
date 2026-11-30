Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038949;
	b=soMsFsS801xHieo+/1Thr2NwX848WVzOcLswhN6dethXZVGTuB6FnM6/qQlnSN7BZrHq
	 siIZ/9DG0+Yc9d6xmi1sc9oN2knFyf76mMeuoOv+Pct6hxVPJut4s6H99qvK8vrasrehX
	 GlP5Sb7GfomFs1cjDj8gAxtUXWIdY1c7tTwBVo2eCFJ+UcPWJreRPNeQeu9rhnxsU+GiA
	 t+lpGiavIrKWCbgxMgDxGG797b/3wgprbg8c8o2XKd6BGse31xqp4mYNX5kgponN4joVL
	 NGDugfeVeoB8sbwkLhe24ga8bMJdtADMVp3EW5oqB7OSsgjxm/u5DHKzbGtUISejZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=YGELMupwvUc/8+ZGaWN38UN0Q+9cdiJXXuKrUuHOEjMVrDRVDWcjSk653YxhPI2HcO6Q
	 BPQVqEMKa6UMK1s+84TO8/cKE6Xu3RzJInwmI1yQh+QGiv5d4re9MTHeVtBMhGOqbOUgL
	 Lx+nzm0JpqgSpC1ycpxbzKS9u1cc/GJdGhX8SZBhnshxCJcNuQFDxNT6wpVa13JW7yRMG
	 16udnbL0A60f/N0PKuEyHE0i2guerpyHNyPxsI7jFE9BTNb3IloWxA3CucTOeQSmscd+K
	 +FnPya4Uy03LhS4wtEqNzZATURRY6jty+qBBgtV9bD0nhCAcMzov0E6uOMzJK2lztSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E28606A6BF
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E28606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5133831027so1427124066b.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038947; x=1796643747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=ddhkk6Mmem5DGEFEU1TI6AQd+Gj+CbxjiNhToqpqE/CBYw5IvAh/u3F5NrnbD4cIkD
         2fBMJUxqad4VnS/aTXRXpYU5IiZ08p8DJfp0fp3H0eaEQ+l3qzlGmHFNWUxNTTxDkEIf
         RMUW40M/tlzn0AR9C02bK0ImcGihzxcW+RORrP/uaBCDzYP8mlX7L5GTSdovbrAQ3KQC
         eRhO/qvbD3sqyK+CLFAlMCjhBTfSfseLXJKfu97FbDXYa2cIwsnASHY8w42CA/5QBTwb
         OPCfGH0MUAtVzoUgD1doALzpWAgIsIpiqKEAeTL+h4yV9+NaIBWtJooyTGwqDaOM5pEx
         c+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038947; x=1796643747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=UA25w/ixgtKtOh13jRyQ0WkIvh9FODnMFFjQsDd37sA2Ajp3rQKzu+MSzsoBj71SNX
         1mt4FTs+kRzzvNXdn7UZftcSZEjYiBziBIfzV8t7DShvY5WiC/J3/snOHozEcg2cXP9i
         aTAEWRqXN1bRMhpI3p5tzV9+w2KNDhc+k4qlgaLpLy8Yi5t/0od3eVra2njLUY0fM00c
         yDmuRm3iXEB8MTvDEz/qNvjg7JIzSD9REcSq7v6NerMiJIQPx9x9P8W4Zc/U/lUseMct
         4FqBM3Mv05yZqqTJ1u4EZVg68nD0w5RxomdVg+4JsmeX6rUyjT3oagPHVBUj/GT+D4M4
         0tLg==
X-Forwarded-Encrypted: i=1; AL+hErECsR8FMg/kcHWt+PKTITvoQJsqMIb8vVtCtEF4kPV8rttXMtndQpzdyqFyJUYo4r0rlM0OF/JZ2HNdKyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yvxM3rvu1hccMmJaRP7o8EzR/8n5vXNDBVK7gVVWQR6NmBsUO
	DGZLXMXqmKJ+c8akxeKIx6VT2JKio/Qp3DfeFJlKPireZ+jD6blLAvup
X-Gm-Gg: AZFdTZf+XtOTp7abgueru6tDDN0WnDRwwfhBWZZWfoPU5D9TbGfTHW3dhOjFyV3NT9m
	d/WzN+WB7NZsv+gv+kggHZpQ++2QWcoHBMhOq5xrnbv2/2HMcZyF/UdARGKhmIofPzwT94OspnH
	iTtrNzdnPjDqLMBDUBbd0VQwXHe7JwgJDHqlHCcBcSwp8KH2br+chJaloTztgq/r35BcVUriMqS
	rCseGCC7Ct3QykPea1MkEQetyE6LkgW4pYS23/OrWMhWcJRY9KRdBOGz6qcz8CWS7Jvr1txNyf8
	pCyci/jDSTBrI7NAfhJgEPvFl+Oj5THJ6lfnkLNz/rGh7pbN0avHO3p9iWJtNf3sC771IpthMqy
	zNOlA/h+TPxggXE/BMEyKKS+zgInyuU8NvQfl+mKpTO50EztMXAAPou0DrW/GvVYBjnebcgAkaS
	V/AEpswbX7LZ9ZvAZYf94jELoli0A696rbw4pmx1zcKDe30jh/k3vc0Mi7bxO3RA1Omo8fLCHNT
	ey0kPH2EZ4RrQfnbi8dvx8MvWObSRZJRyowZPbrNlF+Pvs34WXJWlaMKa2YjSUNs98HMrM8N9ow
	aUW8TFi0oW89fhiQABsifHspJDLBnJdX9LaEHkCZXRg7ZIdvtrmbNny6DdfxN3fkvVe+toUKRmG
	vkw+g1t8fJAk=
X-Received: by 2002:a17:907:da0c:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c513a803353mr2451759066b.23.1796038946976;
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH v9 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Mon, 30 Nov 2026 13:41:48 +0200
Message-ID: <20261130114155.72920-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

