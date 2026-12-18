Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611996;
	b=0pOPncT+x0bDW9R7PavNiN6po2QegypzKKgXGouOg/9mqV/GbBpEoZkLy+ZcaSvzkjZ0
	 t17HK6OWbngjrLi44nKh1SmmFRtRoPcqFWFFOCDh4fxM2mL8ff1AWAR4wjtLa43uKdzRf
	 swpngNEFnO1On188RM+Nnv960zKAYqjUe0oRsIfL0UXKhG77p5pwXUCtH//c36UjZefUz
	 WIECFG7bt1rGyZ5jRCh7VM/mIXsFmxTRb2I1Al/hLQB84oHtg4JSq/MiMq+6AWPo2MYz7
	 LDn4sCgqakXBoPmrw/uopttnHLfj7MfHhPCybns/Z14iXLXOY5nTF6QR1JpHJwFzhyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
	b=f7lYl9Wmes4XN/4GJM7D+E3gs5wVpsaklVlF/p181n6Wnlg/opViW8IxN1HRRqJz3xXW
	 RxMONaSEGLk8fPPkpWski48MwRPcEMDC7j3tOjJmuPtdp3oGLbLeu55dAIKRVQMjSls0z
	 +MFC3N02pivhaxMHC1S+fw5UNUpWxXL2K+IF3R4p6n3JSLs6vA6gakCyevzFCTJpFLnx6
	 tUWjH7b7YjCpo55B9lMjsYfVmNJpyJM+JOQjPXdZF/5JjUB3o+vlSn9zyNEHfDe/pO/a+
	 z1e/uRGd8gcUS1zA75sjvm6xZ30pE34QXDSGYd7yDdpSZoy1ouGXkjE9tcueklKn2Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99046606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99046606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55995a9ca3so297878666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611994; x=1798216794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=v5mkOZhFEtGzhzyYSZFEI+pcpPf+oGxej+QTJwyPOXDQaxAa9bMLV3u6WjgOTt1PnL
         0Tc729jVheHlPo5jn+FXN6fQnT2/d0oDo8CB74y/vIDXzoVfGRNlqvemYu7T26qI8waJ
         kMWfDkICdeDizIwB8IvMCsZupwBJ+7DxE3xZ9eXOaZzqH7vh5+EGk7A3hQRZH5wwhVLV
         /9W1YqBPUqEpvrFR37yM2weao2TVw9FiEZ0YnWv3SqTpW6Gohc5LgtjN/s79JZ1zSs7Q
         9kG+m55sZsGoKNlStMjaxXVxbBAXJT095EwEp6SKTalBkRT8sDnZetPf++Lu/G8hNggq
         DWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611994; x=1798216794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=TYPBOLSRfciBnUQK0D4UGcRI+fmi5pd4UtzYrYZJEs7e3V88Fr4Ge1wk6ZMPm/Jbsd
         6vLJCeBpY3NzMWymGRQJvSPlw6OIRd5RKRoD9uW1kw1CpE0ig3xZLRAr1rK651ciCD+8
         fBTp+YdFV+JIZOotRw7HiKSIu4iMl/W3Qv6hmrRMQcLuQIIgmulBjLqYQUCbTjDFLfXy
         StHp/UuIafQd4mbjjCScoLdkxeXvU1uLyY71qhwZ15ihOLBrJcO3uThWk8woamy+nzs1
         K3hRek4FG5i9jY20GS+RgK22JxA0ZqTNDcnS9yVQW7wL5WkxZpHj3wbu5y6T8ykqmayX
         kyGA==
X-Forwarded-Encrypted: i=1; AL+hErGBiUbJJPClI8fJJdpL6DBo2FFhv2CLm9Rip//sPyP9bse/PPyOtBEvgNqqcFD+2fji4pqkNLlUKUunk58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc1Ecv7NeKejph+t+0ldUj5mwg2r11BSw5faGFGsB0TRBtR0P8
	wiVR5CC2PqhxKnYqJbUWmRD2kEDaXKWltetwrMOWVbnXlDLU/Y8imRVsPNW72uWUWsI=
X-Gm-Gg: AZFdTZdowKrXTSWyylDAiEfYEFbly1Pk9iwlsKsuv/S/v6fNGJpSxfeUFaK0SvkJ35x
	ovmc0/v1lcISLjOogpIq4kXHZiOVoqAg/E+Hxz1QLGcM8Oqo70rUsm2M++4IofuQWh0peQoRrZm
	UX04+Uv1Ix+w72TA3hTFSuIqUKXSUc47iHnN7JGpoybAxsYtepK900lwOyg7lGs11oJzdHfuirm
	9OULS8t/o3oTjir0s+H45ft13KQQRiq8n2LSvMWGXAw1qiMt93WJxc1eZrjEMOFxv3Jb6lMNXN5
	uLIC9NfCOYT/OJDUX7NhnXx10frm2xZ3Ak9hY9lZ/FH5QtqDKOGr8CzfJ2B5lgkiGk6MAJ8In70
	PCBgjfzI+CGSy/aprv9CDd1aaa+hnBSYC+geEvT0zLzsosUzKCzDecEjo141r8+9ziU02q4Y/0F
	bgQOp/R2c5EzNx2MNwW7SJh4i0kIMNL6dWNKypTRNanQl+t0pA3PAHUdU88C9tm6qMVTJp8aFRP
	Rpz54PLBx3kLY9DZ0TheBG6VRAqULVY6chsJ6dH5GTJJqJFd2AQI+Jt2eZaYJF2HtTCoVN3Icnl
	w1gfDDHk6B+0pyf5wlqFDLDlhpZNH0U2O8uwG2rLrOy6cf/PSWoDGnwQzgyZ3N7krUvkastEaiJ
	wJJH5NZyaZXsnesRokvaFQPwtm8x2
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c56a3525c4cmr431805366b.12.1797611994077;
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:42 +0100
Subject: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Message-Id: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3412;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=k5q4C5GgfGy3u0XK5u/jvQXRUBTtl7HuIvKZKDvQO0E=;
 b=+rndeqWwyELJtpafv6MUNDW62r3KEEVJUmIvYav4Y7OZvJYaKzLtxKnMw4sUyPUFiNhMFfwf9
 89bR6Eq48h6DVPFytaSBgBRAgWDhoo2R21GgQhLAuey5rXejU1P7lw7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..bb7616943cc0
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description: |
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1

