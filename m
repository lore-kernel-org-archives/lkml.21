Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277237;
	b=tuuIgcUDpKHs8Gn6nRHrKE5lClzeRCKAndvFvPcwWBSbs2KB2GrcqdiRp8HFCCrw7+mp
	 ilEcXHBicoY3whrBRvF/YYV9qKJc/lsHiF0F1/HttcA1cVN3Me2KKzw0vP8cNVeZbxHrq
	 inhP+mB87wYHBZHmcUxAbmJ5rRpfjavc6lzCOuxok/7kcJ0fso3WNagNOpQ2k1RVAjOyw
	 8jZ4xSMdbH+wlEpYO+4VjnyzMgQSZjrEHeVyvUL7qti1FNjbNEbLWszTyovqHTqpb7Gbe
	 TutT9bLB3gJ5JZKaz7onumt2EVNrRqSaJS4EmqFrqEOx3Iwe5pr1xJVQ6qhSa2QINSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
	b=dH6dXaLbrlfUXk2qHjAuVleasBgRl93rsps5yXd/tFSXv+sTf0cdthUaqW3cFswssK49
	 6W6XhWMIdV4Q9nyLX8V//mcc1ZEGy0gs/xXGIcT/VkHyYlY5vHPdyf3/PXI1hBbQN10xM
	 JGHT2W2GhK0L9ZNXTT04NbDS5TJg6v4hclmA6RiTHWhBK9VB4uumlB3tNAHVSfk4nIsiU
	 eptgOYWjWo3/8HQXLNaW02hgWPS53Ui8BNvpqt98h+Uc1ZJcqZ1F4RmtSTnTn/Sbp8MVm
	 6KGDUOXcBm8sdAQe56xo21j6ZDUZ4cUQI5s/kNP1WxH8OjAzjtf+9/XgvDcL1U2qQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QP3ra/Kn";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B03606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B03606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QP3ra/Kn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so5426578eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797277236; x=1797882036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
        b=QP3ra/KnKmHubwzVtQo8eTZYY0nUoLpcUiN6peRp30fGGRzxrWl1HopCDxT95jzSPR
         FXvRzR/9DNCqMgLp1HjzPkJfOPpRfhUcUDvJ1KwTIz8sRWBuh0UWYbw4xsYRD7tSGLVl
         Lw0i3QIW58ziQ2EObKqOsu0rCLBkcoZ6HAuqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277236; x=1797882036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
        b=EofKhExmavy3y9yPrR3ZJs3P9BFBBDXWMP0OuyaaCBaQxdOlfh0G/ZUDT1XbesA+K9
         wmOBrjfVHy+7Q0kuxO0d8wMjZY5fCBfwhC5fyAEix/fj2mZ0CcbMdQnIHj2c7ppO5394
         mDgkCiK2B9NLnAHRimiqD33jOIfGwhb6dQLgrHIXpTnDsqSQh1odaAcZUYgcGdJQcuPB
         zGHHtDOXDx8Djna6eBBa+9dkMBE/4nveJJTOHuPpcJ+epZoIbUGDwVucwF6GA0P9X3/x
         RZ0ZKpRQc4nYJdBOWgpJlM507OuQeAC89bT/lYQpPP1BYVXMUGok03CXbF76fxta9M3j
         BKtg==
X-Forwarded-Encrypted: i=1; AL+hErEUCIq7MI0stqFxdXsh4YpNS2UFX+2Mdma52HQyJYSSYq4RXArr8qmXmKILUyvYbvKxvd7USsvUkbfqJo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuoWo9pYomPqHQ1iZOdYDFtN4tszvXNwNxVh1PkhCUktrxeO/c
	+dIFowDif1GljdRuH4u0449ZYsSYzBdX4fJHhsYGjgopJzhvG6Ywdt9q4/9Rey84ew==
X-Gm-Gg: AZFdTZco7TxAxbSBFX7wt3cYO40jPRD51BYXLxmpW6+SlEPNi5AHflGt4QyroXU2nAL
	ky4ejt3SxKIlmHJ6Eo66uCJTLYDg1AbWIsRNbGYpE8/zw3UsfvDkd0An40nOKEfyHTF8+YRovT7
	XxcXL25ezqZcWKaybpJu6BpvVj2W9z5x1aLVzbXKSdHYUPr9Mk/iNEW5Dw9qb0DCvL20jcDKMbk
	2WLI0WC2ALW68PJ5kTjv05P9TUinFv3dxrTmEdYlkP1ukoJi+Mt07Mi0vld+Wm6eNNmHEBY6TVQ
	7upxp6u5Nr4iZM+U0bHIToo8anyQYIDcJJnPUGsNJKP9Cu6wJ2ebRoH7psTafWqfkijkAEpXrod
	ZT9QYtjy7VFeJHy5nV9fFXy4Dw2Mj376QCTXYm7AWVPSCfLwMtJg6CVFNvbwQI52xgWOlzt3QUg
	QWeUYh5QtPLPA0w3BzukqL7IKKz3uFfB/kUPRZPKbIOXW8Cq0oZA8QttLIzGBePMz28DG2zecDG
	r8IwQ4wkN94tOczlZzkq7VA3A4CnS4QdRXe8gI2ZCvH4KEW9s/YriIF59KYVmW9Hqx2Oy9CLzW6
	O8dloch+ujzKmg/w21Sr1rtgbNxVX9F9kyjdXDXFt/9aLPCRl6De/uuRlJMmanq6FL2J8+hQo8G
	pr6EplghoKT+ydDZFbwQIbKsxCs2YeFFgBA==
X-Received: by 2002:a05:7300:e2c7:b0:387:3248:15b9 with SMTP id 5a478bee46e88-389f643f534mr9602301eec.36.1797277235623;
        Mon, 14 Dec 2026 11:40:35 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f6:a1f6:67ea:f7c0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm27395024eec.23.2026.12.14.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:34 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Lucas Wei <lucaswei@google.com>,
	Joonwon Kang <joonwonkang@google.com>,
	Subhash Jadavani <sjadavani@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: mailbox: Add Google Laguna MailBox Array
Date: Mon, 14 Dec 2026 11:39:03 -0800
Message-ID: <20261214113855.v5.1.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214193959.1899277-1-dianders@chromium.org>
References: <20261214193959.1899277-1-dianders@chromium.org>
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

Introduce bindings for the MailBox Array IP block present in Laguna
SoCs (AKA "lga", AKA "Google Tensor G5").

Note that the parent node uses the generic "mailbox" node name even
though it is only a container for the array and is not itself a mailbox
provider; each child sub-node is an individual mailbox provider with its
own `#mbox-cells` property.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v5:
- Add convention-to-property mapping table to description (Tudor).
- Add maximum: 0x1000 constraint on child reg size (Tudor).
- Remove blank lines between properties in the example (Tudor).
- Collect Tudor's Reviewed-by tag.

Changes in v4:
- Drop redundant "bindings" and stale "goog-mba" from subject (Sashiko).
- Order reg before ranges in required (Sashiko).
- Clarify that global registers are read-only for clients (Tudor).
- Drop client-inaccessible host region from parent reg, keeping only
  the global registers (Tudor).
- Constrain ranges to maxItems: 1 (Tudor).
- Enforce 0x1000-byte alignment on child mailbox node names and reg
  offsets (Tudor).
- Drop redundant default value wording from google,rx-payload-words
  description (Tudor).
- Replace google,mba-queue-mode and google,tx-payload-words with
  mutually exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words (Tudor).
- Use generic mailbox@ parent node name in the example and note that
  the parent is not itself a mailbox provider (Tudor).
- Add comments describing the non-queued example sub-nodes (Tudor).
- Update copyright year to 2025-2026.

Changes in v3:
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.

 .../mailbox/google,lga-mailbox-array.yaml     | 271 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 272 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
new file mode 100644
index 000000000000..10b3d8e8c11b
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
@@ -0,0 +1,271 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2025-2026 Google LLC
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/google,lga-mailbox-array.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google MailBox Array
+
+maintainers:
+  - Douglas Anderson <dianders@chromium.org>
+
+description: |
+  The Google MailBox Array (MBA) is an IP block in Google-designed SoCs
+  starting in Laguna (AKA "lga", AKA Google Tensor G5). In a typical SoC
+  that includes this IP block, there are a number of instances of the MBA
+  controller with each instance having slightly different hardware
+  parameters and intended for communication with a different remote
+  processor.
+
+  An MBA instance has a "host" that is defined as the processor "providing"
+  a "service". This is typically not the main Application Processor (AP) but
+  is instead some specialized co-processor in the SoC like the Central Power
+  Manager (CPM). A processor (like the AP) talking to the "host" of the MBA
+  is a "client" of the MBA. A given MBA instance only ever has one host, but
+  it may have several clients. For instance, the CPM (an MBA "host") may need
+  to send/receive mailbox messages not just from the AP but from other
+  processors in the SoC and each of these other processors can be "clients"
+  of the same MBA.
+
+  The "host" of an MBA instance has full access to everything in the MBA
+  instance. It can access its own private set of "host" MBA registers, the
+  "global" MBA registers, and all of the "client" MBA registers.
+
+  A "client" of an MBA instance has access to the "global" MBA registers
+  (which are read-only from the client's perspective and expose hardware
+  configuration such as per-mailbox buffer sizes) and one or more sets of
+  "client" MBA registers.
+
+  These bindings are focused on describing the MBA from the point of view of
+  a single client. The parent node represents the MBA instance as a container
+  and is not itself a mailbox provider; each child sub-node is an individual
+  mailbox provider.
+
+  As per above, a client may have access to several sets of MBA "client"
+  registers. Each set of "client" registers represents a logical mailbox
+  "channel". However, because each channel may have different configuration
+  parameters and a mailbox "channel" in typical usage means one of a number
+  of identical channels, each channel in a Google MailBox Array is typically
+  referred to as a full "mailbox" and the whole collection of mailboxes as
+  the "mailbox array".
+
+  Mailboxes in an MBA instance have these features:
+  * 1 to 256 32-bit words of shared memory.
+  * The ability for the client to ring the main doorbell of the host and be
+    notified when the host Acks the doorbell.
+  * The ability for the host to ring the main doorbell of the client and be
+    notified when the client Acks the doorbell.
+
+  Some mailboxes may also have the ability to have counted doorbells. This
+  means that the receiver of the doorbell can tell how many times it rung.
+  This is intended for implementing "queued" mailboxes. See below.
+
+  The MBA hardware doesn't have any specific directionality. That is to
+  say, both the host and the client have full read and write access to
+  their shared memory. All mailbox instances have doorbells going both from
+  the client to the host as well as the host to the client.
+
+  The mailboxes can only be used for communication if the host and client
+  both agree on conventions. These conventions are described in the
+  device tree as they describe how the remote firmware is expecting to
+  communicate.
+
+  Current known in-use conventions:
+  1. An RX mailbox with payloads that are of a well-defined size.
+     On mailboxes of this type, the host is the only one to write shared
+     memory. After placing a fixed-size message in shared memory, it rings
+     the main doorbell of the client. The client reads the message and Acks
+     the doorbell.
+  2. A TX mailbox with payloads that could vary in size.
+     On mailboxes of this type, the mailbox client is the only one to write
+     shared memory. The client always writes a payload to the start of shared
+     memory and rings the main host doorbell. The client then looks for the
+     host to Ack the doorbell. The clients of the mailbox have ways to know
+     the size of any given message.
+  3. A half-duplex TX/RX mailbox. This is a mailbox that can switch between
+     convention #1 and #2 above. Since both sides write data to the start of
+     shared memory, the two sides must have some convention to know whose
+     turn it is to send a message.
+  4. A "queued" RX mailbox with a payload of a well-defined size.
+     This type of mailbox is only possible if the MBA instance can count
+     doorbells. On mailboxes of this type, the host is the only one to write
+     shared memory. When the client doorbell rings, the client reads a
+     fixed-size payload from the next "slot" in shared memory and then
+     updates its internal state. The shared memory is treated as a circular
+     queue.
+  5. A "queued" TX mailbox with a payload of a well-defined size.
+     This type of mailbox is only possible if the MBA instance can count
+     doorbells. On mailboxes of this type, the mailbox client is the only one
+     to write shared memory. The shared memory is treated as a circular queue.
+     The client writes a fixed-size payload to the next "slot" in the shared
+     memory, updates its internal state, and rings the host doorbell. The
+     client can keep writing more messages as long as the circular queue isn't
+     full. The client gets an interrupt when the host Acks a doorbell and can
+     tell how many doorbells still haven't been Acked.
+
+  Conventions are selected via properties on each mailbox:
+    1 (RX):            google,rx-payload-words = <N> (omit for doorbell-only)
+    2 (TX):            no property
+    3 (half-duplex):   google,rx-payload-words = <N>
+    4 (queued RX):     google,rx-queue-payload-words = <N>
+    5 (queued TX):     google,tx-queue-payload-words = <N>
+
+properties:
+  compatible:
+    const: google,lga-mailbox-array
+
+  reg:
+    maxItems: 1
+    description: Global registers
+
+  ranges:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^mailbox@(0|[1-9a-f][0-9a-f]*000)$":
+    type: object
+    description:
+      Each sub-node is a single-channel mailbox in the array. Mailboxes in
+      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
+      client register region mapped by `ranges`, so a mailbox at offset
+      `index * 0x1000` corresponds to entry `index` in the global registers.
+
+    properties:
+      reg:
+        items:
+          - items:
+              - multipleOf: 0x1000
+                description:
+                  0x1000-byte aligned offset of this mailbox's client register
+                  window within the region mapped by `ranges`, matching the
+                  mailbox's index in the array.
+              - maximum: 0x1000
+                description:
+                  Size of this mailbox's client register window.
+
+      interrupts:
+        maxItems: 1
+
+      "#mbox-cells":
+        const: 0
+
+      google,rx-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 256
+        default: 0
+        description:
+          The number of 32-bit words in each mailbox message received from the
+          remote processor on a non-queued mailbox (RX-only or half-duplex).
+          May be 0 for doorbell-only.
+
+      google,rx-queue-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        maximum: 256
+        description:
+          For a queued RX mailbox, the number of 32-bit words in each message
+          received from the remote processor. The shared memory is treated as
+          a circular queue of slots of this size. Only usable on instances
+          with counted doorbell interrupts.
+
+      google,tx-queue-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        maximum: 256
+        description:
+          For a queued TX mailbox, the number of 32-bit words in each message
+          sent to the remote processor. The shared memory is treated as a
+          circular queue of slots of this size. Only usable on instances with
+          counted doorbell interrupts.
+
+    allOf:
+      - if:
+          required:
+            - google,tx-queue-payload-words
+        then:
+          properties:
+            google,rx-queue-payload-words: false
+            google,rx-payload-words: false
+      - if:
+          required:
+            - google,rx-queue-payload-words
+        then:
+          properties:
+            google,rx-payload-words: false
+
+    required:
+      - reg
+      - interrupts
+      - "#mbox-cells"
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mailbox@5250000 {
+            compatible = "google,lga-mailbox-array";
+            reg = <0x0 0x05250000 0x0 0x00010000>;
+            ranges = <0x0 0x0 0x05260000 0x00020000>;
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            mailbox@0 {
+                reg = <0x0000 0x1000>;
+                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+                google,tx-queue-payload-words = <4>;
+            };
+
+            mailbox@1000 {
+                reg = <0x1000 0x1000>;
+                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+                google,rx-queue-payload-words = <4>;
+            };
+
+            /*
+             * Mailboxes at 0x2000 and 0x3000 are allocated to another
+             * processor, so they are omitted here.
+             */
+
+            /* Non-queued RX or half-duplex mailbox with 8-word RX payloads */
+            mailbox@4000 {
+                reg = <0x4000 0x1000>;
+                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+                google,rx-payload-words = <8>;
+            };
+
+            /* Doorbell-only or variable-size TX mailbox (0-word RX) */
+            mailbox@5000 {
+                reg = <0x5000 0x1000>;
+                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+            };
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index aaa778b95277..45aad063b3a5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11424,6 +11424,7 @@ S:	Maintained
 P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
+F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
-- 
2.56.1.987.g2ec0ab4260-goog

