Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.84.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974423;
	b=oR+O80JhLfMiZWSKHP1vDXxcL6VibvSEJQRp9wHjwGNxA4bZCdYmScmtNnOOAQ1JH3um
	 OSAnaUcgAo4VS/9XujVgymE5UwXLPc0VoF7x4AWvM1gayc9RMns9f4MU0FnNWsEGiuVJj
	 g9z0GzQOBNDLQWaaaupnPPCiZAFTpaWGQMq3LK1348y9ZarafDVsKYLXUscHb+fLA1niK
	 rS8cY3udrI493vkZuJ5lFK2k9vSRWtQoKZtiuSt/rtbJ/V/a4V0I4lFiyzb+Ra7z1g+0F
	 jBeuSK7cx/ZPPL6P0hIfSDAF6PHvQITfA7/OB77opehNGW4OGk23EU2JeZj9d/p0BtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974423;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=;
	b=Aav5OLMYtXCRy1Czty3fxUk8IQiafQDo1WwmnsxASV+q5I1ltZhQ9yN+HIXbLT+Q9SgA
	 2titPcg4YugTWHzVpFded85lWyXB1aCzUowBJLJOOKU8N4wOOHCdmPpYqxHMvF1KZbKvk
	 DuJAnZoyHDieViBh6UBPsmHu1fTYocivrBzvOBltbJmYASQw2noIGODmMKZmWFK2WLTRc
	 8SM1v66HbnUMsRtS4jaZ4IZmkm0rcQrftz1tPmvuMxf6KcDNYBS8eS6aui44CShsDI8Wn
	 97UUf4dmuowd8u9gxXwGcio0yc99tcZDrqNeKowzokzOIo4gPBW4YiYzYppL+xRg8Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fkr.dev;
	spf=pass smtp.mailfrom=em1020969.fkr.dev;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=Y8YjxHbh;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=upyFbLQQ;
	arc=none smtp.remote-ip=158.120.84.197
Received: from e3i197.smtp2go.com (e3i197.smtp2go.com [158.120.84.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D74606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D74606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fkr.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1020969.fkr.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=Y8YjxHbh;
	dkim=pass (2048-bit key) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=upyFbLQQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fkr.dev;
 i=@fkr.dev; q=dns/txt; s=s1020969; t=1795974421; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=;
 b=Y8YjxHbhFF7m6HhSHrV9vWbGCtY2n6mECbc+nimNzqx8RnfCNdo0wuXk/6UcwJGQMBYa2
 kSgldn4s8w95t5DyLfyjXoDT7xbcF8oco6ZYTKiDDp57FVq45y1yaHpUkdk9lZV1r7XWYq0
 YuQ4v5Ki7DLB7W4OC2i6oYD+Po19dGLfY1xHc9CgaY3EccDAwvFa4HmEFcUJegDJztoihnR
 phmSTKCcb2umMofl/X3B1Hc3KHuM8UywADef0HLxqQMRAL6YYVCBBmScmDC2QkZ2hw7lNhR
 7RUwpIQ+07yBOjtBlUZ+e1y/g5fJqyp1bbZ0KdGhl70Z0SBbdqFTQHfAScnA==
Received: from [10.244.246.9] (helo=fkr.dev)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <florian.krischer@fkr.dev>)
	id 1xXizF-AIkwcC8xAlW-bZy2;
	Sun, 29 Nov 2026 17:46:54 +0000
DKIM-Signature: a=rsa-sha256; bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=; c=relaxed/relaxed; d=fkr.dev;
 h=Subject:Subject:Sender:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:Message-Id:Message-Id:References:Autocrypt:Openpgp;
 i=@fkr.dev; s=default; t=1795974412; v=1; x=1796406412;
 b=upyFbLQQcbDrbgQ4iE3cLspvD7HMy1fZywvP42llE/9KziZsR2qzbHCHOXtK8STsvO/0eoZV
 rxbtDUQkRAXpzYypPnI80zckuXHAsn73ipE+pNfC38+b9H3ks1h0YYnDilydMtgC0s94UChsUb5
 27oARIemcBwynm2ZtuNMzqNlMSvOn6BLoqX3HTZJjH7Dje8TGYgA57BjMlAyxXLwTX098sf0iPd
 7D69qzKtTbyNtiCIvQFRiPJFzuGIURTB1M+EI4Lot0k2mgouHIjhzPmuohec9NBcJlPz3zr8MmO
 liMCKm7FfG5uBxOf6a7UYgnFDicisju/z7oJ/KAZCkiKA==
Received: by fkr.dev (envelope-sender <florian.krischer@fkr.dev>) with
 ESMTPS id 1e308d43; Sun, 29 Nov 2026 17:46:52 +0000
X-Mailer: git-send-email 2.56.1
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1020969m:1020969amTSgpp:1020969s2YCMT8XX2
X-smtpcorp-track: SKjSuhVt-Tu8.IM2p_T6IkWnN.0MY0wg5UYnp
From: Florian Krischer <florian.krischer@fkr.dev>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] media: tegra-vde: match DMA direction on cache reuse
Date: Sun, 29 Nov 2026 18:46:50 +0100
Message-ID: <20261129174651.4117938-1-florian.krischer@fkr.dev>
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

The DMA-BUF cache can reuse an attachment mapped in a different
direction. Updating the cached direction does not change the mapping,
and later unmap then uses a direction different from the original map.

Match both the DMA-BUF and its mapping direction before reusing a
cached attachment. This preserves the original direction for unmap
and keeps same-direction cache hits.

Signed-off-by: Florian Krischer <florian.krischer@fkr.dev>
---
Build-tested for ARM with W=1 on media-committers/next with the
separately submitted mutex fix applied.
Hardware testing of cross-direction DMA-BUF reuse is pending.

diff --git a/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c b/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
--- a/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
+++ b/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
@@ -76,14 +76,11 @@
 	mutex_lock(&vde->map_lock);
 
 	list_for_each_entry(entry, &vde->map_list, list) {
-		if (entry->a->dmabuf != dmabuf)
+		if (entry->a->dmabuf != dmabuf || entry->dma_dir != dma_dir)
 			continue;
 
 		if (!cancel_delayed_work(&entry->dwork))
 			continue;
-
-		if (entry->dma_dir != dma_dir)
-			entry->dma_dir = DMA_BIDIRECTIONAL;
 
 		dma_buf_put(dmabuf);
 
