Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916921;
	b=tIHHCQFmz3UfnGV3JlouanMcpaPi/7lcBLbkUDlkOkQ/goT+tAtdeXNuWa5EWDbpvluO
	 yI7jIJVKJ1lQKdXde+CU4aO3fgWDeunMxK9bBbp/gEdz64DWhl0LA+hKe3HdK97TiuU1r
	 SFoY7wMiep+l09PXi9xogYkaLMk1TypbZ8wGl7Swy7XzhVeaMbsAVgkPnDIoxxsrr2XYG
	 dkzsWfe5y4adg/odaywp3wuYlh+BBQcHhrkdAhoWOD709v/HthDtKt+upp4fNBvUD8WTr
	 4kieIehjCz75Jbui8q7utRiYqfOV+BwcS5kiDmx6ERyIUvy63akMsN8/XaeYrU9wmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
	b=f6Gm2O8OSwtHUUVHqYRSpiPqgOqUTB6mLgo/Q1Kwk6g0sFkO2jN5ws4fQpIxE0zhJ7Za
	 5NDhV4nTETMvS8kttSYuUmSWnRldKxovY1GgDKOHCnWnjkYlOJ2gdMfxGEukvy9uQPor3
	 29F17M3prElobmV5D7Sb3QVjy0LYuoMUnC8Yw8I6mC4qLdNOcGbIhfa+U+LmACFmmxBFo
	 0b6Yb9TA170Ocv77pDKjPxVowvx11TBQxEqNikz96l7yg1XmljWoR4Y2EWSZ+N7qd4c9A
	 hkfgaV7C8U96SQ1nesnnjmHXU5oKGMh1RtUB43XAhtBuGPunDflRepykT541tXKpohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC9F606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC9F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=et7ha0sc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso910094eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916920; x=1796521720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=et7ha0scJvFTsJjd6tGSoUWMVxXY+LFPhSDN/Hn7CEkXtmI9Z2Wo/LaEoA5d4x0cts
         YiYzyRj2RNXONdMNOOxZVY/MhUXL09RNVsJlyhUwfkoAh5uycOi8rP9Y8Ns7oZM5E1sB
         XL5OCQwy0EhbgBMI6FFQUN4mw/rKwePUaO9WIaaFwC8COPQzzOPM9xudSNIx2D/1fofK
         NZDgGXEBEeRtVIqBAGl65X2IF6SuOyF1ZYsJwCo/sS2Z7na1Myi44NHBCUAJghaLOhUo
         V3gGbPfndW3CCwi5kmOGEJTpdmWa6x6XCWmPzXzfzCpiJW797NcaTJQ89d5SqlUORF3w
         uFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916920; x=1796521720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=DGw3TK+lXYnMt+eQzMtv7bKGUejC7m3Uea1upQIoHko6qVtD5VzFb9bmpEkq3NQFuz
         iuVmZ0irn27Nv16VyyJBUvRY9VX4KqV5gXYeneiOhsEGFcn8KhF8nF3/1iKhOV2ZnMB9
         P4UFAv9jlFPKEdbD7ClmTnAHgKgqEwYd0HMmYY2ovW4Wmx0WDd6xnobTPH3yhB91DADj
         botRsLbXzqd/sDemUJd/U9rVx8qytdWbawjpE4CjvwQF4wgurjUmsBqZoCsVyNSNwEBH
         b6WxFEgXsLTCM0/+FV4ljIMJ6qpoXkkMrMjuUumSDKeZd/VEH/a8QqMZy23Qg/0qB82E
         xYFg==
X-Forwarded-Encrypted: i=1; AL+hErHlFi7ZRRYneWueGkQWiokpC3/IPaqTZRU6gk4tuv1KrRt+sZkLGZ759zsMlOvgm+s5SmhpeDFmubGsP84=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fvOlbg/em5m7aPmiJ7fBSSWPE9QUARfMKDtxgvYyUH/Dzvqx4
	IJrThzYxdY/hR/gZ+hnh5dSOXDjNseKlvN78a0khv9/Wfuw7xI9bY/bt
X-Gm-Gg: AZFdTZcKSiQKwLgsCdQj00uB9kDrmWHLyGVwO9T0yMzkqJ27RAKIHrvNRzPMOeg/uyx
	4VI2m2EWV451/ppBzxv7dYXiFQMyqh9LmWBAK9WwH45vbJRmqd/quDlL6GsBGMNz2IZEieKlBtT
	tKaUq9jWlz2csD9r8mQvuehaUsJCZ2s6TULoJyHKVhir/6OgaDUDv/GrmaJ2DN8De8Jl7IatV2E
	giXsjz7FwmAAoJgwvNoCY2C3rpRo7YsxUNEWBxT/2jsMmfp1DiVoFOvwEUthTbU4wNqWDNA2rCE
	gs5z9jtI4wM3vra8hxvnRYNz0gDPhVfeiHsTtDriiMUukh6dXTsNlInnJjezdXakz5lY1xKS/5q
	o+0DMbIleBgbTB0tGWvgVc2f/M/iPim+Di4wYgDvKno2Xt5xwFrC3PLL3QJo0vV/cNKMgEW74Ek
	nC8wYXv2X9bFzqlS0kEiTva46hJmgrZha0Fosip37hTPDaQMtQksKpEhrYWOJU8Amy6SIwlo5BD
	vp1rscQKsNmOhjN5iy+Jh281nSIQM9iIgXa/bR12r1ScONbe08p8N7QqUES0QYpZ4XKOZJn+Yso
	JbN4VST3fLUIrErRVUKoO9QIKmlNPtGbN7bUaB6T1A==
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr32202146eec.3.1795916920186;
        Sat, 28 Nov 2026 17:48:40 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:39 -0800 (PST)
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
Subject: [PATCH linux-next 22/33] dt-bindings: clock: mt7629: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:34 +0900
Message-ID: <20261129014745.3375923-23-akkun11.open@gmail.com>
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
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7629-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
-- 
2.56.0

