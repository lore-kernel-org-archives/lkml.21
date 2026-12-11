Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986467;
	b=HyPu4OBk5NLcvYnazwj/+x4GzSguN5D2TmdoJAbVQxWld/sdjBYUUFLzY/6VNlwKgIL1
	 cmYE29IwIcWWHIWkOFLdWhNAWDoE9JlaTJuUfbqqCGhcBNZgjZvF3eC63GKBXRuSJw8cu
	 nbSrXERoEKRn5cxaJ67dGy2CbuzuMsIj0DlNPS8ABusid05HrBgipOb5YJiw4Ysk1bKk3
	 aDGBFmWF2NDEiiXWLzctnEx2dAPTPhl+1zsI72I9jaMnJNz2wZ4c6goOx9EYwGHO66vCM
	 sYOAhZFT4/IJpK82HsrSpj4KoWCw/kT4ldn3bFiDQu3mvOvUtVdN9ppD9HeZ2vtfhRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986467;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7cJudCf5TG6BGsfrxt2CwVBkbd/b3W57JxSVZys/tRs=;
	b=e4WLkkkx1hcP1BfyHnJhttkPTV3/pV93uEs+27IVEZP5+Apt2X+WrUYDxU9g94+b2V0W
	 zdKS/3S8Nc/TaXdly9/EAD0kuil/aIu8mLO2XYpLiGsxqOIj+/stqg/utgmg3w9vzVWZe
	 nWWHb6hCTtfqV9mJGtYl2oP2XIgIfne+jIBIqdc8Mt72oeXP32k2O8cgfSQyf4GTJ7mk0
	 FPfKPD0dhtDfGrE0FYwVuKlaKBkAf1X+xhjAsrHWPlDFfvQG5WbyBrZW7LXrBFMYj79xI
	 VPFzD+4BzFIqwgip5Qslx8AQ8HoBW/uzSi6RV8a6ifgN0UJse5uiYVjEA3SJzaZxcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983D2606A327;
	Fri, 11 Dec 2026 10:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 18:54:19 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 18:54:19 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Fri, 11 Dec 2026 18:54:10 +0800
Subject: [PATCH v4] dt-bindings: i3c: Document generic bus timing
 properties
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
Message-ID: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAFHWG2sC/x2MQQ5AMBQFryJ/7SdagriKWFR9vIWSFpGIuyury
 SxmbgriIYGa5CYvJwJWF6VIE7KzcZMwhuikM10qrRQjt9wfgXcscBP3cMPH2pRSWCNZXlcU483
 LiOsft93zvEWtCi5oAAAA
X-Change-ID: 20261211-i3c-bus-timing-binding-8a6e4cae0387
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Miquel Raynal
	<miquel.raynal@bootlin.com>
CC: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	<linux-i3c@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986459; l=6717;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=UrBP9CBOyBJT167BH/H64et8pLJApwrPndz0cac4QYw=;
 b=0mEXo9S7GhhEUeCzn777Lz9LP6QhVv8EfeubQWojAXodywpbyncIaklBqU5kwpKNib3boIxih
 lUK8oFO821oD+egla9zIG7eDGr0c45Je4cRZvvqbBgqe70jnfCJt6cf
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=

The push-pull SCL period is normally derived from i3c-scl-hz, and the
tCAS/tCBP periods around START and STOP conditions from the SCL low
period of the applicable bus context. The open-drain SCL period, the
push-pull SDA output hold time and the clock-stalling SCL low period
come from controller defaults. Board-level trace length, pull-up
strength and capacitive loading can require different values than
these produce for a given board.

Document properties to override these, naming them after the MIPI I3C
Basic Specification v1.1.1 timing parameters they adjust:

 - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
   tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)

 - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
   tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)

 - i3c-pp-sda-hold-ns
   tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)

 - i3c-cas-period-ns, i3c-cbp-period-ns
   tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
   Parameters). These carry the protocol minima as constraints.

 - i3c-sr-p-scl-low-period-ns
   The SCL low period held while a Controller stalls the clock in
   the T-Bit phase before a STOP or repeated START, per Section
   5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
   specification describes this requirement qualitatively and does
   not assign it a dedicated timing symbol, unlike the other
   properties above.

The SCL high and low periods together define the SCL period and duty
cycle, so each push-pull or open-drain pair is overridden as a whole:
setting one property of a pair requires the other. Any property left
out keeps its default.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
These board-level I3C timing overrides were posted as part of the
AST2700 I3C HCI series. The DesignWare I3C master driver needs the same
properties [1], so the binding is posted on its own here and the
AST2700 series will be resent on top of it.

[1] https://lore.kernel.org/r/c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com

Changes in v4:
- Post separately from the AST2700 I3C HCI series
- Use folded block scalars for the new property descriptions
- State in the commit message where each default comes from and that
  the SCL high and low period overrides are set in pairs
- Collect Frank's Reviewed-by
- Link to v3: https://lore.kernel.org/r/20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com
---
 Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
index 5603f2e7807d..fb758f18e44d 100644
--- a/Documentation/devicetree/bindings/i3c/i3c.yaml
+++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
@@ -57,6 +57,85 @@ properties:
 
       May not be supported by all controllers.
 
+  i3c-pp-scl-high-period-ns:
+    minimum: 24
+    description: >
+      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
+      I3C Basic Specification v1.1.1 Table 87). When undefined, the
+      value is derived from i3c-scl-hz.
+
+      May not be supported by all controllers.
+
+  i3c-pp-scl-low-period-ns:
+    minimum: 24
+    description: >
+      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
+      Basic Specification v1.1.1 Table 87). When undefined, the value is
+      derived from i3c-scl-hz.
+
+      May not be supported by all controllers.
+
+  i3c-od-scl-high-period-ns:
+    description: >
+      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
+      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
+      a function of i3c-scl-hz; when undefined, the controller uses its
+      own default.
+
+      May not be supported by all controllers.
+
+  i3c-od-scl-low-period-ns:
+    minimum: 200
+    description: >
+      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
+      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
+      a function of i3c-scl-hz; when undefined, the controller uses its
+      own default.
+
+      May not be supported by all controllers.
+
+  i3c-pp-sda-hold-ns:
+    description: >
+      Push-pull SDA output hold time override relative to the SCL edge,
+      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
+      87). When undefined, the controller uses its own default.
+
+      May not be supported by all controllers.
+
+  i3c-cas-period-ns:
+    minimum: 39
+    description: >
+      Clock-after-start (tCAS) period override driven after a START
+      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
+      Table 86, Figure 144). When absent it is derived from the SCL low
+      period of the applicable bus context, clamped to the protocol
+      minimum.
+
+      May not be supported by all controllers.
+
+  i3c-cbp-period-ns:
+    minimum: 20
+    description: >
+      Clock-before-stop (tCBP) period override driven before a STOP
+      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
+      Table 86, Figure 145). When absent it is derived from the SCL low
+      period of the applicable bus context, clamped to the protocol
+      minimum.
+
+      May not be supported by all controllers.
+
+  i3c-sr-p-scl-low-period-ns:
+    description: >
+      SCL low period override used while extending (stalling) the clock
+      in the T-Bit phase before a STOP or repeated START condition, in
+      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
+      "Controller Clock Stalling", Figures 19 and 20; no dedicated
+      timing symbol is defined there). Kept separate from the push-pull
+      SCL low period to satisfy that requirement. When undefined, the
+      controller uses its own default.
+
+      May not be supported by all controllers.
+
   mctp-controller:
     type: boolean
     description: |
@@ -67,6 +146,16 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+dependencies:
+  i3c-pp-scl-high-period-ns:
+    - i3c-pp-scl-low-period-ns
+  i3c-pp-scl-low-period-ns:
+    - i3c-pp-scl-high-period-ns
+  i3c-od-scl-high-period-ns:
+    - i3c-od-scl-low-period-ns
+  i3c-od-scl-low-period-ns:
+    - i3c-od-scl-high-period-ns
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261211-i3c-bus-timing-binding-8a6e4cae0387

Best regards,
-- 
Billy Tsai <billy_tsai@aspeedtech.com>

