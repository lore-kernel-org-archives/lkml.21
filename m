Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645425;
	b=vVt1VnV4i4m9P2lnqF2cSxf1Nocsnu3IamcOtHj/JsM7sHuqIZ5SAcy7nfrEEnRmT4PI
	 k7UTYVLgN+m5ZgKo10l6h0Xs4tC5+SZVfuH6dtJncIkNn9pPcbNYbW+KoF0tKQbbhpEqC
	 MvPiThz4c9fQ7FUrzX3T1+lDrcug+iinFnrmb6J6hTjCB/j0kIaULf1JGYEKO6tb5LS8f
	 eykLDIJJcEjHc5s8YsU7+kTUBXo+D1tPu56ieo2XENPEe/Wl3nfyMGNRJ1pO5cakyw9PH
	 lDkc0WTFz2kgNv8AjLPWuZxNR+JICivS/E/IHd4Ud5M71Ot8pfLnNsF/yTXXsBGqCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
	b=ld6ft36gitCfHFUL5neTCvISQn48oVooCezUqgkxNqYx17g9w8D3TSQ/HIUbm50axrQ/
	 1V2FfQ+DgwGMZxoJJ9va03a+y2RjhttGNRweVRzlorkqCujNvYLRnfsmpzRNs/BLhL8Ew
	 jz8CU16XHdf9iZCJbdg6h6MeOFOFrgk7di4NLa9X9hY6zu0p1S9GdYF/Yy4/KHYI0VoeV
	 KINvibNv7dL3W7auS/fs0t3v2G6DNGrqFJsWovBx6ZyvaYzoiwSx/fekQUKeOsf+7gMxb
	 7KHcL+QfZjUowEWo9gHv+A7zwnVWubhx75AalN5bwD6jZP3j9B/TzGqCJifRXm0Mozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652F6606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso4975989eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645424; x=1797250224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=tjt4iUMl/iNSSneB40Qgp8/BS6kLj/mFdMkQKTJw1oJ+XQqRllDAL5kNKrodXynFgu
         FPs0soIGYy7Ui0iBPc+8xBULoUem/liu0BLByMWuLxP/G6nbbBFh3tLIlEz2rE29Pqek
         Emo2Ios4KMFu4H+IL0opEpz8dSQh81OK5H4EaAwoPOj77mtCQSydJCIXX+xMRse57+NH
         UFVIYv0xPW0juLnSY7JtAVLAK2JDBTp6+R/n5/cbhv+VxFdB06bkjykL2Upl8i0rl7Q9
         pt34UPpRAkagnvFZoDS7rNxp/cKbZY5J1BMjsupQQjCdg34T2B2pEKqg9IyUU/FkLWPi
         33Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645424; x=1797250224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=qOwDRlsgqwo70pzujiRw/AHm+i4UQQfjKJn4Qy0NHTz7E2DHnjq2hYfjKwXxzx9HFz
         TjXf0SwopcjJIEKNpYcyagerg1rLO7mEe2qpuE4aPNcINdIs2XjLZWmZ2MpiAmzv/e9X
         dIVHZgCuFViIRtbWsjCTap6/Xi67L/VlF18fvpWwvb7x51tfUw63kClMLc25In3vu1U/
         pKUHtLyiAxl/ALqm2YKjOeYO3fDHrIqbcwaGi6VU+BWXpU3gLJEEut40fMxQ77OwathH
         wrQIs/Z1nRa8GBiyBd+7vkef9TaXmS7PinuyR0CT83mzK6Wb3jTUeeDZTzMl3AJQNYeb
         dRiw==
X-Forwarded-Encrypted: i=1; AL+hErGxg/TXcVb6d7C3d26TxQC9xWLjwYSCGftkmNUDaxs6gVJurnVxqHez/Sqlb5yz+wZlC09waoyut5Sqf+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuyll4fFE7IIikfD29qvO6C0d9IP5TOWjqPyz0uLK8zZ/CLW+F
	wV6JkWWGKg4U0LDQDNw+g3Y4rmWDQTRuBkQuT4sh2ii49pk1NgG+WvoQo6/7T+Uu
X-Gm-Gg: AZFdTZdss95blg3DDky8Xx1jxkVwCRuVDgEnfJsRDKSWs0s60Lx/J4rx6wFrdfwnids
	th7VVPfFhYog5IMa1guXi2IrShRGrlqGAdHcHDOcGXhA9TKRji5z/fWdJHCLyB2N8YPR1Q2OHsh
	U9U+SF78e+jb0PKQmMPnfcaW/5EvL/lwClivmmIxlNcbLlvYsEp24/P8GpbwVZoGL3br0lRVZu4
	qS6SpmGIf9Ksb5bMzBvG7yQah/wV/V4urJQfBlbodK9LNxLw8FG0JX8dHVkpNgM7gCXM/FlInIF
	pMRf6AxaD58g3StPjy3NRNa3NMJ1q5Vorqb3een9OXNt5VhcKz4hX5ZHEdp7aH6yaI/oiEipVWh
	VrePxmn2euEpj/2BOaAZwBqaSEsxzZVavyCTU+4I3ldP3iaQBQQVAIyYeP0rlHzgxt8kMHNaDEX
	XEoAaH5AsdLFDWrcRphwoyAtzgWnPmlivsJB3eI76erOPT0wbTT8S5Ak4em5/FIVQmzCBN8YMRg
	bnNsdIUIX2jdXt3DGW8+3rEIasEUM6VODfc967cOYqcOA2rNNtdu8XEc46Z95CR39uSbiKKz3Xq
	ruKgQiz/GD8=
X-Received: by 2002:a05:693c:8959:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-3875217eccamr8834685eec.30.1796645423531;
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Mon,  7 Dec 2026 22:09:53 +1000
Message-ID: <20261207120955.88611-2-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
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

From: Daniel Pawlik <pawlik.dan@gmail.com>

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. Allow an optional shared DMA
pool, after the firmware region or after the WLAN regions, so coherent
buffers shared with the NPU can be kept inside that window. The
firmware region stays first for existing users.

The original version of this patch was written with Codex; it was
rebased onto net-next and its commit message rewritten with Claude
(Anthropic).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: allow the dma region without the optional ba region in the
 WLAN layout]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b4..85d1b2b58d 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -42,22 +42,35 @@ properties:
       - description: wlan irq line5
 
   memory-region:
-    items:
-      - description: NPU firmware binary region
-      - description: NPU wlan offload RX buffers region
-      - description: NPU wlan offload TX buffers region
-      - description: NPU wlan offload TX packet identifiers region
-      - description: NPU wlan Block Ack buffers region
-    minItems: 1
+    oneOf:
+      - items:
+          - description: NPU firmware binary region
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 1
+      - items:
+          - description: NPU firmware binary region
+          - description: NPU wlan offload RX buffers region
+          - description: NPU wlan offload TX buffers region
+          - description: NPU wlan offload TX packet identifiers region
+          - description: NPU wlan Block Ack buffers region or coherent DMA
+              pool for buffers shared with the NPU
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 4
 
   memory-region-names:
-    items:
-      - const: firmware
-      - const: pkt
-      - const: tx-pkt
-      - const: tx-bufid
-      - const: ba
-    minItems: 1
+    oneOf:
+      - items:
+          - const: firmware
+          - const: dma
+        minItems: 1
+      - items:
+          - const: firmware
+          - const: pkt
+          - const: tx-pkt
+          - const: tx-bufid
+          - enum: [ ba, dma ]
+          - const: dma
+        minItems: 4
 
   firmware-name:
     items:
-- 
2.53.0

