Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489793;
	b=qhHA60Y+qSZSGu4sljP0KuIlvilYFL0JUVGrm2w7hlRMtFIhpxc8DxbEC1+Dbab2fhtj
	 xnMQoRaPUbtf1P0WltdsHrbrdcHf4KqCnrpjJQ5Fj/j9RSjNNENfXrIJOzOxNhbxefKra
	 qoNC5OVgBeDRgOkXrr494leXZkxSLflsxkxYqlrO6lKXabWsA1ssjfBOhmQhOP6w0toWH
	 7kcij4iy0noVxf/hgx0EeopE1slX0HW2FAHTIr84qMJi0CuDWkbxrpP29XivndbnF6gxB
	 ak/AmT3tez+bJxwRu7UlgNwOli28N/gssKrYu6kwf4g9V2E/8m8sDCR9xVAuYDz1Ofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
	b=XVbOPhOoGIaiAC+juBOmawrGuXaXK61qqISYK8OFbzkae6tbhAuhdNsI/B3Q3C9cnON/
	 dUXCGW8SLid+kW1GdH5s+5v5bbpCTOaYAHZM9N1A2euF1CqDJtfYYGd0TxWPfSpLjqNGy
	 98XNHS0m1/KpWCuoohqmokKzZVrIWsHbx+ACnE1Pj7f7gt86aCvEt+M1YHUHYkx+I1Quy
	 SdL8vUZg5BmZd34LrmbQEQj9GTyOS+8hhlcbHryl2Lt9L9pGTacGT6GAlQbpg/q+4btu0
	 +Tgw6qgOmV3wN6TmOxwcAYCvVAyKxilP7E/oYVncFNLir8fEM74QR9aQYkNfDr28cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F1B606A339
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F1B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so11700545e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=huhXqr+IT16ZN8Kh5TkAf8iqKQRyiHTky3Y1UhvC4ZMlyLbkD5QIWKEGhhFYiDKrOx
         Xck4xTBsS8A0ZctX9dXVeh0Bw5TrEEugvQWwAPRegyqlRu4VPCra/JRi4QU3qm6uSygW
         WKtPady19bDtguhAB2oFY6UaoGsJg73jonQ5I0wyGdW+aWZxrp5iips6q3OtM5qjUq55
         jxwcYs0JjiDRgDAv8veVDONImzJSamfG5BDYtqs+hGrblMfrr9aE6hs2KDxhJF55bJMD
         FhUX6iN6QYRMHcIGgkY8rYuUEiyiEvCpOLWY4ylStVtenhvrUbAvfmrY8nEVFbddgqC+
         GB2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489792; x=1797094592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=m8O7CPkkyRf9xTVAF2SsTjpiHqhFPUDIjAnXStwy6p7A/qCJ1ZZdmTfiXcTpe9zuOP
         IFG56nZqFLOVUTFgjNHz+qKfVVjy4E+jyk+fcSLRz1zZ+wGgzJiLpe9eWOOrVc+1j23x
         Dzq76cLAUKFspKrlJXJihaKfAoCiBSepGUMIx3Iqqdhz4lkc78GpIc7xxGjoeJyV5Vck
         ScmxwHKsFdri97pIhRxsUWqCJm5mMHVlAPARBqAiKNV34t2fZNt8GB09pOhNjwQ/EvkT
         Glm2/ALvThE/wEXOmKDPKfdXXSU1Udk4vXTdVGf3eGFA3Int+n64tTrlN/2xP234Fyrm
         Sl0A==
X-Gm-Message-State: APuU4Z+X43DJddKxLRVXAdHjVAJkTp07nKKdhz4NlLjLdniE3fPNUacn
	X5NXe7SrDOLhJ5zBr+zCSMaxKlvYyl2YpJHnZYLyA2ajvIX2Z9Y49bd6
X-Gm-Gg: AZFdTZd4RKQ1grMFzpo6/Jmuq3VD/5gurQDyG18davaWI0aZ6aItwRF80SO9n8niAC5
	J6t7WKaJWpoTwPvWcmoF3RjWZK3hLCzXvP9u6M4tUhOncMj/Ka6kxhsPFEdNFjAatPeSJmj8TQ5
	e+25LRP1C1QC72MOps7s3wez/om3XkVZ310Mf92tXAJQeKyCLp4Otu0L9IM6RfiFyyZ1GpUooxA
	farfU985Y1QdqkCvRpLy2QL4S774hQMDihZx/Dls/HE6RQ75rA6NEQLeg2Qp2K7V7wCWUrTHXVQ
	X2hn6RbzSG/47AIJGCqHLsT5nlQAU436xamidM9wc+tOOrZp2HWPOZ80v5M9/82miT+Mq2VCmpP
	6usT25haZ5fE2ZgqtKEr7+Yt2KROejze5gtkVDez+G/WM8hV3ouFg2MHStdvjCkAUNEhnsLWO7q
	nwKdUBdhoyppVoRtoFa4NanPHnBL/5FaLG1AshBhnwIyy44xyE5lYJb2NCOOo9wFlg2EBItKIjj
	W0zPOS0TKaawCPkoNd+nVIJ9l5ImuiqBC8B1TpgKQw0tjSS1y2AOaNhALtsXtVxBqx2aEcT0sG2
	8bFTdG65GxzW9PFFLMtQL7prYnXim9PtmaWN/rb6o1QHcZmjT9Z8QM8shHjkZeY9/g==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr107945325e9.4.1796489791546;
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:29 +0000
Subject: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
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
Message-Id: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1514;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8G1anHnFTPYyGk4HBRbS4bFP9NeT4Gt5PlaT1EK0K4o=;
 b=9ifsmVs4e4AB7ZPuqGlsOtPkfgHUUzFWZuHSwxoIXAzk/FE4YZiFl+4S6tH+NnLfDFMYLEJUT
 /ZJHbVNNB32BuE4vMlHsptlwU0GXmV+qV3nhH2x29zGvV8Pdge7ZVnD
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that
selects between the PLL1/PLL4 dividers and an external clock input. Since
the clock topology and the resulting clock handling differ from RZ/T2H,
add a separate compatible instead of reusing the RZ/T2H one.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..4fc9a7b0a9e8 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - renesas,r9a07g076-rsci # RZ/T2N
           - renesas,r9a08g046-rsci # RZ/G3L
           - renesas,r9a09g047-rsci # RZ/G3E
           - renesas,r9a09g077-rsci # RZ/T2H
@@ -102,7 +103,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: renesas,r9a09g077-rsci
+            enum:
+              - renesas,r9a07g076-rsci
+              - renesas,r9a09g077-rsci
     then:
       properties:
         interrupts:

-- 
2.43.0

