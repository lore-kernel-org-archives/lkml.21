Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997525;
	b=COzN4kHKKUCYwuuC9hK8YZPWUPlKAM/NqKMYlNeMi6c1mZnPEAlWik5LftjZEniva1M/
	 XQRUWLG4+jMVU9na045REL50KEZjrC9fE2WOmPH1AEZgwnpt8BGLHP5TyFFLXJ0ekEKLB
	 6MMFJrVxmBGUJlmu9GiSPWG2UNgyYEMDEO/XVd99mh9pctfUBM02k5ktZjt63whHzG/2M
	 cC1F9cI5iA9ejS6YEyl3pyZDw+VU7jQChC5juEyzWlh7/wbD+yjdSWT1aPKZ/fQLqmmUu
	 cEDQ3Pekf7WrweIe13InwxWx2qEikWIiX0/1Tvbw2SRN2IYO36Mept2KJg2gbEsehKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
	b=U2c4ZooO54dMrJZuNxIdB713iXPO9LAHS1VY6LiJJJwa6o7B24XLgfbTN6QMQ52XHlG+
	 8aDVXBbwQHh/3WFmVSAsM7xMrhMtf/79s0px/gyiNUYaFevOKS0+aETynZlP3LayE7xZw
	 t5Gy3WzhvAN3p6sb1IWG2fW3FTU2VdUCGFD5OWxQZ+1iw59cOt5AV/kY57G/56lPxR1gy
	 CxNWDoJ1dEY/GqKzWWXXWnUH2jgXV9s3QmUV/df72dMmc11rvj3A7tBX6OmEztWRDSel+
	 PWZ8SfRiy0JVzhx/bMh2HmEsH4qUVoSdUrY2Zub3TgScAFUApW9voO2BmSY58uEo1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SuAuoR5/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C17606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuAuoR5/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9534945e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997523; x=1797602323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=SuAuoR5/XuB3NtNi74Iq8q6q2YB2tVLlg28+2A7IxChDYAjaMADZwu06OlspjtM3eC
         QCM90JrMVcjNmt4DXgoABb82bNV35SIIxtuQ0kgSUgjOV2lrr8n3urluWnLaQeiuYj5O
         Td5/QgNxrtfoEJ3gq7EFT26Kr/7B6kwdtN/ICKK3j0umrCHbLBDoN5pS1oBM4/zbnf4r
         CJW7ZwCNDBRRqbnKTFJ5WQ+pMtlzAk/KIjf4CNTkOUtzuzVQGNuski4Qu3oQ6qHia3Au
         bZ4gaI5V+LRKlexjH5VzOgS/bukpStepZj6AXnI/h8MC9VH1RRbHG8vEzpjwgSSxJYoZ
         x5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997523; x=1797602323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=aq+qKbecK9vxzL05UUCUMueu7Jl58peOqOASoLPFyKg4D38KguEsVMf8gZNyY4nHrF
         WI2y++VbWcd5NPhN7x48N+cJ5O0tvEydv6OPsgPiT4W/iA+bj9BsnAwVY/93BQhr2wm9
         qDqK1lR60uMm9DLITNsfZ26g/7YSTWOoVNt1nlvfpYX+0ITh9jACF45VoB7hYFgwU39F
         vOtx04ZyX2XJYS2F/xSdfn4AkM6tewAwJ06BZfBkcNe6ylrfH7E0ufwJaJjeHE62GSK2
         McNHec61hgT6h5BpykXKewgefVNKd0wFS/q8Rij/+ghkG+EpdOf2DsEA+M/s28FN/78E
         nQdg==
X-Forwarded-Encrypted: i=1; AL+hErGpWp+3sgdN/FqTHr1dCeA5OvUJDcq9dgQvd9ieyBXnciIXqCnZM62eQAL25wLiJ/znsCTLS13+xVlxuFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z83JyPdfv0EZTWPGhcER1DZgZr802rlIq2jl6e2uFnKQY9dOsqU
	ZqDuFeW1lZX6gqp4k8Td56TvV7k26YavFTU5vAcyJT9i7GrdujjqtWvq
X-Gm-Gg: AZFdTZf3bjuxCmRBTccE0F14ZsmjpRur0No9zBfntd+09c1niS8YUw2w7RdSVjLozlV
	StL9oOZBHwyCEy4ZBst5AkCAJsusmSUVtE6m/sCzV3j9jfykeoDjprctDDX08sCpRs1m43nk9wz
	GVoSTricJ/Rx+gfI7Y+qdzR0iHsXRXl3wrYqL7rZItfXEevdLLEiwbP4djRJGyVHq+jyaoWC/dG
	hNTvj5sitt8b81rjTCI5CdjNoWvpaayOOzKN0jcBnbuJE+zh/muukHQu3nNTNNuJ7qzGG/agK0m
	hnyNeyy+OR3f2q1HxlDhe+83UDMwwLfywvA+fzqAgMOWzEfRrLbLvYgDh/TbYuP2iv43vjTwCVU
	6Y3KbDk1D2hy6+VVyP/9bswwE64SQEBK1XxzmJY60dRcpb8aRUv0Hr09YdW2xW4lije3/OOjmLx
	VIYc7YK7IG+UlInhiAYFyeLgEnOpSSZgF6HRYG55jhD1llYAxGVtdYFWGyMWqV84efzClJNuHSj
	9JRS4SmPYo5u7uPDceinOMtsUOEwbpMZJY4ggCjEx6jrYQ8rO2kgF/WYKuT2BcOTE6GM3dZ6KLJ
	aAdizWuT63xC0TTjgnl41vy3vaeVVgwJkLb0hnXMKmYNHwoAOiw=
X-Received: by 2002:a05:600c:6d05:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc27b5187bmr34999675e9.33.1796997522620;
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
Date: Fri, 11 Dec 2026 14:58:29 +0100
Message-ID: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The CPU PLL has a single output, so #clock-cells should be 0.

The driver registers the output with of_clk_hw_simple_get(), which
ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
dtsi"), and its consumers reference it as <&cpupll>. Only the binding
says 1, so dtbs_check warns on every MStar Armv7 board.

Changing the value breaks the binding but not any user of it:
- every in-tree DT already uses 0;
- a DT that followed the binding and used 1 still works, because the
  driver ignores the cell.

Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    v3:
    - Explain why #clock-cells is 0 and what the change breaks
      [Krzysztof Kozlowski]
    - Keep the include that the example needs (dt_binding_check failure)
      [Rob Herring]
    - Add a Fixes: tag, use the "dt-bindings: clock:" subject prefix

 .../devicetree/bindings/clock/mstar,msc313-cpupll.yaml        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
index a9ad7ab5230c0..21f3f9a5ff923 100644
--- a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
+++ b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
@@ -18,7 +18,7 @@ properties:
     const: mstar,msc313-cpupll
 
   "#clock-cells":
-    const: 1
+    const: 0
 
   clocks:
     maxItems: 1
@@ -40,6 +40,6 @@ examples:
     cpupll: cpupll@206400 {
         compatible = "mstar,msc313-cpupll";
         reg = <0x206400 0x200>;
-        #clock-cells = <1>;
+        #clock-cells = <0>;
         clocks = <&mpll MSTAR_MSC313_MPLL_DIV2>;
     };
-- 
2.53.0

