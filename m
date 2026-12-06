Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585736;
	b=fQaeu+x5MpYU6ltyMRWaICCeFVQFFDInqo/rCQQXAdHx71jiaxvYO/+F49783lP5o6ur
	 i0EeVSZ7YwpM1aY10IEdLyITERUr2wJz9FWy2BCa3tCyFRDCHtjLA+r0+Vr9mEMiAQUE4
	 XgM3tLPi1WHwm7mWkdaL8V6aN8ZFPVGSuHCnXqKz6GJbbhotxPDv6u1BdzMRan0JZUNec
	 h0Q580c4UdVWWEljGEpg6qPBfEc2HreGOniP4HiZBexqVvOEXlP9C2EtQ3lIe46cypVuA
	 YLoA9QTyWoC1i+Y4JWezB4zpRowpD69XQ6EbYqnZ56O1Rx+nmnizIi0oU91UKEeYA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
	b=Xz9N004jbwdtgGYUZYDLWDuJTxgigxijkUMykPkeXDiwCkhkFjJ1pZqZephV/q7l4nUY
	 WNRqo0/ssSdqdzoW9WSh78nrJ1pl0ksVJoBUr1MF+STaeyl9xGIPAtIqmFAltnn32OsOL
	 MQ81QpmQ8QX3aBvZ5PCdgD3A9ScascYo7+X8/fJXsQbqYme5MuuhyaR2MAlKMwIl7CuO4
	 BhyuApxYD6tV5mL7sNtU+/dQDGi5cLpyIm3oOY1P/yyOtrPgso9gnHpJfffjLvA/3JuGI
	 iU0Q9JuIZWZ5upaDHNX7JUygRgG0bgtwx782r4U5VZpIZJeweTWPxE+RHyDz4LAd88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPQ+Qkna;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0810D606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0810D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPQ+Qkna
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so26716585e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585734; x=1797190534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=dPQ+QknaC563vIy+z3duAI5AEeE/CKDYUyaneCaYAJwfPqG9ItlUdKunFcUwkkcZBv
         1/GBjSqnE21ddfbpqPM5dROywgJW9gvxleJqjF2kRFVbK3aPlrk1Zf2B+TDCvSrQLR+t
         qclrP7fJzKtPhCRjFYGxYYAwb37cO3GNXgUGIKQcGc4fVYAh2w01BoCY+LnUW4dWC7Rk
         nR14Tr/BSb8KRv48bJsgY0qvMnAnrCI5H2Rje6/frnpRQ1xq5qXLGz9scC/cneLcTSh+
         U7QZCPJmquhqQVM5rbp8UPDjHUABZXJUcnM1BpwUh6mGnzwznSkgMOFe5A/K1BHgDl5F
         uO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585734; x=1797190534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=VQKChrvmGCrbQU6ONfi/w2dUgk1R/RUfWmJw1i93913hhVaZKUFZLOl1Qz8SdshXCr
         C94laD206xIGUKRrHFnpoUFHsqHKs2qRsu+qZL76jgSD9P5tNmFmGKzHp3JQyR24UFRu
         L5l6swL32SgbCqdn7/l/nSrNZkrxyKLSm3iL+7wrCrb1dBZzVZxPQCvEyZVoyy+3YJ74
         NVWmBaOc1xk8wutDXq13B08eHunq9+x0s3TcqvEr1f+8Xvo6QH/kAjisnnUsMepepXJw
         RdWuWyHZNenhhUgJmzyAAgwuo/YzXMRQdT71F7E2SN0gLG6dIzzzCL288ou0H9hkTFMh
         xXFw==
X-Forwarded-Encrypted: i=1; AL+hErFSRkecDzy8ZmV+202RsPsRWTxp6f56mbClKdrXujIJFf03qL55PnXIV7mjya+Qnc9Q7mY4TL4xei1RKZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nq1erx8GDPJVQVLPA8ZFCwpmph83ogkueDBcjm5SgDB1IPr78
	rGLT1VbdXpKYjaBjDIpW5UJqDy2qLUQfHeJPMYxydpE/h02NbKdPiZ9B
X-Gm-Gg: AZFdTZfPNAgxkX2XDEXIU2XoD1tjRPbogV80KzNK3cMFrQ/3ddzdalWlUD9RTPHjiJ3
	xaXsnR5UTOvefCpDqmf5Z66YUPtth60AQUD1dvAouOVnLoH34hLNsHtTkoPBfJMlozVGzlgERui
	frWkxwgJ1aNJl42zzg/LfVeyMWxfEb9yiJT/xBfzyUpTc6mD9f0Q9Nz6gz+5MjgO/9Dn+iOHQu7
	TCGRZUyAJB5He3DAFbhUGyvKc0S0f4mjS5qYYk0HAw6yRU0W2nsoFGfXakO9ru5gyqBfm6OJgQB
	UQp+IUN3G9Ik6e3z7o5CQzZ2HdGyoJVxumzWaf2fVH3r6fuX9AQxfvtrtG6j9zx7l4TMvs45fqu
	UHn5w4oYbPk1ZDnvTsdcY0v7PHVTqqVaHsQtDYDeD5FkViel2KkNy4PEWW+LpY4l7d+Zzgw5KWw
	x/9Vkng4jMnWQRmhSe3Vs9FfdZZvKzcHS8v7ZmQ13lFMywhLCexF1rcdSuhctBsC3kt1orIYml3
	DMS2AY+Bb5cfLO9fcLiJ7sXPEjipdUhu9nLqwBJldKJamaLE9NYxUsUFu5PbXig4LTwvZcWE03u
	fB7bu8nyL9rE8MUIkkhMV6/N6A==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr172983005e9.18.1796585734369;
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm18612109f8f.34.2026.12.06.11.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sun,  6 Dec 2026 20:35:25 +0100
Message-ID: <20261206193528.136838-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..793b1949d41f 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
@@ -35,6 +36,9 @@ properties:
   "#size-cells":
     const: 1
 
+  reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml
+
 patternProperties:
   '^timer@[a-f0-9]+$':
     $ref: /schemas/timer/brcm,bcmbca-timer.yaml
-- 
2.56.1

