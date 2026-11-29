Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916879;
	b=BcbPUJDg5Oh9l1NO2a9kCKkhCZgAcIsr5lfR/fL1Dk1TuJ9gCj82HlR0ttetU3AhkJCx
	 ShqMNIqcEFl3PXmbx1JYLOUYoPaSsiwcFtu80AsM29kkiu6uUDSUn8DrI0lanAhyl77Yr
	 NzzYtTOnIOIM2HGXMuQ6BfdRGfxlxLl6yKLBx+IIO6tbyFdIc7XSzccylPXemO9pBbMWj
	 b4edDoFxIe85Gj6pxB/t3sKukU3ajmswJESKgsTHjDs2KKoy4TLtwJMMgDQQHydfB8caH
	 ElYFmVag4X7eeymNb0jPjAapCFDiu48OTbuH62VTNHfGkWJrIKYCGXaapE8Elvjmftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
	b=0M18Z4BYb66zy48CwtqntNgOZQgDSKUk+JQjGZUCMBNkm3d/eftaSzqdquzUIeled42q
	 y7cDkqQJ12+qtX1cRDqQSRD86Qxcpx8BTH7ipOcx7+JZBpH47YN3PNWd/IGzj4tCgx59f
	 nh3OGvUcE/Em0Onsy+dk7yuCk9JPpq9imc2vbOcKC/9Fh2RaLLcvnEJIuIOHcd177Tx2p
	 gQfHzZDtNPkTnR06ybehFV9YE0BcE2/hOG6diO4HUeBoBBunHl4/riw/shzVqUBt3vphs
	 2FOJzQSdX2itwL9C5bKe5OJbryOqtd7kIfasrugxMM1D+F97PFg3ipyY/6ac5PIx3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712BA606A332
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712BA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3717c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916878; x=1796521678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=T1emPG2vU7Ec+05njdIz0fe/H1zD72Hq66yCJAMByNwLwXpPpPOrR+1nwlUDUuemn9
         JZVtvC42rOad2F6mFsr7srxGJuaEu1EypAZatlVWeAYjBjaPnhiMOCfnNkbnMHBBfuM+
         mJFzjT8q6PsAbjOS9pFFEL35N8BUF6pP5F9zgus9FJrTPHbaodfZsb8iwPUzokkOUrI5
         F2aAqQmkQtRztQKMBHtJb9k7r9n8AuGYB9qjetgzPpljWJSF/JN6W/0dwnsNpc62LKPg
         tf1tSmx9Bp0PWbQA9+N5RjXYc6rLTTxm0rOHAuLgvGt55r/Jc+6+DAC+LKMQdVAYTaIE
         XQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916878; x=1796521678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=WO+m6GN5FEbo+GEqjsdMSIYF5pYD1Bx4sl5qkD3FO4Trni+7BBov4a+BwWlreNzFs7
         m2uhBg2gpJKbf+PF2hT4CWa10FZqR72u5v8ut+V7ypFfC1+OX4LwPone94mpJZO/2/Z/
         BrXaFAQwAT04paUJTI6WugTL/pEIEqfIkXo59BTpXmsLeXlVwuYfpJJM2Jhh+AsTgGGd
         C2MNRrrHx8S8R2vTMy/NqnYiI8vLitaldP50Y+8jgRIb3ked+YRVu+H7YY5+8iFMHB8K
         +/AvddINe+AMkGrtYUiUvV6Dw7Kdp8Bcq2FYTCL1oTxRMBNzpN39c1NmHKOf8GY3/FN3
         qjcg==
X-Forwarded-Encrypted: i=1; AL+hErF84nBhrCHoOIBJnOkZBtPQfJdW+foYqbRtG9PCg5mGpGHYbVRqq9PXexIXXky7aMpcov62/RedWirZUOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CfLn3O//Z7/4IKey5M110FjCmh/VPHKVep5IJz2nBqCgDyCLW
	o19cVXHKOzqYsiZlKbwlqX+3H9aM9TJFmK/300YZwFWXlgYKmWvn5Z/y
X-Gm-Gg: AZFdTZebDGfYpoDTEkjs6vlc825aGvmEINYUb6/lhl4G1j1sR6FyiW46RN0QPAOvVGB
	eDCZY9Q64UkYZnW04RXaLsWr4iPXlbPqZWq5UfX6PhCrzENJ2M1oJaN+hrc4sDujMhYwVeMr7xA
	O0hGXA8Pur+rheXbuq0xfG8NBMewJITb+wiH9d6fkP/DPi8D71u+yxWT+UGfLJBgZCy3XWJajaW
	48k+l7BSvYQHeG8cxbyx1AQUE5oQl4+3/Kkat53S0boXz0ISSSeVqJOdmK51C58ztPm5z0ehTUZ
	tGn2fpAwOdIyOc/BzMH7s9OzmEwiDJYeDwpy8qYJvpFFWrDXaLPoPTAZx96b8kbQ1A7/cPRcQUT
	36rHpWT3TyRtBrqCOEDAhNIXQ/bxs8Cj3C7tx8xOz1GWiaLF4c2GszPQOYSgCVgMhdycN/k6FwO
	B6Nkfs2RsFs3nXjTo1v9SLFnhOGh+fab4C8y7BH9dq7VSPFjZwupnM414yh5H1sJiogLPhOnqC2
	4dqexecpz5YEMbfYjAFX7pPkweB90A0D3qrk4tRuZwbJmZRS5P22gCZ3fwuGTe+8aIhS6CkPQj4
	Sp11hGc+izrz2yY57OaYTKUYp8IYuC33gU+PZGP1ZA==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr26975009eec.25.1795916878537;
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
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
Subject: [PATCH linux-next 07/33] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Sun, 29 Nov 2026 10:47:19 +0900
Message-ID: <20261129014745.3375923-8-akkun11.open@gmail.com>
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.0

