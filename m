Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881732;
	b=vzAlUpYR3Wc7r3EIbetgRGkc7QAra1s7SmYcDZGrFfg4ZMEo8bOpn9OGSIP91jrpzVTj
	 /gWhWCkdTqus/03eXldfq1Llw0CLPpQxYZTDAeo3fl34MZu76UOS3S67gBx8mQeibUvah
	 yJqVob/yXCBcs0jmKA7/XAmbkeYHkactgXjdw1gQKph7/sCagFWeb4lidDC3EdrKNAVIf
	 9EkM3ZyjehdP/kBGmKgGtTPV/VEKxAQ0EllgAEJRbInqDnpwFEbCjTze3NNCb8VOZGuQF
	 KF7/ZQdHe5gj/ZvAoCVDvHFqtmJRuCgD9YDTHaKC4rf3RJrF2RfO98m8rKpIjLL4ycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
	b=mlCQgatx3scYTYWDY1JBkHbYaQvMsQmfwfqjP40++jI0R4UxEE98ODxppB4o4NC4xdrE
	 fLvUBcJ69cY7nxHzWC9lBxEdD4l4UaO5bYBJI8aYlH1uqP00LByGqAr+eejNqI9k11BsQ
	 P3uijTdSHL/MRM6gh+Nbml/GVcX5cjiQPik9R+wd4GsJrfRCcxZI7ymgqfiMJfpeA/3j7
	 HdYWfRMevq7NnrIIlAlgc6/FRov3gqbVsJyjfN++sSS3US+Pza8OAbJXUloNBDZ5Sm4B5
	 wfL+pSp6faNYRUNyhDJrK7xHrzgUgUDMv2R3FgHj06kQBNi5eE82bKIjTroel/u6Wjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HDI9ZyjD;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEF6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HDI9ZyjD
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ab90cdf747so622401fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881731; x=1797486531; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
        b=HDI9ZyjD0rVo0EdAvb1mK8uFZ8J+s+9eAltmEmA94VbHr1v0cODCWa7GfMJWUQk0Mz
         JXTV6imM5vdyBZLDy5S9BqaGQ+I+d/pKEu3qsJw0fkNn9No4yeGeR1XNpMDZ0s6XsBBK
         KEGLXLN2NN+dQge63GURMIfZId/X3sojJsU5bWG/4xu6tqruobq4sQEck3/KH09HlaDl
         2KdeYEmDLsIWbnC1hAI4WjGjnTvYJZKb2UditylXCylokTVF1CTqvdGYnIgKQcLSYpJo
         jkPkIa3O95USt1zoQHg/uY713VoBlayafHCAnDK2xnTMOYnCAr30dMLWMsDSAgzX4Xjq
         vhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881731; x=1797486531;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QhHzLS/HrYYQsmrOBtlk2x5MY9VElIImgCc7HSRywg=;
        b=zU75iVVcNU26wk8TXjJorWeoeYFI2nYcgmIasybRX53wstmlDAGkBP5N3IoQgFmzqN
         +m9m2MgTnIfutd18Q1RMhEAjp7ajjH1S1gCVDORAz83ZKA8GDFlS9Biutrhejmu5BLHb
         3cSdAUmB8nb2IIL3noO3lFpuITGP+M2vAhrG8Z562rNp9T/W4yjwlbzGizJePaVeQ3JX
         t4c0UFLorGnFfgqc/K2QP87TTHISN7XjaVcBDXxlHZPwxiyR8YaMOpO392xmWnbTvzx7
         kPH9W//GBGTF5Os0isDoF2yN89+UE8C4L4lD4LBbLl/WubQJqcfbHagz7XkSAoc4Z06D
         BVLg==
X-Forwarded-Encrypted: i=1; AL+hErFqEX8XgPXu0Y7U6V0B9FDc0e6kKtp8PVzaYUH/Yjnpaa4kAycNj6reT+EzbWR8I7xlzjHu/8Wk4JL+37k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zxidEZXEq1DS/X4yjPJJB3GuUpnoVvz7NU6jx8KYvb2SKJrof
	ZQf9StZ7V5NKU4V7vifY5721aLwuBKCwC8hHHXpXfX7U6QDseSbzh4WiHbZt8smNF/P2PYd4+4g
	LGnHoprPbXA==
X-Received: from jabko1.prod.google.com ([2002:a05:6638:8f01:b0:622:9529:ee52])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2387:b0:4d6:9133:cfed
 with SMTP id 5614622812f47-57fab15b082mr1315532b6e.50.1796881730918; Wed, 09
 Dec 2026 21:48:50 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:43 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-1-yidilin@google.com>
Subject: [PATCH v2 0/2] drm/mediatek: dp: Fix AUX reply handling
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes how mtk_dp waits for AUX replies.

Patch 1 fixes I2C-over-AUX NACK (and I2C_DEFER) replies being reported
as timeouts. The controller raises a different receive-complete status
depending on the reply code, and the driver only waited for one of
them.

Patch 2 is v2 of "drm/mediatek: dp: Wait for the complete AUX reply
before reading it" [1]. v1 waited for receive-complete or the 400 us
timeout status, and treated the timeout as a failure. That broke AUX
reads with a CSOT MNB601LS1-6 eDP panel on MT8189. The panel starts its
reply ~275 us after the request, within the 300 us the DP spec allows,
but a 16-byte reply ends ~440 us after the request. The controller's
timeout counter runs from the end of the request to the end of the
reply (confirmed by MediaTek), so with the default threshold (~425 us)
it expired while the reply was still being received. v2 only treats the
timeout as a failure if no reply has started.

Tested on ChromeOS kernels (v6.6; v6.1 for MT8188) with the series
applied:
- MT8189 eDP: CSOT MNB601LS1-6, CMN 0x1162, BOE 0x0e08, BOE 0x0b34
- MT8196 eDP: AUO 0xfeb9 (defers 16-byte EDID reads)
- MT8188 external DP: 4K monitor with DDC/CI, displayed at 3840x2160@60
- MT8195 eDP and external DP: AUX transfers only (EDID, DPCD, I2C,
  DDC/CI); the display was not enabled in that setup

EDID and DPCD reads returned the same data as before on all of them, and
there were no AUX errors. Before -> after:

| | EDID via the DDC adapter | I2C NACK |
| --- | --- | --- |
| MT8189, BOE 0x0b34 | 256 B: 266 -> 6.5 ms | -ETIMEDOUT (10-20 ms) -> -EREMOTEIO (~0.5 ms) |
| MT8189, CSOT MNB601LS1-6 | 256 B: 275 -> 12 ms | -ETIMEDOUT -> -EREMOTEIO (~0.9 ms) |
| MT8196, AUO 0xfeb9 | 256 B: 547 -> 23 ms | -ETIMEDOUT -> -EREMOTEIO (~0.5 ms) |
| MT8188, external | 256 B: 268 -> 10.8 ms | -ETIMEDOUT (19 ms) -> -EREMOTEIO (0.8 ms) |
| MT8195, eDP | 128 B: 148 -> 3.1 ms | - |
| MT8195, external | 256 B: 276-547 -> 10.5 ms | -EIO -> -EREMOTEIO (0.8 ms) |

[1] https://lore.kernel.org/r/20261112061736.4014993-1-yidilin@google.com

An AI coding assistant helped with the analysis, the test tools and drafting
the commit messages. I reviewed and tested all of it and take
responsibility for the series.

Yidi Lin (2):
  drm/mediatek: dp: Handle I2C-over-AUX NACK replies
  drm/mediatek: dp: Wait for the complete AUX reply before reading it

 drivers/gpu/drm/mediatek/mtk_dp.c | 91 +++++++++++++++++++------------
 1 file changed, 56 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

