Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624548;
	b=zcc3rcxFg2zp8Fg87YDZVo6zshl/JqYaimz79KHxdEh1ZnTo6NEcQ8tZIYP76wQipUm8
	 cy+xY/BZeCTUVKWkkJRTV2PbQwcrW/R5Ap8jfl3TDkEXKau+gmn6zSGb/M1TdrsZznda9
	 fYeccC9m67rAEbAe1RvI5tgZeJmwBujKTjHP8CypaqwfZSA4zlFTkqwCHm8I2Z+1dyb46
	 WadomLaArYNUvmdN5qp0mxvQzuWb93hPkf/TQwNpDKPAt315nMwBhYL2nM2kTRZKc/4+v
	 dpYWzAiFxIe0CxLnQ1rUsTCQ28xMh08OsMLoC4gLWXliWfyY6ao2UGcHcWapoO1c7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
	b=YAdWJUkqb2MOFPvQd3oq2yci3H66+VaiFm00vc8GSQoN8+4mCA6i8X1PI9IpGGR+P8sF
	 l22xbW6a1wdihyfsYsvmUAoQkqzvelxFirSbnB21+rDNaggybKpaEbbgjnGYswj2DBVEJ
	 c8oWybeT8Feqj+GHnJRvoM4e5uNawqsxzzutIHp3rVRonCr4k9k4+edEZb9DvfrUqJcYu
	 Oldh2HpP2lOB73r9fjvlWMU73n3VahWmC2Sdbo8cK2OuO42kzBoA9OL1K1e83224mMR+4
	 W6apEyC6XN4L/wUUop8u7wuScaiUOL9LZ8/08x/a3Kg0I8Jj8eIcR6A7glYZFUdSs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F95B606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F95B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce48c455f41so1504468a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624548; x=1799229348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=gYMlfq0Incn+VZQhHkqOlrBipHRkKpgp4/HTBDU1NMU7TD1F2J6vRZmp3Ibj5zqpOQ
         bqPKoFJQhqmnkEWKfLMj0uvzw8Ggt2Xf1ttMxT2Huvc5vqywjwXA0gM+jXb1i2VE5cMa
         fGQJ1zjFo8IAn6UEETyZpMJCPN13N3ugwF6fdk/bv5vr6HILpCxVY9OU3opBttPkCCaI
         AE4Yg9eTC85sNM91hFQzABA6gTSu9yih3Zas9ONu+J2itsHbZKGk+sOsKdINgUb/XINU
         emLoQAFRo87oKamXsDqtE6dZHlang6BM2abJRT+Qrxu56rO6vpxfZXMWkiO7F+4OtdkC
         oemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624548; x=1799229348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=gXIkce9t+X+WbyP7HEor27GVlC4BOvQr5Jq3Hblt9Ge25M3lvWAgknzAsr51R2P5XX
         D6fJ9R50qR4wPchxRShCmsGGgixNlnT46C1w0b+SZm681HqW8EeGISSQDYmtVjLUqOJj
         HR72iqghJps5Wgp76ePor4h1/MycqPiDvWmJWZxiI8uQTwQns+X/dQ9sFDym/QA70hnW
         guEkWt5d4V/OsCIrxpHQzUjihkW0IX8Do043HNjS/Z8p+zQKqACZ2L5ibEgzQUo0BK9o
         T+i5M+vX1fpKcdRKS7Jra5Tn6nmwImoQD5WfNyZ1I1cabWrjTBFza+bjUQN4riZHQI2l
         1DDg==
X-Forwarded-Encrypted: i=1; AL+hErEBA0CZ2K+iPQy5IAoL/q30/NcfL/UYRhINX6dHcz0pMob/78WaGp3LQgTcyc0K26/kv0/LFmFkt7F/Gok=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWcDc82olMoIqenbwq92ZCni2wyWvOHKSOKgYx+RLoVVXRZodO
	5a1L9/nZh6IMZbxJUdn+CU+QjSc8iB+YeADO7f0MvV3M/vvv+tkdm/WS
X-Gm-Gg: AZFdTZcLd18littjbVp8jm9OaHwSSQKishmO/tfjKf84XrKj7GYNnE9wZZFvHHHh7uU
	d3f4gOE0mkJaleaSy++3d1PI84nidwcc4EgP0k05wOyE9w9NR0w57a0tpEFqE0M4HJara77MCSb
	dWCGUzgLGFy+k6n09w3k7F5QUnuNXCiqYplkFWuUBHY/SrpfMLBayVWdMa3KsemnVmCt+6lP8Cv
	Jt2sV4uKR14c52jRlE7b7H9GR6A6YSMWiMOsUh7jcSNArrksoqzFdhvI0VApHLHqdf+VG2gM0cC
	zRGnuFeoHnd8Jl0bUdqva03lHdHYCY/S9KtgiQ/xQOjU4iTeETOOuhF2w2bJuRD7fkEUkxOvYxY
	FuEX0iYWaFshNew4ijAfsp/iZsbQsjcLZnrbf/SQfo8BpeyMh/SbetHWjuKQvy28u8L8prAgEat
	x3LNLkl3hs0e/awcB79yEVr3Vb6UAukAZuGy2+3uS/LUgG2XXBsA+39D28DkpCLuihT9uIvZ0xe
	CzrqGZbPtd8scA+nAJuK2dGMz7LURaYgZNaWQTGeqBCYTDND79F301/LnMadtLSRhkmMvVpxjQX
	rp8AF4cM/Nxl8nUjFLvY6CgL1JtC0s7bxDPwfzUkJzajFSVp9ri9C/9VqxNcg4uaW2f9kbNAFYc
	Tp+WcfHIkd300O4cFw8wtHZmvDL8=
X-Received: by 2002:a05:6300:218d:b0:42e:5291:126a with SMTP id adf61e73a8af0-430e05cff87mr25060170637.65.1798624547878;
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 1/2] dt-bindings: input: Add Nuvoton MA35D1 keypad controller
Date: Wed, 30 Dec 2026 17:55:36 +0800
Message-ID: <20261230095537.99535-2-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
References: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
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

Document the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns
and generates interrupts for key press and release events.

Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/input/nuvoton,ma35d1-keypad.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml

diff --git a/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
new file mode 100644
index 000000000000..ff4f94166f0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/nuvoton,ma35d1-keypad.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 Matrix Keypad Controller
+
+maintainers:
+  - Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
+
+description: |
+  The Nuvoton MA35D1 keypad controller scans a matrix of up to eight rows
+  and eight columns and reports key press and release interrupts.
+
+allOf:
+  - $ref: /schemas/input/matrix-keymap.yaml#
+  - $ref: /schemas/input/input.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-keypad
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  keypad,num-rows:
+    minimum: 2
+    maximum: 8
+
+  keypad,num-columns:
+    minimum: 1
+    maximum: 8
+
+  autorepeat: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - keypad,num-rows
+  - keypad,num-columns
+  - linux,keymap
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/input/input.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    keypad@404a0000 {
+        compatible = "nuvoton,ma35d1-keypad";
+        reg = <0x404a0000 0x10000>;
+        interrupts = <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clk KPI_GATE>;
+
+        keypad,num-rows = <4>;
+        keypad,num-columns = <1>;
+        linux,keymap = <MATRIX_KEY(0, 0, KEY_1)
+                        MATRIX_KEY(1, 0, KEY_2)
+                        MATRIX_KEY(2, 0, KEY_3)
+                        MATRIX_KEY(3, 0, KEY_4)>;
+    };
-- 
2.43.0

