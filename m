Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843917;
	b=26HtM8bq2pW+TXW28fhYF+XM0sD53XRk7dIRXsrHLbKAmnF6mQaWNihbA8iIipurQcMT
	 VfCXjrNCAW5B6auWuqlnB1zIWmdufJ2klxkEhwXLqkTjM3/1x6Xa30cG2RxyACwJEa2nh
	 +77GTiVKMcuAXpRCyKumQgcwFseX3Ve4FDQyZBTzvHxXc9Vhf5cqTE7HPxQPwiDnUM7B5
	 aFuOnlz3ve0b7UWi6nppAPyC8tFvq0aoH6qozkvl7u3prqC54LOGOS5ACSRnDQBvusHRt
	 VbgnoczzszsZW4D79MX34O8DYyRoAHlV6x7+Q+liPzqR9Fa1KszK2pNtTEv0Sb3eLmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
	b=5nlpzJ20QMRIezwbnwcavB0Hw9xHr2ByS19eDhZfOlvmmKkIsYvhpll8VHz+HBrwTvsU
	 7jhphmx9RpMOw2Falw6l52BZ5TQtFCkVxFmyN56tYHXj/HiehNka9vJXlZOcwS3wi2siX
	 835TwmiT3OWJtc/PBWVsh8XLpspDTKV47OiniXSviKNlmmfO8OKI0OOB9jQQk959rNiz4
	 UUFkv2MTR71ie0NbWi1LAB6Dzwb0K7YIzkiv8I0jwjaVzWcfqJohgVhTxQLCiQ8IPY5pz
	 Id15wTZQn3/zcLZo7dosSVNLLKK6+l4KsfwAF27RKJl8mo0yKiGnPDqCR+KHhqkexgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6736606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6736606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so10330271fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843915; x=1797448715; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=t+2f3GpULJR5m8HXeMZ367jThIxFs5It54CGpW9JRhGq7CXKbeniRdzMlzUAzhbwH/
         RrMlyTNzk5KeDpGuHh8Z0NGfpNu3kU2oTY1fpXmHLCw5IOja1NbYIKyE03e7ZQozKIdF
         UmGUTmr5hk++uZeR+7VjAroddAWXoAlZsiYJUoRh7i+3JklFvmnmhCDOixM7HM3bq+Ob
         7/1gCp0RiS8rkN8W1RAkrbr+nmLjV057KO+fuF2g9OZDXOhAQHVDuXaggmEbcbiVzhqi
         hMpU7WbPSv3O8v8/IdfIkYwe3rPUboFwJ1Y0t98/iHqp1DelO/c8JcswqMhmIVdJ3Kww
         QU7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843915; x=1797448715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=0XS7in4tKw9Qn8id7t3YuzG1Gi9ns1ojQ02BXsuODie+nSB7PDh9JTp5RA75KrX/h9
         avgsZOmS4de3rlrFrhW/uoJSEuhA9LxWGpyLfMCquUhAJktwESnuxIYYjWWo/K0Ffolf
         kzmG82w5mRb2Q65iE43utnHccWBhL7duIymZrMCnspkzz+1dpf/nVgvluJrKhmbn9vkA
         mKTPRwH4OLJwq8wrQhvvJDtEAwdcYSoBLJYvvLucCqVWPdyaXLZo/fA04XGCQUkF2C6q
         e5dXVuYPYLxPceNc85sH0a8an5oVKHqFM9Yhw+MecOG5mguc56IKaScfWirvapr2nRCc
         F0BA==
X-Forwarded-Encrypted: i=1; AL+hErG6yd/iN2CDHCaRDo2nmE+RwZ5W6iM6TZEoEWzUcyl1Rn/FInV76yDfH2TgOx8JrJiPOTLKD7ajJ7XY78E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDS7Bq6uNNCd/a8EayaPHRSVwTtgBbj+5uP2b71uvaK1HFOO/p
	v7nJWZZEFj3tBpYHciYEM6HidlymLIDulqFFMiNaVTyvGAexDgxs6xOa
X-Gm-Gg: AZFdTZeDHs8C2OswYFzRQYo2N9t5GQd7cM/Aqy3Dzb/cyMPNOxUgJAMY1fKdWG27n1S
	M1EzdZAQ6jBP2YBow8E5WEXSX7Jy/8GU/JyB6YKJPvrBf/pm8mx4IdiZN7HSnQP1YLd/oh0lyVl
	9OHr4KEydzri3qQSRuaxH7E9o9NLzZwWRnRkiOQRXjroInaf7PADzdOQE68iNhi1gWjXUd9dG6W
	GT6Chwyfob4ArjHtxhJJasqUJjrqKvu44wvzNwM98RWRrF8IdHJKZbV0RgHzp16FQ1Un1h/qtX7
	/OMmQbhwDitG0t4/LvujiHAxm5n2uMslWrgys/F+mfaX2TgbFRm62oZmS5y5Mug3OeV+9uiTSzy
	AY0p4/g/csmsH5shuLVIXkwlwC/14ItK7YsyCPT7u6jlDCruLfI/M6QNusorepGD35GvJUAUp5v
	JEUQJy0uyjvb7ShoelsiLwExm5LKCb1jwirEUplY52P0tgn8xrymsod+a3uwKwv4F/cZBbAPYJx
	vRSIvDvm26utP7N0sePvu2IuPgpQ2h+moF6R1kBXK3PgcwbxPh2A+CtynG24QmIRjBTd1pP2HKp
	74PsRUEqZavHeaQJjSHe7bZ8rmMZYbDvw4UIWQ1LfRkVFRwk2yWvkHn/
X-Received: by 2002:a05:6512:1112:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c3b4c99d8fmr959573e87.62.1796843914965;
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462c46bsm708430e87.82.2026.12.09.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-2-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../devicetree/bindings/arm/cortina.yaml      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/cortina.yaml

diff --git a/Documentation/devicetree/bindings/arm/cortina.yaml b/Documentation/devicetree/bindings/arm/cortina.yaml
new file mode 100644
index 000000000000..1c04b1781592
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/cortina.yaml
@@ -0,0 +1,31 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/cortina.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS75xx platforms
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS75xx ("Goldengate G2") family are network processors from Cortina
+  Systems. The CS7542 has two Cortex-A9 cores with an SCU, GIC, private
+  timers and a PL310 L2 cache controller, a packet processing engine, three
+  PCIe root ports, a NAND flash controller and low speed peripherals.
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: CS7542 based boards
+        items:
+          - enum:
+              - securifi,almondplus
+          - const: cortina,cs7542
+
+additionalProperties: true
+
+...
