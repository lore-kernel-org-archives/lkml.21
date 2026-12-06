Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547051;
	b=nGDJvvQ06McrsaTJa3r2GUHazzsrZRCPgI7F+69spqp0GqHXCshUC1fijN/H+lUBjscZ
	 06tabsL8+fWtqrTy5wvgnXjRzXmu3jScEpJ+oEgAG4QMePXgWQ7PM9lo8rIPmBYbblDCV
	 TMa7U9iT2G99oi7le4nZAOFsgG26oqcS3+CNp1S5fCS39wG4Kq5nk/RF8/QSzKKnVi50o
	 8yT06KC7phC/oOPZXRSDF+8FjlwTibo95BaHE9y5pOrwlXAlEovEilf+RwyKwh9ncnH6s
	 s9LU/e3WIz19D62TZFBSfxWn7A4n1qHHkkQXsXzIQgxdAQIKJX6fTAYbXq9QK5u0aRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
	b=5V8azx4LiCMgT+UzGtyP0H+zxVgTNkPVx5hl5yY90XycApktJ7oc4niR3sRDtr8BwG2z
	 RYgYibg7y6mhzqf1xK1Xts+G/BUkG91icMd3Pz4i2ZEzOcltzJFNuB/Zsadp9xOdidKbX
	 HY+g1AW5/AIzaN/r7hGJzD4Yn3mMt9ls7aQr+kHdV1icCQbZ6b6zRrOKRLLWjCt8dIymm
	 k+EKMXIPQsYqJXBvXvR3tPj8kWETBoox9GRNzyylMnepIfJp9x4tzTyC1XOwlShn1PAFJ
	 /NV15xaXU2WZBA0fQvZUvvf12fVNrfMLozXbFYeuhZbn6PY9EuD0kVnN2Cngocxc5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7AeLJV+;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE360606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE360606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7AeLJV+
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so2873435eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796547050; x=1797151850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
        b=O7AeLJV+TbHfFRvBtVZA8wCOhfKlv4Ex0ZeCH96x8f9YCFc0MPgxAOydP2ELQPW/N1
         +vjfxhtM+v6VFRP/gc2Kizd96Lopb5IhL5Soerq8wBpuefgKnVNDh6agB0ezjhtFYQ2N
         2My2JBCLU3RZyse8hhXjn8Y2/h9uD0wDkt/w/aNdqdD8/OCtGCyaPSuZ6LTMuAePRg/I
         Ltats2uSdBe2G3Y6+fvFs+32AGsDABeti0/wd3upE4EbnRbAuac4gB9Wj2rxBYUnxDEK
         1a7Koo5WS6bPt9GmKUWmJWQWNsbnwZVkJrG89GqQxO5MY5FpoDBRbsH3gbyI+sNQuDJs
         Bs3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547050; x=1797151850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
        b=11rw8cVzKwfTeZZ9URAWh7D/RN9k1LTH+DMKOnORQm8lvvn12djcS+kdYAuClz9pQn
         tu4uxmNivkFUVR/RybfDOb9l20uXxr1leaAL4zkfaFL5bI08BBcf98r6OLSxs2Zn7LM8
         GPqyuWmrOYVmcMtILUCahTmL/VQl74vUfw5Rjhu972ndARLxgyUTHFdtG62xpaQXAWTi
         bzh0iJMd/j9iqFIqfBXToG5YRibvtrwIj6N9sSygoLFwLIw1RTfMR2PIIUQurkzl4qe3
         c7+kmCEomjW3HCkBc/vQ4ksLURzmmYLyqbgg1UXB5zvZOJddnNaV7iVgIeSChl/SyZUC
         jdSw==
X-Forwarded-Encrypted: i=1; AL+hErEaUZgBvnc/cbf5n3eRg+jMqKjuG0riZ/hOebLnTcCLUA5i3mrM230wHiccyMzK7uWDGHz5/jEJsljKcFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYONXUSP6G7hpYYhnjeWprupLcWrUAmpqXTqQ6T7IxoptETD8P
	CzngxZmWGXppTENRRhwUdsiKAB5cnWf+zYqjv/qVYM5xa6F7Sve/N0RW
X-Gm-Gg: AZFdTZeNhl1MHYlmJBP+QXjKg2NfZVnLbwpYCU28CIgZNs3CpvQsg6ybmot7noxFwK1
	YAI+lD3x+dCjBoA34eCEhU/7zGZm2lR6FwdaOnkliNVYIgscFS26xnNKapjtKSt9+Y6Lv1NIey3
	2WSYE2cfXkTOgfMe+6PKFYF9DMF94E1wzA8969sa9wkDItulwJxiiAuluMGNrpL/UbFtcznbCyU
	orLMtRx2H89cvZdDe+bixg95oMIkVdX7UBR95pKcEHdAluxHMhK9JBpxQ2nvYt4qSAJaw32LJ2y
	09vwqY2niWJT5BoevPn07hl8tY1fcCQzYqospjHvOSEx9L7cyTOeE7bqk1O9NIEtWiLyV8nmwaQ
	eEyiL00THjAJI/QXp06DcCW4XryuUFAYLT1VUG3qw3bIN9bXD3Yp7zZn6Pkg7f7f1Kece4MmPRI
	EFe9vT+oXh+mtv8FmD6xGWNEA+dEcpMckMmKrUaA70w/RktAJGxwGPK76+RApoJltCPI8wOPEYn
	cYLINj0p3ioeM05riZ86qsNJfnrbYpZwJumzIJfRkj2n2wH8BXTCloTYrcOdU+hEaGMZfnxPg+s
	NRoCZludYqKrf2x5o361a77N3lYaLK/Xj2Jn8Q==
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3875216184emr9340775eec.10.1796547050110;
        Sun, 06 Dec 2026 00:50:50 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:50:49 -0800 (PST)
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
Subject: [PATCH 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 05:50:41 -0300
Message-ID: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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

Add CONFIG_DRM_NOUVEAU_KUNIT_TEST and an initial KUnit test suite for
Nouveau covering dispnv50 head mode/view calculations and nvkm
gt215_pll_calc() (9 tests passing via kunit.py).

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c |  99 +++++++
 8 files changed, 399 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

