Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058129;
	b=ec7Ev6aYjLxkiog5EzUrI5LELYuoi9ajwqXCwpJUtFVXRoD2YlZXsNizMhAldFHH9bel
	 iYlyCFeCbIUMWnpgbA0f5Bkti/DhVJND15lh4A5cl+cFefQ2/jTfUuZ48Q4rVXhJytH4F
	 Lpq0/AKS864a/7qEkqxpyaLfy3imeuvBRJWU0NTgtFisCbmSIZGHZoqxYTrfcTmOz3CMF
	 RZsQvjLNI9u+Jw6tN79RMUWZRtndtFlFBKjU1G6Jz8eucfHQX9l4bo8a1ZH+k9z0GrSxZ
	 d07qgN1HUxLatUvHqbcrJ/bKX0ggqvj4C5SAJKzIB5GMPefIrEQ+PTfPIeD/32927SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058129;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=H0J5MyfW0/aP6R0eAr8f73LYjtCq44IT4sQ6eftg7m91QgpNRMRdjmJRYK0n9Apst3tB
	 kmd9HbbXZU0KnGGYp3tkWDUwH2sFJU7yrmA2N2CA4UzIiGC2gHK8N+n/f60AirM5FK8i6
	 yXeqYyGlM8MhtKZvoz9nzLQni9w0TmLsi2QZz5RxfLmnPIiczeO3D96BXZbggIQHB+KCg
	 QhoAimSiY9PZI3Q18PIO3u5BT40hClzwWbkFfKo7jD1ACtm6Fr6AXr4EkutmT73tyJ6VZ
	 tM2neTfmirZnicd5MQ0NmkKJZJuKsSPWFKAAC1o34dOm91ziDNdzFfEnYAHR/o4Yhgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USfRoeQT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9324A606A327;
	Sat, 12 Dec 2026 06:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USfRoeQT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797058129;
	b=X9RDQ6qFJYe84fWvOJLP7xYi2XiTZTCi51zFyAkQCp+jsa8A2kxkV80SbPO86zH6cHd4
	 +Mjpcz8WCcH9WMSlbW9f9bDKOwnDwRlBc/ZU8jAfjrysFe0k9PTDIteBaWXlSPABWfBnm
	 sE42fetTtypRRDY0k/JBxlTkqpsDPwBq1m8Z+Y0gdgVqPPMJX1nT9+hyU5drS7IVgLFKn
	 iTb2/eSyCy/K7vDdjupkNpfyFoj9ha5uMTKVKlGuuSG+FjvvvemcvKg3dTkryOo5DeMx7
	 wYF5ecOTBGGTCJXbT/fowqQKRZhVkp09tDbyfy72NbrJz9pllKxvdj+jc7lMkopvxRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058129;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=ZaZ8tsy90xKRY8YMuHXse8z/VMgcN2CsS7dGuOXe9cZ3NtG2ncjxO5J8tmVH5yJg1HvK
	 MhG/Kb7/oU0UNJ86SzGKTKJ6N2DvyOcoTR8vX7jOG+WQ6wmfGcsOFI8EybTY7k/CzJNow
	 MCHcZly3nuDZl6xPK1durYTFEO+AOGf8VU7trb8mhwDoIERR5B3SIcS0TbNL+VBubm1GO
	 NLIuekrFkpZBruhuHkrJi2uK9EYbWpuu0442GuPLEZJE6dLcYvWa0iEd/SXsrx79bqSa4
	 zJtiU2C6JAY0lLRZrrcvPMJdTY3dW0Abg9pPP4wP59ncll2Gi4UzV7aiNsxjquEhmrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36A3F1F01565;
	Sat, 12 Dec 2026 06:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058129;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=USfRoeQThc80qmv4m+bvNP6vZz3Pio+jKLtezFm/a4tmVgGpoKbsjJ1a3L3WlwQ9A
	 L7JOrl8iRRtiP+q0gL0QuGzhP8zzvGAdhErgA51nWgmWaB40gxyJDMo/AYQlBILVmW
	 tfo2/bP+fy3gLHOqUqMUBsLqCcvfKcfG1vrijGD+cncjmD745TT5ASB4UnpR/sSGCz
	 yOFk7np37KG/gCGd7d18PFIwiSyut0d0UMDBmdCZsTwrXiSDjreNAWeJrwGa+Clgr1
	 J1vsvQkVQ1jkv+zpRf+y19wKskUIIzQbsQvuvsq+eHSmVt3qYG1nWeixZcoaUx+ATR
	 Psv7aZ4b3tvhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4A8652CF0;
	Sat, 12 Dec 2026 06:48:47 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:48:32 -0800
Subject: [PATCH 2/4] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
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
Message-Id: <20261211-b4-n94ap-dts-v1-2-e8a88c9bd011@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-e8a88c9bd011@gmail.com>
In-Reply-To: <20261211-b4-n94ap-dts-v1-0-e8a88c9bd011@gmail.com>
To: robh@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797058123; l=2628;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=4c+Vt81AGpSgDmnWJ7nUBFKgAOoMD2AkVvVcsu3ZEyM=;
 b=VrzCyWQHwosd/0qSCTQlXzEMTa9BAqwAWjKEFm0KcxWvsbMTQoV6kIaKZa6rIYt3xdahKvHgh
 r9tZz/gQgpqCCTuE83v1gjrM13gPTollYJKuzvXmWrKLeVXDAxNvj4K
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com
Content-Transfer-Encoding: 7bit

From: Shashwath <shashwath.manjunath@gmail.com>

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
 .../bindings/interrupt-controller/apple,aic1.yaml  | 67 ++++++++++++++++++++++
 arch/arm/boot/dts/apple/Makefile                   |  1 +
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
new file mode 100644
index 000000000..12bd136f9
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Interrupt Controller revision 1 (aic,1)
+
+description: |
+  The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
+  (Apple A4 through A6X).  Found at 0x3f200000 on S5L894x (iPad mini 1 /
+  P105AP).
+
+  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
+  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
+  HW type=1.  Do not clock-gate PMGR id 0x4D while AIC must remain live.
+
+maintainers:
+  - Apple S5L Linux port <noreply@localhost>
+
+properties:
+  compatible:
+    oneOf:
+      - const: aic,1
+      - items:
+          - const: apple,aic1
+          - const: aic,1
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description: Single cell is the hardware IRQ index.
+
+  apple,main-cpus:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of CPU targets wired to the controller.
+
+  use-ldrex:
+    type: boolean
+    description: Present in Apple ADT; driver may use LDREX/STREX for masks.
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        aic: interrupt-controller@f200000 {
+            compatible = "aic,1";
+            reg = <0xf200000 0x10000>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+            apple,main-cpus = <2>;
+        };
+    };
diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/Makefile
new file mode 100644
index 000000000..39958e03c
--- /dev/null
+++ b/arch/arm/boot/dts/apple/Makefile
@@ -0,0 +1 @@
+dtb-$(CONFIG_ARCH_APPLE_S5L) += s5l8940x-iphone4s.dtb

-- 
Git-157)


