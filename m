Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572946;
	b=KoD8v/cRgKj0wYbFwdOZKnYq6ZTtyL26wI4vPnhwh9OP4sE3drBV4lHhfG686Coafkxb
	 c6Ij3vzGPOS68SISr++faGO8d6okscH/jyGFSfoTFwxCI8FIMBoapnu7UaL0sS7eKNd9s
	 xj9+Ks5SgBA0gUyg5MGzJppkspBOjXKyO+OXbzfNXGWU4ZCQHIMjCmxsQaJyJxhmBHd4S
	 aj/Rb7rGL+4YrXaJDCNJoV/u0Q6KrFBPD5de4DILQJUcxorvybHoaASNFYvordXnc5PCT
	 m4no8GKRSQZa3H1+EJvxjGevII730oIuMegVy7xh5G+JvxhX90X65FHxIiXjPRc16fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
	b=obPSDV7oAG17ld45VPxlx2WFpYLnQkHcrvMYRMSDXqeEcBm0yP/NjtJJd+SHX4a+Eduh
	 yYOSPWdPlnLpaLTG6ro3I6DdC+ysU7cXePH/ot32Dtq/J7U8VzJxsuadAlCXo0mHTRIU7
	 fUfUfHqlXkXLc6A67fGvNcznWdWonqK9g50EMN7IWIOWx72N+lb+HGSs9fucJrBXSepPq
	 8SJunuPMdotk/g5KOu4ehWgZRb3BG0x1HqZt3LY9ykFG7zTjPOr/hmOxVZCs1pGd7VzDT
	 96PzIXLReQ+JFPAAnAC+/5KQb3Dok6WYQOJv20ZcP4XlZ96Jqq8PUYIjzDcMRJz4lGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz18GXso;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28B7606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz18GXso
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387504e1934so2670438eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572945; x=1797177745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
        b=qz18GXsorgQYk9wPD29xhRaUS9IutIKuWAf0HfxgCiVM3qAynry9/PDCOB1at4osfa
         UlKdze6yH0+PvKNVcmmdZP5QMXZqVBZItMe29VWSY8zy5udM2VpGcEpu1req5UpPvVz7
         DwYyKlmj2XzR0XxVQL9+PJ1BRXmNRqkwBQZUsLh3kDKRUBa5B99upjVV1EzndIkhJfVe
         sepwB966ycyTMGfwnMA+PA65X/+rQJxfBnla3FVbruo//mejCk0+LqYGB+Kdy+K75NAs
         otjM3T+aGTeOWVpyAn0IzhXMGR9IuGLnQtewUzGdYpOAWkiWJzCJbJC4m6pkvVd1sjY8
         4l9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572945; x=1797177745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
        b=vAy8HS74uD9aJSzSLKrUu6EfEJNFp5+1jX11E3GI+2fJzsvtdAaC4twqv5GvlP4Dio
         u0zuI+jpYyApYZ1nt/LA7FBEFAvT+s4QslFV0jHrZH23FbGSpsgDq9AnXyLxHP8p6Tuy
         Ax2Donx+Pj6B3xOw756s2Dm1b6tHPz7UJU193x201FdCEI1GHMixapyIZoF/4k6iM1EW
         4pzxM0bn5RqVswggriQV7iiO9uYCVbYROVXfCHZos/wWu0NLQtMO0MbRBexPtHW/kfdD
         340ql3D0MZLdV09lw+0RvON7I6Cv0YOG3VZP9FIb3/Bo2+kOfqYNeTBkF+wngnrlng1N
         li9A==
X-Forwarded-Encrypted: i=1; AL+hErEgoFWW/gT+56qfpsArtb/TPh3ceiAjlNv4p/+5mvihts30CRyqPHV4hAockCzq4NnsV1CRdXFiUJtC1e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6UNeQOPaCRXSILndv2Dj+czVFVMAUQfU8CQPt0fFqWU6dm6Lk
	m/sGnvZvTDRZOGNooSEpod6IjvBbrviqSOto+OsZqn5CNChnYyfzOxX8
X-Gm-Gg: AZFdTZdcb74TECgnK9HZt3KpW1xqeuV70pp/322S9pOStskwrX/Iw1JMSS4KcHu9/nQ
	T+CAK6jH67uR6SXIhleu1+l5lqUj4Y2vJYCkRKkgSTwhM5MQkyUv4dwyKkx1bjLAmUS1fjUolD3
	80Xu43PE3eXnu6a/YZwe5TMrNBCZl9HdEyoYMfq8gyrAPknW0ZZs+qDWhVgM3BBO7CswMXSpSFm
	pQiXh4ib0bdw6/aIeUhj5okz8doreht92pSVnzu8h3BYdCE60E7xgzKT2GXZAP+2WMRBZ7+TicZ
	hoKtFFW2vPHzHNPPSw1pspgzymhe2eYHSvgAxAa5J9quYiyVhlEcHXaKsbLbhVcacbjJvgCVOUj
	YxGYIseyyHOyiVw57yzZz3GQrYPQWgA7H81cD3Dae3KPBKd2XeOX8QnNo2j9w9MpWU7RK8VEMa4
	6yxMI4VGw0o8x0+DpuFJdsmP0F4/3CR0/iwf8nepC6w/Bfvki3onh7XsTDAq7lkN7JOwYAre7cG
	qegX8kWf4Ot6ARSYwt2L3Jx9Lbdir9zXSQAt2KWcm8sfno4mJWnhO9C7jmLDcvLZOCkNUIDyr7P
	A8tgxSaWnOkYcyCsjrbWZxfJH8HsKPbD++1H/MaeVrYq1rQzRcGMIhx+HvA=
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id 5a478bee46e88-387521ca799mr8270983eec.35.1796572944458;
        Sun, 06 Dec 2026 08:02:24 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm33058366eec.8.2026.12.06.08.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:24 -0800 (PST)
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
Subject: [PATCH v2 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:02:15 -0300
Message-ID: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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

Changes in v2:
- Pass a non-NULL nvkm_subdev to gt215_pll_calc().
- Use KUNIT_ASSERT_* before dividing by M/P.
- Verify fN and reconstructed fractional frequencies on both sides of refclk/2.
- Build each test file as its own module to avoid duplicate MODULE_* metadata.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 421 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

