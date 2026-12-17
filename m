Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535520;
	b=wkJr/e4WAvcC/JksZvkawPd9/pHbfwVDHlg+uAngGNLp9oZSKzmnTaF+L8ILFyFSZels
	 XHQb0ecfthjKVMU2gI2HC+cWmNN57oKFB5IMql/PI+wlxpsUuwfezTwA3uMzA+6IJljTf
	 nVFISZcpZhBP47UWegxJtQpihK8nbiItioRhtpD1g9tVcDSxVQ6VmSwwxf+yD+aotmg2M
	 arhVv3bYvOqV371dpB+eVZVh5dny5qOW1c/glWkZwr4ndK6yYTsdW5FL8Pfbi47ycolBd
	 igYqh+8a6ar1euYdv12cvIH8IvG55btwURLjylXt5drs1yaiPLgZB48WU2+RDc3wvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535520;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
	b=uV2V/wJVAjlyeLTAZSrCKEZyXJO6+xVtFPTuhkwXmrEky+KtbCATdntfkNbAl8hYnI5l
	 WFeHHNCG8fa5mbVyYcpzvJyqS9b54cHZOqcU2uhGNj5wAa/BkpThw1QTqOF8UBc2o35ci
	 rmdhJbtfcsN5IHslY1+rJplFUm59u5/TL5GNBSV09PDemW5Y3Ro0zMDSzafihtzFeMozV
	 vjxcoEuxDNSRYE+RKsWRejt0IjEtHTDhgczVRQd2P7kXngiGjnc6wBZ/7hH0T6KFd1tW0
	 3kKabU9Am3eE0eHcNxS6/d5zpfG8zjFG0FjI1rKRgy1gBoVP1TtCy3UC/jvnVZvWidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CsCBM+dP;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FF606A6A6
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259FF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CsCBM+dP
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-930c0f9c1b1so139203285a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535519; x=1798140319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=Yw6bzODIdrsB2EYZONTHjjmWlbkHIfEkVDNsXSuu9FFoAgaUK1d1pWjc+z9nhJLESI
         Uiasy/8vvBJp6PbLuojkuyU31YWbsMEHblYI8hMy1+2Q3PY+9NuWzGruATl3Vrxkhk2b
         MrYpXpHBL0Zj8DGmg9PoM7NVBvlsBnwynawUeY5tXJNTwF87ormC6rO8ce3M2oINUdZC
         0dgyW8b1iDghZz2bHhk64MlSY6OOq+7zeg6OkiCUCMGCSwY0hfZbQcSsroRFi/LgvQuy
         0iaQcNXq87JMq/sdcvo2OREEbGPDbR7t2XnHQ45h7FNh0q6IhRzw2uPsXy6Q1ZxMje4D
         J0hA==
X-Forwarded-Encrypted: i=1; AL+hErGmM/yCA9xuUnouTe+tSo4EzHZ2HhTdCUsLgNg0yDqjLGeaScnWe0AcJ7ksbpL1LtboYzGw/0EBB6H2MVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2KiQi0Z8MgxLh1wG+T8Vul2W5sYhDeHKCfSrbnRPVQQ6TxGWU
	8i9tELSoWlRBM7D9fMJ8YHF3tOuDc+EVDAD1kmnM4BnLNrTkgNEDV9Q8WYecDuPQ5FnDOk6aORH
	rdaITv3zyGKZB9082o8YN8h+GP1TvGdHUKrNHRO0D7AsEiuITh4OZGEW8eey53dvgQDmKtBGbRi
	gJCezLKqhD1YxiKxRwdagTmCj0MSRAsE+3HCvzZJxsNa4bxl3RirTYeKLmfNJLw23eq6yye/WHs
	WGsmYIFOsCCwZNPuZpoTzu7
X-Gm-Gg: AZFdTZduUzFVcoZOmVmEJhhxV0HoMAQ6tDkg6i64FUaNqwHLPd1RlIipZsqD5l7Qqzm
	7psn/+GErkCInQJnyYqad5mMJqGXycWonlGrkixJSfxzUKvjQDrtI7WPkAkDa6HXDGcTBsL2Ibr
	3mjzbvl/yADf1XmQ8cw0O4zGmAC3OQsMh4otMxLnv+uDdSN3dhD/U4SLGTWWqI37ISj4Hwo4dd8
	cHi3Wl0IFHWDPLMOhB7AT21/tA/oIevRNrUN7i+uzElsh7pmS2Ibb83kAlKV4D9bH0JjMQ0yAKS
	PlV4MLC79URWomnPMJyufVhE9kie2gbeu7wuXO++A6RCqZGXN4S9pGJAi7iLSOlQBMRv3dVSevY
	YESCOJns3+S7CyPn3LfRiMInEqGqOPeSNeoAixiQXHdXNvYRpLOVj/krdovHfhI/xhT9Zdl+dtQ
	5SHprSY1jn2IoW8dUxTlrvm82Muor0Ay4/NvawfHNY9jasTzuu6kU=
X-Received: by 2002:a05:620a:a510:b0:93f:1ff5:8908 with SMTP id af79cd13be357-94f125d22a2mr400471485a.41.1797535518642;
        Thu, 17 Dec 2026 11:25:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94d3d77bd93sm19212485a.9.2026.12.17.11.25.17
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923c0d7e5edso18596086d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535517; x=1798140317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=CsCBM+dPLKSNKRp1rTSwSqc05T3i0n3tup1fJHmJ6gDRqGuUSGiEBkUMI6/b/4Ramu
         wBoBGXXGDii03Mk0UyWpCk2LlRYBHqNpprx/JbGZeBUQRgdLIPcwZr2JYz0Q66sEYxsE
         0mPUhgyNVW5uu8u+q3+0M86veinmF5F8X0ok4=
X-Forwarded-Encrypted: i=1; AL+hErEzclRbSmanQWE+sCHsm+0t2RDkC4U+NdJIdKot0PrJHq2wI4LQbN/FDA0VGlojiqntHSfTNHAQxob6/KI=@vger.kernel.org
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57368116d6.39.1797535516910;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57367346d6.39.1797535516308;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	f.fainelli@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	rafal@milecki.pl,
	robh@kernel.org,
	andrew@lunn.ch,
	bridge@lists.linux.dev,
	corbet@lwn.net,
	coreteam@netfilter.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	willemb@google.com
Subject: [PATCH net-next v4 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Thu, 17 Dec 2026 11:24:50 -0800
Message-ID: <20261217192457.2164510-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
(IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
the inline lookup. Keep existing boards unchanged unless their topology
explicitly opts in.

The accelerator registers belong to the AXI MAC + flow accelerator block
and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
so select the controller schema when the FA phandle is present.
Describe the complete node using the common Ethernet schema, one
required register range and the optional MDIO child. Reject unknown
properties and inherit the common Ethernet node-name constraints;
document GMAC2 eligibility without encoding its unit address.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase onto current net-next/main and add Rob Herring's Reviewed-by.
    Keep both binding schemas byte-identical to the reviewed v3 version.

Changes in v3:
  - Address Rob Herring's review by replacing the FA-only fragment with a
    complete BCMA GMAC controller schema. Reference the common Ethernet and
    MDIO schemas, require one register range, and reject unevaluated
    properties.
  - Remove the exact ethernet@26000 node-name constraint and use plain
    descriptions. Keep the GMAC2-only physical connection documented and
    add a complete GMAC example.
  - Validate both examples, 176 GMAC nodes from 44 existing Northstar board
    DTBs, standard MAC/NVMEM/PHY/MDIO properties and malformed cases,
    including the old unknown-property acceptance reproducer.

 .../bindings/net/brcm,bcm4708-fa.yaml         | 52 ++++++++++++++++++
 .../bindings/net/brcm,bcm5301x-gmac.yaml      | 55 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 3 files changed, 109 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
new file mode 100644
index 0000000000000..69dcfd060589b
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm4708-fa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCM4708 and BCM5301X flow accelerator
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description: |
+  The flow accelerator is part of the AXI MAC + flow accelerator block, which
+  also contains the four GMAC cores enumerated by BCMA. It is inline between
+  GMAC2 and switch port 8 (IMP0); GMAC0 and GMAC1 bypass it. The GMAC2 BCMA
+  Ethernet node references this register block through a
+  brcm,flow-accelerator phandle. Miss packets carry a prepended accelerator
+  descriptor in place of the embedded switch tag.
+
+  The registers are in the same 4 KiB BCMA window as the GMAC3 core (the
+  loopback port of the block), above the 0x800 bytes that the GMAC3 node
+  describes. The accelerator is part of that block and has no clock or reset
+  input of its own in the device tree.
+
+  Switch port 5 (IMP1), connected to GMAC0, provides a second CPU path for
+  exceptions that must bypass the accelerator, including TCP control,
+  low-TTL and oversized packets. Describe that CPU port with an ethernet
+  phandle to GMAC0 and an internal, 1 Gbps full-duplex fixed link in the
+  switch's ports node. Port 8 remains the data connection to GMAC2.
+
+properties:
+  compatible:
+    enum:
+      - brcm,bcm4708-fa
+      - brcm,bcm53011-fa
+      - brcm,bcm53012-fa
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    flow-accelerator@18027c00 {
+        compatible = "brcm,bcm53011-fa";
+        reg = <0x18027c00 0xc0>;
+    };
diff --git a/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
new file mode 100644
index 0000000000000..ecdfda56fb51e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm5301x-gmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCMA Gigabit Ethernet controller
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description:
+  BCMA enumerates the Northstar GMACs, and their nodes have no compatible
+  string. This schema is therefore selected by the brcm,flow-accelerator
+  property. It describes the Ethernet controller, including the optional
+  inline flow accelerator connection on GMAC2, connected to switch IMP0.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+select:
+  required:
+    - brcm,flow-accelerator
+
+properties:
+  reg:
+    maxItems: 1
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+  brcm,flow-accelerator:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the BCM4708, BCM53011 or BCM53012 inline flow accelerator.
+      Only GMAC2 (BCMA Ethernet core unit 2) has this connection.
+
+required:
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@26000 {
+        reg = <0x26000 0x800>;
+        phy-mode = "internal";
+        brcm,flow-accelerator = <&fa>;
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 592552cd8bee5..d5c9d5914c9c2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5675,6 +5675,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
