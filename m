Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612076;
	b=TbsbxcKreGojI/nW+ieStif/Vfp2tY8t5w3ItZIfFMsoOf7xwK3GlPJ84SysYvobJNoX
	 6LSOFzglUtRL9AVN0sHpojKbCkFJ0pZw7yyR2/8bX80PLs6JIrg1TMtNyXD7v0fpiEYsL
	 izHhN7MkpWSkUR6jQ59Ah14guUEi0qFQt09ltDes9MPIFUmkT/MYJEg86OxiisXTboG7g
	 PqXeMNyuQ7o7N3xbVD8jOsFPkiykemqSSN4MGtv0AcM29ywIRX/Vd1juwhSuCWK81fs/J
	 ZjmlMS7izyxT4P0KeQmrFbjaU7JQk0DFHYPlp4grbQeqEteBjWqy/0as53RSIP94aew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
	b=GoSe7zEz81Ue2JAGqBFfpp/nXsKNazDga+agZ6JVwgQ7HtiJHoXcB007BIShGu+1mP2q
	 +KdIxMnS8UBSQ/XrpEI4qYl4sNUHNUPDYzzompdgYDg3hDCNPDexynnmVI28abxyd+WK4
	 WXUN0wqnbaRiWdfpwAKT8FonLaqEF+PygL6y54Et5cyvIvM4wQIxbPcLj96CJagpE1OPX
	 7IBB4I1MsUAfTfMvSkO3qf1Jh1bajjRGD8ClJ0yFlMmpegSOCD76uzc8MfMexo3idt4a0
	 kum49RCgmgDBq2tAf63M8a4AjjG+hYrX9W5HRZmQXcwBFggQq8DMx4Ff0KJDE8a1xeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48469606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48469606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4083980a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612076; x=1799216876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=VsGUY5ZRCQuW4atOg+oL8mdlizHX243YCN4jM3ONQFZym89z9pOxubQ5ygZqdYUZ25
         ERcZ7bljMemOUpkUcvPdSG7IQsORGQtDDNZVibYAhVaCeVTqqVE0SsKUa0Bm6CbxGHeL
         v3+XCrnIhq5xum6nt/SClC8UwbA2fBC2p+tINSxuL7QgEYAOktzVkGN1QPPLupkTQrRR
         6J614wQe/doz8b9+6Pbwjur9cAHXOWJ3yIJetIIcWAF3VWkWimCF5EZOLWjvyUmHTI/v
         PR4EbQrTAebJprVKgz4+WOM1ZyzIxZI/J9/SVjX0yLfbA8MMZRDfxUx/vHz5j9cMmsGw
         JKUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612076; x=1799216876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=z7D2KgVwXPhjJFgZjrYUWNtXZKzXmCJaCV9P2KrTIyv1eG1Wb4iyPVcFviGkgPkgaX
         Hs60hcwa6EtS6QAQMAYUSx0gXtFpPp3k9n5/+PxsPiL0UDgYZ+x77laQdcV99fKKby2Q
         cesD34HECphI7cNmY5XztUzByshzFjlcBlxiskTE5tJCeFgxEiFFKrcyuHTNzXHGQtin
         2PnFRfPnDOquYcU41FIVHfk3CCYyHUZbV4tBeJSkjV6lhp3n6I4b+G5k1neXONIK/i5n
         1GGDD97MrO53IPK0ZfXd5lZZ8XX+yNpcrWahTg+rvKikubESB2JvhZEuN9nDmpO/1UiU
         0BCA==
X-Forwarded-Encrypted: i=1; AL+hErFgE2C4GjCsGenXAH3nISfwWLUuiU1FU8B57JlhGZWvGSvFcrgNBepw4a1kUyJI55RCPGQnFi4GPTDrTJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl68TkyZQ8hL3OtHM+75526xRI1uWcRCpRb9uEZbkFNq/bLjm8
	1rPQeHNKwfDhG7lkYUSmtXMCkYpLCgXkaTiqoOdmNKz8nVkmLMCQgm1o
X-Gm-Gg: AZFdTZeRj1qRHCJrbDlcakYh7XSTkyhYHG5OKZr/VUzBF6AVBeUs6Cdw367qEf8e9TW
	ecpKG2Nyjxd1kOHwSL0GR+TJB3sB8u5PyRWeEPLjRnp9U2B32h2bbbrBaa9IIfDb6bbYle4kpUo
	xRlteCC14R+WlXngguIEWExTQn1gFn3wYGJ3JEjAD2vBIk3O3dMyC5lgcujBYej3BrsvV6X2Z1G
	cAy8ApDxjwDTLdCXKiXHVV5WeZJGLhaYtd5bT9RR5XXdkhDZ5uhAnARvjGR79ET4bLIbSC7Sk3N
	RsMlnW4s3Q2je3C6fRbW03L7OUbVuqHmjQtsb2Z2du3QBRU2Q3+KutDc/uiLkd8wZFvToUdrUje
	YzJk6zTNIW0BwfxMv+0762VnaoKsOk0aA05n1hQ8OpTEt9MsVLNX2UWAxYN2CCLsWuxJdrQhK5n
	9yL3yoGHp+C/KEfvKsvmZaIIYi9appzyDR2nLPCsV9KRYwwMXcrE5xlRxeUOtWWNdSq50XF8LKg
	gG+iAXRCMnXDA6DKFUtFsQwWKbAfU5S5Fayd5/KrRR442T3PdMiulilIQkgG946YIHlX8JiPzq9
	cCMEXKcCD11ZzxYZ3kBtHYLMOkZmU06eBm4=
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr19674391a91.5.1798612075556;
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Wed, 30 Dec 2026 14:27:47 +0800
Message-ID: <20261230062749.1388607-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Following Jonathan Cameron's review of v3, expand this into a 2-patch
series:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop, dropping
   the now-unneeded -EBUSY check on loop_trig->task and cleaning up
   iio_trig_loop_remove().

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c (Jonathan).
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 45 ++++++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 +++++++++++++++++++++----
 2 files changed, 65 insertions(+), 20 deletions(-)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0
