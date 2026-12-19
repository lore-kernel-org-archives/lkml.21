Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695689;
	b=G8ZaI6ncsBPkti3H0IP/xa2MFZqmauB17gbwymZpw/JyzBlHAGMlWWjRXQI8s78q/EtV
	 5Cyrt+yvxgq2mnftsbtuzqBy//LtVdEMNvX2U1kjSKz9o6BvoQGXzMYNTWTQ4l3kcA5LA
	 tbmmIvijDogtTSJkIB/h1N0WcRshB9TVu41yHqgGKhLlVNfbPyYZvkIzk3XFgQ1LaV+Ji
	 6jNRkUEzhqZQNIkIMaUTH2/TtCQznnu8NM3IHu0+iTDLfqMNwhnG9jjXCPnTDIkTxc2QL
	 9pe2lmvVO/ZfWg/Hc/XpU98LLOr1nw8gw++jASYAqp8rKDbzdYCYxZyYTPcIm8oSjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
	b=kVzNYtrW7ptd/xp4mlIjtn9/EbmU/9pk0tIJqML7Wf2TotCzGPFeavisZ6o3NgZAg+3w
	 +NTuAwMYv5PR3gayuwCoWC55a6P2tkn52VtPxij9V1g5OsOMG0K9Jg/VOyREeoWYm9yLO
	 Sj+ggW/9GQMeOKKQUrn+jor8x2PTxkImcWZk6q+cT9lSEwoJc+ePZiTf6Oi3oeLAf0XkU
	 AeqGDvhRA35Fh6zfx5vNVMLaAAsPrpo3xUBNRsn06jddL++ACIyzv73lC65fs6v7lqc7t
	 zC3pN+IigXq55sze8yD1a7Mp4YCrJlz2WXw2dIqDv7uQiafvu+jvL0Cc4lsstcH/zzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB76RRUx;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA790606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA790606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB76RRUx
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ccca948203aso1276496a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695688; x=1798300488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=VB76RRUxlTmWM3lWq8WkhJoVoEH3Nf/OBwqSg81GNSqt71i0tbqcKQ5gDl85muSql0
         eE9ROsRkWugxAphxR6P5PYbL9EzXlZlWiPreJ5DiKo1dg3JhYIn8XnpoDeuhjYE+m+iZ
         d9O8yoVErR1lyF7XRmLm9J1EKWCw6LzgKYzTXRCdLdEX2wkSE+yzwqcx9kRuNgVgOe7Z
         uRLulcYM9bN1TTDgvOclsNxRDZfnb5kNhn+coic5MeV+Hwj2uzhTfO0c/7yZL5BkPs4x
         VbeNuxv4b1itkxRifHGTgaT9L1OmkEENunc8Nmt3vwaodgrmPOh6UZsKyg4B+UkMQJet
         3L3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695688; x=1798300488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=He3U+OjRB2Eq2ax0ZXACb+TB5XXt81OrsluBhOqvQuoqLqqkYxmaUS2B8H96uAHwpo
         LAYdlYLin3JA5ZPAypcXaDkc5vh8YdsX0Zzbf5e4vlXY58DoGhdL1Kg1YDa78VNkOCG5
         j28P/MOlTuwmj7lcv5C0SyOGB6v825nZo/uewnQwqra1J1UpLEVw5SBzkbF5n24YZvzk
         B19zwip5x2ZIOkOc7+CPheUgV6K5ArVE0z/ZaZXk9SgmFGLpKbRuFxZOtl5+u+hHeNDL
         QvsWw3xONyvM38trSkQGZJeN9vul1MKg5ArPBr2P1O3PsrhSOHRFkOWB2gz2SybTz4fG
         af5w==
X-Forwarded-Encrypted: i=1; AL+hErFiozyj5rpCD99M0RlHu8zcyWmkSp7GlUyrynnSBJP/8zuKD7svGJhMvcLWgHdRV7QawaHrR3cvWzNiMOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkvPQM0CqiL1GOxBCHXNymyfvq5K8LIGE/1GrXPHwslV8Vf3Xc
	F7gA0M7YI6Gf8ylCDPjM5TxPjEk3DabcBYcchsg63VVpsQgKs3r950aS
X-Gm-Gg: AZFdTZeRkY3F63o9ic5LZf5Ie1+Pm0aq3LkGtSMSu8sKXNYSwKW/0wi8ormyE5dkFmi
	wUhUqxLQJ+BobUoOglymjDjL3tzwFElZqcPjMnqchjk2ieJ4HGQMsxx/+E/2DTJmhmUa6WCEuOk
	/k0yZ0dztnvfc4PzQM+17ZNrTicDNLuZDQ7aSqvonkRSPxOnLRY72yrDAWJwqlsLXdiF0jE/x7d
	4jAaKwEkLlYzXALNYTDG5LDG3sz2xPKs5QxNP7dMDAmUjYcLek5wI0khCKIxdn7vL/228QtNTAA
	MocdLNhLJwGWUzPZL6eWDilJ3gFMbOkTpPrK5bd6J5713B883mlO/VuwveFXLo4TZtzGX6j5ZVt
	qjLsjVkHas3oFOpuYy6aG3iAd0oHKDu7MKObCunNjiEeSnmcfHPUb4+dIQ3QyPX79Qg51EsOGFY
	XO4FP4xqSyof9/N49HgMd/ak6ztMqA4VF0HD7oXE204XYqPFkfeYkNYEqUh5thjDH2Dd1DK0bmb
	0sXuYq+nOhU65/B0UgqUyILndDYsKZ/P1MwN5nwbfInDR9cK82UaGo8lQ3UpRUrLx89VOLU2KkA
	sDmzYZN69RwUfHJ/2QwPECTAjj9h8P5oSVc0DktIRAHm8t++H38FFnkRDXqz
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr1457926a91.20.1797695688090;
        Sat, 19 Dec 2026 07:54:48 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:47 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/7] dt-bindings: arm: add Phytium PE2204 platforms
Date: Sat, 19 Dec 2026 23:54:01 +0800
Message-ID: <20261219155405.37268-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V3 single-board computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 000000000000..d2cbae8acf20
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v3
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.54.0 (Apple Git-157)

