Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563659;
	b=pLmAhWnfAdUCy1XKApLutNi2p0JR7x1EftqAk3QkjkDyD1AU0GMFeUZf1xFzlv3/Fh4M
	 9cGTW0oDoUHbj1MYV3H1Vn1p45YxA1SYeowUlmKgWGQo72OhnjndrrdJhJnEJzD9DBBb+
	 i54Pm3VoFIQToxAX9niqWkF3ErTZgIqIvkIZkatB3+jRRL3WIdhjE6XuT4Nkdaudc0PhF
	 gTmS1pHLXNAdRFjRCkNGUTA+0y76A++imgD2t0Db34/NmR7hK7N9P/jNyx2JgqesMw8/B
	 MqvPC1lvJDowojOPJm63zr80oIRODlpdgEgoyDP94J5oP3dqzrZZAnXK/AmJYRi+6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
	b=OgirIoRpaDaSE9k6v2j9/Yv+aOVBSXNKHHAcXGmYBjMGzWStxd9AF028t/Mjpf+jxfId
	 Ca9BIDA6PrrSrtOkdVrrejjizVptj+vgRTK7McL+dVdHSZLzrwPgTOa667Ph1Dba7shtQ
	 kpSxI1r7xbhqqncMwumIHINqIWHl1cg0vVphFLBdYhI8ryIsOpyF7I5WhFSyZI4IHuO26
	 lATCMCVpRKBwCnKCOo1Qwu284dtw7sx0er3vN/UPjmMzzamem4fMKwqvquvh31nw1GXRn
	 yDMw4MgJsEDHVA4GhFGIVAfSjrsnAS4VGh6fcisKhczPL8SN1mVr7sFld5kEgTwW9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+6rbSsI;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87029606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87029606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+6rbSsI
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3597401a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563659; x=1799168459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
        b=w+6rbSsIcdP0XSXYBXIlQlFDmOI5V34HE/mqKfeKhW6nVRuFRI9ugCbJzMJ5qPTYwz
         VMjYDK0DBVculF2zH6os364UCVOi8GQ6owPBIFgJcGR0RnAqL9t44NGgaNSa8RdseRRh
         MJNYRuGoeFF6JOreLwNQMgO784Wj5w8Tq28Vuy0Jhs0t3n4/hNkSP7MomNlt3ZAEqqo6
         xr9tbE8cYdX3HgtAcmq67E9xzt97jvlsQ5lcIXYXZ1UB366Keh2NMKdBplFyx0bnqAmW
         a+4oammmpDgLEjfM3CKf0zrDN2Lv1t9tmQLNqPDdMIJi/BTCr3XQLcv4Lz6an7tppZe4
         UhsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563659; x=1799168459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
        b=0qeoZ6zEQnKNQO22NmIwY4CBHqogzWzEpRkOrl8kx167YHYHDzt5adjEevETlZXrco
         Tg/mKDTVkuH4MOe91GZmg6S5OuP7Ks6trs/KJLPxkZpPbCVpmZeaQ/elgWGW4ozvLmaj
         bgbMwqEjqPfW4MCyBjdmbdF3zmGsvJ9vpXJWCf6Wtl7c2k1eRI7YU1lgOdCkJc/ntcsx
         0vZZj6c+JgPyCWqmMiLikQCSkq0sPVWxYQelO1JYpYWxSDH8W+RpNIup1pPZTySm6vlO
         4dKXu2Ncdf5jHw5cWGCv4JO0Cw0LJyx9kYMZczz+DRltUW2/XGUJcvs6tEFpV5QYttPS
         c9Hg==
X-Forwarded-Encrypted: i=1; AL+hErG7LaVJCwC5hKZSILrbTTYoTeVuSenpfMiQCJlaM+7Bm38jJXGbqUmuuonlB3YqRIfDJPEMDi6QWiygc54=@vger.kernel.org
X-Gm-Message-State: AB4q+uHevtJ6GryyFrz5z7BR7RfttXoQ4i30HwQUzNsAUdSarkEMPtVZ
	gwYylmI9ibd/qW3S74fK0VYbaGzbc9O2JzbtPCZmYuwWaywUkGAgAoic
X-Gm-Gg: AZFdTZdjyWbtRFPtyRtDVRpkydVa62l9nzlJb3Pt0ZblfFYKuylgd5dfeb0hSvd1BJr
	uB4qOtstzq0k1GS8eCGyeqfG/gYbk6JTJWT9uQ0eefNRC8kocfMMzYBhTlYYgIFathtOAKz8z+n
	mOcIoOOcaWuMDzHbyj25E/iKZ06axgZk9bomO5tQ/mEPIT6HN28GH9T8tJ+9g9m/ujaBzUOPBsB
	82k3n9XZ637O9QXOlSjui3h0h39chicwmxpbYhO7JJSDllSiBxuFZ1JdG5sn75ewqjOJVnguTrb
	msSYWljcNSwBPkFbJKYs97YUjbeYMWd877g/nVtgssZPo+M6+u41FX0Cm+iKNjq0cGdGN0b9pE2
	KX02ohezJ2NUVbv2lYBxUgYXO5op0jVshB0gqgGFJCRBuz1K5YwvViNzRYM1iuCrsl3auHZW1Re
	yqFysMDggqfAE3+SUDmUV7Kg+8v+3UiogdJtlBRhhE/bC5iqzD0aKSSMAGb4UYT2NGImuwNyBYF
	0iZio3mU/4ZLYZELqPHYFqibEpGBA5O2ej4E6MF+m4pyXWoeCZ8NTgWcle0YhybQPSyH68oO97F
	UvAwLXTJ8MxIRR/r6NMjiTdhtNsSU2p5QQEDwUdfQ823Qf2t1cBskMdgx3qMEWsqZCgNIOqRE+P
	NDnaizQV8UXx1
X-Received: by 2002:a05:6a20:7344:b0:42f:eb44:8795 with SMTP id adf61e73a8af0-430dd03601emr21967590637.14.1798563658671;
        Tue, 29 Dec 2026 09:00:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:00:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v4 0/4] drm/virtio: fix failed resume and suspend races
Date: Tue, 29 Dec 2026 22:30:45 +0530
Message-ID: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

Patch 1 is the v3 patch, extended. A resume which fails leaves the driver
bound with pointers to freed virtqueues, which an unprivileged client of
the render node can then use. Patches 2 and 3 fix older problems on the same
path which the reviews of v3 pointed out. Patch 4 makes the ioctls fail on a
device which did not come back.

v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v3:

 - 1/4: a resume which failed now stays failed. v3 let a later suspend and
   resume bring the device back, although the guest and the host no longer
   agreed about which resources and contexts existed.
 - 1/4: end the waits of dropped commands. mmap() of a blob slept forever
   and blocked the next suspend. A UUID request would do the same.
 - 1/4: do not cache a capset which can never become valid, give the pages
   of a dropped transfer back to the CPU, keep the panic handler out of the
   missing virtqueues.
 - 2/4, 3/4, 4/4: new.

Not handled here:

 - KMS updates still report success on a device which failed to resume, as
   their commands are dropped.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The races closed by patch 2 were not reproduced, and the
UUID, panic, PRIME import and dropped transfer paths are checked by reading
the code only.
