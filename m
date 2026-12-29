Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577477;
	b=TDr3RO73CfwZm6E6XeXuWuYwlBVAunYBD/nW6t0pHPOXR+RvWsre4fELJtdDafJ35M8P
	 slzJZ/bI6FqX7N3LNOoPV+D5e++Ypy30PM6r4Gm9BdS6F/p9ui7yg+MbIFvaMPP4yNlTh
	 v8fSWR83MQNpvFMZPZmX61zVla4wxJTvoF1X677d2AyLdySCcEsqJ1okw8TA6kxhke/NV
	 CT7QQ3Gk2MRYpD9BV3d16z+raprL2DPuzPKnlcFR2+lxHz2oW4F1WRgnjUAIVXR591fPj
	 UZQhIJAkoGQIZ12oB2IhOfVTv7ShiLzLnLn/4FWHljEqyMjsGJPAHjD8OgyAAvpHZeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
	b=UxyldAHxBepK3Yt3B4a7cDDjaM34YH12J4ueKtZRKsAGVR7XldQNQJuId170APPg5Vx6
	 U4rqZAxBF75qLeWSAFcvjNQ8bzqaVHQAE8oZd2dNBozs6gFZa4t1jO4klhR5ec2x6b4/E
	 yTADKGsBBlqfcW8WA876upXGY+OFnwM/AX+EbFZzE4yHajdpqk45IMXNhn+126vVWx+lk
	 Wd5sk7Ao1XTdhuxZKLjnfDeifs7scR0ACa7sQo3isEdojyOEnS/IixCsJ5uCxwhAkYqAi
	 UQJQcEBTIHH1q7hz7SP0FCQK/2cVCr753GyXKHGb0zVpB3jITh/NATmPYRQtc9bnyrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/K6WUY2";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA33606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA33606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/K6WUY2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15623554eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577476; x=1799182276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
        b=J/K6WUY2jC03+LImzArEQVZ5c5IZQY0uU/wRo5AdTgnXgwgnp5iiu7zwXkyo4zj9jR
         wU1wTyIXT7bghnYxfL8W0NzVOI/czdn/DcSAgskIDJTkF+h9gITPY7B2Xe3Uclj2cGvK
         4aNrNTS34OgoqRWLWPsdtl+mIwxkJRPCEP98+gRbtt/Ewmnk5LcFUx2nYv6nomyk6Wvb
         FfuasN3EoFLADQ04wUhmj4fTYfGgsbQtfoowp2s7RjYoK8SjDliIMK7gIElDVUt0zao0
         UM03WjuOgbQ05rGkG7pqllXdTHq8biEISYGBwYEV9lD2eP2F2EwWmWRwOyXGLtBlubRK
         7DJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577476; x=1799182276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
        b=ZHN53hgw121ncUnlrerZNuQ192hT0H+HmbPTghfFQ/jluidDakeHuDQrxtrpZvWNmi
         42vM88O7fbezxLEsPJtP95kW+4Xz0T47d9DvgIDrrHJvqA2IfQtxypGsoDPqamSYb+46
         4EaUVHG2UhwMXS4iN3dk75mbyo3L02JvfdQL8DJuFmhME6itAJAPC831YcEEQ0Rx9gH0
         8hPuF4D60AWkff23Du6McO6FJoPlfkpEHlb/RmNitv26BVkvrxspzAS1SQ83XuDE5Glh
         jb8t8D5QW1T90mRZVSwT8O2quuZL5CQKP3pS/JHYo7b8pUBMAX1MTiSrc76uhTiHWl6i
         jJFw==
X-Forwarded-Encrypted: i=1; AL+hErEVAbyb9u2SZGUe9PX0LoKMCZGP4SkZQD7cAGbBLt/xVC9+8+xqqCpxnKn/9Nqp+EIUKNcBXm1e4blMbRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpuPsFFMhDOTzzPVHRq8LxvYm7At2A3hvEodlqXh8No6WayaVl
	CjP/UZCU+FiMhsBo0OVZnYPAJ5mmYJCnwz3ycCSG31t6HtCCDMMcGmHo
X-Gm-Gg: AZFdTZfwwX5Lz5bv3rPS6sHsiI0B9PzgxLQm+2vIQDxK55YRG88kcM6Z8Ggi7//imJH
	GocdaMGu6wmwwqB/RWjfYuwaM4updRbVOliJuj+cZYJBoQC0er6Qb/w4HPnJkkJBDhtkhbKcPrA
	kUfrmjubi9RoQ9ZQ1NQa8rz9SdSpR/W8DTw5MImkt1ARqNSgXJ75KLWaly4jeXPph3vyuZM1g5s
	R8tiLxRw2hkgtExErZq9LcSrlNVS9sn9uXNCogdam5JkUC1wI7JX9aWW4PkKvVzY8C0UPqsMPaj
	3y5o3V4+alxutcWlKLXOoCMEfUfo9RgbH+aSh7nKOvjHHNvLSX6//Nya0LrzoM/qgWbl+e7r1W5
	pqnZshh1jHyCdpIxXBq3dJ4eVfi+AVRfARZtIaY0crR/kPlGX2Th3xb3SvOqNTNnNH8MNszq3E+
	9NMo5Bpqg6UUFNJ7G3AJnRSHOzaX5LefQ/wWSoSyEWEand6loBrEJTWlEWro+TM7IC6UArNnps2
	lbHv6pGhhAjpF/osI5neuJKVQdMb95DSIwx5BIinGIKunXp9yYO6g1TXHozctgVxTtDRcEblN18
	mhHti4AXyhMeC765LpYIKnpoYMKaFIMNlQGJw8bZWP8dstKPgsMTbkqh9XzUnvc1oPn4VXeYxpT
	OND++hl5Uj6SU
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr30733567eec.1.1798577475525;
        Tue, 29 Dec 2026 12:51:15 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:15 -0800 (PST)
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
Subject: [PATCH v7 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 02:21:02 +0530
Message-ID: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
