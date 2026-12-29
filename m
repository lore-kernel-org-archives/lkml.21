Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584709;
	b=Pq6fOKfrtkEjqh8OmtUEFtfziRLiaWK5hZEWp5MMyj+ylCnnfxrDAnwbAyRQW86Is1cd
	 7ZcGtz+MX7gCAr9as+yLYywhzFcANsk+BhaCYAr1AvQug77c60wKySlIfeH1eyEcCtV03
	 Y2xAUGkX9p/3BNpsiMqVSUGSZoUA9jtLDIhAtar6+xx/BH4h9ec5fbvMFYyOEuHd5OznQ
	 nd6GZpCa/K0NghuU+O2mDnLSDon6uflMKUN3dW0TLSwD70jZGg0FDu5HUyAOYivF0iLHy
	 baT77C3AGWRR1ZqPQ24WCVufb2w2Kll9F5ojdb1T8TXy2d2qNAgryv+dmqYE+vgSUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
	b=02KHF+k7lEGjwI5QogYdV6wvwfDvvSz2H7a1qhdmH5I4gvisxAhwoD3/XvnZlsjpCkqy
	 kgqRKMejHTUwTs75FaKuZ3/72PEh15PAIhd9ELPxBTB63FLP8B6pnr6OL0B5GoIfjybnC
	 puVBTMgmM8COgknTy7LuRp7bNapwIxAIPOQbJ2c+V/wBtxQA2Vdss4ZqcT9Jy711v0XsD
	 E+bSka3YKgGnFcv83d6FejygFMy88cHalRkFEhGQnJr3hZ3l8UmTm9gGbYyLZg5jL29C0
	 XupxTd8NOAP1oZQfHpJNXL8vPuEgZJM0VxjdRj0dvBk6trtSCRpnk4JULKYQ9XQMc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zq04XeAg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0869D606A691
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0869D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zq04XeAg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3724173a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584708; x=1799189508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
        b=Zq04XeAgv3kkWPzse8Rl5qFX2Xy/raBKuQLKRACNU2MWccNGjzJFbhk7IfkTqvjgjf
         ULHJux9KcQiYLcEvOtm37BB+nLvJsGKWct2YnpRSwo2HEsvBe/Thb9hVHvC6kZ4OYdxJ
         kxzxIFWlOE5KVyW/oB7bmlLS+UX073cT8da1YqKSP5wd00RxP9bzS3vjY93Pa7+6f1ah
         NcDOp80nvB+/6ZBYgoSlTVNA4fbGmYLxX4ekluGB+P42OnIq6++tmjjPD3fyJOHeOBcE
         ivKkg7oe4VsQrSAuLNFgeK58arBiWG/pS4ZcjfrnW5c+xBdVGJHMDJuiXhPtd9V8JEZ9
         b3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584708; x=1799189508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
        b=LjUPhPXGxR2NF58YVHpUewQqJ7MythF4LD/T9xlIAaVl+pNU+KM5h62VCb2495MJw+
         q1ile37zODB+O0NfiMpIagyW1yN7qJSafcmruo5VbtHXBMzW5MFWxX5AE/xZGHA2q/XO
         qzQoNEgydiCVCbk3fxDMIIuILNnfNgwQsSXeIA+oV8CWWU3riAnLvSj1/gICUbEJnZ36
         9guShBYVvE5KANcophZBjgjD0cYl298gg2OvJwejKhflzOMvSgsI4/8xTmEwJgvRTlsl
         PBg2/OO1ih0h5oYijiohMj+GyT4VkYrPNpKtkdId56zLc3151lFydIKsP4AT5USXUvOY
         ArDQ==
X-Forwarded-Encrypted: i=1; AL+hErH+TIqiGD8MDg1tID9j28oZNtTC9LNvN2UZZmOqaHa+E7OW+mQbfJxxdTHf4DrbTvO2CgZYMcaiILaev/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9vNOlX1xNZZ5cpz8hFrXvh8e7PzR1/Kvg1n9/MJt0w1CAJFM+
	8GdqDH3KN05ZLG/8+TFlCHs17piiDHHQeeATc+y220cKba1NNvKk+DXy7Q9WqnGjmrU=
X-Gm-Gg: AZFdTZcCpPIoFv9YOAzLak77eXcsDx3VyBTgYQNegcju+C+KtoXWHOv2FMIKJWyczfD
	VUJxFxKzbe7ZyhX85sBSCmSD+sKghrpqpmw++m4s4v3ITk7ZYuM3ZODmpPjZpild1VkB2+2jjDc
	cWyYosTGpTVCHU2TRc1wh3owy+8zYKkC7marSiQyoH4U93Az0qje7xYVO2T4V0D9alHm5H8umoe
	fo0H0HMdjEV9VUoa7bKhEYYdH26+bGEbMqSz6A1luB+haOfy2ok3BDHMqCvh2BqdX6T/XjSdU8c
	CuNpRWSbKMBUFSiRQ+1Nap46LqS7sQBdNtdX6nB/m6QGhEt0m5VfAh7xbWSGzebJBtp5LmBrHhk
	b7e2tL69oXQspw0TkMOrwf559FvAs/ybmYpmeY66rTt1mKyuTlAR8nV/ipiwzFo6vulEUkCi52x
	HB/jPUg4OoQ29we3E67Yw5KuZWsQetamflS73XF6w7oWJ+vTTfL20gDNm9/aglD4ZAFINerzLu8
	tgu19s8SWqsjVKhC/veeivnQvcw7RyTEwcSdSuxzStnqTbUbQJl9LoDxc9178Q10Z5AS4+To2+2
	yZqZsfiiWSwm9W0sx6rQPFg50tyFjT4PMXi8QyeA1FqCbHAakYumK2Waeh3ayueo4szoDkGSW6x
	Eb1hZiGG7VqvVz2Hh/4MLWs8uETXRv/gUaA==
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id 98e67ed59e1d1-3bbbae4f788mr18846580a91.0.1798584708058;
        Tue, 29 Dec 2026 14:51:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:51:47 -0800 (PST)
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
Subject: [PATCH v9 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 04:21:35 +0530
Message-ID: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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
device which did not come back. Patch 3 is in virtio-gpu again.

v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v8:

 - 3/4: release the state in virtio_gpu_remove() again. The core version
   made a resume after unplug fail, which amdgpu relies on, and could warn
   after drm_dev_unregister().
 - 4/4: test ctrlq.stopped instead of the virtqueue pointer, and fail
   mmap() of VRAM blobs too.

Changes since v7:

 - 1/4, 2/4: clean up a dropped command before drm_dev_exit(), so that
   deinit cannot delete the virtqueues under it.
 - 3/4: take suspend_state with xchg() in both places, as not every resume
   is serialized against unregistration.

Changes since v6:

 - 1/4: if a capset request is dropped after its cache entry was added,
   return the error and stop using the entry.
 - 3/4: release the state in drm_modeset_unregister_all() instead of
   drm_atomic_helper_shutdown(), which not every driver calls. The Fixes
   tag now names the commit which added the reference. New title.
 - 4/4: fail modesets which use no plane too, and check handles opened on
   imported buffers.

Changes since v5:

 - 2/4: check for free space under RCU, not under the queue lock.
 - 3/4: release the suspended state in drm_atomic_helper_shutdown(), so
   that it is not left to each driver.
 - 4/4: fail display updates and dma-buf exports too.

Changes since v4:

 - 1/4: sync a dropped transfer through the drm_device's parent, as
   vgdev->vdev may be gone after unbind.
 - 2/4: wait for the workers before a queue is stopped. v4 could lose the
   release of a resource on a normal suspend.
 - 2/4: wait for running kicks before the device reset, not after it.
 - 2/4: drop the unlocked looks at the virtqueue pointers which a stopped
   queue covers, and make virtio_gpu_wait_queue() static.
 - 4/4: fail opening a buffer handle too.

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

 - Other drivers keep the suspended state after a failed resume too. Fixing
   that in the core has to allow for a resume after unplug, and belongs in
   a separate series.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list. Such an object can also still
   kick the deleted virtqueue, which is as old.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only.
