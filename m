Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273524;
	b=4Tq8ICNTAf5xCS5gDVaRc0H/irK/RCw202aWnRAuROlm2b8SWT+MLwSisqj85P7pokw6
	 NWJjCeyMiq0eb0fMrd/CTUbg4vaDVruTc8Ig7A8KxgDLiXzDA40xfdh79Z+F6yE8ISeom
	 zqCATpFvpAw0gqHV7sAtoQUvZdovoLoMBQR+BvKkYoIWWBowBXxgaZSTlCzzmUtMiGXX2
	 fky60tbTcZQBRM0iPZh/14AX6GsDpbyVBcNj8IhLSSYDrtqpdXNksVMAlwy3HdEIoyVK0
	 3fwynH+EOnu7ei6HxzKcaH4r1c7YpMJfE9EJGpn4N5t+7jmb77rF7dazy0yOouidKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
	b=WB1qKsekAxXy9DzMTC1gqtj/zhh7WfKLnte/XyyoUKosZi16RVGHkOGL0k6XXX3U6ObB
	 nUp2L2/fdL+srIsUpz7nzio3LZInF5pclyZJXu9pZyDDggyUB7dv7K8z2sFSjyrY768dI
	 wDnBJvrY+59bUxOdi8TIr3NjFmjRbE/vuEFr2iDSQ45oxf3eeu62qMzp1J3eCBaOfhQi1
	 vrGmhjckOyQ2ZE7WLEB1DIHdWnZcB2tzlg6N2frtjqxaT98hPN37Iy3BDVfAvZGuEkBwz
	 gbLoQmznI1tbVrO4hWRUE4Qxk2qJ2QlNQDNpHoxbafhRxMZEX7qzuAldmN+1t2icyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853F1606A336
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56c8410f28so749985666b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273522; x=1798878322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=XGevWqL4ss0WNpUHd4oIPInHKlQSAiueGzTuZ39dUAMjNz0b847ste3Xe75isbqpvD
         /omlpDskYsaDz+8PSyXCDDjJYIkHUjlsOqqZ5Ec4P0MPQu6L6J9q1c2IT0FyO1AsXJJx
         ghHuxAW4eMy0zNNnNePLk94/LmR+BUFGQvsC0CEsMifbJTmjx/ynWRnyLJm61WeFq1K7
         gvFithPfzEZ+QypYyrE2O5fqQb5gtOaaEgAkRGjHTDerT7Z7HJLN8wnAEdUzeyF9xkKJ
         YSAe0qKCrhpuilzCwtS1tpjO4bZQSpA5RzqTNHOGy2JC++YzNrTNuP3nUU4VVH/FJn1t
         rT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273522; x=1798878322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=x74hhu9Zpcz+RVXvjFqZG2FKOF/jqCxBICQ9p1rsZmItyTqdl8tgg5+SUHv/DbsKX8
         NgLllO4uxbkBHDORCVrHm9rX9GdNl6/44sy5d6NzkfvgbYakC5w/riZypm8GKuEYzyXh
         FurhBzzITkAncXGZOfKR0cSnDeo/RBz+T08njN2cRt6W4ZVWLnW1wWbIWBC2x//fFlP8
         9Ia0B3k80S84P+5uiB7Q6f/3TqVgH4DD8gwfVQTI4XybTfmjWnjbDAv9Rms7bMr38fg9
         sWVi30x0PRZ9oRZZVjh4JvuxiGNW/g6cBc5692d+ulMizjSfF7qESV15y8goYP9GWoLV
         e7Rw==
X-Forwarded-Encrypted: i=1; AL+hErFP8LwXW35hqUFqD4aOCDnxsp1I8+I7xptkaDuEZmHe9vOSOIu2SwpTe/+EpD1OpZhlb3Hw3irhmNiJD0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGPks/RNPukIPDr41YGUJhqLfJeAkDcZkkcSrhylPBEsnnPqq0
	Z8xNvv+VNrq4LDOEP/MO0XuJGzaTiNrugNyU/A7PzUx9p/GSn6pvILY7xcs0nwtTP28wtEsQtC5
	6IfpXuyg=
X-Gm-Gg: AZFdTZfeCNB04zXg8gsrGbcLhLz5JOSt7fGXdM7W+tB3QqQTZ7EJqAci1bW1XIx7Kdk
	R4w0Bu4qMUYuT7vdFXtl/vHbt1Qx77b79ax8arh5zJOA8u5jIW0Ium7LOIj44VRPauTX0hES+3o
	Gv+NREgLTAeXsVwYUSxORCHbeua26wSarQu+7mFHfsFWg4e5dCwCfmexJRoAnbFUiRD3o+Do356
	CWxj+Pf3FnkOZNGiyRiiEYo6HWu9Mn0BHp74b5X227Xx3pBLYxlvSFan8jBke7wQMx2ppeaPAVg
	Op9xCZraehNEMapzSriXE6pOyCQHyuX+Z/9Ih96GLKInL0cegooxVWxzQDuSDXiLE2oN3mGZPqW
	jONx4tWeoAiiOKXQQpPVsK+Qg5aRRqBDtQimppJDFoK0IAJOnNlv9yZ1HYyqNHDhFqaKJUmlvpH
	PVPe27RG+KnfaX+GA7rFliTfXXgFZ9eCkrZGSP8TMGDc2JeXoCpV9iTNcVQE3fuZhpbBUkby3WO
	atLqRt5KPsdp+nDBbSFJ9QSOj2dT/nGIKOHSkRspSDelHSNO2p08KekHfyb/rlXoIt6Dgh6p53j
	56Fcglh2BKPre2XwFTyE6ac3wJaqd7XHge8byU3Mxb2q7wT3s4CZhkOJ6Oqcstf0S658PsDGF28
	auDHYOxHfAJ4P4qALhdLxT/U+p0CwudWwmg+cG+x6Ex6vM1n+EIF97xDZwLJM
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c59e12c0d32mr921874866b.17.1798273521920;
        Sat, 26 Dec 2026 00:25:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:10 +0000
Subject: [PATCH v9 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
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
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-1-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

