Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832863;
	b=SOJViuaGWV/zjEqkz+NwxNZaT68MBWI1ENZCHki4Ry3bFu4MkBZO87LYftA2sfwjYq4P
	 2O2xc8xtQaq7Vk1kckW/4vc86K7J+9+9MqUYA/ak3wG9w9Ukvy7bp6+uTcbYJ+BQVQjxI
	 QJCuY1xm2RO3BkZlotH3f3cNVxnOYl9SKVuUdRw7nneH/RrQLddD8PsE2Cyc1G7qR3Yw4
	 Wc8/bY9WqDEjWSdK56yZT3tRpdWHgyflOUD1PalLCX4VoHAUNkdOz+1RVRuHMgJHSPzTX
	 TX7J83DViw//fdBAhTmaCbR4U5GiW1zD+xbvoBx5JFjbpI4rhHUWiDPCIXXFdBKjYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1tvsKtOgJ02AZz3fkz5T5hdZMTuiYLMxbDReXy9Otz8=;
	b=WjizD2zy9+FGArRkjnG6d1nUrLWLM/BtlzeWI+v+qKLUH7uNBaf54kCdkct9weduLmII
	 bJQ5vLf5cv4FJAEbFnZW65O9EtGetnX0zxsgwutU2k7WkzrXtG0770wKWkIaZKzmeNplR
	 DZw/yaWNozooqpmBEXi/AUbqb2a4wMYiybUP3s3rAvCQGiPKs5tvm88hZQvXpz3PC+Xay
	 dhhMdEJmcnb1SVrPFaZC5hDlh9ouZ27wUQ0IXOKosInrls4AFndPGrfX7ZvjypvbddGuL
	 YSbZZ355vjINEmNF9fY9CkNLSLGG/kGdh2IeIZ6Q3mKBQLZslJGlxnjr40W+b+1oTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSAAvzUI;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1C1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C1C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSAAvzUI
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8666b65d9a3so212483a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832862; x=1798437662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tvsKtOgJ02AZz3fkz5T5hdZMTuiYLMxbDReXy9Otz8=;
        b=dSAAvzUIGNkawn3vtY2pwGJtIwa3dOXQKkXJMCcgPMFk0evF+kKx2YNnXK7xXERMZc
         1X2nzJQmhDExuVJXDMk3K9XsWRrg+U8nEsloKL/VCwZYHfur9q8PJfsmQcqI0TsjJKKm
         XzjaNb3vTRVxw/xYsqHaOOywgxFDds/sjI2jA8OhJ3117nDyUq0q+NKY1ekiOC5uMJ18
         tfRFjJQ+vhM+vW5NBBTJoEjdrEjkxGuAWPm6h99BTW4ni8YG3A1kb7Bc3Hnm+NjMlGDj
         Rm6FG0DkOcTN+AyyzUecaZXP7hkAw+cHQ5r5KgZlqzoKlL4UQTSYG5AWw2ZRpIGNwIE8
         UQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832862; x=1798437662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tvsKtOgJ02AZz3fkz5T5hdZMTuiYLMxbDReXy9Otz8=;
        b=M6rSb10k1Wy9omtqtsa0wPqvNKXlwmkCMEvRPnzeDIg2p2s34Y5xB5PcnqptfDnkCq
         1K9whAGflKZAN+9Rkmx9iTTglANrcy7jZ6cagMhNW5AH1hspbraa7RVLCtAG9x+9W9tJ
         KeQvgv1e9GaeCdIMGiE7998dSoXaY8ioadOSJyAxFVrxdrkJ13HkH04TFQdSkYe+qF91
         ag+HCtmPFAi2u1CnsFYNy9GHYukh8sEbgGbFZr4U6ia8C7mcJXAgVnMGCC2PigMcJSnd
         pdTK0FxkiMloKP1arKZNPbAF/1TMg8MynMYpaMgJN3Mzr9x+pLDhlrrlnAgILEXc9UlG
         lMig==
X-Forwarded-Encrypted: i=1; AL+hErF6hTMHRBVZBnFuJqLWFTh/+SSs1lNRrKIviifNk6Ie4TPvwAf0VjZY8Mu8SXXME6qTMwyguOtvpR8hDfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5IsnAH4UQDHvXUMuzR823HEe9HicSZQtPCSjqP2M77LI7OJLX
	+Nrh8Sq5zf/mhEC2qT4Rb41v5EfchB2hnDv67gNLH6TAPb1Ma7657ucGUTrP/vDd5YSKKw==
X-Gm-Gg: AZFdTZfPLelaWZtXWILgCfL+2jz7PdLUrPrm5h1r9fFdksKiO0smerxceef+LegVxGs
	wXOLV3mgYwZ+4gHU6XPvWW1rzj1ZbR5ZV1OR3uS1D1ylT0iZsWjHFw8sxqXDsOrYfXDq3+0EnkL
	vtW8Znij3Y/QVr8xeu2wKUIBAzz2lixS/5sU8e4On/1EbomxD6zT2i94Mu5exksAHdX35+9fIRX
	QEjBm3i/El5bXKe4hD8iovqlQKjfq5jS30FB0Q/rFfYpq8LXgn+POUijxwIpT7wRpAqzPTnUJ8r
	srLgPV9ZyipR3yVFnJfHyOqVHSUppqsIPe5LV+Im6jRq1XisLOhehWeMsXHzfOhVDP9ob3A0Af1
	PgHTfgL1vSL5diPET0aFRovbxhYlH6QyNeaJzJmYE97b78yhxyHful66AhJa1BHqvcBkU7Q6JMw
	EkLtNcgpnGoE8250XDcGDBIKoPlcW3Ct7LZks+9BANfxmjNUrlPxeqO3Vbk697Trwi0w2TOdTQ1
	3KIkQlok9hZKGCFa8BlFXZJ21CIVyCEo2U1ZfyPyfHk74yrv+sLOpZHBqvEFkrmUT2R/i34g1Jl
	b3FvIMB7BEAQU5m4wNGXtmA1FobYAKB00C07UMl1n991iqW1Aj8HP0QDVmXKArzHlmSpbtYhhw7
	dB8K7pz7OR+K7HjYDt/0GNZ5sBQ9OR9pTud3MBZYeiXiKrdkeKiJudCT6Gwc=
X-Received: by 2002:a4a:e910:0:b0:71b:1324:ce4 with SMTP id 006d021491bc7-72ec79ab715mr4356120eaf.34.1797832862260;
        Sun, 20 Dec 2026 22:01:02 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm2274692a34.24.2026.12.20.22.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:01:01 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: saravanak@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scripts/dev-needs: improve documentation and path handling
Date: Mon, 21 Dec 2026 00:00:24 -0600
Message-ID: <20261221060026.34610-1-langerseth15@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series documents the intentional use of sh in dev-needs.sh
and improves device path handling during dependency traversal.

The interpreter is retained to preserve compatibility with
environments where bash may not be available.

The code changes address unintended word splitting, pathname
expansion and ambiguous compound test expressions.

Testing covered 112 regression cases and three reproduced
failure cases using a synthetic sysfs hierarchy. Android and
alternative shell implementations remain untested.

The script was identified using shellcheck-batch (scbatch) and
analyzed using ShellCheck. Codex assisted with implementation
and testing, and ChatGPT assisted with preparing the submission
descriptions.

shellcheck-batch: https://github.com/SethDoesTech/shellcheck-batch

Seth Langer (2):
  scripts/dev-needs: document interpreter requirements
  scripts/dev-needs: quote device paths and split compound tests

 scripts/dev-needs.sh | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

