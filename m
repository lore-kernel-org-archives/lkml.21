Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608250;
	b=DGOTzfc+m9N3rLqvYG08sMIUqO0UZQb00aEVUACKC9Hf2e48MEG/1aZM3Og2lFeD0i6X
	 BGbAT4h5Hr2HHVEd8qg2wNyc/Qodn9A0a0DHJzye3LReNg+/u73BqWGX4Ns1WqfAgvlBG
	 NjBk+HOx03ARlXzO+gOv+k6Ea6IAza68ktCj4axX9dYsf+ZCEJ8yIKAUBF/DPvoHgJVG8
	 1T+sNquOY6rCUYDpPYnhtLMqjXIj4bfk+oUW1pFhIvFjxFUJUepbQeqSq1xynTBHLKUcf
	 vQr50ibOab4YZg5ZRLKOk8zyC9v/1EGFFwNLHCG7Wvz8y+DSq62hwgtgY+09b5lHSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608250;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=0sO1mm5mrLIaWbHorqPPZxIty8ARAStUOFFZolgbhAv/u5aIrrCsOYudT49B2Z6cwnQF
	 erYdOOfMB/5JGbuHb1KkqINS7IhLhTdLHQIJFJPsvdofHZOaCeKCWbceuQPq0+pLImYsB
	 sioRS1egFSl1u5FXQum2ZTGImXwJjd3/FQZjszMht+qGOUsY8oDmrVkM+krz1CLb4hSTE
	 uEmCSeWXPVM7anKTu/mu9RtweliStFw3eqaJ/jv2yox6py+e3dlKzAh9giW8ToaTL344a
	 ItlO92G5LcZTvOnrIj2Q4xTlKK7Z8Y2qZRP0Vn0oZ7dL5arQDLgZqbxZOgNBfmIMSqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjU9+M7w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQOG1RgA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D8C606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjU9+M7w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQOG1RgA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608249;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=UjU9+M7w9Pi7XGFSoAvKkR7Po7+saWmkoI2LIFgpE1wWYyLdW1MmOFUz+yf1gV4rXlsLz5
	9y/rnASkVKvmO8Mt+ubjUTH2ekmm0QXvultjeu+j//1cE64Ixq0drL3dT4LzaiLdSAUGO3
	U0GLbK2SFctSfipIqKZ4Jx6ok4VSeAE=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-rh0vxFkgPluiwaiAJ4tLvg-1; Mon, 7 Dec 2026 01:50:46 +0000
X-MC-Unique: rh0vxFkgPluiwaiAJ4tLvg-1
X-Mimecast-MFC-AGG-ID: rh0vxFkgPluiwaiAJ4tLvg_1796608246
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so538645985a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608246; x=1797213046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=rQOG1RgA37QI/l0+wL96L0rYJPRlP8xGZMVFLGVe9aPRK3k3/uCYRLoqZvOR4+prIH
         K/eYke9KlqqTirzXZW2im1RLYFraOZXwJZ17jdi37JmM9p5xgCYqqtqEN4BtrIEYP40N
         4tu/flWJNVywVDJhJ9M13IkXGknDvwyj/uvfpNtgvt6iUywsOfTU7RiHC/chnoS2jphX
         Q+/ZqElJEed9q5GoQs8YRnctE/JgKgHLwct7TV2RUeyiyBXss+Y2lCWRBfjhmvIm6cG3
         3xARtsBrK/JZ3TPtQw3uu2EwPPgwHJoyQn5vjywi5WX47sBT6GLcNKfD4OuU101ybQ/l
         LxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608246; x=1797213046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=E6VAP/7Ky6+1K4cRLy0ImOM/C8CZVkQ9+p3GB8BVT2hbY2O5frVWVEbN0kgGdIjhFf
         Nsj8A5ND0Kwuw4MUILNkQ7eXRW3zTN5OhBcvJmQ1SoI/QZh/0QakPT+SA/akqNJdll6z
         N/bmE3ob0KBG3pc+9RQra93FnTwGejdp4iD+AdblbmpPGNl0Yfev/xPyWT+2U/JaH2LA
         Qq6O0zAKyEpbqzRZn79d8o02//kAJHPImBL22sHA4UlNxNijeI1hVA2Jc9GnZbJoKEl2
         zb0dkjg0P3fGgcrrrw/tz0HL4l5V224RcPBX+tB7Dyu51+A60LyfkfPHhNjPmtBrYsTD
         95PA==
X-Forwarded-Encrypted: i=1; AL+hErE0hWp+BNnMQxBp6WNWhNJyWnNK1V6apc282mFkNlww+gLbmpGSdB2A6GLfIxuBPFahvZlePi8UH66gnMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OuI/HdUX/Bz/kxbwc4ymI18jqSz/sqpiGMmeN44J2QCTEMxBg
	ve19jCiX0NYP31o0Tn0xUdVRauCWmqtUc1BXq5Sujjg2vCia0+k+QskE9rWt6MTi9y29LDrkhOo
	09cj/yjJw/En3ZnlkDplwfV4p74Z/MiZWh+LdeyWZv1LDi0GYZ8+FUTNzFIGo+uzJjw==
X-Gm-Gg: AZFdTZeWca1q8VtpZvG8yqcFncPyU3RDhrjqIXY1FpN9lAFOwGiDbIzWVfU3PQNZTfg
	HvyBPwXJ/V2cgwvckNItpiJ9u/cf7jIbAiTWiXyKr+CL1HSpMOZqzcjZfNUd9pCMJSrxaLjtjsq
	PYWWom77dUWibDzLKP/jAR/rib9lYwHRtt2xeyBU6wpLyps0BReWFV7LoL03j0BHGVjXprJtu8j
	5m/axIN7SJtjWb4nTyrWIZ89pa7fvXyk1m02juLtd3ORsQQef9vSfqk3HqgI8O2ie84TzQW2oow
	DRU0f7J2UTJgQeHrZFrW5ozA937bAILG2IJXTor4Wr+IMrR9X0dHO4mZcvQv+aTR0e2H0YR83QQ
	fujcSoBTAEn2ul7DbmKtv9OnjhJM9TdW9ErDZEpkmMIQKpQsFFrTqNJiuO3jZjlFneUWmdYK4QH
	PtNIwa7AflCHysioQ82RQf2SufBkefZkcLp5zZRdKYanEIXTq5sNE+Sp61
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298552785a.61.1796608245698;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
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
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1

