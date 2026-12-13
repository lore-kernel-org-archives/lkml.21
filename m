Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198270;
	b=j+BesbysfRPctP9XQxHYHtea8qvbo1dSadR2oVVNLAbIz4zsF3nAPXJbZ+LYhJhPdeBX
	 QfYQcQlUsvy1sI8XW++Aj5CPMZs7dH/0AjeX+o/SXv06KubMZ8RKI+0bdoSzs3n492oXL
	 fR0sjLWhVg7dLwbwU0Lim9v56OyQtxwfUweVXXGpxZv/8gYDnzlBpQYd2GntQB/jWL6Pd
	 vS8j1sPjxDn79+h30zqsQfcTNPorafUymHb4LZyddwGIqFd68jEa2CAMs9HoJaxO7Floy
	 2bpSHLFjxZVOexz/ae6A1gzHdz6NW27bB0uFdB7cWqTN/yLbQuSWgcx8NuWHFoiR/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198270;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=viT4h6nrPVSSEZKVuPjFsMYyVC2KEqmD3c8QtLUMj0M=;
	b=TLeoPQuh7UMAcdZt5vDteerrLTHAcKNDMsgxg+kWRwxQR+Mhz8Dw/Y9MskQe3jin1Vza
	 uaiqNVtY3pogb1G6jH0yFe+5WLDszoZmxiaAnydCsW7lv6DIcDVLruHwZ6/P8dy9ZI9TH
	 5ydSY9YAK/UAtr7s/ImQCbSsIHaTA1UG8K5sbPquV8pNw0ZmBOeQ3n3QUoVdGH24efU34
	 Sd9bE2UwaCOb9VRSrcp8OerszSRWVgbcdff8aiTLUUb4yFprOt1OnJsmzJeO6otkqKKau
	 ZBv2MWfA2dS9rUEeqY1bb183xJ5ptUmOgxKeOkqBStxjazR87OMdx+tF+EsbSNYYM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P+Ml+l0r;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F001606A699;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F001606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P+Ml+l0r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vi
	T4h6nrPVSSEZKVuPjFsMYyVC2KEqmD3c8QtLUMj0M=; b=P+Ml+l0rIV5ikj2K2k
	EshJZUHTHlfpMu0MqJLwf0/5XGlGxGfRrBxfmh6RjvFS028pTUb7ggZn2dFS54wQ
	ShBtUe+iZOOHG+Io1wet/npQn3jE5dzTD6+KwhZJO4GfXUgRwHG/CNsPV1rCsO8e
	ZMY0PloXGYnQJqdIDNEGtV4vk=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3X3SkER9rhDwQOw--.17850S2;
	Mon, 14 Dec 2026 05:44:05 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v3] dt-bindings: display/msm: dsi-controller: allow runtime reparenting
Date: Mon, 14 Dec 2026 05:44:03 +0800
Message-ID: <20261213214403.18376-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3X3SkER9rhDwQOw--.17850S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw18tw1xZr4UKFW7uF4rXwb_yoW8trWfpa
	13AF1rJw4Utr13Z34kt3WkAw4fCrn5tF17Ar17X347Xan0y3W8Xa4ak34kWay3JFWIvayf
	WF13Wr9FgF97ZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU1wZwUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QUQFWsfEaWLCAAA3q

The DSI hosts on sm8550, sm8650 and sar2130p can take the DISPCC byte and
pixel source clocks plus the PHY PLL clocks, and reparent the source
clocks once the PHY has been enabled.  Add those clocks as optional
clocks for these compatibles.

Both forms stay valid: the legacy six-clock form with
assigned-clock-parents, and the new ten-clock form which does not need
them.  The clocks property accepts exactly one of the two counts, so a
partial list is rejected.

The assigned-clocks description still applies to the legacy form, so it
is left unchanged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../display/msm/dsi-controller-main.yaml      | 40 +++++++++++++++++--
 1 file changed, 37 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..83e2e77a5 100644
--- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
@@ -347,7 +347,6 @@ allOf:
               - qcom,milos-dsi-ctrl
               - qcom,msm8998-dsi-ctrl
               - qcom,sa8775p-dsi-ctrl
-              - qcom,sar2130p-dsi-ctrl
               - qcom,sc7180-dsi-ctrl
               - qcom,sc7280-dsi-ctrl
               - qcom,sc8180x-dsi-ctrl
@@ -362,8 +361,6 @@ allOf:
               - qcom,sm8250-dsi-ctrl
               - qcom,sm8350-dsi-ctrl
               - qcom,sm8450-dsi-ctrl
-              - qcom,sm8550-dsi-ctrl
-              - qcom,sm8650-dsi-ctrl
     then:
       properties:
         clocks:
@@ -381,6 +378,43 @@ allOf:
         - assigned-clocks
         - assigned-clock-parents
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sar2130p-dsi-ctrl
+              - qcom,sm8550-dsi-ctrl
+              - qcom,sm8650-dsi-ctrl
+    then:
+      oneOf:
+        - properties:
+            clocks:
+              minItems: 6
+              maxItems: 6
+          required:
+            - assigned-clocks
+            - assigned-clock-parents
+        - properties:
+            clocks:
+              minItems: 10
+              maxItems: 10
+      properties:
+        clock-names:
+          minItems: 6
+          maxItems: 10
+          items:
+            - const: byte
+            - const: byte_intf
+            - const: pixel
+            - const: core
+            - const: iface
+            - const: bus
+            - const: dsi_pll_pixel
+            - const: dsi_pll_byte
+            - const: byte_src
+            - const: pixel_src
+
   - if:
       properties:
         compatible:
-- 
2.56.1

