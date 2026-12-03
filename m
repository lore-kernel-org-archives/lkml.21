Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292860;
	b=Jag0hjAl/XhtBkZ6q9sD059VyPKxR0YwbDxiMhySpmSfh/1+stI8YOkDrqOJwZ3MG5Rj
	 j0+BuKFtjLR78yAf2udgZzIcblzJ15tTjhklYx5rSEQWLz2dG1fvX9gCTx1f1aWQHwAWe
	 USFIidKWRD+mdTERh5x/mRsk1yLh9yERHwpYhYguZ3R8+PTN4ExYjgGKap8ylg4X1XEoK
	 /u+Jdr7WAi37QQnnu/Py3q3z6fDSPeoG5TRcjkahQmNKtSGzdpz+i5g1AB3sVMVEatAC2
	 o0fJS97weIFLBH3Fd0hMhA/UeNA5XpwMcTCTHn1Fe8vplzUTLzkM+rxROhOA7XMZQxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
	b=xS7nJiMp4s6KL5NYY5gSQuUTvZV2OPkoLq0a87uShpkAIKvu8WFCz88MqMsathV2aRJ+
	 weJNPOlms92aoyZBS7YEk6vogWg+rscPZD7ywDzc2ytYoobKZlVDmjLckEQfbwlTbWQzz
	 YGzp5fYT/A89GzVXCTwIRgSN4vEShV5pUoC8hQad+AVlR2LhsQjBFyH4P3vg/luZ0ZpKc
	 yj4P19ky7yL7uPKwaLtJqcBATVpg8jiOHfLD5MGZ6aOhS2pFJG9XBrn4GJwFYkkHWf4Z0
	 QByaR8xAvBA37/ObFGdM1mnlrQxbctZUIHtXIcYg7dT32UwoNiS2rqoMKmVI0IBnR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LvgdDk88;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A022606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A022606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LvgdDk88
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so2440973eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292859; x=1796897659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=LvgdDk880+m6waC54QoRVwcPmemRKrnsQgRpeTuVQUxKIxJjbZmhHm2ig3JyhdjKqx
         Y/TcD/nfVv7XoS5TCDvOD+9S0K12QzIIAx20XZhWRzBs4Uh+xJBVcX/TDmoJ81g/2IND
         mpqqCDJEsvMnDZNMxNlxHbD6l1riXdASIfPNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292859; x=1796897659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=GS7nRanxM5QRhpYEQJI940forkP6+T5rg26rMJLkGnFM1MxiwFkksfR0N4urAXcm5r
         anBxr8H2+eo017AoqUg3Gg3g7to3uThuV4pr4wIyHivI+MAnfSbYMLSf1vJV43dQZK6z
         +3y9rs+jJW/MHvWqp4zgDsTdvrq94Sm1NxrUg0HfqiGfqwRYXC+eotNbi72/6hGSHHwa
         MBRUwSUuSJeacjpKikaOmk0EVV3xHFA050nVKn9CqIm0yRDGMB+onMUPW7rQAmRX0O6X
         0i/+yFhsodP4D3QdGsKbOAa/SRHJEMQiH/7MyT6hbKXdiMk5llIMzPQaNdyXsT7iPdxV
         oOjg==
X-Forwarded-Encrypted: i=1; AL+hErGe/18ZxuXyOaUGzct0YDOnwChAcd0ghWd+L1BWUPn+vHY7n9IK2W/9iX5OluN4qHbMdWXGIsUoAnQBYf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qcxrwc6boL/5N+CV2V/namAbi+wlucrF/WBhmtkJ0dZSJHOcq
	f/Rb6Iah3b5KjaOGVFJG/A9t73qmgVxhDMjvAtA9aPdLv/SIpzMotxkI6twtrqqnlA==
X-Gm-Gg: AZFdTZeu+IqFpSxLMcFGHOkVqyNtJ3hg0tV1tJoCn8wgY29R0FzWhFnFXLmSnzuRhtM
	Za27iFyzatgD69YvC9O2yxRsSLPm0UMMdbmvJYRQJ5QOlrkEbctAIHkMblZOcNQ4FWl2qc8fppi
	5g/W9LLqslVAEu/t9UqsSLcisA2dXfAo96n++rZ7aywYDB0tKI7266MQFz8V6o62d4V+m5hr1HI
	pJ9XQ33/st2V8EHBFS+UNG+Qhige/klDRIK6hcwgrX8TrWJN313LWhP+vvj6GlOlu4OPlY+hFvV
	lVxmd9egl2Z2f3K8pXjrrP+GLzxFaSMYU2k4zDVi0UHBPu8SBlCSgVqEkVzSDsC7kXuD878FYH7
	Qdh9ELiW8kdOSK3v+hwoIdjJWOtyJl2NP/X/+H90WpwW6V6XeW4tEabbf2rLA7cLBb+vuhx7Hzj
	BiQ0ffXGDzR7+qsdLbJh6bnaODFXUJhkDkcPIaX0FBfpfLNs8v0vFjQVASfWrW6j6/tuXMTE8bp
	hkmvI1LyuCUdY77kJ55qrATx1GqOG+hhuHmakt9vIo6kfmAfs+rySBIGZU43vMvyjbX+frrf017
	y0sCFocuvfOq3zrptnqbQwfgHx4O0CcO/L0DBqjxu8sqeqzPh2XvlHqWMTLY8y4IunDn647LyuI
	9J5JrSUC3fL2p0Nl6UwD8I8ZYp1y2AWquxQ+YEY8=
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr35710685eec.37.1796292858600;
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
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
Subject: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred compaction
Date: Thu,  3 Dec 2026 19:13:33 +0900
Message-ID: <20261203101411.3609533-1-senozhatsky@chromium.org>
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

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (3):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 +++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 136 ++++++++++++--------
 6 files changed, 142 insertions(+), 54 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

