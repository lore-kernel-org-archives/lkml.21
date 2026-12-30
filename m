Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591312;
	b=UWu5EJvHcrlNvVfcb8KeB+gSQf+NeBPjF28VqzlmRcCbnq3Dl/R2chW2s9mirNt31ans
	 OBJgkm1nqPYoo7LkumFG/cct1lg88ZDlyIlN/PefMjowOKdsWEp9taQ/6o06/AQzxmQ20
	 fdkVfhs26EFyCWriguQNmTw927gpAXOXi9jWAvw5PRYqStukJhD00cH4T5XGMvW0vmHgw
	 7fMakOg3ADFeC5nsOTvi4FqW5D0X2zISjFewrmYUNTd0AYvz1P6wQNy9ECk5oKlybXWBg
	 0ZCA5lh9HNfKN+1GAlazOxuxjxzPK+0LohP/xJOu4UwOeDdawN47uPdqLM4bNTHVIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
	b=f1YwC2kNXqMffylVRZHi22lBRjBcCo64u6S0lpTIPeTuxEDLbp5iMAzaptynTnhb/awK
	 Q4fvgY/oxLWK236+N73EAHWOP3HzXwyuKa9y4YtVRX8Ni8FLmToRJZjHZU+S8Q4h2jCug
	 ruI8qXLmz80vbp1CMhVKJ1snVN1+Rc6BK2NP085Ym2tNH10cm0vogb07v1m7ZB9pZ5Gsj
	 FMJ63Rk23LNxf3bsShkZ/snSML6Il0aXCuARKPVCnNC94o1MmcGhI2jzwcnlPdPs6YrGe
	 6HCMeaDmccYTqivYhbapoqNdoJptS7Tuf/LBkoDzRMmbIWstO/Fkf76wE20vcMhouMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBAuKXqQ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74A9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBAuKXqQ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso3070794b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591311; x=1799196111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
        b=tBAuKXqQrAY+5d4yQaqa/H52zTeESVAgzhaB2LdNljWyKxPX+VRyrBSIE9DK2sxAoj
         HKn3tinnpQR4WlxKLGiKkfTwuUruDy3RhfBWZxJ1WUbp5+/BLzMi+6aMIuAYw/STc8WA
         tMo8VZdJLPJel4a5Qyt/RIu8TneocRIaWcBL6hftKkb1FOqBNI9zocQQaqgQziiFLDvr
         3q7/PTrgfb9JHmCu3zb8O0D9QGWIpyMe+DMEMPk97nLI49yKn9WyDD00hbUC3VrpwxB1
         B0J/rxShY0Q3NxyLc16zvhlYywAAQEwR1MF9df4FhDz48fHhhSR9s7oni5yGof7HjFV9
         HW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591311; x=1799196111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
        b=v+W85U7QYiczsRilvJhQKHi86f2B0evwTwfsHvipm235mx9IJkk09Y/yQZ3d27zmMs
         rGbQ3rQMCYDeJ9s3bJx+ZwTWlSze8U8Rj3G2MI1dQDcPPXtLjzyut40uwIFvU+xxxEnW
         3OV0RbxNzszeKXHKsYkfp3Wju7IAmd2fR+xi+ULd1TWwESDRUX5Zgdrdnuq0JCDL/7EC
         r1VZq+jlZ6fN3tW2hQ+xOLP7J6wkC1gY1picHK0Oo3H8U89YPHhbPSvKdJ5AKwbOAkRh
         bJvaZqshbOVoqwdOttOkCRjR8vUbZfvwA4QLPULam+tFZc3la61yvxq7miRppYmOY7LA
         efUg==
X-Forwarded-Encrypted: i=1; AL+hErFsygralJGDg7H1wrTj8YVvHBXGn5JeFItw1M9p10VgSJgX/80s4kLGyqqJ+eKFXf6o6J3HBTiLCXd/YVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwKMtzuYtqFLkClZaQgdofZK10SQ7md3Ng7WtOc/rGnmz2+mbr
	+uDDKW6k7jS6rVGVmWgPp/6WA/wefGipY37Dgg7i5aU7WHGniYAwg1GYodSU3vXzm34=
X-Gm-Gg: AZFdTZff/TZZePhIZy2OSGTFDKq4n0S6DtLW8Wmi5COb0PvZmzQuAfx/T5K0lDuVnpJ
	1IR9iwY6qAZXJI/Y9RbmJu7lPabczKtzZjycnGb4ajCIoOXRYxm+Kub0i/acEwmhO8dGnLYpFuN
	Q7JXG5zC8jr7Mluzd+UnbJOIkS/+/sA+muxR+SFQmhypLHl9F+V7fj/d6msG1Wm2yfgSFzH+E8F
	Lu8TcXA0HAMa3ZQd1mywhU2256i8lm/ivNi/9cC5C7XC10E9ockS8+8Lq09Hcx6iqc1vuNCwMHQ
	z342WZPFsPp8/hWNhV6x92SEQ9oMFiUip9vv5l8s7UrU74bY+BNjTwZruK5VDlRqhYHnc9YPEER
	s6Ddak08dmfEEDCErzbD78O+2Gib/aDn1fB6Ur1JZUv7ZuUzSOSEeCC3IQ6cdWBwLJGoJm5wkeq
	8ygBeOVZFK+AhNU8Zak/m4StPORTLk3w4ZHuBgZhKHEFYSwWU3Uwn7GIjp3nRZp8eshHMWWCgy5
	s9fPdGH29kNIbelEnTT7MkiD9qksgJHX4BturESAsWpt+SV2jMxtRYcNMHUpDX/9nRxm45WxwXW
	sCcPSGoVhNxlEIBakWOmfVcGyZMmdD9fN4Lxe4B9ignHURwVekH4l2uxmk4rg4vYJl6VSHkZ4oK
	01pUXxevKL8dJ4rvMO9H1tQsGhaWCyjmEow==
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr15692232a91.4.1798591310954;
        Tue, 29 Dec 2026 16:41:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:41:50 -0800 (PST)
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
Subject: [PATCH v10 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 06:11:37 +0530
Message-ID: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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

v9: https://lore.kernel.org/r/20261229225139.3461470-1-wahidzk0091@gmail.com
v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v9:

 - 3/4: discard the state through a new DRM helper instead of reaching into
   mode_config from the driver.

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

 - Other drivers keep the suspended state after a failed resume too. They
   can call the helper added by 3/4, left to a separate series.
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
