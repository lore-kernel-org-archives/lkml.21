Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155823;
	b=2QPIX9eBCS6Xh9NzsaLqNhNujHIHqb2Ks1WELBjIX86249N7AgBxYhj+cBgxRNivSHlq
	 L4OTBK2NbidoloJ3gCwtcGaK1kZZSL7ZzI90+V4oofJ+aFcq1I79c00R0zIPDzFqRdkXg
	 I91YrDMRJH276MCDXsohPUXtUOh+9xjVtbGw6UJ1JLjcQidMGt3Tm9FkXO8aS25wkC8VN
	 Qb69rYLpnTofeMJO19gHjMEhFvqF342drm47nEmvp65sw1CPoEZrdTbUVzO0Tger4VJW0
	 koEsCUeYzAWk+fdiU0X6qb26JNdOq/jW15PGVa2AOzgbPUCutYF0Buij9lg/cLDePCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
	b=Wka/I5rJH5SSSzyAkxbBV8uPO6OYVQOoS7B7uhAOnn+eo0K3EOEpx4TZDkgU72gIDUMn
	 sjCddgTNhcU6fRa5lLA5WhdeTFuXNN6bQj0L4EQmkmBtSTNwfVNpBgc7MBx95Zt9KMrRK
	 Hz81rg98BEhjhBZvSTFHcdizFbH8VT1H8tq9o4YDQFP9EsveJRaI+Ou/zOteeBLVUYDLX
	 VlV7siGPT/pkhziOMz1fXL2wYv+XE8cyojX3of7xsOHcb7QX1qxar0VvC85BC/x8o9+Wb
	 y+y0X7925s1IBwfzPJ0pXgdFlKT0uA+KJe1M+B0QDH+eRMF9mZrlxXRqIxCTcj1QfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7179606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7179606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50e26763a4so1120135766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=fJkUG0keON3y6pVcj+MCKNmMy9tkosGtXqZ+vaScx1ax4oCFt4kbqrAlQgjhY6W7qp
         il3kKRwBQwtxRV/QHSynIArAr2x0Rx9clcwCJX8uCpRE4PHFx4h7VKdD9X2uTuNa/i+/
         wJPG+rxEZMkptvExM33Bv2pG+kJTYukobg+CJo8AabgJWunraLgalnTkE0XgAEISXQlc
         zbI/QSAKD0yy1L2eVxGZQDesE8sPiG4hJWg9/1ktTz3lpB0IrIAZzkk/4vZLaaIuoIu2
         8s/wBFddz/It4ntEUVfKyY7kmK2bVeVo/0kRi7UGCqtcZG8taWOO54VvpgCyqd0rpzTf
         bTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=FIYaOv9zbeZI4b12mszepDoiOwXR3XtPCYkJBBCMS1lZY3FAbzo7s/kZdNi7KMkhDg
         Q9sCgY2ldT6yk8IH5V+s1rPTVBVupgFl7s8ZUHvowmJHZX1QcrXdvopuXIYN75B0pTTM
         Kp7ijKCuDrbQUy8bvLYZwBYuwFQVfoZ3YhK6eNS9KjpCK035ix7xA/6WlhABT0Ikkqv/
         e+Rv0TGMJijW+/pEHQwb6NzwjzDH046CPnTXfG3dNBAlpulbgHMyZTaEVbGXGJ1pek+T
         9aVWZc/wP9+JhxFawns1zcw6lZ9PYC+p8d746Ef5PrXnWSl0ls5bQsQpAuvVUG8572OW
         1dzQ==
X-Forwarded-Encrypted: i=1; AL+hErHCoCDkElnuEaYaJDxk5WcrcfIxcn2IRuQQLR92Pc+NL/Tsq9GrigBuzEttlaNDswOyo4zEdXRDQSwCrp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G9R7MXNl72fLpuqo9tQvfHhyQ8EOYCGEtKc+7sZi87yESK7ul
	MqqkNePl5bIJxL9DtNBO/UGeNzHYGVG+HCHZnEB+BIEgFWxo2VJbxr3u
X-Gm-Gg: AZFdTZfBnq0cNXK5mSw02TOl4bpjesdunFmbFl6KyPA28TARtvLdagt2+17a7BtzpwF
	QwiPZxyf7F3dW1zm+kwK+/46kzLl+3NDlrrVTE33vmvpOx99tnPYshe2ICHZ/LOnuqZwUpjR1n8
	gBScBAkFx93B0D9Kwa15nAuva4LBEMTEoaUUVuR5bE90pJEI+RaMr5vHGTh/4mAn4swon5hq6xz
	1T6qVVpNjMUrzb8Sxx/rKO6/MQpBDtcl8pmaBkIvuj/DTEW9cYAg/liRne8fkox3agRUd3gc/C5
	9TQqXQ9XvUVSEEtzf9v5ulPlQVVS/TTvymGgWp+J/NcurGU9pYcKUVKxud0v6hp5SAcCwyI9To6
	BjW3I47mNRnrzMBuAPs7SnGcnCyNxtYxroDSkC1rHDjYP72YZUZbfOJVkJWPRhpo6iP55DMEXsI
	9/Xg/QFqY/m9mhaDryJAbO6L/jNyP698sWeHzWmAsc26onmjP+5uI+XvqdWDkHEbjNEUkGw+4t8
	ELe9ms6OFJg4I38TyAhbM5dlXohCCWPnJE8osin3BhwD7rl2A0md+qi/dqyoEfBdGmgCTJzMY3S
	BLnblxrjgpwjSHP/MVx32vmREyb+d9vsk/Gr/hbXsRljmscRKa5lLk57REUnQbIn
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
 for MT6895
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
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0

