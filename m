Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196850;
	b=kSDYcdHbb+WLNhwlV+/Upnm9CPtxUYvTUZ0xn+ad5n/9UIH6qupIYCl+n5hZ69ArKswl
	 Rp48x4FM6FtJH0vnMpkDZOZFIanKiBt7HHqmkRq8qb0VvrLC6d7vWG+u37mZc2rY2qM60
	 WXnl/G3TTNL3nxuOTX0/0y3nM+TSxqXUdZ8OKVHM7yynpqitwajblw7cw4I0LTWcJMQFh
	 2QpEqGw9KR/s1PTjzLrYNhVXZ/d3QH+s5RWWsZAU2Oy+xBsBibzf2JiRjf8J7hzk+cFe0
	 Woqq0Fndp1D6d03oLJ0ciAtOGmPI2/HrrY+adA47xOrCxZ0L0PO7ap+h/mMZnXEohCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
	b=bx+5yD9F5bCEquTizyOy/+jspfck+sJkH9RawU/ZAeC3PLULQ4L1h3PRR3ldpbJRx1Bq
	 5n3DAusXaRt0I+FmRpmKKzSTo1gsLzDpelVjQiK0kd9oNyL6LJT48WhQFWF6Kw7bG748s
	 PkV6JGCFWeYDi4RR7IQc2W7mdOl0caa2eCVbkLaRE+nGcjQAn+RhJgN2cjnxGQCJq/oAZ
	 +0lW7jxUSrkSYqjU3fA/dvv22IEZfNlwvfOe9Zqt6ZiPjAgfcobXv78lL3egQ7T3Tpn//
	 zFkuf337lcb8U/zozw/2j4RPlwjJXTopf5ttrqBYvBMc/+OUdPfSG5m4FsfBGvgPcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A901A606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A901A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so354638066b.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196848; x=1797801648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=JcegcNvYmo9XJJmK7KFonz0JOkZdG1RACa/dERfO2s2o9w4WO13BNc866iEXV+EYIU
         8dx6DooJNk+z7kvZ7+xoNqZW0LBh4P7UQ3eGBxdE4HK/2cDbnaUaDAPL8Nzhb4LisfMC
         R24jFfxy8dJQN3/iQBsxMt2fv6jH1sIT063OHN/KAkkC06cfD3zxCks/GoCn5vERMK9B
         np+Fb+khKd4Dn70IWWn5dYeFoZZKMg+ge0A+ahi74HGzCgtiU5chxSOn01PXXtWslErp
         PSAZmamT3XL0Hg84Sd31t2FuQd8ty37JZc+nDAvlHErRob+VRdT0kBzXzEp9pebuewqE
         JFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196848; x=1797801648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=uIzkWUqxx3HbPvL7cQc3xzkaCjkhSltAt/F1rzGUqQrt8vsIS4nXLiTLH7GOA/2Jr4
         t8/CCgWcFCqWwrTbo7c9zSQB3q/CCCyQLzFp+JPU9xYULPsDe9dbD73d1tGfOHGARQiX
         EvTqNmjp4aB/nCZ6c0mP62EFYZ5/Tnceca1AfAhCDqcQxdI7ScbiGzrblziNDUrQRUGD
         xvZNTODMH0vQ+uD2rheO2oq+eZPPi+f9fdqo+rKEc8iP/K8IAImvKFIZ+UqDP659RtGe
         y6elzEQljAHjjmtmIvlan+bCBCkQzgDk4mriB4uXodVDz3h5ybXsga627gaPXbGW8vA0
         ZdeA==
X-Forwarded-Encrypted: i=1; AL+hErENdPgVAFkUaowtMl0WDNa5H297rq6lU7UcH0/0JZYugZpE2DuiGGhwbdzvcUQDs3Zgy1tcZ+NOo4jGP14=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrEri2YxEcEAJx1P8kqbwdHpnvqTt82Stv7y9lMOoATVFEYqVp
	C/l6pEW/T6H3joi5T3sbs2BiPf+lbmghv5QH/3dSOpjMAHbxhcDJF+ot
X-Gm-Gg: AZFdTZfJphar60NUNzLDCBPjhpQtYgt/JeQdDc+TEcSVB7mFV6tGpFAur39K0NTsOh0
	4BinEcBZIuPtWIA5+ZL3VXWqVVS9GRl3JCHD0Xa0bYfdyIlLs0IQzuJg9vEA0k++CkadKI4waoH
	hWny9ENuWDvqX7rVvpEhmyoq0aoBYIP8MLlSrG9SduUkdMicxdTYh/KbgbQrJMIkI3Eh4PTiQcL
	PHxcC8KBslNZUuQC92OUqQUvKGGnO3XvJBYiCBMIyoPTq9TVUIR7VT+OexT5Tn+H2UeA59+25L8
	tbnGE5qBMNmNwGTEcqWpf8vRVSxH84fpl7Qd+0Mw3dopEVmL8QDrF1wnLsSWRBQ5nhWW83wQPze
	k6f1FA6aGpSc9zq8n/v1mhZsbWqZykBvELiMmmnJSaxH/2ly2byk0ckkQ5BToO3LgpYXMHY5qRQ
	bDsLFfXpCvjwD/LXtq7HxjSV4+PUVch/gUWYYcCowSeV4pHUt/Mz9Y1rH+nS2LQJ66iyYaAz/X0
	FLkvOROT5lcXZa8MnZdnvEfQTyDWxr/jkujqizuwDbhJGGj0NzGzRvq1kNyErkn36tux2Mt0AUM
	wROVs0oC02J3havKYfetcooHO2RQejP5wAD17PBbV56P3dOE0/pffIVX
X-Received: by 2002:a17:907:c388:b0:c50:521f:13de with SMTP id a640c23a62f3a-c55edda7365mr294316366b.35.1797196847825;
        Sun, 13 Dec 2026 13:20:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:20:45 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:20:39 +0300
Subject: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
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
Message-Id: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
In-Reply-To: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
made by CSOT that is built around the Novatek NT36525. It is a single
link panel with the same three supplies as the NT36672A panel described
here, so add it to this binding. Its reset line is active low.

The panel has no OF graph connection: it is only a child node of the DSI
host, whose binding does not require an output port. So "port" is not
required for this panel. The requirement is kept for the existing
NT36672A panel so that its schema does not change.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
Changes in v5:
- drop the new file novatek,nt36525.yaml and add the panel to
  novatek,nt36672a.yaml
- rename the compatible from novatek,nt36525-xcover5 to
  samsung,xcover5-csot-nt36525
- supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
- port is not required for this panel
---
 .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
 1 file changed, 52 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index 5d16d851172..b7e077e0f48 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -4,30 +4,34 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT36672A based DSI display Panels
+title: Novatek NT36672A and NT36525 based DSI display Panels
 
 maintainers:
   - Sumit Semwal <sumit.semwal@linaro.org>
 
 description: |
-  The nt36672a IC from Novatek is a generic DSI Panel IC used to drive dsi
-  panels.
-  Right now, support is added only for a Tianma FHD+ LCD display panel with a
-  resolution of 1080x2246. It is a video mode DSI panel.
-
-allOf:
-  - $ref: panel-common.yaml#
+  The nt36672a and nt36525 ICs from Novatek are generic DSI Panel ICs used to
+  drive dsi panels. The following video mode DSI panels are described here:
+    - Tianma FHD+ LCD display panel with a resolution of 1080x2246, based on
+      the nt36672a
+    - CSOT HD+ LCD display panel with a resolution of 720x1480, based on the
+      nt36525, used in the Samsung Galaxy XCover5
 
 properties:
   compatible:
-    items:
-      - enum:
-          - tianma,fhd-video
-      - const: novatek,nt36672a
-    description: This indicates the panel manufacturer of the panel that is
-      in turn using the NT36672A panel driver. This compatible string
-      determines how the NT36672A panel driver is configured for the indicated
-      panel. The novatek,nt36672a compatible shall always be provided as a fallback.
+    oneOf:
+      - items:
+          - enum:
+              - tianma,fhd-video
+          - const: novatek,nt36672a
+      - items:
+          - enum:
+              - samsung,xcover5-csot-nt36525
+          - const: novatek,nt36525
+    description: The first compatible string identifies the panel, which
+      determines how the display controller has to be configured. The
+      compatible string of the Novatek IC that the panel is built around shall
+      always be provided as a fallback.
 
   reg:
     maxItems: 1
@@ -35,7 +39,8 @@ properties:
   reset-gpios:
     maxItems: 1
     description: phandle of gpio for reset line - This should be 8mA, gpio
-      can be configured using mux, pinctrl, pinctrl-names (active high)
+      can be configured using mux, pinctrl, pinctrl-names. Active high for the
+      Tianma panel, active low for the Samsung Galaxy XCover5 panel.
 
   vddio-supply:
     description: phandle of the regulator that provides the supply voltage
@@ -54,7 +59,17 @@ required:
   - vddpos-supply
   - vddneg-supply
   - reset-gpios
-  - port
+
+allOf:
+  - $ref: panel-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: novatek,nt36672a
+    then:
+      required:
+        - port
 
 unevaluatedProperties: false
 
@@ -84,4 +99,23 @@ examples:
         };
     };
 
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "samsung,xcover5-csot-nt36525", "novatek,nt36525";
+            reg = <0>;
+            vddio-supply = <&vdd_ldo28>;
+            vddpos-supply = <&lcd_vpos>;
+            vddneg-supply = <&lcd_vneg>;
+
+            backlight = <&lcd_backlight>;
+            reset-gpios = <&gpg2 4 GPIO_ACTIVE_LOW>;
+        };
+    };
+
 ...

-- 
2.53.0

