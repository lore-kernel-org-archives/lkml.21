Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781279;
	b=eEOX0WobsYg54htEHSEweh4h2fjz6LyqpQvdZhfdAMor7WfaIfb/Ip2PiOsPXK+Nc37l
	 u/+1I5Unhh+WmvEdpwvyx0w8anu1XtkIsBKb7L79DWlOn28zbbHqzDw7OKqBazs3W3D2f
	 LnMyjrlyb4AA5plf4e0bLWjKNRpZkDUuFuwHmQTt9LUv/1qdhh29I1Mf4QLP4pk86K5CI
	 bAm6SIgVQ5GaxE6g0/4zF2Hpm25FN3VbwT/QAVZOHzKyQm3l4g/1GtKaXKi9jRJw5DBMW
	 OSsOXnOKfmYUF7PK+7WJF/ZfJoXfKILWoCt1hdcVD9is8XyzZbMniH+vUHnXZoVLY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
	b=z1tZ7sDeVgFs5hUuKd48sdXW/995pXje2Ov96vxq2tCS0BR+XP1dTZsndNvoOWGx1MY3
	 jMlXYne8yZuPZVriFN6VJXqrpnC7eS7hxvDZY1kSzpcFDb8kS+qbnMITQFQCNUCgq+DfW
	 qRQRJTriG0VAKb8R5JbTBpnXPJ7b20mb5ZSs0cAi+tXnZMqvKcd1kORLwmi8hq/37T1W8
	 mFXY2R/TnX1ZOBmddJeP3fWY1mYdN4voU7zb7xdvNQ8Sb1S084QyN5APFRrcnBojeLjNX
	 VLav0Rpt4/mkFskbWLqMBZC3dI43YjVeiVZ1eBEviHurB9hnm+jfIPdBXlirPdqcGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaTeQu+0;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4416E606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4416E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaTeQu+0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a4e434818so1961241eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781277; x=1798386077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=DaTeQu+0Yegl2lvKMh+NXPW+GFbZrrkRL878vw2fZ0ZkxrG6xAgQOwtGxKnEkmiqFm
         kC/0SZxFKAmeTVWO4jWPrCw/TXitc46gyLwxDNgKwmjJRZIDVqEC3lrtbMJQfg9UJ//L
         hDaHIsJhaYFpZFHc0+TVpirwoyevDTdRAhOBQAG5MIwqhLIjGxWyhrExJJsViMlKbH3/
         Yn2OsJkfxxy+OiUXltKsreuE5L5Ar5chp7VPU+1h4euvkLAy5u9JLCdu53jvnVTNpi6w
         GSPTb6NRQkp1CVQwGROz72NW2fGrvGgojyZ7GyVf6GJMF801PRddcs5QjCstvb/pV9aF
         BT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781277; x=1798386077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=xz0Ha+WiV2YuVcGz1qJu9wUlTiU4paUpdck9/G7Vj/ELnfV7gBzyK6+jx4IJ7ScJoz
         idsrOs+p77DtaljCxDH4d9JfL2E4hNKs/hy9gh1DcZfYv1F0dMYNGPHVIWgLiPa2tnyX
         ya2YL0kAfxodw68PgIRs/2k5Zqc0Vf5pRhLLjYGNw0+B3UCVkzQsctH1PtGS5yNZIKJq
         M0DHxljaSrThAd6Nl+XeU74yNQvJCPBojqcCATOsav9kar8RKsoio7E74QMqypx8b3PS
         bgUCPKb2Uv7IWAAAzKkqP/rhNaRopHFY5Lq1JmM8JJxSB2MRqohvAlWK2KfnlrDZi6PO
         3ZBw==
X-Forwarded-Encrypted: i=1; AL+hErGAtP0iYmmyv85KOSg2s85xUYkK2ZsUbmTFbreQv8fTKp217ZqsIvt5fkMDQrL8pVn2dwfJQp8XpuBQ0wA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl9n6fgHZAJB2ohqm6/FKlR910tF5Ti06+09NQQXPMVhnr7031
	RoOjpKpzSfBcc7Mzvh/468xE534uUBsnIcntwLCviBsR//IXqj+Y5JM3
X-Gm-Gg: AZFdTZc3fV/RlK66YCCRftAdwSFDoTFh9e2iOCc9RspkCPlZG3IfisGvuT1J3meFYWe
	C2x9xBrPhaYLgCeNLYwFW86sVu8AbBxO6ZOCC6/lTdNlSmDud68y5+qsXrhuBsWZBzqFqc/s6g8
	5Wq7yykDr/5WKkZ3Y8u53u7e2zHR6rg4xvT+oriAsfp23bObsT0Y/E5iH1xe49Rf37E04ry6ec+
	pCTQ2UsxQZiQvrEkiSTH72vRdx4tbLkcsJnu3uf/NPcHRdEFlDayP+Z+88KKIiDtOKSuhozasOp
	v8N6MErJphGr3AO/Bb9q0lKJt9V8kpHJ+3jXoH6UNGyFQTed7hFLFCYsjnanNP6zhqNeT5Xsc/N
	j+Xx91h9R4rRcGPAvEXWr9XXp4MONsI73IjNtlWhZ3HL7dP/XujDM4pRgi+kv3T6Lad+9lzTooQ
	GcFyUGrDPSbwehoGWXyG+cYwEn1ChugI3+q+6NnZhtVVmulOrm7QWE1nHTMf6SoLurFpf80vFAW
	3y289xXLjlbdek1X9vgubiONDTxV3r3L4cIJQTpqats/hUZ9fCfVhPuyfkkBrJKg3noJzAYF+Ei
	aWgPx0OLUQ2UsEb9cecJ0EItZxpoJQYJnRdLgH7SlERd9R1Da6/t0l1gK45GmLFPTaUA/J/eU39
	jdVerLgXF+rdqecvo9Uk2
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr6685324eec.0.1797781277303;
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:54 +0000
Message-ID: <20261220154055.2545623-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1

