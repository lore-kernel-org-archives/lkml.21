Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495756;
	b=DIkwox4ZLsHsSIuzrD02y0BqhY+T/UGhRSnJxZOntEAZ9GONwN3duJoHsOM9unkftil1
	 bAWBxJWjroJv88sGh8gzNCQxRYRMtHkuHnC7RAOAlkvBe4UrCMlAZazrGTFzmw33A0ilt
	 zRCxaf+tJQs0mm9GarG6VF+7lUNhmUy8bihwgXb0Z2LGopSDW3fheKq+ScAqHghWZWEU9
	 fdxY7GFWURyAmmtVR1s2gi0qzgOlQRtpQ6jBnwBmPg0h+DcRYvD6Jcm2dhbyx9YckFF2b
	 jx3BumAuMTxrxLnbFtwTt0bfpMhIikkxZV3KbSSuW/IsWOlDp7IfQ09Q9h5KtuQN8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
	b=MgbS/IEsysH0ZTb6yERrL4sRzY2+Xe3RIIa7p/i8+GMUVOeCqfTqcbQbI6QVUSbKM4KJ
	 pECZpZ1z6TxEyGhLSZKJpOBpOtAyLi1cWmymOzis3xmq3EC9C1ZBWAdhUQkpmz1ImlAga
	 7PprDapXd7a6s+XcjXAHHpZ4OVdX3pf8cKzPmOLqwI/f3cyDD9oPk3wXEL3eZcpi+KoK5
	 v8qw4dyq2zXPiZ2HwJ9kYnlH0PfaisnY5311tIkksKsT4tdYg9Wz/gPqw59q4f89BCWzY
	 MECQuDvkbJp6W5YKrMMX+DtDyfkY0Tc+iZ4BVxpnkFTiHlYZA6Q4jT06Fh59raTkKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54256606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54256606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e06f5f4816so14097b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495756; x=1798100556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=zyPoogHJgx5Ap58kclBepD+1TOXpnhIs1+sMO9zxDzJCHaqC5wDKHKy5XUQaSEXPEQ
         uLER7jc8B+uQZstPDoioUyE8/t4Plf7UsLeB3yVDQHSBRBIot4ijq5qNyX150KcAFZ0p
         0k6LbI1mjVCX8IfTfW6piyYEEiQv+A5NP/uS9PMUsYTrMYrnD43dp7xIZysvUgHvfxIv
         axtmRk4vBeWSCdpVF93s5twyt0ruOYKyEdttMGMbZESCWYreMjo/pSYQ3Zsff4+YkD7I
         WQ83pikhKCUU730bqJfToIZcvsc3zqvBXOZuWiT+gTbuLJyv8nAP4uUu5A+U/KyGSqTR
         qZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495756; x=1798100556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=Qdct4AXayZd+QztkeFZCbFQTnRfP1CP3HYXiBNLqtcOqCz2vsa6UpUJXtIFNMby1Kz
         llP3tNsweWdmVr1K/C1BZClqEFy45qfNVxZU1rG/QiiXFdaWFNbjKvLcv4665Jgq2S47
         yioK9Y2jkW46Dxbtf0OQ4F7vO93RVT/e39XBIhM4mWpP7LCLuGZ1HuMO+Mlvoth2m0zi
         c6vNNpUYEMFYH3UHrs8FIu4EkFf+Pjw4DTi0poIRPjCBhO0YhekBKnkanEyQQffaAc+6
         MeelI34OVqBmcNgMR7fJDqee7cLHndJNff1OWVeHz20XtCVzb8OTNEzYYWlmDdka+twq
         JaCA==
X-Forwarded-Encrypted: i=1; AL+hErFuxaLbraYb6Xz3EUBbbTmX4vJMbVYQxZac4t8yd/zu0XqddeAoU3oUHB9peUb7mkfA8SoanEh31P4Th5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhWBSVbB0H1rVAIXEGdA20tWjPlZlkHokClsq2tethQFWGwmVT
	CsQY7K0fHcH42IurUaZQG4+9vcSWqokUfXqdWbKZrvQ7TLN52vtIemKM
X-Gm-Gg: AZFdTZfiag+XdE82nb0Y/C+x5pmTpjb9Q0pePgPbc7gw0V1onzjrUP9TT2rrEvqJh70
	UA2wiccvnDXAsLE0rJhI2dLiXOCJJrDUISgPTEayHu4DXnk4wclE/bTXn8HLtYU/LjORVvHZ2Bc
	SFiV5sqr9s0FLxjtFJJjtFBb8nh9325oUtLsVb6ZYsnJuZmu94snMeZFVJ1HZq9fw8O/hbrcEg8
	ntn6orJPmuJK9rKxifprW211K/phdq9IxwZXbnKhPGliW+5a0/jCQ+Xymj2J8ARyCEPkhtuUNxf
	DiGdftBbXb4IS1rl77W3gYlf9ae3DfhN73G+uPpuGTjJ6T/Q/p/EGlMLWEjazEpWnygVpd1GGsh
	ZJ21XlN9BmMHJXb5oSfmyKQBwibm91Y5H/mhfYvK+uPMphVxXtcO5cgLh7PPfwilYLtzWb4/CeW
	PNZICG7kG97tNt9M6EceVY7MtK64gePtCzh6BkF7dgMewok1B7JgkYZW8IHMEj3ewpRt4n0Ad8X
	CRc4sx1uf130zZ4W00azf0Qm2h8337lN9CxdSxbjhdRQMAJGlxfoLDDO6aM0PiRN8rdMLWekXDy
	rjam7PrnfqyD6f+mQhS1+gev4sqQDXa5FPVGexrg43f4ummiJrWk1g==
X-Received: by 2002:a05:6a00:c2c2:10b0:8a0:8863:4427 with SMTP id d2e1a72fcca58-8f210f2d2d6mr1007013b3a.3.1797495755563;
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 17 Dec 2026 16:21:56 +0800
Message-ID: <20261217082218.451648-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a Nanosic WN8031F MCU hard wired to a USB host port. The MCU firmware
enumerates as 3206:3ffc.

Describe its 3.3 V and 1.8 V supplies and optional notification
interrupt. Use the common pinctrl properties for board pin states.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..081270f488ec5
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The Nanosic WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB
+  host port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+required:
+  - compatible
+  - reg
+  - dvddh-supply
+  - vddh-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            vddh-supply = <&vreg_kb_3p3>;
+        };
+    };
-- 
2.47.3

