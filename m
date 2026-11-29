Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916926;
	b=TI4nr8Fa+oIzXI5M1QNZTuN2vqmpjMZwGt4AwtwujNZSN+kEqmECQTEgcX80ZRTXxzwf
	 ri42DyG7zyoD5dM5mdHUBlz76PdBIxoLdb8FR1YOFElFiEIMIYSLT58QRUQbMzFKqx+Lr
	 ogOIaJ86Jedd/R542ZXTedEym3m3qMmXpg1lQbb43gszG1bOvt0+jnmfVrywk32JDMFNE
	 3kfZQrV4G36s/weE2XMv6PmACfgSxs3mV5zYHnihPghhgCaJVDgz3w2SjwHybMWV4WOIQ
	 ocITc7Wa5E/BzUEoOmmhMG819TN0fyLGa31FlD3ZDxhCnKqCRxAJBoJcNXMchSXIH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
	b=afKNwC62KaQt8Q86InBIWlNcrIJwutqjWBzkGjAhH9jhO1ExVCJPQdEW5ITZY57aCThE
	 65Q9sAFrGAmgW2voo5EFejIm6vWRMLypC0VL7t0849LUBTUdtKhcla2uegTtFJw8K2Gsa
	 FKTWQ1IJ1yd3SvF9IJL/vfS/niAEb/Q5/wQsfTAzZzCQRca4oZfTFWuc0UWZVzw9d+aGY
	 wqJMRzN4QQRRilZZEM+Ok8XXw6TDxCwIAlrSto0ZjSZeHOX4q2jFe30c5wuQfWtlDfuuq
	 M7LPR/WtVuE74gD1tnXxk4PC/0NKWYhKdZvDsrPFlwmwqND9ysomxyVS7B+hLBfd6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A72606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A72606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so8728070eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916926; x=1796521726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=wL8Je2hpVT/+5nRxoKye0E3XEMx8ZILhScWR4z7TyAuWu29Z3/XAaV5SRsipqhLBXN
         UOn7/wegsAykKL+k9ILrkZSONkfu9N+PI3jTfRbzqHVbVXpUvgJTYqH3kZNDUJfWfYvP
         2V2P+kSvAJdGf1lmr2i7MVF0iw5bKKOWWXiuIHsUcbwRVzrlMAG0MSY24UKOP8vN88XE
         MLFbb6vqGxqBb/h2eWhOrI9DFnLprK/o/nSLDRJW/9Y4FGqbjly5ybQ0cEYALziBWCsT
         dlREA46eXU4X2PfavmWxsC0LCx6OdfcjzFdYCC96DT0jPF+Pl1wjNp2kB6qJMeTtfxDL
         S0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916926; x=1796521726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=QHliC5dBPJjWl2BQ+JhiKmWQKBnFozz2fQ6aV2PCmQI2EarCh4tVR4BRdC4hf/6FGC
         D/hBllZaoFZWpSKKViZmZr2hI9BL06Aazv1docRXOHLosD+tymnLLAV9d4XbtSmxHNwc
         1VoDGR0kERkGJaEaFeYnYL80H+bhrC7Rq5X4YBpTpvUbQfNHN4aA1PHluqdCMM12tcHv
         lhd2ovMCXjC3qBltKdyNhAk71rLjmgzkSTQXYGjsZBawL3+bdTjNW6O+Gki4ITFnApHp
         MmEImUy5/FHo/q+QXvp0Dy2wgH4/dJHMkE4Xc/YftTjKoQEHK8KE8X/fJop6OCayzmyH
         vSLQ==
X-Forwarded-Encrypted: i=1; AL+hErFKZJSso9zqe8Jm1E8cp0VONTUELIrzSfU/Qjvn3F9O63F+SjLpB9cITgWOF6LvKylvtgFEZtZqMS1B72M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+046XzVR2R5wP9oFH7J0hEky4LGhbne6h91ijRS6cJoHrKtG/Q
	cVRcStCJ2MZxRnHRkjPNqSejdrV/DoaeeOuGNT2QsszxCmYc8R+8dytr
X-Gm-Gg: AZFdTZeXJUBBFWMo6yHkdA9J6aB5s5cs/elaSkgU/9mEtYtoRO4DGMEFFdQdAvmLC9g
	eUnP7RflxQLuk6DRnuwAc7YMjMjxsndjsAUZYJ0huom7rL49GLx2TE6WVT3kxX1J+A+ZASpp4aO
	6jJeoPrjLgYzRvd0IEGf2akNp5tnnkZIVV0jP1izXBnbdedm0LJSR8SjPM/01JZN1KrlYVLuNTD
	GQCo3u5AdqcpSgFkB/hYQgoPDcTf955Bui6OCnMfymVSjI/UdXQnJdSnZEz5xbmIjpZ4aeVuusv
	BLC9Avhoof5xQLio1XMw8BCwHPpVc1vX1j3tuhXo1MX0rgjNFrefMdUvQEo2Laa0GIY8OTaZ5Xl
	F3wLkw3ZAmeU1lsSrKgGbM+zYLN2iPMVh2oRoyyz+blse7ZOS8GjM8MTyd1B5KzhJ6IR25RQcj8
	Dr3RgDIpZvgWbK0AhyUShI7NbdIbIFQ15cmhvpJiDenKTlYRIODmg0pQYCEQod3ZTzAhrBAXwmI
	gz+nVBUUfvQ3luo+GdWFTX6TUszW6MvxV1IUMwCOlvU1aY/pYoCkhtcBC3jll4mPUGfI6wW8eh8
	yvoh4FpEx2wSXJLJMaWa/IOV92V8HFKBClxEHMDvag==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr19167968eec.1.1795916925739;
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 24/33] dt-bindings: clock: mt8135: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:36 +0900
Message-ID: <20261129014745.3375923-25-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8135-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mt8135-clk.h b/include/dt-bindings/clock/mt8135-clk.h
index dad8365a4da3..0693bd0a56d0 100644
--- a/include/dt-bindings/clock/mt8135-clk.h
+++ b/include/dt-bindings/clock/mt8135-clk.h
@@ -101,7 +101,6 @@
 #define CLK_TOP_CCI_SEL			90
 #define CLK_TOP_APLL_SEL		91
 #define CLK_TOP_HDMIPLL_SEL		92
-#define CLK_TOP_NR_CLK			93
 
 /* APMIXED_SYS */
 
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_LVDSPLL		8
 #define CLK_APMIXED_AUDPLL		9
 #define CLK_APMIXED_VDECPLL		10
-#define CLK_APMIXED_NR_CLK		11
 
 /* INFRA_SYS */
 
@@ -132,7 +130,6 @@
 #define CLK_INFRA_MFG_BUS		11
 #define CLK_INFRA_SMI			12
 #define CLK_INFRA_DBGCLK		13
-#define CLK_INFRA_NR_CLK		14
 
 /* PERI_SYS */
 
@@ -181,6 +178,5 @@
 #define CLK_PERI_UART1_SEL		43
 #define CLK_PERI_UART2_SEL		44
 #define CLK_PERI_UART3_SEL		45
-#define CLK_PERI_NR_CLK			46
 
 #endif /* _DT_BINDINGS_CLK_MT8135_H */
-- 
2.56.0

