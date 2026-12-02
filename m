Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202589;
	b=b7Feot394QNQ851bElw1mFyrlB62KNqK9iHmalEEoEAG526C/oZNR0J7bwJ2ARnAR1AJ
	 Hbdg3LugkQf8tHMU+bXF2dkU7RHIKoE8ZXAybW7QMU3nhbFlG4RZktnIo2WchlTVsweme
	 QvUbSEJlKoZ3chUIyHKlVWjrX1J9YBkhPuEhVifMJSM4BZaoKPs/qF9gpNn6evnH9GXuY
	 Yi0XfhHB/OWztrlC5loJ/nlc4f0jLe4pJ7+Dkd1CTBeixq3S6ukPYFMJH7AFbwzwvHubL
	 SM2i8boYTmUZhCWTma+O7QvQcfpzaFnd+lnC1ZRB4b/4EeJ1e0Q/Rj4FdubwQhbGz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202589;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VgE1RLJyt5ObQNOwpfpJq9gSRKi1sh7wloODLO/726c=;
	b=qzQCUETFExDBZKIruP07p0VqtDqUiDYHzeZXFraizFkOAH+krnJUBdnn3D7og3ISyOc8
	 +D6ozkXsRWMy1srh7FthMbsnSM24nNNGSnlk0awHDqp+jCobS/9jKE6gTGCsXlkrn8hnd
	 3R15w8ttUmwBvpVNWNRm0/shLrvoAIkee0tQpSi/vhZwI6oFm6L/EozLGkeumxA/JPvFr
	 kV2FiNAgsT+R7TE8E3DoaqaYW6Kt6Ikd6ia4xpKEz+R5fJHq9Oq6XaCTIUG2kWiD8IQPk
	 HxNtIwK+Ak3/1RmSBmeap1GNIufD3wzQ9fDksVXcow1DUbN780JHyU9Hup0zjVdYC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=c9ORXkx6;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA470606A329;
	Wed,  2 Dec 2026 09:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA470606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=c9ORXkx6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=VgE1RLJyt5ObQNOwpfpJq9gSRKi1sh7wlo
	ODLO/726c=; b=c9ORXkx6yifT62QPdAr8hdwIYdFe2nwvibmPtI7jZ5UUVgeKmg
	KhH9wqo5XVdiET13+5+hSRudemZ0HWXBeK8sS28umHBPAZyMkEqZcMToD/4TlPN8
	iKBQlBmXZa8dpwUtaRgRmogqemcqOE45gQqL8mg7pI8RWiV+lC6K1ihLQ=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzxN4A9rpSQcAQ--.730S3;
	Wed, 02 Dec 2026 17:09:39 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe additional block resets
Date: Wed,  2 Dec 2026 17:09:31 +0800
Message-ID: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJzxN4A9rpSQcAQ--.730S3
X-Coremail-Antispam: 1UD129KBjvJXoW7WFyxurykCw1kCF13ury8Xwb_yoW8Zw15pF
	yxCFsrXa40vFyag3yvga48urW3Xr95A3WYgFsI9w17ta1UAw4rtw4akr1qqF4UAFW8Zayr
	uF4xu3yYva4vyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBvb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVW8JVWxJwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jza0PUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAA2sV

Some platforms provide more than one reset for the MDSS hardware block.
On SM8750 the display clock controller exposes a second one,
DISP_CC_MDSS_CORE_INT2_BCR, which belongs to the second MDSS core domain
that dispcc describes with its own GDSC (mdss_int2_gdsc) and its own
clock family (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).

Allow the resets property to list one or two resets, keeping the MDSS
core reset as the first entry so that existing device trees describing
a single reset remain valid.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
 .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
index c6305a6e03346..51ef4cc74e818 100644
--- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
+++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
@@ -84,8 +84,10 @@ properties:
           - const: cpu-cfg
 
   resets:
+    minItems: 1
     items:
-      - description: MDSS_CORE reset
+      - description: MDSS core reset
+      - description: MDSS core INT2 interrupt controller reset
 
   memory-region:
     maxItems: 1
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
index 46dc0d28da29a..729de45ec8622 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml
@@ -101,7 +101,8 @@ examples:
             interconnect-names = "mdp0-mem",
                                  "cpu-cfg";
 
-            resets = <&disp_cc_mdss_core_bcr>;
+            resets = <&disp_cc_mdss_core_bcr>,
+                     <&disp_cc_mdss_core_int2_bcr>;
 
             power-domains = <&mdss_gdsc>;
 
-- 
2.53.0

