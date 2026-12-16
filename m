Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403052;
	b=NlfDGJ20FplYuUfU/8F303F4DfD/dH7rP16KT0oZYCCpZdD0Q6YiSQdDSaBxI7u+/Xdr
	 AryYNSKqWZYlaFqFcdSz3EFSSgRFdUcd3OtpQm+zyjuBswQjspk567kioPSAc9RWQuxkd
	 CFSr4zIvFBAUcrIow0LCN1rhiygxReziO+vOQMi5quhO+KyfsYGgTEwl6X45aj+iihf/A
	 tFzb9LWrFNvAV87gPlswgDd2uKELcBcgIsl3WEgZ8zKmo9KO7PfTcJ4XJ48OT37Vq4OL6
	 aMendhXDO5sNbbRpFpgC9vYs5CInY3jJzvIJ5GOErcPr88jIUH1PlOekZqXQ0S/AK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
	b=Lthfq2OYNmYKHSK/E0ayPZUr+RadDiUvr9rlwXud59WuSSSIEXfO5e0FCdvtbVYxppy6
	 Tazgf35mqUC3DTr+aLYFLm8vE75mOobLS6J+8T+YOdaLEiatySjHB5wq4nMmdPP0ajP5A
	 y3knoUtem+BHZK2S1A+CDzDSJZ4IQxWAVYqUj8HCjQ3ov8sW8mWJkF6pu9h6jzoWAdO/N
	 aMlOutQUVVL3hO0jWyzvFX/FoxlA15vaL62KoKNoAlG5MV0GZGzUYHHT2gPOUibRg79+7
	 Q66ZEkpPfJTBzA/wnrKlBI5yYT94lIUNNFVBmKqrooha2tkeRlDClocWyksKjKKryNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ED5606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20ED5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so8894825e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403049; x=1798007849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=wcVxE0tK9TKPr//ROveeKoOa/M5TfGfSa9LX317QXIlev2X+n8tm9TftIzbicgwuSd
         EGyHkOQwPbqBer1z0lZrS1uThitYoxrHSr2l0wVZppyKWPu43FRl0JCRE/ar5mek8WEI
         7sMkW1rb/Zd1COCJOH/BPoW+ziX68ZybenDp88Qc/C/ZRB7o00wq1H7pKBZrcc385dxh
         aLNOf1TGySZ/P33hyLel9A0cs2OfaMk07XHC+xIdl1fQau0YHsghblKPZylYI4o/7jI5
         RYRir/X2BKIm5zQFzCevSwvZCDdMLlbNKOgbXZWTXKdK0UZlJQ+3Avw3wZCzZvNF43+c
         YxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403049; x=1798007849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=DnOP4gMgch01hVAAJLKB+jWJVVDaTPD0fHFU8PFSEls9p5X0/f0wdVjuqpLhoLRZhG
         W3kW6IiaJXcsWpEH7CXiz0iGLmyjxDSCWz9S7J3YwfgpLzyQ8SWmQKty/3KQvFddg9oG
         BMsqEwJO+kdj2qOiRa5i6lzNk57fkmOdP8CRulAx9scVn1s28FMiDyzwxQt4WFVTBLZY
         NGfIvx/h0JI47hsVEFW16SLOdl653BPjouTt6awrK0E4IERMuN9BN9f2YP7sx8NqGUC9
         J7XzSLbTMn9TF2mUukT7pEldClWOelYlnhBKT0jQ9Q6VlfbTDynLY6t/v4wWFkV0IMeq
         /B6g==
X-Forwarded-Encrypted: i=1; AL+hErGX6VGpZ0krpIeRDjI00hLeR8ZlQwXzJ1i9ijeYEcspDEhm29c5ey82MgPj5kAHeb4+79sXl4NgZHy/DRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG141EnzjF+TxMh4L5JhZEnja2uMF1C1XH/tGnfbrK/Nf0eMCx7
	sK1hMO8q/NJJCdqtpchG9vPo79ST53OE2pYMtvDI6VbzjkOoCmMDg/Fv
X-Gm-Gg: AZFdTZdoTwfi5JVVZ8uSpXaDQ+dRRcht88qo/wyfFgoqv2WQMYmiozJbRBLRDgCtNOJ
	5218jL+rBDI2Rwzn0bD1PrwxhHPrdIQlQYR7eJqXZk9dVyysdM5WJa6gUPdDoyP/L137kxqcZTP
	BaeeSG9EqPWPerC9BfqIl2LlC03/2B8JAO/newNrY2aUmg/fulrADlBYYyqr6mrCaR67ipE4n1g
	XAMOzLRt3oiHDHspoOJaHmpLqWY7IA/GMT49lfvG6uA7ONj7LTa5dV2D6iNdXzKaNcoQoOcFUyw
	OYmkVZ4xZYRVtSY8+Xno1NMh6+B1CSzdsGTkb8RDmbk/+QzL6JRhNK1P1SNzL3/e4Wl1PcBHGK9
	sBzOQFgOgkmo9cFyqFz5Y/gDTOsxDNLnCzu+RTVdNEObkrJszdu+Hk0E13VFKTl2k0oeahpi8iH
	2bAa4RL3WRCOJ9g8W8bBg1Z7jwfMK4wWkV9xsXmJPyiOj8HAU8t13EvGi4Fzj5TeBejxcMqfw7k
	C2FeW5oDs7JdCIfeUVnQM8MFitEzkLaP8MQHJxof93Gj1IYwTtAq6ixMihXDjQjN7V/3o6rCvH7
	o/t1kRjJBcwshvVyIlnBrbblBZTNTLJkOVI1BdxpEcdRxObq+8uI9grC1NeXYE62/frlvcK5Eym
	XGOiCBFssmcNIyvhT44wDz1z0bAhQbT0UB3XIW9LFFQaNmireIf6kquU=
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd92d1e442mr27219575e9.18.1797403049276;
        Tue, 15 Dec 2026 22:37:29 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Wed, 16 Dec 2026 07:37:11 +0100
Message-ID: <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..da47bb58ecfa 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,6 +67,8 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2: true
+
 required:
   - compatible
   - reg
-- 
2.55.0

