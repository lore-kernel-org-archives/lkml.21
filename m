Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573389;
	b=jbe/O5FY+VcCCL//hcWF2muFeN37AGqYm++kLvvAqVG1B+x0iIL2C9QPYlV0onzFTOeT
	 25fxMZEDsENvvMtMpiugIzip1SJS1NzKeAYNd9iUZ0fj8nQfKfSHiy9XtSxTDNuvvg+Bz
	 DqhljeZdwARSKw+TtzQTAyeTQITD5vEf379ZN5kglQ4zoa1h9rMMLG2iTVlYqkhABAaUU
	 ie/CHp7pGc6kMYqba8SiBybVXMxtDnRMZN4QODpz2bZxrPYN+MT7W6U0YGDq4X8vLNUSv
	 yXqQZqc3UXiqxlz5bTMOivNFSicJggNGya8j4Apn+48NDnD4fL3BV4SWcrv+m6PBXlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
	b=svV8taQHcIWv4ouPdVoLdwNauv3lQU+RTciBVMsQxYtklt4sz8G1E57FQpqXI3m93zi4
	 SjMOTgwx/rcLZD5Lj4jVgBYoBhdhUuiePi2WllYAhyLDNQ+c+DF72WBlbLcANI3OHduja
	 WeuXIHMZxCd8LFSKch5I6Xeq494qx++UmaAV8Jq3YxiiNhpdqOjCHa2dlcLJkBESBv0Rt
	 t/1AowozUeYv8e44wFlx6RWD6uFG9S+0FUxqI/hOiUow3z86okrvCB3RJ3FfebhHb0CN8
	 6vxQjrCJxowpvyupXwu6lCIfAfZozWdZrMcd6+4vlstffHxp6/1vRMhq+iHEtyT5GEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavEMI4d;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8850606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8850606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavEMI4d
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11012172eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573388; x=1799178188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
        b=JavEMI4d4FPYmDXpxWwKGIjBeDQGUlkWxh3l6TlzfEfu+GndbsSIyD75vVMSRqvIx9
         m55feSXuDkteRdKIV6rZTKJT/PzNZS6O4Pn07sc3/l/W5BjGDe7VU3GyoQALGX4LnW5a
         G8zTZf1T7HlfcbII/AALGpq4AEp1nlv3kQwEIX/m1nETUl36LIkVGI2jkqJ/snxmQnWC
         XYZklLwmD1zrFeJvEZ+ebDYsJgnCS2pJJFCONoNhknI2xPpdYrI21JrdtlcTIaB+L4ME
         u3QP/47oeiNhhjyczkVEezcGHIj7PQCTgIAiOC6OnDhvNpPKzDSRolMS02U1r8U38ZGA
         bkjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573388; x=1799178188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
        b=vtB9ZPM7xS+szyH48NkdBS8SQ+RXFT4bEgGl92U6QelyqhYxDeVpqaUrmqZiMjVZJh
         f19wtjE9EsrU061S/QYhSNl+ORGywif8OjqGH/g5xEs8pG8EWuxxLGHEu1z9ZxhlvlSc
         dDp7tMbFN4GEHSlaKzIURFDRIBcycPRKxa4YD161yXNA66z3N/3Xnzw3u0FmgavjWZmO
         BSgjKwcM2JtDqKB3vC9SSr7hTwXNE8vJc63ViviMN61X/FBsWWEK+D0GSw9yAf+JLL+G
         IWi5FxZ/ZM+nEQdNtyiiyEWnvgAxakhpLfi4RSZQJX2WwugdTwAjls1eHPpK9aazsTWY
         +/Xg==
X-Forwarded-Encrypted: i=1; AL+hErEJZQ5b+3oE55n7YyWm2Ou8FsOIO6BueYqyY2uv+TyDhEojZFOkztc/wvl7fio55cZVMtfoQdaky5+fbJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXheK9GBht0ggXXyNbFMG51X13g5MBf2gD/naN82hhTEEHBhnU
	fkfjmOGV7Q+0vPe/fzXdeJrsXnQPivTsA7ytXyE4uk2o/Fs107H1SGKG
X-Gm-Gg: AZFdTZekqsqvS6wIYNXsnSjmxsWrhWy/QlyEnzWFeoyv1Appyzgb7aXxs9gXCqcrQO2
	nbBCL0zJAwHa5LNxbkl7d/0UY1lCAIi/hjR/ywAOr3xYDTiwphuWlzHt18XNC3GSUiYwtAGWYDF
	zGZOqBmwXQUG8+sU08ej+JBWabr6lz/p7SyWklnVSG9c63iLKZQjbzAliqk6SFiTq0owwh7eVBZ
	v8C1EHoRgWpVcOjIyYKj+EjrdbMjslbA/Xyhz3pTddPwM9PMD4NAfF5pttm8Q69OVJHeIydKRxT
	KhRFvEnZGFIN/sTeWnp8djfn/7PrhqU9dKtp+Naa/UX8DllcTsH4/6xW7sLIvGZ1+9/M+91IIfb
	cwpq0hVqushYdWJ457yb3vV/eTO/k0MGLrVuIZJCxkdzKXcw6IFWMC398e/uGEPE6OKo4Lgr+15
	c18390rNhX0pRpA1BwoDmPM0cZeCvXdq2GArs97B6BYXrxLxc30RZdJID7iUBxuu8WWks9s8ADZ
	DeVL9mXBAupeyIWTP0shUTVD6Kbag6Dqpu9O6WTyQcwiYaEjOSPFcgttMPOZYTrlrCv47RW0eH3
	uD4zr4iGDbDGKFaHZATXn/mc665bjVUQ1CLsM94NJUwGtjlUCFo80qFU0WGO9wcDVGC9SglvoGg
	U1K26vOVhZGJyeA==
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr36037400eec.20.1798573387711;
        Tue, 29 Dec 2026 11:43:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:07 -0800 (PST)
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
Subject: [PATCH v6 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 01:12:55 +0530
Message-ID: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
