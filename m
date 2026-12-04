Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380357;
	b=0aDqW4CLpRvO1ddnSt7TrivOoJECSvgDZ1CA9Ftht3IRR8RF5k8Oj9WywKoV/c+71JMk
	 pr/6C1Ff0/woCYiJUZdr+XfV/NRn7nRcL7xAWgtekzrQEAbbB0NNf0OD07l03ugoJedDa
	 BLvxYzx5oAIQlPzX7TaqX8ICIp4+w+teQBgxGaaUUMFoQ/smZDjhTX8o8Qy4rDbmJwxBe
	 x+VvbrDej6pI8AR9pKj/6Ojf0Q7Vxuw5mMSw653pPbKmmiUySmspSG4gS/ZedNH2rnBUT
	 eWWLqhY20segk5KBb+dwG3lfqnqspMY7elm8phDx2GQ3H6QL/HYR4qwK8ovHi5nXPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
	b=k/Ut8Wj/tO2Dt1MtZ2O+KnJqB53sB7PEAXfML8+iWC5zZP0T6rKnr4md522l/UsBsNit
	 aFG/L+Uo+BoNQgeHTl2gI6bd0Gf9BtEsNEE8VORjli2HGuF/v1kB87XJseB9phl5ZTAoJ
	 Nm8wtEcmniVjL5KcEo8xOoCiyh309iLu24qecL830saSVh5TsfMbmfHkeXSQqzvjbv1OC
	 ksh+nE1bWH88tDe/SOs70Emir5Mfeg4k2zAiUCoQwTuAsYzT/4B+3e9fwTkYFm3xc5oQf
	 86yqLCrRQrzxQjj3MA3FBl9pTKW7qaBT/2VgqUbfLJs8QZo0yDoGDO/+/tpLcFFarkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7875606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7875606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so1075415eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380356; x=1796985156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=sc786VgReqyhcQEIDUF5Q8hSdmptQE6phy5NSMZwAVAoEPG7+0Rc+2y6QYv6+oouZm
         ogA38ofj+wlAp3aIPVUZFONHkX+NrlsmbwBDGIddwG/2ViuGv+BmPgxFs5nY42F3vAfm
         Qp9KPo0Pu//b+IW5JrVb/dSnWrjxSuRjrvoscOwBRm9U6UPjrQ8QmAdbFdpo9s+nYiZr
         bS7+PnHbPyl7nPjYvKkrF6mfvNsL4lbCebmS6EpPrG0fcHstdnghWkSAjGjfHfHQFmF1
         6uC4njTEXoT3EffRGHjVPGTpECDXlFcZ39AeFG1UJsvwIyfHXvMr4RxmYyvYzLDAh+Zs
         qZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380356; x=1796985156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=GFRRSbnUYfIDPDW4Mk2AAdjI0FigPnR/4fh2p2YqSuT0e0gkk0kk07jeDyG2XL7skm
         +3AqyC9l9SEMcHFFXg5ZVaO/2ln1dcP1wos4JP422WlWCG0ycwntzV9AlZCbpAdOI/0L
         LHdN3eIgIBbJwBzA2GjgB63IQi/P1x4lVyr0LXvq1yXfBOxPEoGnWXeHdQB6mvX+5oE1
         TVonSW3VcoU1q0BFe4glh5ApTEDoJ0lBEXBQa4klxeDnAZ1BVBCcWJPkAvkj3XtZRH2J
         JwUbjxw2LIKFCSLdd6n04UNy78EJFpupi+xE9eyvv4V5Ka1TKHO/WRHAJRp27zIFMZ4X
         wYNA==
X-Forwarded-Encrypted: i=1; AL+hErGSCDEEhcOO8W7XkXRBZDY0lZIHUxwpg6iylGHppdYAKdQJqDjk0XGuOgDxwcmIencQ7SnrkK3UWkAMSro=@vger.kernel.org
X-Gm-Message-State: APuU4Z91Vmj6DGYRMrjxMVCwXRdzChpUrzkeIYIvGAlSXe5WCPm/JGjK
	VwbrA/5KSG7RZQEkzMa8qNPRp7+503QXc9hfKEQrZoljPnXjPYzqP8fC4viTEGClcA==
X-Gm-Gg: AZFdTZeX820NeppCOSLIRw6FPVurgtgqJvkJL6096DI8EeLhqAg7n1b3CVN3VfYQ/S0
	fgnwlPmfHESy5A4wdC7LY7Yke7t9kssgIDSSrCSPA32cRceOb2wbePbE2lNXjBmjt0V8lpeU3Ee
	qSNnvJ5T2I+8z9jf28h23XDt0OKzwC+8TzaA95bCdbyXZFS8o6bwybrPFFLWZ/2ZeMryu9FXUFW
	6oVA530UksQq67H5MazPpKtFK4RsAveIb6TFmvMAnfB0bfGxYR7SlXxMxE0t0tu1FSXcq67QjjH
	ANFOYeNNWyiJkJaOK3d7CkjJHCkUCNeW4htB7I5MSsrz5bv3ZcmZkAg7FWWHnzA8U+oaQnlHgeB
	/ZUVR+DQAhCardM+rvIXR5Apnt4ZU/Zo+zqZi0OQu7vPXLMvXtDBYTtuN2liL/CaM9U8Epdqgeq
	Uz3EpvgFgdnn74A6LX3zAxgMfvFk996E1YDnDbUKeTonKYzSa0cOUzSI0Lif3aqRDqVX2CLn7eI
	OOIxGwm1Cv+1HI4Ba7/RODPr/XXFWvel4QK+rXAPbDqYVVriFGZow+E7yxZgHWUEgOQDTTkU9Zx
	9b1IR7APmPdtBrm9A3+jGs9k9wwI3Ph01eAtJBLw8w==
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr403054eec.17.1796380355647;
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:53 +0530
Subject: [PATCH v6 8/9] dt-bindings: beagle: Add BeagleConnect Freedom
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
Message-Id: <20261204-gb-uart-transport-v6-8-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2828; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=Kz2HYty/9iD1vT4+YgvPrRWJHh3KHegwDXGgK59lkO8=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZih1CieeIlL4RhZOZNHuFbK7n2y7csoKH2Z
 F8ZLJBGzeCJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYgAKCRAFzvXHieVa
 dOUMEADRVFTxp4G3z649sUg3xsUxlFs7IX2mVlywa4V6wGNRL7QAQO/7mHZltOBsEyacAS2+Gdi
 TrFwLZo0kphSxI/pKeydmlcC1OXx3TCmv4PRbN0yGYYXuDUhnAfP8iP2f8cdv43eV6fu+W8/kLs
 1rzw9DOuRF9VsIjEF4AU/VrUAVRseMxGQOsHiKdaXbVWvMGXJxFc0bJFgMbdim2oV8WzA+TwUI2
 ILEjdydHJAuiUVuLawvFEfWKefo3RBcArW7twFLq47Y0CAtfEGtLoPwkOPA82x6PwI4kX/kuV3s
 oWzBElrmcgIWDRDAJ/BkBTKk+YrIj4zYCUF0FJQRrwZiBT4vg4qlEArEumSWnZtqjj2pw28obDe
 5LIjRkcxEtqM5ZJc/MGW4/NTgYPUlEuDQWGp4AldCDh4C+zp+bOorjfXatr5pQJ4/tzzzfGwdCo
 CdusfDWlOs6/DGu5MtzpZmOBSG0b6UDiigSidoCSryW7IxQqnh/6Qhbxw0Lt4fTg1bJiTNlmQXo
 fNJav4tIyan5G/BcFrRnLWiTnMMxbFUBdEggH1l+2RPUeWp/7wted81bzFOYUObS/DQ3odwJS05
 QEMhz/XZ2TWjxPUfFTXner/hsKodJ7g9sdkrJE+H/ANPeIexfCQORSX+wCnRd65Vf1Ob8HaCjDe
 Mr75lqxEZ63A6Jg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

Add devicetree bindings for the BeagleBoard.org BeagleConnect Freedom,
a wireless-enabled board based on the TI CC1352P7. The board exposes an
MCU that can be attached to a host over USB, UART, SPI or I2C, and is
described as a child node of the corresponding bus.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 .../beagle/beagle,beagleconnect-freedom.yaml       | 62 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
new file mode 100644
index 000000000000..81dfdace33e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/beagle/beagle,beagleconnect-freedom.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: BeagleBoard.org BeagleConnect Freedom
+
+description:
+  The BeagleBoard.org BeagleConnect Freedom board connected over USB, UART, SPI or I2C.
+
+maintainers:
+  - Ayush Singh <ayush@beagleboard.org>
+
+properties:
+  compatible:
+    const: beagle,beagleconnect-freedom
+
+  reg:
+    maxItems: 1
+
+  vbat-supply: true
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      required:
+        - reg
+    then:
+      $ref: /schemas/spi/spi-peripheral-props.yaml#
+    else:
+      $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+      properties:
+        current-speed:
+          default: 115200
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+      mcu {
+        compatible = "beagle,beagleconnect-freedom";
+        vbat-supply = <&vbat>;
+      };
+    };
+
+  - |
+    spi {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      mcu@0 {
+        compatible = "beagle,beagleconnect-freedom";
+        reg = <0>;
+        spi-max-frequency = <1000000>;
+        vbat-supply = <&vbat>;
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a5399350a59e..9e6ae43ee311 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11696,6 +11696,12 @@ L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
 S:	Maintained
 F:	drivers/greybus/gb_softsvc.rs
 
+GREYBUS UART NODE DRIVERS
+M:	Ayush Singh <ayush@beagleboard.org>
+L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
+
 GREYBUS SUBSYSTEM
 M:	Johan Hovold <johan@kernel.org>
 M:	Alex Elder <elder@kernel.org>

-- 
2.56.1

