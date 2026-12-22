Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975001;
	b=alY1RkXwKcecYAIpdv1dE+YcKnmep2aYedWYSgZKzv9YK9btIyxuHW2vJfk7Wm+1F+Wn
	 vChLacnTIOT6j0/j82+gUCqW84Q2rvOLtw5AKiwOJx0LP3w9d3JJiQm91LY85/ZSck+3c
	 yNd8LeEgpF4GS57X7K0iKrtm3SLq/K0wqDgQKkss+1o5Y5ekwDC26iSeYO1uhqldRSBG9
	 +oTn06CUlYvRkq7vGumS2/VfZdl6+yxK+vd9KV95jhiiKwV4g8Q+kMIyD5WIN5ME7EvmP
	 rBzI7UxX29CtEPyM/aFSvTjyCkTLtXvzt4Qz0C/59JCycD0+xvxRuj/M3F12wxM08TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
	b=XEdI81bPlM+haLY+cj2G66Mqly4wSQ+OUnOUfZFSFuX911gXwyIjLKQD6vbzrfrCakN7
	 TAQ2HF2baHs276o5LcwCglkJ6KESLlM7KfFFPaf/6U1zIuJy6BFFEO4STHN8mIjpfcrJR
	 /uz2GUZbxdqd/+6iGZlF6b3LjPCWLLoLvYSligQY0gbrM5PqALFph81WOCtJOLJok7NUw
	 Hcygv6qcJHEs6RXF5VtWmoKBAXekyfb4oxelcscF3I/0kKbDb4f3bafoTYxIrcehLtdoW
	 pRhU5DBAK7lu8c7zkLoA4XG1YER3OpApB+84bfFm6juVH2tf7glo2UFoSds9H97+Pfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD26606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD26606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso752622a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974999; x=1798579799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=smkDxx+zEPsm5ReJYC+rT4IeQmFISxAeMO7/5Q3CZXUkwt3E336mx/V1iO52oLLQpy
         u2SORMO0WBbbTdOsMf7YSA/JJQI31/1YgykdJkV9pLHLC1pgcjKDL13SDa2WggUBN8KG
         M11RPZMXbRHUq5K0RPeynpbKkc3AWAZN9U6geTXpfFqEfL369Uqy3wduOUHWYaakkiBH
         90DxpbQ1qRhs8h+0RfuWpa9LPS5GnhqF6O/hCFLKHdevO6v/OmW45484HDXQqLXlcYVi
         wP/wvbAHHqG5+1QvUfQDPtMnTcYG/2Wswz9iYBjVGFHpflh7GkcSWlOtOuaXamOz+QT0
         6Bew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974999; x=1798579799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=jrBBFn0UJr4rkEdWobuSEGBhylZRogvftgDRwydQdjm+4ki1Kvy0LPFnLXFq97uXgV
         K6+qr3HDgDfnWxXxX7TngakYbRSy3ptDV6D/2mkl3GQiZyOsIt4e1Eo6FnBAuUJ1Gzcg
         sEIujanHH6Vkt9fkjcLevA+cdvdDJi7XNXRSO50VnV7tThRWahAFz9Aj996bp2/Qmqyx
         BNDJZsRXGyjbVNyMfRoD3T13fbtS6vXslzCcFgHMwKb3w8TRXEMSUZb0Y47Cef3Gxft7
         /zM4gD6p2/aLKbDsGcu+0BLVdVpSOq4GFFq93neLC2bg5X1BzSPb+e2PYlnzG0tkxbLb
         T+fQ==
X-Forwarded-Encrypted: i=1; AL+hErGSvZi1gRENLVFO8OgarsKiOJoFnU8NR/vPeg1t2URibZnObjfa0SInVkMmapnpxRaBRP+sgRwOajKxSlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNUGCyg5SPVIx++a5g0ev35JRFmY16Zq8rU2DiNMdly70B4jdz
	WwUTDQ+zILB5kiWKvzpgb7xuYtTjelQBgfjUyBcbDFK7lql3Y0969EftqCnsdxghwA==
X-Gm-Gg: AZFdTZfqj6itOE1FkrjJFtmHpLNl+c5wxbsqeI3ElV0G9viNNIOUf9OspKbmiwmo1d4
	Gw7CJkP/+7rG8X0fbPAREL5XfbBliMchMbjP8o7uTjpS21Y02tt4B5msHmz3h02GroPKDjN+Yfw
	2DrDVdHNHu2ZhzvtMsq/suRB46UkPXyOrxviM8KBD378TueyUTMazlTr9qt3gKd3byMU+AuK9w/
	aBT0YHDVqt+XAQ1Nk7yNFHqXDYGyeFMenqe6+SR2CpOpt53vM8N2kkbX2NlGjThV2XwnY9Wh2SD
	Hhuq/XDMgkN4sRJdFEBQrO83RBRpL0AxS2y3DhLxwXiN5mZeOhWFC6YzEvU+mL7Ux+ZQgUgt9ux
	Bk1eDeTWetXfUncn7CxtkS8cZrJYRyFJWWyn8KbyYnjJS+rnyVjubKlgMrA0SoJD0RHYoMyGInB
	Amcrr6KNrWl4bUunFWJVG8sAUxPI4HsID1DjNOWHacZj3kTSh9c6mqtCtwmG3lSpPH9fSaGzyzS
	2Uj8LIzX4K+MwfwyCMKlr6oTWhktkFcbuE+ReNJDgNQHBliJW6HdfVc1xBAuGYgvOFuR7iyRXih
	SQzxAd/1/kMrYxN4iIQWdbFapiuoRWdsNjv5zKTxtB/zIOKVB649mTtVMeersYchIvNjNUotA9g
	vSLgs8rhoFU51sDslZwbYp27bJtYE2lU2OwRtDDJWm/PPBrBstPJ8oIEHYUv9bCwZIk8qGdqkQm
	OXMwMXaPXcqKpwuzBEbiJYk08ITnDaIX5bu1rUqQjrEcSd965lri/24vEYRmOgg31aWFNmBKJb7
	lXVggV9FUj+Kvfjl1jx2QBMti8W3iQ3e8vjsVLIRLxFcMXnEgHVYTtaZ213T5pSy5YV0rmpzL8Z
	UOUHNKcAmKkhI+WXGhvkDYnyVHmMOu2uur9hbIhpxTzUSz9dlrQ1
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6d2fcc616c2mr1938555a12.2.1797974999585;
        Tue, 22 Dec 2026 13:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k: describe the nvmem cells
Date: Tue, 22 Dec 2026 22:29:53 +0100
Message-ID: <20261222212954.1594349-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

The calibration data of the AHB radios is in a flash partition on many
boards. Describe it as an nvmem cell named "calibration", the name that
qcom,ath10k.yaml uses for the same data.

ath11k already takes its MAC address from a "mac-address" cell through
device_get_mac_address(). List that one as well.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
index 929a3d60aaefe..35d4c0bc7f922 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
@@ -73,6 +73,20 @@ properties:
 
   ieee80211-freq-limit: true
 
+  nvmem-cells:
+    minItems: 1
+    maxItems: 2
+    description:
+      References to nvmem cells for MAC address and/or calibration data.
+
+  nvmem-cell-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - mac-address
+        - calibration
+
   wifi-firmware:
     type: object
     description: |
-- 
2.53.0

