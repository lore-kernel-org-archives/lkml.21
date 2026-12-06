Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574079;
	b=FUit3uzL7MjquPpgcOWX43o+VVhj6wD+v9Mwl6dWKn1aDZD0eDf+c+v5kO+C0MCbpnX2
	 z1YOZf9b7dV10OjFId/JUUHU/lNVPjBwRdEKMKFbWxOeoTT+IonXEGpKHMJzxRygHo6vn
	 dqh8V8R6sRmtoeu3o2qamrNSpxnmI4vRM2rl9FqZkkjnCSaLU7jicVHQdVgTYzRrcbkFE
	 cCY1fOg5rvVPfIX+W6sdFm0bcWivNc8saxWDmX1HoDu/Fl6wq6B9YT3cFAhszmi8BSLd0
	 53UZXu/gDoDx/yIs9sGPaDmS5uFjOyI91LICDFM+Eij8d2Zaw7y9c4ApLP2HEkDsQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
	b=REu0EYXOE3YJuEJvBw+tnEF8nbrI7iuTykxtHqqXrSz+QJiYvUPMj7RHQedb00sf6G1B
	 P6vV7QwOQIj6A4i8KCHZQY6S6+thvGniTYvtsWYySohe70qTcX0sstccRl/23zFehwjP0
	 8GNUmVmvZ1nRvq4yaGx0w5wbI+hMMjKmMt4P0uJLT2udpgANa3O5DOQ6AAy7WBHoorUtC
	 3i+b/3AjEr+pRKsu2P+tL4ndKkZC9B/9xyQ8wtP7YBcPUo525O8mzZV9M2/bU6XBAZHcN
	 sMJw/HcYHSh77U3uRSaZr/TpE9/jFqsWJ3qBtBhtfDEiU/rftDn4EG3s0mCgNnsRg5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogYgjUjJ;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1FD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogYgjUjJ
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b59dfe466bso3253734c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574078; x=1797178878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
        b=ogYgjUjJ6P7QckyTPQsenAevRz24ng21K+Ik44a7L0PDpkZrSBNh/5+kS0GCej4xZz
         8MNLrKR4+aOskjZgIJUDgVKxbO44Bibm3byU2z+Ci/u49I2dCc1GS0jDy7hfKvwfFWEl
         x6eZVe7oO1oXARyMzLqtam0EGKiQtMm1hIqvnjN+fFI95pmUjf1h8beq3JdVkdB+GfP1
         gtRlP2y9rF5l4rmh6mP9fWV/GpEXhbUxBk+QBqvwV1QEO/A6iTU83JeZzYiUh3Trn1ek
         k0x3JEh4ZhkgVWGXTVQD5q6pX57x9EyyHVRrJZQXn6HHDhLEX+ZzM9OO9EVMUcQkTV3U
         3w3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574078; x=1797178878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
        b=b+eBG/TlbZwIuaB4gnrtsrPthnpzg/evpXgeEoaFMtBYKAYQyhI75sWqCGF8NeqHk7
         7+qdFdygdVKa7rSgQDIcEOY9mULHzm+Ol2fvQdvYUxKf44dyWWbFyTUlZsnmMPFlshdG
         sxAIAUExe8i3yYYNgRsFdKbZvu+HTJv2uBMyra82DEnxzR2TsiIj0VSqmzXQQ+Wkjaam
         eqWNLGIG6Mdmal7Mcab0TZR76gmNNZ8+1/FJ3m0XV219S0QuOl1DlTb8QDrSb8ceLQFp
         DdjA8n3A2OytAgwzUiWxNgI82hmVydfK+a5XXLRBA6oBq4XCkDfy73g5kD65Ob6TWBVp
         s3Ig==
X-Forwarded-Encrypted: i=1; AL+hErEJsN/GHjPLlUnmirp4QY4mAl3g7e22T/OUDgE+KNM5LXMduMH7ARGn5PCI+zamdJFVyzekOzIHgPejbGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yvhEnMJ+tMcK+iZHf0/xxW5LVJJqxEpRs56FtVXbmRtocHc4s
	Bx57DV/Ytfbx7jQW8OQ+1bfEc7d3raYKOQWTTpq6kdPwlxZVXpWgPyTx
X-Gm-Gg: AZFdTZcWeXNDwD19bvApmgkBv1VBJeGY90h8JERJvYIsVocEyquCtvcJtp0jVo520DR
	kQaMocU2PZjh2JAGaW2l9FOTfUBcoR+LbwwtNqY51eDHFbI5h8VntNxJds83y9PJy4i+n1xX7A2
	X1aHz/AUTJEsRhhmvpFzS9hrpJTR4ZjBhYlKxXigkWQkRU/XqyBkcoK3SqQpHK02LKYmfdrQZTn
	txtCPzGJ8KBEHHcY85lwNXnM4kFugBF3qtcxJiKk8Z4mEhH8UG0lSL4+crqgdBS29aEHIgKtYCn
	QujPSpFtuQQ+mfVYHPOjP5fbs5z062lcADGtXFgG9qJ+kzOxvM8iJjDBfgt8zzrez4xjSB6hrMe
	3WdyH9phPUz3wQWogZ1TZGixQoSYkrsoXb+y57BuIdwBKYNQ28N1nEZ9BOU9geQSEiQ9VHFsGIz
	IUoKXk/3wR/B0LYUArSiPRR4wXKYiifr/cNP/lPJrJmgCmMG2VInFofnxhXMIp22VO7EeOfk+cq
	DJ8G1rTq31Cm3DkzCwfUt3uCUsj7k9mXBPxvYQ2m5eAKj482tD6jlIx7ELMAtPBm+H9oZXg58nI
	Quco3Hu0y+PIHOq0gu0Lqiy5NhMtPGQx8Uzx1A==
X-Received: by 2002:a05:701a:ca04:b0:1b2:6a1d:bf58 with SMTP id a92af1059eb24-1b5d7118c60mr8303383c88.38.1796574077789;
        Sun, 06 Dec 2026 08:21:17 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:17 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:21:08 -0300
Message-ID: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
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

Changes in v3:
- Update nvkm_pll_test_gt215_fractional() to also exercise fN >= refclk / 2.
- Mention nvkm PLL tests in DRM_NOUVEAU_KUNIT_TEST Kconfig help text.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 422 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

