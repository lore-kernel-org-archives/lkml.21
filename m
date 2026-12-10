Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925149;
	b=4ZNsZE4B1WjApgsL9N202WcKc315B4FEScuQ37i3BSlObzjp1vonWVLsZoL6luJRXGvQ
	 grSi+/T/S1gDQnNbpkLmmZVGlQlbUWoqiToo1K+wQhAMFsMoU3C5BnsaOs3DyEJ8QVo+S
	 dvIqH74PQSzl7myyRf2yDz5EF8x997MeppZhYOUURWq6ftdY6xD8xkP9HpO3L1GGhZ/6K
	 mLJ/bs3lBYDmu6QXfk7wWi/XZ1prjlyLXi6ctcxJ4B18t6yc6B9bggqaqrvYfNkG7pGBi
	 YZY26QuzD2kh2BPOQS4yTvEja/SywTobYvVkkUTdnhxWrmXBRATJJWXAGY5dpyCwYgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
	b=Z8t2JIaCaRHWR5jgCY0fR4omhPxK1WPAqaXwAde5eF1Si9U+zh4uXtXaAajEDOVgTvya
	 CeZyG9K9NiNzYHBVM7xux0Uv5lISasaZYqshNmAtZrakHgJmw9tILGtZUaRwMNUqxjeMW
	 B0CfYn/r3HYMgmBzx3ZvFzlSAT3SAkhQVnzBDnTUowt45xFQKJz/MQ2Argj1SSmwvU2Re
	 szh8EULUjSN6xXOg9MR+zommIAeeZkA+XUaURADAqak7TptRIVSP3+iaUgLFPwgA7UPV3
	 jasDgM/F9MTj+zmEbE1TT/p4vUphlWSvZKaE/PgsXGnAT6XgMtCDCJg8PQ2jTZR68KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ewDcyOT9;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0519F606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0519F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ewDcyOT9
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so720115e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=ewDcyOT9WNmsQ8ekaQzYM4iz+4ZQothpf0OsrVzuEcJ6C1vVPghtjr/kS+oNiAgQnf
         3FoQ8DbUKPy2Os/4b9MC+sMSl31w/p0BBf31co61tDg1PyNfBAgbO6USVu3IzbcfbjDN
         SbunI3fFbqph5QQFpXMxLnN/6o8k6zZs+1r+Ni6mEUD2IEw3eFmW3wzqXMWKREDGraNw
         fPhIAanD7qxGzufvCO0B0Iy8RvQRGrsZrxbC7E2YmZuGi4LQZpxNiu4YcF7AD0ddGcj1
         EyLHBwphetjNaBUbG3ypD080o0VNcBOyX/ii0QtmvUnw2pawx1k3U9MpUmt6atd6uks/
         Y9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=V4VewKAzD+B+4KkI4a6kfy3As78vHPUKMJTlmGUyiYP52Mraj9Da1/kNBWQawcrIJA
         5igr6P545ps9G4YV7H4pCb5ZNsLTNGkD2/TeCLJQT3sSlR8aDh0jVHqtnazLCrO1crBU
         FYCftpBzPn9oFtC8FcqZPGWjxTL5lONocXrYp1V6OhXy4rUoijBVhAN3+5todqvPUgDT
         1e5Vffzt1K8sW2ardxYPldgPxpB9ZWND9l9pSQsR/btMyXrhl4Ga3Y3sx8g+fIClmuUP
         FC+wxziObIhQYrm4e5EcgeTbxa7ZsFJKrAT6XwFu5qpKJLePrMTNBKr/6Lk/+4ff2JF3
         nGyg==
X-Forwarded-Encrypted: i=1; AL+hErEPH75SFR1bxvolNkQBNmMVVksEp/y3QrXgOCxGbIOX+3bDFy93oRW2lzSgfv+7+TH2UNXXQFgRnHVHmGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z85XOPpBr5n3xv2GPz9s1lQyzEfFHq+4WhLCZBlcHotNsfUlg28
	+o5aHo25xUFcY4P2+Hea71c9XR2ULYa5gfSEha+HpSlcVN2z7S21U4G+hJV9ox9STTfConpjjVn
	3d4WH94fJQ0v4BV+ZDvm4jw==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr1805045e9.29.1796925147338;
 Thu, 10 Dec 2026 09:52:27 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:04 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-5-vdonnefort@google.com>
Subject: [PATCH v4 4/9] dt-bindings: reserved-memory: Add lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Add bindings for the "lendable-dma-pool" reserved-memory CMA pool, used
to dynamically unmap pages from the kernel direct map before lending
them to a secure world.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../reserved-memory/lendable-dma-pool.yaml    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml

diff --git a/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
new file mode 100644
index 000000000000..6c9aef45eff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reserved-memory/lendable-dma-pool.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: /reserved-memory Lendable DMA Pool
+
+maintainers:
+  - Vincent Donnefort <vdonnefort@google.com>
+
+description: |
+  This indicates a region of memory meant to be used as a pool of DMA buffers
+  that can be dynamically unmapped from the kernel direct map (e.g. before
+  lending to a secure world such as via Arm FF-A).
+
+  On architectures where the direct map cannot be arbitrarily modified at
+  runtime (such as arm64 without rodata=on), the operating system ensures this
+  pool is mapped using last-level (PTE) page table entries.
+
+  The reusable property must be set, and no-map must not be set.
+
+allOf:
+  - $ref: reserved-memory.yaml
+
+properties:
+  compatible:
+    const: lendable-dma-pool
+
+  linux,cma-default:
+    type: boolean
+    description: >
+      If this property is present, then Linux will use the region for
+      the default pool of the contiguous memory allocator.
+
+  no-map: false
+
+required:
+  - compatible
+  - reusable
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        linux,cma {
+            compatible = "lendable-dma-pool";
+            reusable;
+            size = <0x4000000>;
+            alignment = <0x200000>;
+            linux,cma-default;
+        };
+    };
-- 
2.56.1.987.g2ec0ab4260-goog

