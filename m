Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916924;
	b=mqLbhoaqdldjtWX81X/JWt45tneiYPqDc7JWp4w8zjJX1zA/Fx5rBOI6AIiWpPR+wQE+
	 PlzOFPk6GJXFyWrrUdPxlfCeMlm4285QgSsSHbNQBprD3egvRAXCYnqBK5l1gBG7esFs6
	 6+xSSYniKgDwkuBC81KAJ5YIpSoWtcF7a+ExEjp9lxw8jnxHIc+HLiuPiZFoA9HjsoYwV
	 elxV5oqrJBP9MJOD3UnTJ1bbqfexgnDc+2ZOCThZNGHY85tn+sZhDy8Gk7vkGlZUyv02j
	 YUCIDiE+Lpa/eHt8XhwhFlhJd9wUX5ifx4oOWw4hGY+myAuPnqta4Wy4BVtlcR8xsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
	b=lx9+zS02bwEjsjrk9w39WaIwdGnVSQmKNBT/0qS82278nzxGZOp48jGF7ktqkf60bUPi
	 8Q3YulQblMnbBDMwjuenqbYhZ4xLw1nHUBr+AIvfmockkOCireVwWHYRlRyA9Zx/m1od7
	 +8I9BMcKvp9dUH20tjlgYtn1Q3g8GX9ogdo0uESSnx1/fxZxNq0Fe9kUmjvacMy/sh5Ml
	 4szemyiYAi+IEjrkefAOU8emw+LULhioPLORiffMA9IOgkY5HjR4kt6VylwcvHmRisNi9
	 cL5Im6RajM/WtTR7Qq4nS9+aC2oyhS6E7PzPCMM+Wx8ZjruZXcbcahgc1gLArV2sSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00076606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00076606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so10914662eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916923; x=1796521723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=E9Fia1LUXKi0lF8MuuRR6nuCsvc2UQ3bXrdQ26TlG3RkPa6win9rNghP2KnorrTASD
         2xcW3hspiQHlUbyex5ZOrk7v79j8cLG6Ibebckr6rQEuNAaN9YyyPx4NIBYvyejRr0Za
         fgCvZ9iX+owBUzaYmwG2ls9AD8bBhXPA0qbdBaVy+fGlgX8Q/FldHxqbpw1tW8vMFIC0
         Xg5qRl+r1Glxfus3luF90Oml7JeKQrruDkkCuN4KEhYA4Lub7mQjYfXsvmYTy8fuCuBL
         3vZm9MM0BebMNq/Xq2kDfy3xAGWveWayM68IpEVIpxs8dfEHMQqj6oWSf7WZvxW18UJC
         Qwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916923; x=1796521723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=iicyVII0VsVbi/zUMp/22Hw7YeyMjZRgToPTJpD9mfecpXjm2940SimtIvYwVTI6d9
         grg12on5u27f6UoEk0AnWuA7ujCe3EmjDK2CDlYUorqtDuoQs1bxuMBU+ANysekC9mAo
         tRmxJ2VMToBfksO59brDaXRsfvadIMv68ACFinV/xNucapwCZdBNNsZOa0j1h9FSZI60
         yGzTa2zYcBY9+loatF7dYd0ufpukQ/XAN69ozHpXOLayK03REW2SMaF9R0Np2f/5/IsR
         CqxuD+YlgviyeC+VMHmWx99LdgNWI3vvuBfXku3DPWbNTFLlelslOvtcloyHK+JjFzT4
         Jiag==
X-Forwarded-Encrypted: i=1; AL+hErEz39JANAbEcAsBurGW72/JFBP0ksejHxCIl+qRsbDyDRAybtJLUlcup6uJTb9ZEmbH0riF+VeyK3zCRYs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YjyLntXrzEq5qMK2phb3PjVkJhn1UtwGzOfthi0RitVfh+fzo
	8ti3lP4Pd6l5meuOChtCRPBzn+fPQS7o5DHLf9dq8J4gcXQvDEVqH5jV
X-Gm-Gg: AZFdTZd87mV3GUl6j7Fb2Rp5kjSL0UivkTfRctfxy+F8zU1QUSiqWafT0E5S94dbVhy
	jtvLad+JKNzgwVDkA64ECXkIrIGlaKWpPXJ9bs1OXOtyd4iMAHmbDYlQnr0TJz3a3iEoLjvy2K5
	ELeEVrwFt74whERtAtMtKdQsIKKo755HKB0FnMs5TYfvJuiW3aWBHqUKc+XetdPqLZpVppDEs0N
	iaMTwntbN1h+07KL7WZcS3X0jE83SpRp/iYfialgWQNhHh5RYq8onJN1FKPS4xI+fJBl0dCF70l
	NwBXOdtb8VbW0vVCaEgi5jqlDrn1SyCRk1aMPnzSriX+gRKrSZGsVq6U7UmOMvZzOMDqVnrB8kW
	83EYr/LySqiOzdsoI3yVr601aOMIPpMjN0xdIAcd+Zj5MiWDnEmxMINVQKu/Ffmi4t26KTNe8D0
	cq4EjVwHBrOXcqrRe0PR9dA//ll3DQUrYMggmHkPFBY/TDIcrrXXYSEh8rI7QgRbe6UmuVyn/0c
	ctOBB1K7//lo65Pym5/b+KijA+Q2PhqZlNF3IqcQ+f01glK2V8lHbnGu22BX65CvWddVTXGzpSS
	P34PhnM1UgQLMb+zT7ndp6XzYVm4V5mUGbq+hEpVY4XJiUYlYE2E27AOkqpg9rI=
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288083eec.26.1795916922979;
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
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
Subject: [PATCH linux-next 23/33] dt-bindings: clock: mt7988: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:35 +0900
Message-ID: <20261129014745.3375923-24-akkun11.open@gmail.com>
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
- CLK_ETHDMA_NR_CLK
- CLK_SGMII0_NR_CLK
- CLK_SGMII1_NR_CLK
- CLK_ETHWARP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt7988-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt7988-clk.h b/include/dt-bindings/clock/mediatek,mt7988-clk.h
index 63376e40f14d..5016070a39ba 100644
--- a/include/dt-bindings/clock/mediatek,mt7988-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt7988-clk.h
@@ -252,26 +252,22 @@
 #define CLK_ETHDMA_GP3_EN			6
 #define CLK_ETHDMA_ESW_EN			7
 #define CLK_ETHDMA_CRYPT0_EN			8
-#define CLK_ETHDMA_NR_CLK			9
 
 /* SGMIISYS_0 */
 
 #define CLK_SGM0_TX_EN				0
 #define CLK_SGM0_RX_EN				1
-#define CLK_SGMII0_NR_CLK			2
 
 /* SGMIISYS_1 */
 
 #define CLK_SGM1_TX_EN				0
 #define CLK_SGM1_RX_EN				1
-#define CLK_SGMII1_NR_CLK			2
 
 /* ETHWARP */
 
 #define CLK_ETHWARP_WOCPU2_EN			0
 #define CLK_ETHWARP_WOCPU1_EN			1
 #define CLK_ETHWARP_WOCPU0_EN			2
-#define CLK_ETHWARP_NR_CLK			3
 
 /* XFIPLL */
 #define CLK_XFIPLL_PLL				0
-- 
2.56.0

