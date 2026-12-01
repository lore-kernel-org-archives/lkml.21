Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128320;
	b=FcP3xJ8eHpADLmtfUeEPeq7Au//WQ60AGKluGqNJ1YRRlYmRF+YDTRU3+GEFXZ9UfNdm
	 buIFTnsJQBLJ4KxnzjF5v2WsUvv25hNngDDEDOEL8J8WFZwB/9hca6l4ZTpk2L50Q1VJf
	 seCwfI36W+HhcNir/s0Cy68zYpgPCzv5xg62wTL6qhj6Ja+/dgEG9xThav31dcgnFXtaP
	 h9VkqRHQZ+qL+KX5sva/hpJ/LPUWks76dYGV3GJVnRg8Z1l1Vx0w9sLsl74cYu1Npdfb4
	 B+vFj8GOny9jvjZKU+/2QFcsTvW2sOR7TOzYdduXb0MB2TFZESCIX6MVeWNP07y4Lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
	b=zci63yjPbnxybD6LS9YZ5QJbE0VNo46g5nxMYAk4iJslQ8fZogClHrc7waZHZlCnUCON
	 bCmcQiWs6KwcURKlnpSgyXrxmIPwlQUjNCtcGhISQayKSfnKTkYC/w//KS4m6IjUmnaWT
	 nLT7PyJbfQqkblI+jA7o1w8HaWtd81f2s1pe0ukUfiI5d0ko0ipY2sxq3Yrcp0/DkGOA7
	 aW0SdSUZDkldOEPNH0xB9G5QfvIrjpYlVDFFKjFTav617KburGSLucPCz+KbOOT0HPgZT
	 CscXMSaDa3AAhp7Q4wXSm8MjZQqnu70PjXvLWgB1t7Z0bozuOruKsrO7Plgw1kBoQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vp7+Jcsm;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D44606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vp7+Jcsm
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2efe591a1f6so37724335ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128319; x=1796733119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=Vp7+JcsmVygO3ITfAKl4TNX0XkGzO1soySvyGuBjRWmoMqrf0A3azUHAohnkftZEkN
         CkG32fz8qV18M6Bo134HdF6naEo7AVI4FgLtB0MSL1w14Vh238B6tRqVGUqfXCKpm53B
         hxNFPD5gVLvydStC8r03wC1MS1XjI8I1umJahVKO+akt/WwWGbt68Q+Z+DSqjaB4+BaD
         mjJjV65gbCA1BjsfARbITv3H/ko70ScUITmpfM6t0EtGOGNdOm2uN7nRRDqj+AINA/ih
         os0hNB0hQ4WLHcQQ16n3nnULfoVZzC0BpFbXuDbLI8FIYNFkG7DbP6vg8GEI/bkDeWs+
         vbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128319; x=1796733119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=i7BOuxjTBO1aJ1FRxB+UMMSAGin9LuvFajHj45YUcBULix9w9/9TCtmMo5n3qi6/Ky
         NGgVWSdb5HxCi8vgda+1mG+aV44I1F5FCNOTGyptCdkb7hHLad9+MT4cj0yxJZWIt4Nd
         Nt8kfv3iBTxKZ6cUpIjWi4JK5HakMzWiaM+BuFB9kLfS2tE0BXQnYMUIZRKvLEgCMMAe
         67XvJ4EIyYvXLSmQly3ZYaigBf1XD39sqmVVq262zRSGcKHjc5f2pwP3dtvvuD+aZb9v
         LHic/2DzKizhV0JyTD3XQu4gHx5bLZYvndmp/zseOj/p8srPAY2d0p+MhzWNd77yAr7C
         PoaA==
X-Forwarded-Encrypted: i=1; AL+hErFaBHQMGSVURhp1ClpGrgbmlgEsMPQA1CYg83/JWA4dx48oXsrEtOXOcq5LQ7Fhu4bO9kj5S1NBiWmk+rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Juy0NT4EYM1VjGI7x4FkAEq763k2aRe3dqR6MCIaWu/G2gYkQ
	y8AOLna7pMTpoWtvvJn1FBPNiqiCamGt1ZKmWGMFZOOivKOCYiuaWKHF
X-Gm-Gg: AZFdTZeyoYd8TqIeiS0Jo3pJ4qvDCYeaD74sBg105nRqGKdFl9KYBDPwyi+VtkGRid9
	XvGjGOOZAipu/ROc6ur/DkVQGfSXzjMKbosnnA89ChvLrXbbZ/farSV5ElVVgLhWtydQhtextKT
	/eXO6IUgA3DyuYSNGhAY1c8+3fRo+ECENUvknzOHAuBM8Dab800v1OD8lnBWKQ8dZ+3sXhmbQ4d
	CPSqG7sUfpar0RXYYO69I3EweNDO8MXDLUzaRgg4XGL4s/vRgkjv+yEv9R+EMEPFa7IaNMj9TtL
	kxlbg17KHbOGC/+cLa0IrKL1gQC3Yx2oAlaHdETwXPx1zZhPlnmeAzFgLhgkGLqyzYyJlM51Ra7
	Kr3G7YvDy2W1GGmHQ7h65WozMi79EoBwUpQNeL8AGcsTKS13BcB/qTqw8DXF2kaFS0Dstk35X+7
	dKDLpzUrh7BeoROp1MVVCJeJOFxcUfJ+xhPg0IA5+OQBoVVyMApjDiHzxL3NPUN+Pi5rZC/34cM
	HhA9JoDwG7EOCs7V9gu214qv3j+QXIk3DHi1UJZyf+gQRQKaWtb7il2z7i9fk1cu12c7mz+/gF9
	tgR6iwOxLCJ/Rjk0+PpMn3y1V06Oal6Qm4uTLKXF06Q5WtDxFC7s2brz59alzyLGKIgiNzzg
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f03ef870f4mr391544985ad.5.1796128319469;
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm184324165ad.63.2026.12.01.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mmc: meson-mx-sdhc: add DMA bounce buffer support
Date: Tue,  1 Dec 2026 20:31:50 +0800
Message-ID: <20261201123150.105-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
References: <20261031200925.3364-1-yuanzhenpeng210@gmail.com> <CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com> <CAEDN0nDjYLE5hy7gVLQ3hv1WESVJQWgc7T_8aLqzRui036A-_A@mail.gmail.com> <CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com> <CAFBinCCxfp65Fe0D1UnupghgiOkTB0-m=+L0kNSOUm7DzRFKcQ@mail.gmail.com> <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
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

On Tue, Nov 10, 2026 at 02:39:46PM +0100, Ulf Hansson wrote:
> On Sun, Nov 1, 2026 at 11:52 PM Martin Blumenstingl
> <martin.blumenstingl@googlemail.com> wrote:
> >
> > Let's wait for Ulf's feedback in the next few days if it's something
> > that should go into MMC core (either by default or opt-in) or if we
> > should keep it driver specific.
>
> I think I need to see an updated patch to see whether it makes sense
> to move this to the mmc core. And even it would, we can always apply
> it and make rework on top.

Hi Ulf and Martin,

First, please accept my apologies for taking so long to reply -- some
personal matters kept me away from following up sooner.

I have now prepared and posted an updated v2 series as a separate thread:
  [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
  https://lore.kernel.org/r/<MESSAGE-ID-OF-V2-COVER-LETTER>

This v2 series addresses all the issues raised in this thread
(https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t):
- Patch 1/2 splits out and fixes the DMA error completion bug flagged by
  Sashiko (checking !cmd->error as well as !data->error, always unmapping
  DMA, propagating ready-poll failures, and keeping mapping errors local).
- Patch 2/2 provides the cleaned-up 128 KiB multi-segment bounce buffer
  using data->sg_len == 1 for direct DMA, devm_get_free_pages() with
  single-segment fallback, and bounded max_blk_count for SDIO, along with
  the MMC_CAP2_MERGE_CAPABLE comparison details.

Best regards,
Zhenpeng
