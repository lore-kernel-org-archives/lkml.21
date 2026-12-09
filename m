Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848467;
	b=WFQgiPqG/8k22lqzo8aTYK/1iRuTMgyySY94Grfa4KccC6nUPiXgHaHwxXLhYhM8eEox
	 CNqh9bKXdmUyHca5zh2VL7wIaz5Fy399yUGvjM698WIC7riFxPqzQa53ii0MkxMoVMizo
	 +8egawAWYNpMMs88fjF6h0S6EH6jK6FqLq9SvDOa3i5L9vgp7tfac3uvb0ZJt2aWs75BO
	 jt/r+ARsrsgDIrNRJet1YTlVvVPpFvIH2oxEyT/HkYt++/C6zAkk58i1lnHZUnXGs9M+/
	 xplDtQoo1dcwCiJmoxiQ8dw/LLdSrMjP5zI1ncCJAuqe4ne2tKiV4ZBMQxEYsvTY5mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
	b=pbFvQoNZIGeucyhxDH5kI7O1dr9Ox5R2OaJWVL+7lmNKTGT4aqaabA5aGLYAupOwP4V6
	 /ktPL3nP7T7G0e9eFnZwrfpyeQK2K/egit6j3O3RGZSviWMsiHN2DaRmIqKxkjYJdoXfu
	 ADxUjv16q1p0+cEXTxFh+AT42YTNou1hNwHu1g/tbX/OABegZFZ4Kb3nN6vC5Et8wbWmZ
	 tLozDMgIdS++sn5Pt17n6XRDNnQC4eACGHQR+4b9IywsdcbhkJq9FsWQlRFcrBUx4Q6uB
	 e9xNZvLT7PXo+Ka0kc7dI2ZZKwkCJQqiJovGqFY00PoIJsW8/QlOLS0tRW5f6jzTpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxWoxGzS;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB46606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB46606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxWoxGzS
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso924867a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848467; x=1797453267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=rLHUMjHI1FMQaYRSYDuttMN5aVGrfpvxqSpvfHJLETzXQSNHGemowItEL5AaPS0UzK
         sN7AOUdZMwBMetvvdybc7wGEFJEPZINdKPPp6G8FdzMTjr/mJ9TpWf7tceDyeuF3m2LE
         GMDcU1hz0ZIgkLhWU4skCvCGDxxbNhQ8rWSjTO8NUMHrJgIYnUjPUA0ROcVqzTFo2ezs
         i5P0cbhPTGC+fP1FScGEnT+2rSGLNG514UTdHeP5z/awVxJVb11GoREhZnnvxO/QDqFG
         Uv8UWHduna3UjxRa5W/Ek7VUcQSexaG1dV0oq9RS+3YzLiaC1WhTm0gTykCSqzOUJMUz
         EVrQ==
X-Forwarded-Encrypted: i=1; AL+hErHESjC1NZ+gFAaDFDNClTa0pOUNiS1ANo9iYEIsuDoEpjXNmt9gqO4DJ/wcbpjj00snUlaSY92FSt5YRP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI14j8IJbd9yyVh0sCj9kCJFNYQIsPMvK/EUxN695mS46b86UX
	zPJHf/2IkuIOhJ5glyQK7GuzWXbaUPHM/I6J6ioofS2YDFviTBBFZOZC4MKpuhpRnMX4sa409mY
	YrKjeaNtM31xmMZ2StWlZApg7gwtqXxUHsX7vl149AQ7GL0wiLfkKmtt73nEbtlIPV40mgHoxCV
	s6A/Ef5f2tCwiIcYg+G/Pl3V28ZM6DQb4akq6gJ3H8fk1XEqHBchgRSrWXCk0ODs5rdqV7f6ZB4
	7gdLGpKafb6D0sGcDL+scS/
X-Gm-Gg: AZFdTZdVBzMsKX6ExCJTy0eg7Q1+HIpR6b2UYXkhP9GppImr0Sk8JsWVsl9HmNy4L/B
	VrzJcHxK6TCgHVGI290/mxd61GpdyYRwAQIVBOLb5DzJfeNKorv7PM+aeMN6f9lDW7lxUf5KOB5
	bVqPhbGusW6jvwJ9P7wyMS/lcRDxFlTOc9aEgSThj0nF0E1mMz98lXqhDHFiasGm9bRKlO2BCbB
	aIA/Q7AbCljzVqlvj4oSui5F2K/VswU3xrD3DeVTrEq7tPJBlx4/cQN80/V4Yoq7P8xypa2UgNj
	R44/jEfJkByyJfRWcNnQnkBbEduFIQateoXQrRnTp3t0mbqeK5R8kCaFVFUNl6wNRQhrvj5I9Av
	Rki4meMqQs4xpAxKry+a5UwyYbKLPqbP+2LIo17Jvit3tBAoBl2MX/dGNa6YPwpQMMpwOlVvMBk
	Hun3vTdbPT75fCHGLSQYm4ShCL+kSAdA7KQVluQ62hzgA=
X-Received: by 2002:a17:90b:5188:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b86f08fbbcmr4385765a91.0.1796848466915;
        Wed, 09 Dec 2026 12:34:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0502acdsm46435a91.7.2026.12.09.12.34.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so27621541cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848465; x=1797453265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=bxWoxGzSFeZz2iVwlw0+4HdUItnieMvJqXeMEdwt2rq+kCVLDEfYW2DjnqE+rtZRh2
         GpdgukPkIi4TeuggILrXQ1YUQ3q7fKeT9sDgd8K6kKolPS8J68yCr8qf6yGrnQjcevs7
         RyOYUU5i3f3W0z9/hIKNWbLG5gb44vs+3baiw=
X-Forwarded-Encrypted: i=1; AL+hErHw/KpdSKDlyJwhv4980kCbhqlS6y6GQVIW/9jcJ3+bBtZ/sqXqdKpjum3wwTmPB8nGPDspNlJmyARl4yc=@vger.kernel.org
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62116101cf.62.1796848465332;
        Wed, 09 Dec 2026 12:34:25 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62115681cf.62.1796848464805;
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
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
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Wed,  9 Dec 2026 12:34:04 -0800
Message-ID: <20261209203411.1103378-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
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
index 56212dbc9a0d0..dce9a88f4aef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5669,6 +5669,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
