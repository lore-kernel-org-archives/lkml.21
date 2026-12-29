Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581210;
	b=azluruNcyTq7LZi6UfLfL+XJoNuSrBP5CHuxHttVX3J+j3uA2d/NvjU+FWYpHlItgZ2I
	 Fy+MTJsUr5XqMSTa/aKTQIYtynYwfVDRzWbFnt23mTu3qdTiFQzuCb5HBjDWxzgIZ/6zh
	 LWB1AVc5NRSa0+pGPRVZTgJ+6NeG0MYWX1OwGx+lc5ikdarbRI8kYvmRMvEX8AotjvdWi
	 0pN+anl1KBmV8rKHVPQwyYdIF7zU8V63EZ3RKOVUZ5/GfEfkZUWy9NiRk8/OQ7TpyyGKH
	 ivdUAO4bQlN7W8rsgum8PZmEEQdyWnXreRmuJMkxS4el/BgAvmFQW8fsjJJEBHAHxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
	b=5O9Yym4ezg1y9NnrpBPBxAioJjgwAc8bGvO+/YX+pXcJo9sLzItBI/HHNemdZp5Za1Sg
	 zL5t77KQkssYBbZr4jn4g1kQgj4L0sVrYx5wMBYq69+2jbfDqLC3aHVo+GHFoCfbP29c+
	 K6CGXN25SikWPajU9e3/yM5uXw7caP0A6MRUQyX5bkYB8ijSqVD6Cib9ZawJbiPe0fv+K
	 /9bEMbMrZuQx874Kxc4tUs6AU/HZqg2IU8BEwLhuEmLwdmjcirt46+/9px0xcQCivZFqU
	 D1VVofIdUmhQKdaWV7hXObNvm6gsquL9Ecc7l5ZuqmdPMk6A/fcCmyXTARQG85pxf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSjUrcBH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC95B606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC95B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSjUrcBH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso8065923eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581209; x=1799186009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
        b=SSjUrcBHdZ0mvYnX9jgiRTgaHhppJWdw7+4FtBIzGp65DRjxW67D/7FYQPxY83MS/q
         O0IQh1xZ6ZmZQ0Jddumr0YCsmYfrI8DMHluZh7muBl0sYhoMkQSPqbGqeMZSqQ+5EFML
         fH86ZWgks+S2dPcCfMN9w4emHaB5M27WBlPIsJOYuvHW3pCH+6vwuTqfIm9jO3mC1Dxr
         L6cbcXT7mlDXHvv/ignRfSb5387bmSe5Vy35sANj9MdBkMJVYaJe9BmJc6h+fsS76RXQ
         H//s46rgV8laNgK97iIyvlIgyht6HVll+te0y2qHr0YrrPqXT2jAPga/KwXV4t2zznvP
         Fccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581209; x=1799186009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
        b=2Icy9SN01JPnyQ2/8UOlD4bInPftJE9Nqam+oDSVomBe7oUPiYXXGjyDrUs1a1pMjF
         dea57f6Oi8d4ZFPUTi5/xnL5g74ujhjKNISkyNxI2LIhmsLwnnbpQEUwN0+mv8IROqVn
         ULESZ3fVijlMO3zt8lXJOtBXB7VtNhiNYTg7SDXG4KZddH5K/nVd2nLC3b6gJpV4CpWo
         OfjGliIxAPZkip9nsYAJ4Cr5PBa7pofF+ZpYq1Q9Th2egC8c6AncPRotHYBI39xFAxOV
         GcEWsMnPEh1SeJFnkF2FawmYKem5RB3UEevjv3JylGGjwO0sycqIRWJdLidxhv8/WvF+
         C8VQ==
X-Forwarded-Encrypted: i=1; AL+hErHLor4c50g9f08D6G4ocZxVMFaUZ+SqlKYwe0q69R2T13MAvPJvsAJKccL8bcJofkL8E6Od0cFIjVkSv/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+UcpwTbL1TreqxG8DpLasW4LuAHH4heV9qfqC7Aa9O1S+TStS
	qqooK+ldO0OZAUxcC1UP+iSgXPS2MEYAiUW7cf6bIEyXquLy94gfsVeY
X-Gm-Gg: AZFdTZefLuLTUuhavJOu5L/caZTwU3wZtPPieGqb6WuVbp3gv9MwNLVxJDe0rL4TvXB
	W3luKJ7nw6ZYc3dcNulOegXJVeITf9iQ6qr3sGstoegA6d2wugbqEx2Tdbv1lmxPa4Iig3g5Yw7
	vmCof5HgGJWnUnCmUE3t3vBHKxX11FTY65HgnU6HxOlKz5RyXXPH3haeIlsHGDKgGxTDAlmnMJo
	kLqH3hfKMZM+KrtJEoQgTh7eGpVgL7TnVVtgmP5rrrL6tgNgDVUNUiRaxTcY4gk0BxE2PfSEoW9
	c3HA0SoVtR86vWbqRe5xbtqWd/ckySEGDA7lYrTzM+DRRMCdCqG3YAq5GKcQaIOsr3CewoTPeL4
	Zc0Ze4gNi/QIcscLOiFMqQ2bVE/+EPAKjHs1wLiVxt1m3zAkmzSd9BKaBXfT83iWe3HFfAZUmW5
	qv267eTe/0XNiT1sozv02DNQsvJR2ICoQo12vfo+FISqiH9Q+Jm15h9dqqzjC1riwfT/dHYr7h3
	Bx5L0zgQitJEWWksu/3lv/iJUygPY5VUi9RHh72bvEvLFf8Ih1jdtfeAtt6JFLKqXe+pfCuoDch
	xKUhDCoWLt/HjATTf89veckxfFnTSXtyr152tFOlE+vTEb20DOtorX89qKjhQiZQ/1bBozvX4IW
	2yR1kBSgOdnwY
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr35751036eec.1.1798581208980;
        Tue, 29 Dec 2026 13:53:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:28 -0800 (PST)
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
Subject: [PATCH v8 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 03:23:15 +0530
Message-ID: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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
device which did not come back. Patch 3 is now in the DRM core.

v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
