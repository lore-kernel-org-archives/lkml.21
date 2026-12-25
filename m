Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173742;
	b=LUhY/awHfqY3HPh1aUOJYDKG8DcBPbF3UyCeygywYHypgnVljHde66YfZLD4yJNieGZ6
	 nCUgD+9ABH6q+9+VMbVxOdhoX+CDhwiJlmoteGCfpWdljgCLK13SVgAd8yUr+x9Nx2iOD
	 XOjqMP2AAp1qHrcF3lFob4Ea86yoFje/Glp/VQ65iCi5uN3/zHHMWZU5qGpSicTUz4HkQ
	 8odleQwecVVr/PQVOA9STAnvtd4I+Y+TI66zCyNA9gP3C5fx4omuTcJDK56+fcYtZy1C2
	 BsvfrfBAgaZyYhN+5wHsWY+ODkdlc7bfLHdghzVXuCb3q2MMynYAuWYOiYDk75ENoXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173742;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ldSl5OjU/gdUK9o/Ab3E5o+UohRrpNiIBlFKyCK86fg=;
	b=XL4fP4yIqsQVs/xsi2goYrEFwq1kH+G9JIDXrpVxeoTKgGABbqiiiYfODMNd7gpVRNG7
	 LSNJ0eVir9/isCq2mCJYpEy28RAK74y++zprK2mb9WaCi9Q6FWiqjVo+Tgi3uC6S3GwMH
	 Vtf8P1YnX1as1Ibr0ufZ7cVxYjkow5N2udNfhA1LTLwa8XwUAEuMELS7oxvqLyLYqUSSW
	 tQ8UjnImtCNksfHBt/cnEwnMzdFeBhiuwqoWmaIOixf53XPub356q2pZSxQxMAj2OBG6d
	 iJb2dZds0QO+NGc/p/fJr2ShWc96u51tZ3gZjA6SBLSBjXtOc/G3Qqs6UWDoYyR3O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBDA606A683;
	Fri, 25 Dec 2026 04:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBDA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:42:16 -0800
From: Cheng Li <cheng.li@amlogic.com>
Date: Fri, 25 Dec 2026 04:41:55 +0000
Subject: [PATCH 3/6] dt-bindings: display: meson-vpu: Add the CVBS DAC
 properties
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
Message-ID: <20261225-cvbs-community-v1-3-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
In-Reply-To: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>, Cheng Li
	<cheng.li@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798173722; l=1510;
 i=cheng.li@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=EyJNlgTGPr+mBpZtGgVuLujLo0cnkQC2ANUjT0PYAT0=;
 b=HkB6SLwgnKJsYVuA05Ibx0NlV5K567iDGDoeJB7t3TjBhkK7RRxXAQSD9fMoV4BzhGG/hoQUs
 pAunR6x6016C2szb+uH/mC2bKDyBnYmAX33KF291r+mlLL7LatD0wYO
X-Developer-Key: i=cheng.li@amlogic.com; a=ed25519;
 pk=aGSOUsaIf18Sbfp4kxgJ0e38kjTNc5/OEzdkoGNMvyM=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

The CVBS DAC converts the digital video signal to the (analog) composite
video baseband signal (CVBS). This DAC is part of the HHI registers.
Add the phy and phy-names property to describe the relation between the
VPU (which outputs the digital signal) and the CVBS DAC.

Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 .../devicetree/bindings/display/amlogic,meson-vpu.yaml       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea79..1a2d69bca5638 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -81,6 +81,15 @@ properties:
     description: should point to a canvas provider node
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  phys:
+    maxItems: 1
+    description:
+      PHY specifier for the CVBS DAC
+
+  phy-names:
+    items:
+      - const: cvbs-dac
+
   power-domains:
     maxItems: 1
     description: phandle to the associated power domain
@@ -129,6 +138,9 @@ examples:
         #size-cells = <0>;
         amlogic,canvas = <&canvas>;
 
+        phys = <&cvbs_dac_phy>;
+        phy-names = "cvbs-dac";
+
         /* CVBS VDAC output port */
         port@0 {
             reg = <0>;

-- 
2.49.0

