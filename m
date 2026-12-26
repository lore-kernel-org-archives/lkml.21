Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255235;
	b=yB9ktxSAY4djxDs9nUKKwpYSbrXalC9wWRZktVnFW11X6s4XFyOUTLgqJnBY5JUqWQU1
	 hn0xHHTPRFdlUDCQEqyiAMwmC0jSCPwG09RYBfWroUKLEeHycw+urC+2bIVFUiI9mf/rg
	 hg21LAkx+Svq98u5Ak5vyy3IBE8ZjoxpOba6C0jOReOGrviqSPlsn0Obb/vxP7A8J/XCg
	 EYkQ2nTM4QtH6RF9JaDDiASXFz3HYtDI24whDLVSXkk90lJpvrAQtJXRX5zWNVOprZ5MJ
	 xUs+mjmsXt1CKB8SXT5lLbdIVtLcF7YIKOeDO5Q8hrVykD9K9uBE2NOf9N7p+nm75Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255235;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4AuQDB6LtBt6J5gyohGPLRskeElGbWSHTjJJl++CbxQ=;
	b=lM/vgSuQWCAL252yFqH1r/RGAqBDX4fZkY7peOolckauOxUs4JpHUeOdjCChCjIYXInM
	 3TbVsgwSGOY5Ie/4yEJl7u3Q6y1u0GPtHamrFXWQuP6WR8bAs0Ex76VN4S9sTpMN0tylR
	 zP6DoN5CwW9rw5v/EIIcwhD5Poxh1ANLeITY89T9wy24XOh0kdCQ0KswPXmW1UEGuf3ak
	 N0W6LTT5R5HTg6qMLaszGsgL4qjaQvL1YTW9KZTtVyDAVVAGzOHHsxTyJtm45g0UNuR8b
	 zYjCHLatUmcN2ISK3TRMxk0ShRuqMRw0afb6vUOjIyT7zFzsuJgw+lEVcwa/CUghl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="K5w/R0jj";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19CDD606A320;
	Sat, 26 Dec 2026 03:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K5w/R0jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=4AuQDB6LtBt6J5gyohGPLRskeElGbWSHTj
	JJl++CbxQ=; b=K5w/R0jjhcUpGEcratgNmUYJg41gHmyQ1BvT0QmUXWKazslCVq
	RU7kNjECViAlR9KbauZNGDXoj7bVyWlxrCCtZX0dr1wyS8yCVp7pU0FUHpdrYIxo
	kB8tTwSTwzD2JQyYfDn7RfFRX8ueqdVedu46B81QS6I1v16YYLECeSMzA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.186.175])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBXyy92Mi9r32ydAQ--.63S3;
	Sat, 26 Dec 2026 11:20:23 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	lumag@kernel.org,
	abelvesa@kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v9 1/3] dt-bindings: display: msm: mdss-common: describe additional block resets
Date: Sat, 26 Dec 2026 11:20:20 +0800
Message-ID: <20261226032022.2058653-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBXyy92Mi9r32ydAQ--.63S3
X-Coremail-Antispam: 1UD129KBjvAXoWfWr4xCFW7Ww4kZr1UKFyUJrb_yoW8ur1DXo
	ZakF12yr9xA343ZrZ5t343GFZ5Jry5KFnrAw4Iqas8Zws7tF4kuwn8Zw4UtryIqF1fCFn3
	GryxCrWrZ3s0k3W8n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOw7k0a2IF6w4kM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jr4l82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73
	UjIFyTuYvjxUyyrWDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREMB2stqydX8ABUsi

Some SoCs provide more than one reset for the MDSS hardware block.  On
SM8750 the display clock controller exposes a second one,
DISP_CC_MDSS_CORE_INT2_BCR, for a second MDSS core domain that dispcc
models with its own GDSC (mdss_int2_gdsc) and its own clock family
(disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  Other dispcc
drivers also define a second MDSS core reset, but their device trees do
not describe it yet and converting them is out of scope for this
series; only SM8750 needs it here.

Describe the property as one or two resets in the shared mdss-common
schema, then state the count in each platform schema: the other 29
consumers set maxItems: 1 and SM8750 sets minItems: 2.  The shared
two-entry items list is also the upper bound, so a node listing three
resets is rejected while each single-reset platform is limited to one.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../devicetree/bindings/display/msm/mdss-common.yaml        | 4 +++-
 .../devicetree/bindings/display/msm/qcom,eliza-mdss.yaml    | 3 +++
 .../devicetree/bindings/display/msm/qcom,glymur-mdss.yaml   | 3 +++
 .../bindings/display/msm/qcom,kaanapali-mdss.yaml           | 3 +++
 .../devicetree/bindings/display/msm/qcom,milos-mdss.yaml    | 3 +++
 .../devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml  | 3 +++
 .../devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml | 3 +++
 .../devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml   | 6 +++++-
 .../devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml | 3 +++
 31 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
index c6305a6..9ec6927 100644
--- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
+++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
@@ -84,8 +84,10 @@ properties:
           - const: cpu-cfg
 
   resets:
+    minItems: 1
     items:
-      - description: MDSS_CORE reset
+      - description: MDSS core reset
+      - description: second MDSS core reset, if the SoC has a second MDSS core domain
 
   memory-region:
     maxItems: 1
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91..76f1ab4 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -38,6 +38,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,glymur-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,glymur-mdss.yaml
index 64dde43..30addda 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,glymur-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,glymur-mdss.yaml
@@ -38,6 +38,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
index 6d63919..68d455b 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
@@ -40,6 +40,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,milos-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,milos-mdss.yaml
index 7010ffa..33d1610 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,milos-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,milos-mdss.yaml
@@ -38,6 +38,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml
index 2d9edab..82d5f0a 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,msm8998-mdss.yaml
@@ -35,6 +35,9 @@ properties:
   iommus:
     maxItems: 1
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml
index 49a7b5c..212821d 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,qcm2290-mdss.yaml
@@ -50,6 +50,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml
index 287cce4..b859f1a 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,qcs8300-mdss.yaml
@@ -34,6 +34,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml
index b68e7ef..3090eb7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml
@@ -35,6 +35,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml
index fb3d24b..c7f7a31 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml
@@ -39,6 +39,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml
index 7a0555b..3867974 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc7180-mdss.yaml
@@ -45,6 +45,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml
index b643d3a..08389b4 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc7280-mdss.yaml
@@ -45,6 +45,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bd..d40eaa4 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -44,6 +44,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml
index a710cc8..88c48c0 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8280xp-mdss.yaml
@@ -31,6 +31,9 @@ properties:
       - const: ahb
       - const: core
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml
index 7dc2693..ffbc8e4 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sdm670-mdss.yaml
@@ -38,6 +38,9 @@ properties:
   interconnect-names:
     maxItems: 2
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml
index 6e8b69e..4d06398 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sdm845-mdss.yaml
@@ -39,6 +39,9 @@ properties:
   interconnect-names:
     maxItems: 2
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml
index d4fac93..f629992 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml
@@ -41,6 +41,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml
index 3deb9dc..d5b9892 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml
@@ -44,6 +44,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml
index 46e9335..c661401 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6150-mdss.yaml
@@ -43,6 +43,9 @@ properties:
   interconnect-names:
     maxItems: 2
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
index bba666b..1c9f778 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
@@ -44,6 +44,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml
index e22b4c4..7429c88 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6375-mdss.yaml
@@ -44,6 +44,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml
index 9b0621d..864832a 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm7150-mdss.yaml
@@ -48,6 +48,9 @@ properties:
       - const: mdp1-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml
index b2d0833..3c23d3e 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml
@@ -49,6 +49,9 @@ properties:
       - const: mdp1-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml
index e6dc549..2ce81d7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml
@@ -44,6 +44,9 @@ properties:
   interconnect-names:
     maxItems: 2
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml
index 51368cd..5200b9b 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml
@@ -43,6 +43,9 @@ properties:
   interconnect-names:
     maxItems: 2
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml
index f5acf52..a71f52b 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml
@@ -49,6 +49,9 @@ properties:
       - const: mdp1-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml
index 747a2e9..c87a9f8 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml
@@ -35,6 +35,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml
index 59192c5..5d160e9 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml
@@ -39,6 +39,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml
index 0f7f795..b08e73b 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml
@@ -38,6 +38,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
index 46dc0d2..52401bf 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
@@ -38,6 +38,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    minItems: 2
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
@@ -101,7 +104,8 @@ examples:
             interconnect-names = "mdp0-mem",
                                  "cpu-cfg";
 
-            resets = <&disp_cc_mdss_core_bcr>;
+            resets = <&disp_cc_mdss_core_bcr>,
+                     <&disp_cc_mdss_core_int2_bcr>;
 
             power-domains = <&mdss_gdsc>;
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml
index 8c65a80..7361db9 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml
@@ -34,6 +34,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
-- 
2.53.0

