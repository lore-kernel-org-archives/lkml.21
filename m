Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983061;
	b=H0yR5eqtXGl/FvPyPMqE44gKCStMiCGyatVRBO1k0ieAJDco/8xwQ7GNC65k10bUb9hK
	 5eul51XqXenCdGP7UirQ75GG9kJfuz207CdRTko0Lw+s/uM9YJYtqJ+/MEaGU93tXyUvD
	 Pfg8jSsC3una6x+0uCKnlpatIXsKK6Fhrjf0BSdbSjrPWliJo6S2ueYeXsPlJcjbOXsw8
	 YcA8d/UtXSDSOeenYr+fmvn+Iy9h02N4x7j8JwJVLbxCVkCbtDH4zhpmXZJ9kk8rmazrc
	 HKBJXep8yXiDk2kiG9h/7Dd65TFJ2rupKDB0RiiJKZKVGZq8GugvoQaWDH2ywBAvufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
	b=zEdNsmXfjPfVCwBI1Olwxx1WAteVT5cwk4Mexxsf7fVU7D9ewYbGSfpBz/1ugWf8Eklu
	 2oABcnssHiOehLIb2lFlcRDATHEwM1po7r+sov5MoF0kZChWB5DBYzUG1tdRAIr7GElt3
	 vOeRPJ4y1Ml0RAYhmJ/ftjPeLTnOC1RRatST6xmq//BO5du0bhWG8zyYC0TM5Z4SNjV1Y
	 YeIz2Ea/lKXpwXh68mmMXJ7PQe3ELS5Xr9FG1OzzW8czcy6yRuGahraZHCk27E+J6pCEY
	 USBgEzfXkzuvWn2vxjWFw8CbmzaXqOVZOssInDL1LTVQWIAOnt8AzjDvSAROpny28NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ggK/WRGj";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E983606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E983606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ggK/WRGj
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-49e379ab077so431700fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796983060; x=1797587860; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=ggK/WRGj1I5MbZ7Qm2/zlPWWdtidMXOM7aA4cH8cdMfh3aaVzTDK8VtlxNNooM8Kfa
         sApzCFwcw1W4o7xuew44+mqajRwiF7FEX5NUROiOvUXatnCiitCwHcA0oieQf82bRZmG
         +cBwo4S4yf24hJ2QueNQIqr6MI9QDDcYrh+j/cIBSllQOVF0F/QP9Ymr0cwz5fWOlUim
         mTkjLh27a2NnPSU6e8a8uKz65ljDKNc66F/DU3cjJBHtcS8bW3w/Fcmdn+1+vnYkCggt
         WLkCPJ4SZpcUwH4f2yyBBU0Bdr8zkWE1AZz5I9QD6W14Nec2UlrQQvdZ0oD+gtSX/LFc
         y9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983060; x=1797587860;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=RDBnu6nF/zfLE6HtsxrSij/LziVLEzFntiLyhWdZqTso78SrjPxvadb5M/WNTU6etf
         9BHZ5imCXDf5bMoyXNqo+ohjbB9cFyMSjTqjjjzqJSRGJul1tvFOeu6fdc4rFl6D3dOi
         2Li67kwl+UfXiTN/UFMWChwxQAQySScj7Yjn/mL3vYPYozhCA+N2TgP/wLRMEz2Pj7ja
         oBq+L0QrTR8YY+6l2vPMj8U76givoBOzBWk6TMeRaxRC4W6nGv1xNL8XXVa92h4y5qbk
         0AUfDDyTxb3SbLR0cnR0+BHCnz1ftYsvGuOG1yoFFG8Kpm3SfyIbwVXIbwSOHJwpAxGe
         Wy/Q==
X-Forwarded-Encrypted: i=1; AL+hErGwl1ABR5DWECt9IRrDGMYmW6Qze5CP7VL0c/Z4EMFrPFY86A/LkGtDPMU8cJ4Wxnfca1Xu2kJbyw9iWas=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAItJ5S8kD6Xno4dnhK16FqaNOd1xJYJinRZHkycHhGq4HQkei
	75VMK7zg/aJZz9RZjJjTW8BxfhjYx+kdK37RdH/UYftUxiO/FnkVqeNCgyY6GUf5Me47i+d+Lha
	xOvcKMJSgfQ==
X-Received: from jabhr20.prod.google.com ([2002:a05:6638:7014:b0:624:4c19:b701])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:538f:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57fc6135cd5mr2361142b6e.27.1796983059912; Fri, 11
 Dec 2026 01:57:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:57:33 +0800
In-Reply-To: <sashiko-outbox-260295@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com> <20261210054845.1646409-2-yidilin@google.com>
 <sashiko-outbox-260295@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211095733.2629239-1-yidilin@google.com>
Subject: Re: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: sashiko-bot@kernel.org
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> Now that I2C_DEFER replies complete instead of timing out, does
> mtk_dp_aux_transfer() turn DP_AUX_I2C_WRITE_STATUS_UPDATE retries back
> into duplicate I2C writes?

Yes, but this is an existing limitation of mtk_dp_aux_transfer(). It has
always cleared DP_AUX_I2C_WRITE_STATUS_UPDATE, so the retry is sent as a
normal I2C write with the full payload. Before this patch, the driver
never saw the I2C_DEFER reply to a write, because that reply only
raises the EDID receive-complete status. The transfer failed with
-ETIMEDOUT instead.

Sending the write status update request correctly depends on how the
controller encodes it. I've asked MediaTek to fix this in a separate
patch, so it stays out of this series.
