Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235264;
	b=uf5bBqObwVqZifa5KLHfPaQS9KhUMOKbGUhWOCuGqyNFChLIJ5ObHSl7LJA3nk+CxKJ1
	 jsIajYTsh8LC3ZC/yFF/alkrg4Qx7SBoe7wvuNCc7OoJV5fgusKR7vUEKsmEKMbwohoyL
	 WGJRQRVnPPsTI0x1W5e4Yaf4/brsNZxfSJe5b8UJCe6YaiftG2hZaHGl3T5ksvWc8N5zM
	 i0HhaIYVOOomLw7SZcW5pQ5FrHyG/GmVMIpgfOdpuuA5Ci/qQZeBJj6iQfpeUH0B09jzH
	 P9HsaGC+dvJOoGDM3kXfdr7RSmcnkh83JZi9pX+9NU3cRYxF5YiFIyeHd3l4gRGNdAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=;
	b=JBYVHjouVtB5UeEbXoXWt9F1dkjc8IRzaThQIm0LpOTJSM5Z7r+FAcEjY/cxC9YLUtEe
	 MQhHXsO/DAbgLHXDfFE8ilAQyyyVmxjeRhIXejVzRGKzBesybXvn1aXsMUdCCC1qz8YH9
	 k7COrudARzDqLJcvJOYfX6FevRXFzrSylpRpMm+2/3uJBBndBf2hUc6mkVPVsla2RXH5S
	 fBr/VcdmPQcJ9UjHLdXHsvMDqSCRoOYJM0tXHYeWz5oD2wpW5VAYfxUtluxW96aVxmtyV
	 rCGCg5nRBJTvXnHk1xUHImQHXx67kRyaj7lduzxi2tXkF1hPq2RFc7Ew1MisgpqOYbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVjQo6zp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E40606A33B;
	Wed,  2 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVjQo6zp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235263;
	b=ojhfQkgF6iYACrH4xkNsNybl0xcTAMF553ib5QttUkBkNtSkgxUTW+MBNKcVywzZYxZl
	 PyyZWT7KXcjR5rwdSAeZXf2ikotqdLpRc+w4JIULcstIrAVQnk1e9YWqOHQtpTlSsBW63
	 RpW3wVcPOmeL6bJIfAAj1ozBI68c6ZlzlD5O8zzlrnCkZpGa/fIPab+FLaZiIreQKOPOd
	 B7pFsVn1KkHFeH5DGC/UREvu+VTOHWyq01qTJA9jujbZDA8GWmAJwGn1ha3LyW2QJh9ue
	 y2abJCcipDmnuPtogqzL12lIK77dIFny5lHtSetgMjYAx6VojKxj4qHckcwlOQ35B0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=;
	b=ym2XckINOuBWa4yJ6n+baCWaxXnFG2UTTBO8EwW/jEtirnS4uRUK4zFW1x25Ei05ghoY
	 7UEiz1wNH3qkzucSJudK85S8XSZkaVyuRhlbKKm//gjJ8zKMPlgw7FqZRIkFrk4bKLUzs
	 JLw0u9fJIXrq1QpNQiEgSt9vTkBJcOucxXvEalR9nWZqlYsWBKasSWDsOGfqWaCp0Afoz
	 1twzZI1NvaE8iTxajNZ0lstm9edH9ShLKH8zg+0KaapM3z4tqRa/kVzLEVeaB1owLP2vx
	 0rgzy4YmJ1BPTnecKkF/0BxJbicLbN1riJ6LeX3AcTvsTs2W5FIgwHINh+ePJObVPUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0F8B1F000C1;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235263;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nVjQo6zpgy6QyGNSTa9VPVdRI6XKVlKyH3R2Ist1QDuFmz/2pEqgH0JjK+Toihir/
	 BFtUTFzSQQZcIQ/z9/eRlcemNOV+NMmoj3vW/oT0GY0G3B4DPxZTWGJpicAbkM9SdM
	 48I8M+g6pfxIWGfp/loTkJBc7c0jOmYIxomaGVzmkffxdGZG/vr4C32bPr4GXQMF9q
	 UYlVcqchllnaGD2vYkXm0/QlYxqduAF8zjMIyysId0lfobojyOvhmjg5akwkJQIgd8
	 aUev01hM0Uqw3i5tbSiPSxLXPvn1sbXrGe32tmeCq82hFnHOLfPSjeUk4QtkHCkIhV
	 J+BcWrNgVMjZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2958B4F5AC;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 20:11:46 +0200
Subject: [PATCH 1/3] dt-bindings: memory-controllers: mediatek,smi-larb:
 add mt6797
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
Message-Id: <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=974;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=3EmKZic9dvhjqyZDaP6rNxdOHlg9BJCI3fFwV5DGWhQ=;
 b=Q/iForSTgwTzxemUmeB7NrQGGej3mcNsYzNiaZakTQrBIWnUtvakSHUS2Iexm3vyxDoDDw1La
 bqvCMQYGll5AxiNyi3SDYsuZu3uztq15746Z7lnsJw034oE7bvyHxhO
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string for the mt6797 SMI LARB that is compatible with
the mt8167.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml     | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
index 79ef73e52c5d..fbccb1bea277 100644
--- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
@@ -31,6 +31,10 @@ properties:
           - mediatek,mt8192-smi-larb
           - mediatek,mt8195-smi-larb
 
+      - items:
+          - const: mediatek,mt6797-smi-larb
+          - const: mediatek,mt8167-smi-larb
+
       - description: for mt7623
         items:
           - const: mediatek,mt7623-smi-larb

-- 
2.56.1


