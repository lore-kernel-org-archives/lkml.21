Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665001;
	b=FXquDVyoAGWbQHyFwmQUyH2vD7mmdMA0r4mrPx9XGxi6z0NXm2+VAXK0DMjBumhtQHpZ
	 swnFCZt6EIm1k9u98ORsdGfhPio7PNP0zWXcj+lrqKUv6Z5RUH515KDWhjE5dN8Z0NQXI
	 HmWuXdbnkcZ+Ixbq0mgxvtYWK8R9JOcTkUBlSNWdwOo9ThI9EFM9fvIpx59Fmm7/zfWWy
	 isxPR+wimhjTB2svNvW10UXYBry57xN942oZI/FfXVinbYg3GumfJGj9e/Gsl29j7Y2xh
	 8/oz9AZXFgGA8AUl5TQ0KZuWn5+C82wgYOJKV+Rzfx5AifWbK5qlfAPo2T+3K2ktmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=ehK5hLG1l4fNa5ZyDUGpV3Sddk+703bxZPPpE58+zAQOfrx7NGb0GRfhmHbJAGYnrnFL
	 GOggZXWME1vNisefs7QZPWHo5aRmNNH5pEIjml8V3moCpd0Dd1gNFBR+sFHR771nH6L4v
	 qgZ9ApHKU361AcrTjS+DnS+tTnNNLy6YsFGUMMDNNHQSaDCy5Qc96SWCfAx7xGqA6xWQ0
	 xQJff5am9S1KiSA/3kLhdZ3LUvQCwr4zy6hzRmIXsSzJd4poojgPQ8MX5qVld0KWYY/aM
	 6RNdR4/sK3I5JLezDb8i1/4KGCJRPgiP7WhNS9jMOJDE/MdWjCjRYQhjqsl8FcWeMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BBbBc/vO";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A90F606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A90F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBbBc/vO
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so2436841eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665000; x=1798269800; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=BBbBc/vOFRmMamoe3EFI5G0LR8qSgQTFDrOYyLFFVWyYWXhzqy0xhfU5+CWQhuXzmD
         Wpe8vLSLuNrs+215nBQHtgvIECvIxL1fPHMNNd84A2orKMMAjCNA1Y0PftvP058pJ38S
         qF4d5ov+8HJTfiIFe5jmDuM84CE2MY0ctiblSb2xcZTuu3+wgWaDk3G1uP1ijkT+ZQo9
         064j9m8pnchvMQhEqW3Pwz3oprx9sY0Z/SaTvny/S9LyvNHSc6KnhHyAveUwgqDT4pBV
         KLGybXdUQyxGUNMW5cSnS5bll+XFTaG4pHY2TjU39x8Wrg/vyiS5NFe8fkFROik4TED0
         jHeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665000; x=1798269800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=f6FjkCE86k4ODGOSQ4oX3gvCg+yQbFW6OJC6nSfPP4MfJ4OGPFJhitRNe9pzvXBgUp
         hfVkstKGuf576PQxEFBDE07tDoC8ONnsYTrr9t6laYGIp6hWPc/V5mSGVqumWtOnrkRU
         GBTQXMrGPPA9dmcw94rnRj9g+scfou4Bx9uXtVsfmAtoax98UIRJcqyNOai2nCIppeuJ
         AQkBf8Gt1gay21wUKt9RrSrYXKtoqCJZ5oIB7KX9juhLqtf71OBIDkDaOc855Q8JTmgd
         pS3uB/wHvygA0uiJDBc57untO+MCe7RK1Yo+DrvgGdLc4gpZ9FVjspbVNSSl3pn0uI6i
         tGDw==
X-Forwarded-Encrypted: i=1; AL+hErFYqriHA/U5ZF6VF+6Ym1s3WbOOrigrIplBOnp3SurJ2ItGvDwNC58NCuZDiR3nOlNKqE/XuappEVq98BU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA8EOCBkqkTrIQz6NOVjWmPj/u4lLV/0O+MnbO/BcCkAPZqCYy
	KpD4KbVKg0VKJxZeNym6ULhjnkmWpE3w6X/8xJXCGeGdS+KMgKMkgIOG
X-Gm-Gg: AZFdTZe26dRxHeRPicwE+tu0s6PITrajGiDBfeYmUvaoQNGOb7t8HPE4fHC8C1oqJ4O
	+XZLiLfzJmXQKcvMwsI/wIoLGSY3xoMVU0/wvpT8tHOglTzCkGloCg5Hv8V7A7eKV5ToL2A4wP+
	aevsLuJO+rKMTGCtajCsnLC0Orbi783OJLlm6AggGTbUtuiM+Sc5AHpIYoUUtxT7863Xveq0KGH
	4KMJEwXHLIssUfyPmJ81KEG2Wx53eXul4OcIljBaGjQ4UGxQqPpcwr9lL4isgFDPw0UTXwvf4Al
	GDiszTnPoM2ldpHEDQni05Q+F0B+CiKp0zixu4L4v0TtleReRQni491i6V/BZmsXsq40prl+IpP
	6Wa6ZSZ3dr2rIPCztt62ubh/QUv5gYheFj3BUBPg7QtJr+O7j4LwmDo6a1Ylh6mSN6vylWZty31
	Cs4/V90JQ0DYT9Tj0ezhwj2OdI8FnD10XtdktqQbPDCwZAZDxdt4b/yywrqGYGFK5R+/mQCJAwE
	XiyNVoV8KDvduz99/B4KMat2RguvaoKPiiyvNQdamOP295DL9W3YbwyPCfe5UCwwzd3riKQAs8s
	GGf+HMIL3AMReNq+YLXBPtu5IF8p8mg01cw+hP57toPDlnLw8QTeX8RzhGWIpLEJYpc8dH3ZCI+
	KLj+o9BftLAgUtq+rbb6kVPAo4K0jng7vImJDg2OxUYwj9HxejVGXhNHMClftke+UXFMrShNQuc
	LGB3eb4vzH6Xkj1lj/mnWN5naRPsjoIqvP0Glx1uRkDYbjqCE4ztx6xOURJKtehF5C+htar/gfo
	rY=
X-Received: by 2002:a05:6820:1382:b0:71d:fb1f:be3f with SMTP id 006d021491bc7-72eca5584e3mr452873eaf.79.1797665000334;
        Fri, 18 Dec 2026 23:23:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:08 -0700
Subject: [PATCH v5 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-3-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

