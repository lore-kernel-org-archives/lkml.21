Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860703;
	b=oAMhw2+SKX7SaNkMHDOUZR4y6aZkKnr7f/nwgdvtb57K802FT87J5EnD9O89enqQKvhr
	 K3xYiNoksIsirUBCma8QFUu8mh6l5afPofo83hNpwiP/QEhYNIlmD6H8TTvpJ84IiRveR
	 Lh0zS6s4tTefE6SuoZwt8v+AlBJzPhoOtNJxi8H7MXppPXaFkUD2S27wCsSb+Y04+uQ0t
	 tm507dtVGvEY4LBlpdu7h5VjtqM+6BS/Vk09BlyB6L+IX8fwL0esnDI6NAFJJhYIcHeiF
	 UDNXNJ1sAmYnAaUw1fDARKJNyg77vHmRlRZ5jHm2xZoOgFtip6LyffesRcb+FkmK6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
	b=DcmIUdqmCLTvhFtyy18TEQwc5krQhAjeFyquSH6IOkVe/L7AcYtDnB7oxPsGDjvYqZaZ
	 XbxjSByePWRe0XJrTtO+Qba9SRhJ9thhHKRjSXBlIE8KIm1uIMJB3niZTV5aVMr7jhnp0
	 F2yYiL2POdR95VoI/cRAxe7VwUbREq+HSlL6Ui+fG3uRp2sJajM14heNPe4os0VeY9gjU
	 Qt0STxd+f02oW828EsDK9DcWvlUwNCoQ0+ZQcb2GCBKLkyXMZl3q68TwFw66ZS7vTTYZH
	 qjPyE/rKz6qoCj2+ngHO4a0/2P5GYt7gox2qERsHvC2VFa/0TtndXFljkP2wP5Su1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755B5606A6A1
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755B5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2785889eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860701; x=1798465501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=LggyO0jLUJ3rStilppuTRKXabnU0M79Edbr/dtc4JkN1UpwZtEgrbSZGy8bqFIPFdf
         /xS6BPq4NOnSyBxOzv7HisDhJPkCFjpIOVOpC2a+77qWmE+Gld8D3o6imO584BNbPsNs
         rTkKvT76BGOGcOYn5Xl/dDK0I+gln10qKwdOzB7ShZ49ggIE2jz/gr0v4hwGRqlKj7k4
         S9e/HYy8UN9szRqYsCXAiQJVCjVTzXePBoAAWJ+/qUOreXnC2qZ9uDx7nJZKkXPZscDI
         1lhtLaP5+bZ8Q0RBRYB7O4tjx25jXRtSrX5XTeA/Z3IUQLE6eOMjOv6bFTW6chUujP0w
         BOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860701; x=1798465501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=h4DpX/WZORZl5lNIFmqFkeydhEEUJSvUnfxAvW3IuIF5eGmlB0WdmyfLg0+qNgYbG+
         ectOctOOnOSollBALFDgOemJ2dfYI0hgJbFKREXzecmrNA1A26rxQ6/gwjyQGfWVu7AE
         9U3+2qUEj2yd9McPhYRA0hRUEOy+kwB/4y+wxn/iqObyLf8TII65tkWRd0WmGSXj75wa
         P8bTQzUl8S52aMJZC8WfaHBBLXMoSVOm+Z0TcY3IjR48NX7JSBjPt3HJtt6s8EjDph2d
         YNhnOzqt0GM4t0dpVYdfbU7ZQDdwu4TcESJSASnSEqF7W8np5ekWaYpeRW9R97zPIRx2
         EcZQ==
X-Forwarded-Encrypted: i=1; AL+hErGGkY3lkAxXm3qwSq0fFmblJr/nYvXXQx4sVFJA/Jo0PqXPud8UZjfT3oIlEtAr4k9fBPCIyu4sVNpr2gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjyTIUAp81Fyhojyuy5nErQeJueg4EzxoS43irKVHYJoDJpvc/
	PEWBIaimqQb0BwXVdtsdFz1uojRv7Q+BKNdNZFQkt5FN/21JpBgra1Ma
X-Gm-Gg: AZFdTZecqnOcafjuHKpv8YP22Qhb/C+auI8OT4ld9dQ1jS9eDZ6fneJBgKr3HVtYNOd
	9uTlnh/bpflfbJiqKso3XnN+I1jgysbUBqlh/8lrEyZ9zDHSIqrvkkBkQoICvl8zE4/EsvyJVT2
	1spHaFn5P/mqYSQQHATi9oVBGWmOqRVe7B6JTzzJDSqzqqR3Wzj1FswUedS3mFzgt/SNtLzZn5Y
	hqPjCruDB9EhgrCtyg1m1bXtGsIHEQ6sd9EwCaJHF4OmUQpV3pZaCSDkwiqe8Ubytciz8IZvfb1
	zQHpPZNfBegqwdWYvXlvu6cXmfuotfsFiqiQAvUn0EYQUUcxm3eukTSJys8c5VKnul9IBs+fPgL
	hqbMZTrIlWVvt2mzDFej4z2uWmcPu/peb05a5XIj9DpdqKZyNi0zsHJZsxJxHJH+BoGxhxwTuFz
	+HpnaFQfiSeuQ68GJEYaiLMBL3uUxpMvPngXKIIpfBsG3RcIDkFauB5pxnNCiLHnupCcql9qdwi
	IV6nXqmBWa3fMPLVl1fq51u+FkN7SRq6X4FDIycHzF6cXBb8TH9l0eRdMKEs97avjpQgKGYgyxc
	D6rzvtgZhhEbqASnwu7RJns2u1QHazbLtS5tkKZval4XyDeSo/9B03Hj6G48V9aWQBVaZSXKiKL
	FPQA4HXjj
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr11310872eec.31.1797860701282;
        Mon, 21 Dec 2026 05:45:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 10/18] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Mon, 21 Dec 2026 22:43:54 +0900
Message-ID: <20261221134402.3672780-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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
2.56.1

