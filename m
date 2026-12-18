Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568383;
	b=ju53UASf3f/YXVSX3I0DRyw8s5bJYk17SEG6r79xQ8ciAGFo4gR64CASWK4G6m2PbycF
	 3e62c3vdytVjYlmWNRjzMSVws+I3uIhqJavGaVHaA/3gIqjtx4yFu9MurC534hv+Io+Rx
	 xcT8+I9U1XgQeZFzHXV4mMYyI24JWZjSlAsMlKKotKAjtrTNmhK6TckFthtp17mNlkBjb
	 NMnS/sJ1/od0S5/LMLfqaw/r/vUOnGkwR40cNJQfxChKDqp8M9PgytCs7lVrmts+x+9TC
	 z1tug7YojhOFwzchiKTDznD3nR3Qhn4CFGid9jLfFwjwtm1V6CHxoHQHtGu1iPUaA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=a/WXXLFVC+B6VGYYDOAJks0ggDMrr9ONtKSxPkWNOAY=;
	b=28o63qRGtPkLiPg3go05CV9/qH9qBQtHt96blc6RlcDaTg18z/JWM9dVRi05HM9Isku6
	 tu/lhMEoBuujQqcCZHt8eo0j/5Y4W4uTaPVmUU80o1E5L8sWzO5hG2E0ydcaiAhhXONBF
	 UF7BkW6aaxF85gIyZ9Ir+Ki1AAhBNo0Yslc+KofIDUSOdn5M4U9vHle2Fsf2oyzIe9agu
	 39kVzjG3AGEY+w9R8xa28ZsOmsEWQbmTzITrqS5GaXuMGjanynGh2kPpvZu52Q6Ul3fGi
	 auAS7DkW9xjClMeuaJ0NNV7TXMQKWmq+5qOi/pBKR0FEv6gr5RLd6TsJANiMLHh0Eqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qpdACGGA;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 294C6606A32C;
	Fri, 18 Dec 2026 04:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qpdACGGA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=a/WXXLFVC+B6VGYYDOAJks0ggDMrr9ONtK
	SxPkWNOAY=; b=qpdACGGAhL/4c1NsD/IFdF89woUW+yKp0r6g6zyEmNJwuQP+3S
	5p9jO1hm1GkDfnlqlIsYQRVvujxANp9BylxtJJkYX9eZ6GYrn+fUgqyctp42SO+F
	eFFkDbSy0vcRGTPfBPKTKJVs+fnA0QNHUNhmkvk0NpRuPiGHYRwpOdr0s=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH+CxotyRrBax2AQ--.2371S3;
	Fri, 18 Dec 2026 12:32:40 +0800 (CST)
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
Subject: [PATCH v8 1/3] dt-bindings: display: msm: mdss-common: describe additional block resets
Date: Fri, 18 Dec 2026 12:32:38 +0800
Message-ID: <20261218043240.1908744-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH+CxotyRrBax2AQ--.2371S3
X-Coremail-Antispam: 1UD129KBjvAXoWfWr4xCFW7Ww4kZr1UKFyUJrb_yoW8ZFyUAo
	ZakF12yr9xA343ZrZ5t343GFZ5Jry5KFnrAw4Iqas8Zws7tF4kuwn8Zw4UtryIqF1fCFn3
	GryxCrWrZ3s0k3W8n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOr7k0a2IF6w4xM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jr4l82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280
	aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7Mx
	kF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU0573DUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREFB2skcKUIDQAYsV

Some SoCs provide more than one reset for the MDSS hardware block.  On
SM8750 the display clock controller exposes a second one,
DISP_CC_MDSS_CORE_INT2_BCR, for a second MDSS core domain that dispcc
models with its own GDSC (mdss_int2_gdsc) and its own clock family
(disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  Only SM8750 has
this second reset, so every other platform must keep allowing one.

Describe the property as one or two resets in the shared mdss-common
schema, then state the count in each platform schema: the other 28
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
 .../devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8250-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8350-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8450-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8550-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8650-mdss.yaml   | 3 +++
 .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml   | 6 +++++-
 .../devicetree/bindings/display/msm/qcom,x1e80100-mdss.yaml | 3 +++
 30 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
index c6305a6e0..9ec6927ad 100644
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
index bd4ba91a1..76f1ab477 100644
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
index 64dde4337..30addda21 100644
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
index 9f935defd..d8988fb19 100644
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
index 7010ffa0a..33d161016 100644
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
index 2d9edab5a..82d5f0aa8 100644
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
index 49a7b5c4c..212821d60 100644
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
index 287cce4db..b859f1a86 100644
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
index 6c827cf96..831b62675 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sa8775p-mdss.yaml
@@ -34,6 +34,9 @@ properties:
   interconnect-names:
     maxItems: 3
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sar2130p-mdss.yaml
index fb3d24bba..c7f7a314f 100644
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
index 7a0555b15..38679741f 100644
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
index b643d3adf..08389b4a5 100644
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
index 00e82bdbb..d40eaa4e4 100644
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
index a710cc84e..88c48c098 100644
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
index 7dc269322..ffbc8e43b 100644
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
index 6e8b69e5e..4d063986d 100644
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
index 309de1953..c68aecce1 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm6115-mdss.yaml
@@ -39,6 +39,9 @@ properties:
       - const: mdp0-mem
       - const: cpu-cfg
 
+  resets:
+    maxItems: 1
+
 patternProperties:
   "^display-controller@[0-9a-f]+$":
     type: object
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm6125-mdss.yaml
index 3deb9dc81..d5b989265 100644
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
index 46e9335f8..c66140116 100644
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
index bba666bdf..1c9f77851 100644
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
index e22b4c433..7429c8879 100644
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
index 9b0621d88..864832a85 100644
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
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8150-mdss.yaml
index e6dc5494b..2ce81d792 100644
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
index 51368cda7..5200b9be2 100644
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
index f5acf528d..a71f52b4b 100644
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
index 747a2e966..c87a9f8fb 100644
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
index 59192c59d..5d160e97f 100644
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
index 0f7f79527..b08e73bf2 100644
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
index 46dc0d28d..52401bfb5 100644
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
index 8c65a80b4..7361db9d1 100644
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

