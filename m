Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=DG+LEPj36iuIQo00DM4yhaP7Eb88ZXvOHNkbg0tt3x/UGWUIry7WD3N/8uqU7TVMQC6o
	 7dDVng09X/8rFfiRKC0B3+M9gSYj9t5qyhLZc936458s/l3LGFhzaHzswDN2oBGHqJF4I
	 RDAyB89pmZVYYt3GE7/BsUyGIYzsb6+PzB457jsiBgve0LDA/4sq5PZ4ct9qg8H+hfUv2
	 bgCfccNAm5xtH0uJs5vMdEenMhtfLTqFi907VFevKFg/LJf7GgiLnKRlNmDnaMrOQ2vgv
	 ywrKIOc4FRHzdQctnl91ieMkPU+NNJjgi+lCrl+nJI5YopVrx/y8SZ0g51S32+5PoJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
	b=Z/9ehGA+wDyLrjlkBkj9qWqA9B6dED8LuSJADQTZDIV7ZRltv1xMQNWTn4mN5BEOmPEE
	 7ooiHRqvWQWu9l3QKzxkqO5fkGO7odyeZTuqsdboAuctZ0r4yigKnq2wXGhOr2CP7beZD
	 sNMOgl8MD5KNJjqSoHJwmAGL03XpcjD1wFYaHJOYTintE92zpvzMSZQsmqL98qg2KSKrN
	 EDTzCl9on7+Y9edOsfMtJynckCRw0jwwnrp43W+HqxhcWWynx/xArk1Hnx9utwZwTowLj
	 QFfas+nsd40iL5ABW69gMrHol+7fbfW3GJiuudzMKxFZ8b3MHXGhSUyDf+gjGgaYV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rBf/48Rr";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D775F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D775F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBf/48Rr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so31939765e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272470; x=1797877270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=rBf/48RrLdhiizlkfYpJKwTDVdHjdEmVtcDFonVxJ+VGYSetu/YcSDSmd5aQ24kexx
         tCNS90yF6ywclJlOnjYBt/JQ+Xf6c3yu5DS9IyhptQ8opwmq05Bt9s4cWt7I/MyGGTfj
         W5ZqctUaXbaHVPZTAwtIqFaTgWiJCO1dQFhRi3eZrIWN1vcOVfTT+PcPWZOyX09IFI24
         qOiyzbHR1utRP4Cz3vWcPgm/8ap2qyR0foMc868ejSizcCy6EGA6VjHR3Uwv2zt5lP/d
         QcRq8+w6nB6mW8Wt+rAvu/sYRg+lWfTjAa2lGs8xQVtd5iv/gZevZkH1YQYSGQUeJJd1
         mAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272470; x=1797877270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=sdEpdf/Oj8pelgpAdsmDWARy+V5hD1RkE13In+K/zcj11piuceX56cbWUCDTkFGAkl
         102xIYhdierfoCDkDnFfdazuVhjJBsS/IFNN1zuuxDhHU/Wdc36lfl8uryqGf2vLn4ih
         C8KKTXz7PuItYuENqDNqlWB71lSN/q/nSaYmvKdJESunom9B0k9b/ZIswg/iY0UvEQML
         8Z92T3XLRNfBYGrJi2OTNu3BMSYXNJQeLInRsDkag+TbBoBD2ZQa9/W6DtQTY4+X/CM+
         Yw6LFYhDiiyuWX2Nx//W81DtMp0k0gkIl2ed579LbeH0JA9ihsqTWsbBD8HnNNKcCld2
         uHOA==
X-Forwarded-Encrypted: i=1; AL+hErEllOM/FOiIB0sYGqi6B2Nc+9RU6KR+7Uimjvzvdr68s/33GnpvUyJYNTFwckq/sQ8wJQ+VzvzODwfptZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nAqJB/X6KxmbjUGcnhjhe2Hm6BBpzAxvHk3hdNd/4/WGiFl8J
	PFZhZmh483E9mTI9h2ogQX2e2X6zcZTEOHiO+CKFZRPnaa6Yjg8RBoxa
X-Gm-Gg: AZFdTZe2aStvp6RvxkWo5753RdbiTtauP8V0X89BDZaEEeyyJM/mSKrOmGZb9oZZBoR
	tiR16vkA214fgUBrUxqrDv+F8+Wt3nlOX9yXMGuirpt3StK4lWCfeaxuFF+zDML4/MBrgCGDuLK
	n1Uvm5+ZuMtBJx/i7cI7tWLlHyLb5FyzeSJ0QCGWhgyLBrii0OEhTps7CWWdxgui88wgJOdukh5
	7zmjSaM9BSq730TzViwIII49mmf2ssq/RpcgzkCvEf8Hlpyuvxyi3cIG1n4WP0kP5GyXuWnXBHk
	VGW4Bvw3qvJJqroNB+G8KjzhZMhylekPPN5B+/jtUEpb1xTdFSVkQzZPgvJdikp6E5uXxjAhTKq
	Klc0lsrRrSUO/1EOHGDuqDsAHWtO2HMq6HR2cSqfT/uF8FGC2ik49ZA34v0/Ns5Mbv43OLzR6Dj
	UZJlpZVWY+ymGOlaLBZdoKfMhUQ++GLEluQgnRsQ1WhFHvP1RxMwMGJrfVgfkmWZV2UhjmUitBY
	nHMzOhnJt8nEZmu+HUlEyrtYyjVZ4PSM1cnWufhemGqMXFui1c2oFhFK8IJQvg1WFSHqxp1lxXz
	kiOS1WpdxWMInckkTCaUTY3KDfmBlgwKLo+FTjVO9xQGsH6wCbY8C3x0i4N32zB/GA==
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr131105135e9.4.1797272470214;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:09 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:08 +0000
Subject: [PATCH v6 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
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
Message-Id: <20261214-sdhi_hs400-v6-1-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=2000;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=k6XKtZMcL3pYOfd1FUcuLH4SH0XAA4ICj0qURM/wJ4Q=;
 b=5gMvMiyVdY07Yby0jK06T3pLNsG26mj/6Z8vsjypQ3klYrBM6vPkQCrSRyCgtQY4mNOuCZS0S
 HtbT28l24R9AoSN44fltw8rPPUiYDEABzpYfHytbvcPm5SKQhEVBMq4
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5->v6:
- Updated the commit header to mention SCC_HS400MODE1.
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

