Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174449;
	b=tTXLpfdAT08Al7FoBUpXTlJDa+mAMHoqB+yYgiN13zorB3hMkKlkAqBoDK5egHnd6KV9
	 eSYv0nWit4gntXMvy/r2qRrGO2nzeaEhHMt/MU6YmHp1451lHddisspi35d8qMV6DXLW4
	 TBUO9j80oNi9hcBOOg9LKmc01tpCetfsKLZhqxrmbCgQg2Alo//HqYiQvrXYxpHks/SuA
	 nQl1mvPn+2xtwIebRUNjQwKGdYXZ3A7oYcnb9HeYhH3qdJI2WYTNoGYMQXNawEB4qzBQR
	 u4uNMch12op+gi/I+F//vwaQuLObTtSVraEo3YiTUjgRtzeDZ280gK46WLdQoztyPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
	b=LWQUFTzrefPKTpxloWr/r5bDP43sL3b+CVEscfmD7kMNHqwF+7fby1sZ53a8mI8jP9VB
	 krN0aYo8J2LPZlMkrx9mpERCSQNVqOnkWxtHgZ1La2OrYGnQXZL+9B5dfBrIIKgCGnNfY
	 6cYZcuWpxv1oC/aBUgANFVa/oE3dUhY6PrRAFdZ/58Wkwl78SyJBnnVYCwr2Lu1klMwNF
	 GgvNBoSVFDrYRZcIQb39XSFCXG+wqJoEJkUF0yF36PTagoDFmXZBliy5uKwSRmOaG3Lr1
	 aDZTiiEiPynoj6IWfCagNZxp8KddFH+eu/gbXATtC1Q6WySWhNzbBHq6Q7HicoS8Ffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSUf+ztx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA9C606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSUf+ztx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d1859e1cso2017936eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174447; x=1797779247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=jSUf+ztx2q9DKMQQVrAMmjV8K1Mco33mqgbrnKQDhg4i6izFxaQo+vdB9c+QD5YooT
         FZ9+dVseXpRF1+6cJNijEgC5yasD0b7OMT3wjCwtybnAD+5UPJ4udJstgwvq1Isgwonn
         g8Kasw2RaqYaw9z7n3qsMSKsp/lNLVu/VL+YldGs4gsVAP8qp4EodjzwKwlfp0hQCmQv
         RZ1I+MeK86YHlJZ7i9lnM8Bv082cj16wJfGQEpfypBLuVEoBktvMdeFLkE/kYkA0jkCR
         dM4DQIBKlh6iekyQgndpv181vDlVcgIwH8QeCEWKm13nTszg89UFZgI2HASLk/ydN0gh
         I6IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174447; x=1797779247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=m3+9ghiYV5zUAAsGoc5M6/Z7w2XmWhkfhW62cSy+y1YPHOQ4eqfqdPilyfdb9rj4Hl
         bvdN0qlClfS0CTqiuWUJQc/ppNxVhNbtLZjgWYx4en8g1+Hm0yqhNQs33du5dR/7FphK
         tLS/8kJU6pt0NQJoMN4wnvTH1qFVO4cGacccdBryfeaK6Wm01jNdJyV4edBqqdKBAi8Z
         CKkO5oFk+j9R3/ekooKLGbyZchOEqwBJaAZU9vonkN7dELWq67z6OWru9uQ+/E2nudOL
         s20PPm8CJ5yEOMuF0xenLeII5xY73tvSgcgMAO6d3b7dP9vRtysEdtbXKJ0NT/g1caEO
         qzIQ==
X-Forwarded-Encrypted: i=1; AL+hErEdGlUzBRST1lJujN7v+Fst8K7dQyDj6r0B/BsJHd71lZc0a4rXZYVN5qMsVOCRtG6zhYKefDJHd974+6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXNEDSo6QD1ZY1HWjQm70P9BZaA9cpzKDIjCPNsrdf9OhoF9Ae
	SFUvMh1SmMY7aY/PTfRIIurWvwg02VuPJ1vWcUBqVHZhCGcs3nplFxWJ
X-Gm-Gg: AZFdTZc50VONTJEPySVwb0v/44zThepP4rojAy9jsjy7kNi8uziBJAAYQNdsSBaP7C4
	tsJLdu1ytWJHuSt+QXhtyrtM2UTHdhBFJeF1QMac2H3KJthTfNhXn1I6rQrtz59Ku7gxherrYqL
	efqnTV8jUZNp8tpM+WVEsB/YjEQa+GMLl48mpHhZhWJF6n3v+vcwzmLqDMCJz9A/j9lpb04c9ir
	vyqXC25i2n6jTXLEyNoR9jEt3FU0HeH6Dum9hPRHkZ9d3N0wo6NGNVqdG94sjRKgJ8QWXni76Z9
	xc3GdOPDYWWwG3roAukwdkSJT4ahtGAWk7URG0prmQxHt1mO3SVvtMEIZkcJ+QES4WgIlX664XB
	+pXOtUNU1+Vfw8FpXg+x80A4EJh+bpRNq8VyrbopzoYj31gDxVoHNqO0rAbLnwv2us0hyRy+iv/
	y+r0kLlEtF6rBx2n0Qwo4lzBdrrcpiibpLLDGkB9c386H2p/9/Mw5Jj0ez5qc7X2SKrRKVXboL0
	ihWQi/3bWDIdr05cOji+7g3m6F0OGeOzpfe2eEcOVct+BEYvzy7OPXIOtMK7hA91YYMJ0qEpWSH
	7V8E8xxJmqhj26djecj8nAhcTUZIUAVlQZMs2Aw4JfXXC7444UKGUhQ=
X-Received: by 2002:a05:7300:1486:b0:381:761b:f335 with SMTP id 5a478bee46e88-389f4c1b4bamr6581295eec.6.1797174447055;
        Sun, 13 Dec 2026 07:07:27 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:26 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 0/3] dax/bus: fix error handling in __devm_create_dev_dax()
Date: Sun, 13 Dec 2026 20:37:14 +0530
Message-Id: <cover.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

While testing DAX paths on powerpc as part of HVO generalization series [1], we
came across these issues in the error handling path of __devm_create_dev_dax().
These fixes addresses memory leaks in it's error handling path (which are
unrelated to that other HVO series).

[1]: https://lore.kernel.org/linuxppc-dev/qzfluc4f.ritesh.list@gmail.com/

Ritesh Harjani (IBM) (3):
  dax/bus: Fix dev_dax range leak when device_add fails
  dax/bus: fix device name leak in __devm_create_dev_dax() error paths
  dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

 drivers/dax/bus.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

--
2.39.5

