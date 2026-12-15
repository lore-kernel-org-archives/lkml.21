Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308854;
	b=FaL37EvuSxItRraByP5tDHPtG6IVN1YFgwm1DBtgOi6/6ASd4z3canKnPVf3HHsXm1B2
	 +DVSuFXQXPt/mdsVuAN9xCkHtpZRvYcI6N6ZgJZgmpd0gZsk4fApDWh1iAOCndj6BVU0T
	 DOYwC2EEn0GkqCoyFiq6NLCGeeDABOqGux9kvNITXMBwv1Q/E+V8SpHm0yM5swzsovuxl
	 Y9OKf3XyfyqjMle5S0AMp6shCobf64ZDevjQ6Q75weWtUmhZNpePZ5pdalimlZswbYm/a
	 2fVTogUcNVibqR4aWFV0Sv37kQ7uUu3ZotCATMeZ23DBJbq/N9tNI4u0TvMXX2+c0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=qaytZFXcja8rElvl8uD/hd76zWnvBJIhahdPlooPJa/8isb6ug+7MFcAOowlzHlagC63
	 7cr8xMWvdP7wkwTOj47/U/GhKGdZpp6LnvSerhbK8HCvjx+gHpdn4EfvE1k+dTi3jifkF
	 QiGjF6tu9hwWnc1/ZhTDgeOr435eH8FuCQjiJ0dLPH/D2nGs8odiTbqQaTPPF6ODLluMb
	 Mbj0oCW0+F8hVs9G8HRb+eS9DybdpMQ/AB5UzjbdZazVnP49XQMKVBN2lFXxabKzX5diW
	 jhkb1Daos1BFBCp+QW9kZkMbIqH9JJaULvrwtHUlg7y7mc48qvTH1bAzNHz5dKaBbBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DC9606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DC9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2543625e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308853; x=1797913653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=POfd4XRkLKCvl/KQiInrOMfoauJjfdQc6RcKyMhxboNu2wWavvkTsxrC1pSeaC5PsI
         s8w6OtY1WjI+8j4soAyAnaMoOnHVo/v3pNogTirvxEAHhI6KmSZND2ZRY7HBjNsK15Ht
         Jq/YYm4aeI821Xeh04syvV38BQlM40MKppuacCUqjs2k2VOd5oBjTQu6XuaBnB1pzTF+
         VAJDBZasd7b59Eoi7X9/Cr8S8RowhEtgi4a82weeil7PW7vV107c+cCZJiQtapKZwuYB
         yrH6/GoIXtPva/lfddLT8/RFq7Mh/9/FMXDYN68asDeJl9q0wjBRVgBOatXvDmSAkL3T
         m2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308853; x=1797913653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=QcrIL1LPr/n4cJemuFhnqqJwLQUqIBGl88ajdnRRk/HfyDo8yqwHSwX9esFHMC3E+T
         I8mtw0gVqWvWh5BHdiaQEkt4q+TdoMeVza1w0yg/zassT56wq8BCmFm7ukUg4mFbayhj
         9eOTRdjKna85aEUGyyBWw4oOtU+azxOcT6lNJ3NjSQGWNB07OqFf2c4W/tTNzXSgGz3K
         1BErkqDP9NTIfympViqB7zT/7pmuUZLN3DFMrfjsi0vY0kiR+aukVrIC58AMRWdn8A2i
         zR6Vuv8DX0y/mjjhMXvyZrQ0b3NrY3gWeWNAtXpQx7M8LJQhAVseG2/j4kk2JAiY21Pq
         thog==
X-Forwarded-Encrypted: i=1; AL+hErHvjyuuryA1sNRnUTgFJ+YuY83tuyL6l0kA5gyh2rYgUqbueYN79TNiGl2NjP/rOKTqO+pfmOFuGl28FYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDxT63dcEo0AxrdJ+dlCRBEbQCrXBbfX7vt8+HDmRRu3ddCG1J
	WjbPdbqeS5Vr7vvv7E6ClP16kK/hISuSi744r2MtLBlVbcH7f0sImujo
X-Gm-Gg: AZFdTZczAcjARfG8CtjLMGBYL8cF/wanYS5VGwkdVzvJHvQbBin3CvXXitfiAVlfJcj
	FzRDD7d1aIvtrEr7KIAO1hq7ME2OXuslIqZC1Z3nHMwSC2QTOQe2n1LHoDMKGbabTqzwc4JBEER
	GaH2/I6bQ8OIap5PdZmcvxcsGrV4Mq++oH3wHKJvKpocNdZKKS4ddWT1CRIl51AMdNH/2C+T11i
	4RjqPURycCeTcmjEfl9qwPfDgSQbnuinZ4G2O/ED6k8Z74dt5/NKgQLxmF28L2x+9AP4koA48S9
	DAdMPZB9UgiwSJEgyUm/R662GluKLVVFavbwnH6SJ1i1bg1Hz0VPjxOZu5UqggBwmbglAMaoFpJ
	SCE3beCXCVNR/eKTNt9iWfcmYhKWHsIjeATaE1GI7IiztgQmmA/lrsk198CRtKiTj01ItCKFWwz
	RANLd8khxZIysaw1NcX9+aPjHe8f6Kqbwj5VRiBg+HZA1gG1oAAHuiRMZDrFw3GESPIxjNfasJd
	JeD0aEaEi6DOO0rXtgBPAC5vySfUfZHuoGJCTANKWniJkCj7WR9DsSHyrX/Aobco6V+u4ltrlkz
	/ohI9ZaBxWjhRSMmC3436v/ZGglpIlD2o3V0HKZ5NEklv6H62ZZdOQa0ms4su8y3dXIu0oD41DH
	lQKDOowcUFKw2y8j0qFnaAO4=
X-Received: by 2002:a05:6000:2992:10b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4e559d473admr10344768f8f.33.1797308852542;
        Mon, 14 Dec 2026 20:27:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:31 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v8 2/6] dt-bindings: display: panel: add LG SW43103
Date: Tue, 15 Dec 2026 05:27:22 +0100
Message-Id: <20261215042726.73674-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

