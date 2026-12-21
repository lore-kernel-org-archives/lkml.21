Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860687;
	b=pJKQZj7kWV27mf6RgEjopFyP5Pl2S2MGbIYxx5Qw0ZhZkxXFKO1FLYSBxgv2X6hmW/bR
	 dQLroyJToUGyw6ao9j2hQJ07sJVug9eODUYcniF3Hqp92jI/5OXMHAFudD0+L53Qvear+
	 CQ/XsfcmEfPRPsiAZy3XfEIVxRVPmgReoVjp2ye/ObSa6zRHIv4+YXL+wRN4a/lJQ7lec
	 +LCEbhI+O0eJnCfuAda4pzRU4g1vuvC9fjPoHXickzyk3grUYnWKFdev1E98VkIu8wxvl
	 0pPktl/vO0sjRtCYstD/T3Pn/DRH6cnO0JU8ZyOo/fjAmB9Hw7IIKH04DoBeRMv3hMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
	b=axbHecdcp6CT2GS8OGW/WrCgOk0TiwtklyfM0EOuOO/9tetFeEmfCJ9vveymljh2CRam
	 NLQALkwf16JtyzJ0o++KD/N0M6n7vq3HRPYKnkdDtOPzMxVFCrpC/756mdmgM/4YWSpi2
	 ZGs0506OiU/aB5FFiw8aFpDHaEYTC91ORZK07RsMpAO7ZDMxssvAtu3Rb5Pj3GhLe6yB8
	 TmPLhebVnemltt890A8AYZ1x9ZkG5MFtlxAfLxWivhSDI6FQ/OQVI7VL/HoUvzbOOUCOp
	 nmP5hehIgLrnLdtVH6TWI8Prmk46cbaOCTlHA0NnIX+K5fxsoVk2jLVisC+3MNTEVBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7E7606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7E7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so156585eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860686; x=1798465486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=ZmsTCd93t80ty3PjOhb0u+gG2LGLodSjnqueGjHMcCc+ReBF/uDBEgyqb4laMIF8ES
         NP54GoSIo10uTgELm1Hv8wKZTf9ZWBnpDTXwqweiVJXj9dbup2MwyrNa4GPO48VOYBA4
         qbaxXkMyijAO8z9zi7a7SrJqvitNcQxqXq8pL/nj7BYamMV+72wP0s8RzLkDR39fK0eO
         7xztN3frMfHD5FgKpcvL4KKj7wyOI4jBFEV5xTKkxW0l/Z9tQPmscdbkVuRtP+5RdqTA
         DMv7kbKac/mk/6PMwz0o+4VUXNyKjLvKyyax3M+qQ3ii/YG7LBUN9BIfCAFkkdIg6axc
         qKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860686; x=1798465486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=hQxUR7yypiZmjVZRhpsCudz8DNyktW0rNYXUn+rhSphXUSjG3suhAwpXzZbEXRBjAS
         +RLW5LbWuHOgxubqTuA9eWnBGnIyWxcy1Jb+w/8KQA92NNDpokD2slXCMNqKES34menm
         bkJL56wcDDBAptaoA7iT9ZPuBB75aapCJ3M8vG10zahT28n9iiZuqQ6o4yEF6sQrsoaG
         ENTddf2CTQxXC3cbA7xGkzwGXnfuI1xg5XjyLR3o9OjPmLw/LKkn4CAkraqV/Nt44a+l
         EHo2EV8b0lcHwiHV9LpVCeNuL38HI/oXURkS2ZdG1Ixxrs4KaEsAadQmQZr5myuE21+U
         rsLw==
X-Forwarded-Encrypted: i=1; AL+hErGknMqlYcRIN5NakNWhniqrq+4cw7/asXsq8P4tKFNDLKi+V/Y0joXMW/VDsyvqoOc7/hNd1KE8NQr+lNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEltn/x+j9mEWfxDSg64RNOhMWlRn8alUtpAsfd3JnY2Sav8zws
	4JNgkf5k2cyidmlbbWdSfIbriyr5WF+uSGkT/ILJsJb7lUhz7uqnWLns
X-Gm-Gg: AZFdTZdQsFvsPgabsL8pjG8T4pS3WLoy6ROimjWMFCye9ciwFK4ACde/yH+l2GvbT+o
	sSAwPsdFSUNdedgWKgJtO1xAGlfbipPIG84Ej2XMfLGl2bXwZf0HRQm/JdxHUmgafJQ0ou2IZiO
	r8BuIeNPBS+IWzc13eeQWajFooRLqoQiMNyjzxiZUvx/4/FT8KwEJRaJR/nu2VOB7aZ8wVSfhvW
	g7ja+r03zju5nA56jxrSoZIFUqnzK1QZ01/Logt9J6y03lvJ3PxkQdYmqFzFkPkmVTdAreJKoHq
	M3T4UDLF4dUQLki4R+x0hlCTCtPF4/bqgAlILkt+FjxPgtIBFnJs5nVTeINP1fZyVAgJzCN6Vqp
	zF/WBT+qHjBvF9ydtwW0jzZwj/jHSr7h8rWaa9EIFKVBPwkxv5E3qKHh92JZkPYXGCrda9M/FCr
	4ECE60uI0KsDWV+CffR71d+0nu9krepGtJ5yy8pt7Q/0fwYINXefnHFc7hgGrtoh9OSDzZAXwf+
	yW+LHZ8enmXnExon4h/UZ4n9OoGVQ9vhJHxJUUsjxam1h1KNVgJf9kXBZuu32c1EMWqfR+FvtNH
	CYdOIWT0Zr7PtzSzIaBSmvnAjToeS31WNp6LgVMtRmwtx3FvwGiBoHtBBENldqo=
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id 5a478bee46e88-38ad4ac6d65mr20331eec.10.1797860686112;
        Mon, 21 Dec 2026 05:44:46 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:45 -0800 (PST)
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
Subject: [PATCH v2 06/18] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Mon, 21 Dec 2026 22:43:50 +0900
Message-ID: <20261221134402.3672780-7-akkun11.open@gmail.com>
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.1

