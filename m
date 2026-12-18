Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601379;
	b=NMXR7m+RH/80g6dtraLsXSjo1/Z0OExRbhgUk7bVXXfY0Obwb+vpmVWImwS8yxYbT/Cq
	 GLRsKfNRDI82p8ghvZpDYTTJCgIEpOX7/wGaXQquDu9PY3f8v/w6RpZxCStYdO8IvFNkg
	 glkQ+L8+/cXjy3bGGF4vkpFIlL4lRlJpNdPhGHQNw2Q2JmMF9FWirZChBkXOv4GyfgTxG
	 cu+GPZ9NzyI1D1+YlfttV8pDRPAfSA7cZPJUOQWfRxNFsBDtH+4P4lcIJ4vwKHEjkNPs1
	 i1ejv0lkcgs4hTRgMaBIMGFcdvTrepcyM/fEI3K/g5BT6NWxHCpagHxM5rni5lxVDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
	b=2xSOIvY2H/X5zh3hp3Ia9wKyuc0kkLC0BdN0fIIu9BwlS/nTPoaF7/dOldmsQU/oUb7m
	 j8frwuLk/33W6C7R5wmEgLM6pKcVBiICYUYNXsWzLHqELqqnCuzr2C43BJeF/LHa3GAQf
	 cHiX5tDpBdTboM1Y7gEFjX5t2qhjYEFzsCtRgsmBxc2eEu89/m5PCU1/ICw/kR+oAkF5W
	 up/jpksTSwfDIW62f7UkxbYsi0uwIWSWHzu/XxHjaQbv0gTd/0AruyqT0oLq1+OMB83HY
	 VPxDsfqK9nthJKCt7YC0eOyg7elqI5IMYDd0oZcwLWa+BkhQdtm7oFEZTpx7EbIrnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DECF606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DECF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18228805e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601378; x=1798206178; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=Lt5F6g+5R1IKBVDmnppDKb+t2reOsF16O616C3945dh1scJv9qW8apKOFsxBKFlsjB
         dIodhUtLgyGpj4AqGfRVbglF3eemtWqrW4IZuPxT0OXzvNwlzPQUTcrbkdAbSw1Q3S7b
         FSvUtzcO4WuMr3KMbHa495dF9P48cuOIWhhtvdnKjFXnBdALy+oTIvN6U2CH7kRYsB22
         XhwhJJnOPHBDAV9Y5791bTN0DQtyRuBRuMd4iQN1HGGsbqXTys+Jfw52dSVpZwvKqVUS
         74it0gri1zWgir8OsCIWanpLVp6dMSnIX85ixfQk3Weh8BOEMK7/jeYPM4PbrzVePYzU
         As+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601378; x=1798206178;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=W5jrAFM/AJ8TDNtivM4EB0f9qNhrIyNRWNdI8IvkRJDtzqY84lQHVPTvPEStzVOZp1
         tRn5qPT0rFnVQFPWyreZzyWqGgIroml4cOzAgJ5HenbVcYXjL0BWpl0JHiE9eRsxzMo+
         uF8RZnGLVjhcPSBxIrkeoT9qGE0sIBhEYcTXBBUJv3TD6VOiAnqbs8bgsXRACxKNNdhC
         ZzyhZ/94LKUfIIPMmxGeo47m6+No/kVQMtsQWDsuwbp4CnK7kvD/dWAXZsVZH2qUjJca
         MyshhlX01PezTk13g8PhGtucYxj02aCXlzi4rkukz11JW6WIWWS6uxAW4MdgzcUlaFgp
         t2sg==
X-Gm-Message-State: AB4q+uF9xbnwjpO9Th1uxmdiMKbssbQDzyQ6m9tz9ldR6JYnnkyGCgFi
	O+rZAqzGgiHa7CNwWHWRaYaMZ65aDf5E4BRbNHYfcOoIneaxO9JK/k21
X-Gm-Gg: AZFdTZdyjpysw6Daq85Itjdv4caNcA1xLTYR9nO9f8SDcbHcpOgiLyGTiabxPGXAhSC
	sOat0GJN1co/Ou6DPoQH/2b80uLtRftAix9VnfKNjbwHTGv40hqSmA/I3W9D/C0KQn+CoA6S06Q
	azi70VnUWy4hG7AoCHXQAPjtKQv9/my+qqoKUdf4PqO00nT507mbnsSJq9FTqgXDQVyh0ZDc5Jp
	FF/Tvsgr9+FIwfPXmZsXI8tDS8a70nqSYp6JFvCz40doObN5zJmjwPXwNLh7PfKlGhO9ir2VBeD
	nrwSiLlzP+Hkj7QM/4U6ejC4iIZ/nCV/XTPg4Hf1ouWIvJ5SoPdhQVh/IFp26HpGnJ0jKy7fgrJ
	4mRsM3JA+IHhwYHW1K+8LPqPUcu8DRWpgShiZOr+Kxc2KdxQLeGNuelYkcqrAkS5x7C3RaHWHkL
	Fm1bOBlHAJHvIV38h6awc54ydXDcfbxoSIu0co27x1H4WQ4peS6zDoMHyq0Bd+R3Pz7k6VkjX2f
	PnFPf1kbQrQHTObpGqY+585nPWKtQLPSWvgUlrGCd6w61tTMHfr/yirrfNFnzS5HceX2ZXs3yVf
	WW9lQo80O26ynSbwVrItEjB4TWjowwTQzzVoDnehnZdV/DbM2mRvr4Aang9625lG1DRVLDt8RIQ
	hLe7wPICskf4=
X-Received: by 2002:a05:600c:474a:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bda5f73518mr36869435e9.33.1797601377978;
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm350790605e9.15.2026.12.18.05.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 13:42:49 +0000
Subject: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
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
Message-Id: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAFg4JWsC/4WNwQ6CMBAFf4X0bEm7QqWe/A9DSKELbKItaQnRE
 P7dwtGDHuclb2ZlEQNhZNdsZQEXiuRdAjhlrBuNG5CTTcxAgJIgSj6Da/aPeTQtOUtuiFxpaFU
 PpiwqwdJzCtjT67De68QjxdmH9xFZ5L7+9i2SCy50pc5SG6NNcWunPKDDaGLe+efe+C+4WF1JK
 G2HAr4F9bZtH12hTAH8AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601377; l=2354;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=iEOJgMRV66l3skJr5ayFlrtxeQo2nQ0C9Xg04u/FyI4=;
 b=RvO/xXsf2pwQ4+gzSc55JQUlmp0o4b8Y19NgBCxT2/j57F/rBA0slstQ3h8j6kG5+GFqN9BhO
 2WdrbPXxd7eAT13fv55rKzb3Jk2TTGB8W3siqwQdD0UJEfyqXwtQ8qy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
source mux has an external clock input. Hence use the RZ/T2H compatible
(renesas,r9a09g077-rsci) as a fallback.

While at it, drop the redundant "# RZ/T2H" comment on the fallback
compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is CPG mux lacks an external
clock input for the serial clk(PCLKSCIn), this difference can be
handled by cpg driver. Hence use RZ/T2H compatible as fallback.
---
Changes in v2:
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver and dropped the
  patch#2
- Dropped Ack from Rob for binding patch as there are changes.
- Link to v1: https://lore.kernel.org/r/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com
---
v2
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver.
- Dropped Ack from Rob as there are changes.
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..b5a13700d5ad 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -25,8 +25,10 @@ properties:
           - const: renesas,r9a09g047-rsci
 
       - items:
-          - const: renesas,r9a09g087-rsci # RZ/N2H
-          - const: renesas,r9a09g077-rsci # RZ/T2H
+          - enum:
+              - renesas,r9a07g076-rsci # RZ/T2N
+              - renesas,r9a09g087-rsci # RZ/N2H
+          - const: renesas,r9a09g077-rsci
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

