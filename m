Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434708;
	b=k3WP4Ve9eyhvCdueL8w5m+k7Cjq5TeEnYdiDmEmx/Vc/aGVJP0wKBQ4Eva9+NoPSPR2B
	 My9PTLTZv5OeUn+0E+XI1RKWoYkC94J0t4xjvdV3KR+HnuHrJ7NCFwvV74QkF/SsT00Sk
	 mJv1gidsAGQKiAINLM5a2GXWoR1kcITkeE4akv093Vb973Aluine05IFzwGmbmO7IacxM
	 b6oTrV7c1ZOX1JGPTxY6Pi0LfZzsYjld4CQekj4hi1tnzFD5mTGCvBU8FJynnItWyB8JN
	 o8grdH2UI6GJSfUIl50eP91XI1H03gHviPAT+EVrtXW36jYOjlj3FmDufY34RDkZiJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434708;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=ldSl5OjU/gdUK9o/Ab3E5o+UohRrpNiIBlFKyCK86fg=;
	b=ABhQxtPFubDNTYszVl/KgPUOMGdmJFd1wdggL+wfbrkKwqFjrJbJyjX+XlZMJ1QxQtLq
	 IKdDMHhN8Re7jPXDKEP4Z7pCGHZLi63Ap7ahcNF4qn1eWSYcH3pt8lybW6/Fq5tmCUKBS
	 jF/smRM36Z0c+z/LvMP9ddqTa5zo38kjxB00L6Yeg8EQIGVt0x4TJQ2t5Ps+djmBHawjR
	 q2Zh9ZtnJ3Llhp9Gavh8yhyo8YF2OuelaDHF143smh0iXIBO1mbfPUq+M7txq+HKPGL79
	 XWHsrEH2//MELGNoT3epp9HtTIQXPQhA9PnGsLoni7XgoDf+AUznxAVQXSwpOesss2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46F4606A6AC;
	Mon, 28 Dec 2026 05:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46F4606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 27 Dec
 2026 21:11:42 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v2 3/6] dt-bindings: display: meson-vpu: Add the CVBS DAC properties
Date: Mon, 28 Dec 2026 05:11:12 +0000
Message-ID: <20261228-cvbs-community-v2-3-aae2a041b48b@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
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
Content-Transfer-Encoding: 8bit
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
