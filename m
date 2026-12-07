Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644745;
	b=5DIFbFTngtMtPS/TYsgioz09hMO2OJLIaRUoB4Iu0/Qn6rVvG32HbRDzxEZBNyRsdipn
	 5aOl+AUKehOA4nqAkbLaCZKiRoQD89O04HGzA4u/A4sXiAv7xN5ipYXfX/HBCeKJm2L6G
	 m6fGY4PBy7vUaI3/NgkqOp8/flUo2tmY3ocj47MXsMhnnYFGLVe2qxZe+IqBOFiCJ0KjN
	 bqHFwX/RADC4Xc0XB8/1SynrZAuD6lK18d7wVqzLw+nQ9J8PZuDUsBqf9tDghUorzFMey
	 AV0CJD05ZCMerUjuU3PIn2XUXRbjfRRHAJo5vDci5Tk0K+BGFjI1W3FyPm307S7ahoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
	b=zGrdRxuBNRDuz5FLCLGjv1TqmcSWBFxB8sEHRQm3UlogQ98y561dUJK+V+xBOFfn/H/l
	 bOVXJgIlSaTTp2v7woRBLe1ZniGR7FQLNWi1SHoYXHC21+MZ3rEyraM3JqFmK6AwpYyYv
	 n29tSm7c/s5tYU+R38OJ5najkvwicggfHn5ln5dy1uovkPbruAvloBIbvJVfsD4o6grWh
	 mj0TImxqD7Fu3PKuCPeHwJIhN0ul4N4tZ+QbGJotOd93Vh0/Jp1YCHdPgkFT/oWdA2ucL
	 41VpnetPnXVwe70dvRGR+02pIoPnbyzRylJ2F02Bcs/cT1FjSaOqNhtK+wIMr5mZjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ob53MK6J;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C03606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ob53MK6J
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385d8a00598so4548088eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644744; x=1797249544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=Ob53MK6JSmAkBiAUXDPR6YYIKbUIKVIaZ7oFYUDuS9wAmsAzZWFaHlAvLEtILh35i0
         B/kaRx7SrL+qAiNDxjgQrpeDW+sMYqeengtzg0XOYNK3xKIftJcwtn8DICwI0dQs33aP
         OQMBtmryeUA9lra+eXIF9jUTDWJApa28YdSqQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644744; x=1797249544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=qH2yFAVG8uNaqk7YF0HURXI7QdS0852MzDZehGs1XW28dEooCi8+v20XtEQiNdUTiB
         WAxJ3B7h6JEQnFyZ/eAJlyeiPJ8zUfxT8evtAVSAYvnv0dVhNH3ftmQfi6qRXWES3I87
         a+rvXSK4M5JtPVst5wvuL6wpzFKRJydXhA/7zauLxzBvBbko38CRiSOyU5YTzhJ5k1N0
         3nOuNQ2is6jC1sIpB2Zsvg356qrITdlob3MKskWvCM6fe+7PWMTc2I4xE6k9tX2aMEDc
         I8TBC4Ku0iaVAavXkOO2gKAWB+KSbGjL2AY/zNf1InUARbvQLjAcrRCo2irhPOfNJKV6
         H7JQ==
X-Forwarded-Encrypted: i=1; AL+hErHRut9TyDe/zFq+w+JLCHW0HckM/9QIIsPAEGNjsAAq1qEshKh8XJVj451ziEiZdV04oZnDk+aoeW696Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb0e6cXaP7n5sx7lsGX/nN/t1O7ftdhtxoTP5R4ssTKSODLHS7
	4b1ZASrTQ4Ngn54x6Cl1OwEBPh1LzgLd6J28K4yiTFCxDqNbfc1MFthP5nDohs9hFQ==
X-Gm-Gg: AZFdTZeoW4hEqoMoXXqaoxoAtuCljyCkkWSECP312f6D9EOBwItyQgzhJQZcG04Z0YA
	wKZuEr0P5ztpc2uaEK7/Igm5kJwosctx5IRnI+RhEgRgGXh3niWVj0+n9qs0eqm6EjGJX/N0m2/
	NRFCggpuguJzgUgDvqNrt/YS8wzUTivI3DOjuEUwwvVcMjmyf/MWToUBMppzEs6m9H7A5CYyYT6
	yzllANcME80k7qWbmh++RJZyUl/egU880GW2jzcjX+obJY3FYDeOhmeBruCvrgeaqMgLr1oYpVC
	CoJJSGvXtoha3AmQlfzYWAwrBXUWDNE+ck/NTgzbzC/cCYkuxteyb2s09w3MffpNLOxU8dlkhBQ
	Y4prr+S+AAxbwkA5rTgxof3mPGX7o3zydGx7XMooBZQL3gpfwp0JUm3zekiSvHG1AEMVXqLOmgH
	EvW81WfNr6Kvir87s69bln++oU7QQYACUYdQk4OBk9AFQ/ZLgkTkUx96BCie5xuYtgZeX9tWwVd
	Y96maVJKviX5tu7Nbw8UjiLzegP0dbizHJHkRHVOGIK7IM+K3nZuooiey1k9JYN38mLCXA6M5uP
	dpgBPkvVos0cYFedxWMm3JU++2ztS4LXpFaSFlba+zh1KvGu0YN9Ys8QcdMt+rlHfh4ipMkk8LZ
	ETuD6LOy4hFIxlcDdPg==
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr9691910eec.1.1796644743999;
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Mon,  7 Dec 2026 20:58:37 +0900
Message-ID: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v2 -> v3:
-- addressed Sashiko's feedback (mostly).

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 164 +++++++++++++-------
 6 files changed, 163 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

