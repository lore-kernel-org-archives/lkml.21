Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835066;
	b=rmer39dtWW8ld8O2yi04IvWMPdi/OnsKLyQe0ULjxWZlcQbGYIGg9RE80Tp3GiuWclgX
	 3ST0VlcchAzuVd6f0Z0tF44tf3q5vc9O8/rxe28h6fz9kTkV3uPqjzJ8j/VfTxSc4ogrj
	 d3i7OQ41OX0Nxjnu5Du+RqjQOjRVWupA+fSzQRVOESxPPdkfeNAd6hsBP5fJnjUE6LCbG
	 2qw9ZtphwyqRKSemqXMkuotZ2c86BF+9FfNrr+xeZ2co/+PQitMve4Q4bBxQBWaUktUxG
	 yTez1S0RKgQlqnw7mnBz23tfUfQueYRQQes5Nc0oc+lf5q7Jd+AWZiLviMnytdfzOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835066;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TJ5T2z9FBpRd2+7lbAbU0ffprN6djUVEqm+k9VDzfZA=;
	b=Nmclalxwr1MNd37EfhE+d4M8pRhC5U6piySUtWwu/ENnpy3pusUdVUmjwULeEjBaQZFk
	 ML8oTHYTnAUg4BkoXKFtN/w35B4iNkjUGSiEsLOObMSnHPlcRWu7FNxdSAJuWoCAZBIy4
	 qdix7ITPJYV8kuWxSco1+M1p9WXiG0BHlNEj868LkE/dVPYII+oyW0zDgGsP8wdwQ9weo
	 t7P2C2YQgZyiQSxucf90OZYYsclp9Gm73tlvqvEbr6JWhTDziJKkmMUQ/JYT1UPVvdlF6
	 psdj2K4aNeEEbbO9UeBUE1yZc2uojw+yfg7ejSG4GYBIAnZBqKTkgyFAViUBTYyViqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Kk2gfAhK;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEE7606A330;
	Wed,  9 Dec 2026 16:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEE7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Kk2gfAhK
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 575BD448;
	Wed,  9 Dec 2026 17:48:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834894;
	bh=jbv9rfE9IWmVuIZ2xZgERgFt3KcCgpzzRhqdu9pHZV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Kk2gfAhKUaCe9LwSPZOg9OwpZL0sFiPuIIjWKKpz8Ng/qn+Be/gRYf01GVrSy6gLY
	 SZcBbT7szFpYOWHJ18kz3KWnTBYdao8kWr8vkoh5NHXgccD7jHdjh9L70+N4zilxiC
	 ljXtu6g/2Q2SOQos3/+3fX6KVaiCSJ5jfVdZkjQs=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:24 +0200
Subject: [PATCH v6 01/12] dt-bindings: display: ti,am65x-dss: Add AM62P DSS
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
Message-Id: <20261209-beagley-ai-display-v6-1-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3568;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=jbv9rfE9IWmVuIZ2xZgERgFt3KcCgpzzRhqdu9pHZV4=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbr5n9BBE+H/D++uwV1dt292MItvTKMtjz4b
 jSP186eFgCJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG6wAKCRD6PaqMvJYe
 9W/VEACtyks5z3tfLA4oGD4SGw3EE/UfYN5387laDgI5jzVB4BaN9WPv5TQv4vyZVSYp4XUkZRb
 uLhE0s6QWdddHx6QELK+VlSNBZdl0xx8SEoPGzNWrWWAwjoaeIenPucRgCB9HbqipsdBLWhsazk
 7zDTjXw+j7+GRTlS9U7gtEKu0ZD8wYzhROYzgz9P83popiXVxgk334E8w3wNdeP4PiBWBQTlH7D
 1dIMn8wXN+Uk+WBNCay7vSqjSB1vRFXMUh2GyEi0a1mex0UzGHKulA31ijzLzB5j1vp8GZ/l7uv
 U+ZwPMG0VdmD2ntdQi15zEP8GBIMNIdB5tvyavuJZmu9DsWIlqRW9ThKhdGltNe5l5s2PcBThfG
 bK+cCIjuhC79BVZ66vn9ZUJL9J/pjILTlFOs2QXsRS/OiwTAPu1yAUkm5q9tQphQFUIhXTBT3YC
 2syNFxNjlZuOzPWlGZPorX9qlpwJ2ptKfuUqkHIztdFUKGNSL3f2kHxXmaG1IcncDKEop1aHNmD
 n7gwdeHakMOlsLC+2tkuvTTzzbmI+y2YEZr00t3jrMSr6ldeH8qxgi8j3oP7/BX5fWhhcEAlr0x
 aALuvgRJp1nuG5DMOfhGJFKqQnswI6NB01zt2hynhSccB5CgfT2zP/HIBAcPNt+Icx1a9yZJSBw
 WLBaJ076NT4npKw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

TI's AM62P, J722S and AM67A SoCs contain same implementation of the
display subsystem (DSS). There are two instances of the DSS (DSS0 and
DSS1), each with two video ports (VP) and two video planes.
Additionally the SoCs contain two OLDI TXes (OLDI0 and OLDI1), a MIPI
DSI TX and a MIPI DPI output path.

DSS0 supports:
- VP0: OLDI0 in single-link mode, or OLDI0 and OLDI1 in dual-link or
  clone mode.
- VP1: DPI

DSS1 supports:
- VP0: OLDI1 in single-link mode, or DPI
- VP1: DPI or DSI

The DSI is only connected to VP1 of DSS1, but OLDI and DPI are shared
between the DSS instances. Thus only a single VP can output to DPI, and
a single VP can use an OLDI block. Note that in single-link
configuration OLDI0 can be used by DSS0, and at the same time OLDI1 can
be used by DSS1.

The DSS IP itself is compatible with older SoCs. While we could use
"ti,am625-dss" compatible string, we add a new one "ti,am62p-dss" to be
on the safe side in case the driver needs to do something special for
the dual-DSS case in the future.

Original patch by Swamil Jain <s-jain1@ti.com>

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Aradhya Bhatia <aradhya.bhatia@linux.dev>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 .../bindings/display/ti/ti,am65x-dss.yaml          | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml b/Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml
index db7d3d216b64..5ddee18b4982 100644
--- a/Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml
+++ b/Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml
@@ -28,11 +28,38 @@ description: |
   On AM62A7, the first VP is tied off in the SoC, and the second VP is routed to
   external MIPI DPI pins.
 
+  AM62P SoC contains two instances of the DSS:
+  On AM62P DSS0, the first VP is connected to two OLDI TX instances (the second
+  TX shared with DSS1), the second VP to external MIPI DPI pins (shared with
+  DSS1).
+  On AM62P DSS1, the first VP is connected either to the second OLDI TX, or
+  external MIPI DPI pins. The second VP is connected to either the external MIPI
+  DPI pins or a Cadence DSI TX.
+
+  An important note about OLDIs on AM62P:
+
+  There are two OLDI hardware blocks. Each OLDI has certain configuration that
+  has to be done before it can be used. The OLDI blocks get this configuration
+  directly from the DSS block, via DSS registers. However, as a single OLDI
+  block can be used either with DSS0 or DSS1, the source for the configuration
+  changes according to a mux. This mux is set according to the OLDI
+  configuration registers in DSS0. Thus the OLDI control paths change at
+  runtime, and it is not obvious how to structure this in the DT bindings.
+
+  The solution used here is that each DSS node contains the OLDI nodes that can
+  be used with that DSS. Thus the DSS0 node has two OLDI child nodes, OLDI0 and
+  OLDI1, and the DSS1 node has one OLDI child node, OLDI1, so three OLDI DT
+  nodes in total. The two OLDI1 nodes thus refer to the same piece of hardware,
+  and they cannot be used at the same time. The selection which OLDI nodes to
+  use are chosen in the board dts files, so assuming the dts files are correct,
+  no resource conflict can happen.
+
 properties:
   compatible:
     enum:
       - ti,am625-dss
       - ti,am62a7-dss
+      - ti,am62p-dss
       - ti,am65x-dss
 
   reg:

-- 
2.53.0

