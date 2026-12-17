Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470304;
	b=vFuThxL8fwjVRdxNMiqg6j7YEznFVTVhDYZtNEy3M1Nl/IL5HkLB4cZ5A6Ts8qatpFm7
	 CcO4f7+SW93rRF2/X2a02c5Hf/BnQB11j3YtAEM3EKBVTTAtTQIJHMyuKzg6qM4ZkHdsq
	 8mTalunXirLLIDHCzIuwTt86S6yg0IQplWTVNZYWVrL3eAjtyI5odOlX1rcHp+lxGtYzM
	 v9AsLskDgDqEeoTyBgiVLQzjAHyxMur9254AbJ6GTURvoW8UpOqTntS76/dk9y+rYTIdW
	 l9m4NGMU33tKxobRtpZb158e59ncV0N8FhyTQ528PuoCxYyV5rWZhwz5yrVmgidLByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
	b=FO28NsDOTqOc/7qTKt9po5dBpzgIwhCRlXh08Oo3jfp97Y3VylRZwtQRSR0QfmlSoWrm
	 xhgPl9nWwUOxDQ9cz3hO1UB01rtVapNqzObtXbb8In9JKXS18tB0gAwkIN68AkKX4NeqV
	 uGmuYK+4PRTGJ5S3IYFWBYoiUkJ7WJiRzn0gAf3XdUGza+821JWVat/JBqyf3omOWvA8U
	 bHqrjuMBloDUJ/+cUS7UYDnpHkBBqjt130EpoDpBgOOpdIrNYTxG3eg6cb+bD9J74Rrc6
	 FTOn8aeUhHVdG3LDlwzcYSh7mvlZc+Ln8chVH2kLBVzaWB8s9Ae1Pq5EAsU561nnHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LIspfX3L;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447B5606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447B5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LIspfX3L
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b962fcc344so88902a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470303; x=1798075103;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=GWEe3mA8LjBognB1MxF1sYEb5A89X8cUzjgH0rFNVRBje4991rSNUIKiZYsKPNSU/7
         yxmouTY2VfnRoyebiyX5BpXY9WqM+EWdC2avYY84KIrN7cRv4O51SzraMYb3Wj6iAMct
         TIgm+AWzWhxwNuFJH9J+PUudPs7srBcEgz5kAg64wvcrl2xM8s1Szw60c/vOSriMYrvb
         5M1i0ZFXoZBbZ5lBjkOPGtnb3+KwaVoPLNxNK3kjVZskksJ5XFqo1QXYQHKnIjHD9945
         g083x+8+3RkP2PC4kw9vQntzPNW8OFrHc0AZy5HkOwnNK7sVi0fbI4LQ1fJ5UviqBGV2
         IaMA==
X-Forwarded-Encrypted: i=1; AL+hErEN5oboB+l5/hXjqUX0GKRWss5ti6iyvtaahW/auvO0l8vvnnP7dA2p68SAcbAIOWSlstz33HffbPqQcpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHg4PU+3FgZVLCq6oBTQQaYv8lmB6OlPGVaPCz6UIBaZUTHEYK
	BtyVosut4K8osSUcKKAaBPuXG+MVR8D1t/rMptEss5hoELdcILg4xARYLQIt1Ts9pOGuUQnNCBG
	ijc8W7sQoXUYGxo/Wosbs/vMFJLDQcpatKpH5EAOVrtX47iOCXao8Ob/65kLHUNnQE1b9oeqWxp
	HnH3BXEuZKoARpi7IN2zO7pKzBmVTeQwjMWc9HyY/kf1hts/mG+u+ttbiJyF53RjSLFpdt8CQAl
	HV5WJpweG+LGHAWqxmakBHz
X-Gm-Gg: AZFdTZekDaNkIfQKuv7vpRrC/CLcJhvmXsFtug9NM927AMsLFU9/LxG5DqpdHlJZUZM
	0Awr6nbjqUyAUwcib2BPU7rpDjz+6LqqzLrIxljmwVTFB94pjDDt7nQ1oeVNC1RQvrmIPKNz6bt
	DPEPDlAmjRSQI+mmug6Yqj23pFoILDpxbA7D0gabEvzUZkbqC400Fz8Y/5SM8TTgXkI8u69xG03
	mn0PKk+XSy92PXwHm90htT57r/7w4GHxY741KWv6AgulmlH9Fuc5Jn4bX6u2H23+pJcI9SM5lT+
	CL80dqwjNdu2OTS+/ZcpYBVh9NHGwqgyOB4X/oSj5u5RqQQkmZKOckjKZSbrj7Iyt09OIcjCW6Q
	SixSReGQ42kWm1z5s6M6An/8pT8PTifPfRUtMYIZych5P2hsBAv4xBr8GrrIN3318pvlzqtrExk
	GGWalQzGyo4Q6nRx3mlCvoYP0uoqv8QvpDUiJ4YuwnTExtzp12s3Y=
X-Received: by 2002:a17:90a:ec90:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3b97025ae69mr51734a91.33.1797470303460;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b96b148b36sm191347a91.3.2026.12.16.17.18.22
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eaf4e4f92so4037381cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470301; x=1798075101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=LIspfX3LRle/NAGXpmurGIWMD3HfCMmdGNJdKDpQJIRLCttab5c0ygNwTo47By37gM
         lCAOW/ABDuSu9Bz6pd3QLoCRlIduWQgUZUBlF5iv+5LJwpJ1kdmuMYlBJIGAnON6Oxpx
         07Ni4PRLVj/cGMNT/GsH6sj3h2AkNOKxliMCY=
X-Forwarded-Encrypted: i=1; AL+hErEEs46I76l5oisEvT2aWJRbZa0lvoV83A6OLx/c3EDVI/D4Rd/a1ROYJ7qS3gf7jvsaOkNtsmJSWfDWj1w=@vger.kernel.org
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1090271cf.63.1797470301129;
        Wed, 16 Dec 2026 17:18:21 -0800 (PST)
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1089761cf.63.1797470300455;
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 0/3] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:14 -0800
Message-ID: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Please apply these three backports to 6.12.y.

Commit b6e268224cff ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.12.121. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

6.12.123-rc1 already includes the reqsk_queue_alloc() move. Patch 1
removes a stale comment so patch 2 applies cleanly. Patch 2 moves
reqsk_fastopen_remove() under CONFIG_INET and patch 3 removes the
now empty net/core/request_sock.c.

With these patches, the failing UML configuration linked and KUnit
reported 360 passes, 43 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

Kuniyuki Iwashima (1):
  tcp: Remove stale locking comment for TFO.

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 105 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 ++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 106 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: 8b07409ae2fc334d1930d5c50e72176882a8865a
-- 
2.56.1

