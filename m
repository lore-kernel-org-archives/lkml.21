Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569768;
	b=3RpUYDRgZB+mN62C0120FmWMxBoVo7RTEpxjZpBCPF6yEQdAtf3CFP7w+cG1f4MYNLE+
	 XnjKCyG1eWIFD7m64EMLtxycLgV14AWc6cJ3NbGoEhaFloUak2NSole3TAszvRNBQaQeD
	 azrDVDO2pq88rx8/2G8uJrsYHq7rpcDlQzPPVTkfid5FLvz/1MqcOikWViQwmkDYViE3D
	 RofjqXDCyz9lNYncTPzXpiNPmR48ejt+dASkRTUtntk4EElnBXZthhsOIhzvFfX6yI7ij
	 wN7WnGSZ1OIj1cWzhrT+V2b0LpqDW8z/rtL6ObtWP9ZxfzTlVNFP9FGjat4bE1H/F1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
	b=KWraCm3Gby2kWXb+DwPzHBDE+UR48r9xVlg3dmP8X9ayTeDdxKUpxlmmf6/ZF2lD7p/O
	 kLRpNRyFsHskD2kwJ1VRDiRP2OvHB9YtK06VX2M8CzqKbkpNmTjSEOhhXA93+A5Gbj2sK
	 Uac/kgnVqbXV9kWDGD38wxH7tprz8g2Y7hA9aW4dAwSplWWKASIPcGIUncnOxNMJI+bL2
	 qQGWCXSKWaAOMg3ogmc72mt+NSUwLcW0aEa+cXFZbLka+A/vkKj9B5Ph0b+94AdZhnrsS
	 O3WTH0omFM3ZVdgHn60/y6+UbpkOlR5c5ccvWpYCMNFU7m3UC4sclrdB544Ln/QBskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LPzeZ9/r";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48868606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48868606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPzeZ9/r
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12210759eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569767; x=1799174567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
        b=LPzeZ9/rOmyOSV0bh9oXTPBSkQq3LM0fCFYAZIQtc8JXCshwYpVALiQmTKB7w/XBAq
         tZdtP3jdGn2rKtQtLIO5+wyS5Auurt0tQqRQgpiOqhGfZGKhi6qqMh3KDF+jCstCrat+
         +h7iryv6d1Ph4IkhVnEACa5dKwFFJEbrBWjXoyL5PV0wgXa9jenIN6fugUKEPvRYK3Yd
         ZRkNNoqh1O0Kob9Mr4xT/8+LDhYIFSSZsgadKy0FxsfefzFlFCfWJx628uZPRKWhCJ3+
         qza2GJno+6m6gF0N8p3CKfAcyv531q06KkZFjLZ74xq2oNtDsx4cyvUDrVEDLVkRXj9r
         BrtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569767; x=1799174567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
        b=LAgFDRijbXUS4fq4SLyABMZiIZUe6HsRsCiCk8jY0XIIGQxfM7DPqHiQN3lmmHMWCj
         UJF1aUer34dSnF4nMgHb0APVjchAxqhVFXQm3OjZ/WZ4ESGkWTySypKDNfCpheD3sx8J
         RTTX/GRrsfdO7oJQbOe7tG1YHsLeZfNvqo6P37/fKdC7dz7BHoiUZCJWgNVOCKmpoc2K
         D4v9XW1+ghoaAlMlh7x1hpbpOaAP4l92kJ+xvHoDWs4nYKUQGVhyZfnWlrgy1LeoPG+h
         m2yEzOIWgjf+BYMeQIFJBtvijI/dcHzSlvEpYoqRcSsxySFtghcfdID9uGKPhD+Qh2Rp
         A+wQ==
X-Forwarded-Encrypted: i=1; AL+hErEHgbitLL/K2BFHL+NWMJDnwQ8W1eVZeD0uk3KtV+PS0f7gTSQXTzNSilGmytHcX5iQXviymWp5gJPwN5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqVN2llVrGW+t/QLK6/coMNRXUjFPgnFcNx6PsLkwZ0Fiu8yAG
	pK4LBMaBbCDUh+ZmfWFrenj5Y2Qt0mXmlc1DboIhv0eLPU3pdwK4IHxN
X-Gm-Gg: AZFdTZe3bNwp3LoswrhoY1rsnuY1Sfs0lCI5gW8/8rKOfmkJMg59HZWNEJd1ttP42o8
	lNZTWyzXHrkGMCRk4H8c4fNsOfXJxChYA/XVxV5xphchKT32KX1SlehQch5aP8L9yDYIY996dNq
	RJOkxVDMUEOYEYiI6xxw81yhlrWlhjrUN2vepxxeWC39d/wKEyCMIqwE3xxL4dhR51khpRIIJvY
	PeoAHfatNjuVcbr4PisIk+9H9/O9tB0DeVU6VnL1HrHOqtI1xWPL/Oi/AZ8Ymkt+uamtoFhQN7r
	yV8kEwjkMM9NiUs7l+KEtdAr9CIYemumzmG8C3YlZkgZoHyBs8qPVd93Cxv8vrFePBT7+v6er9X
	lIkgOBqAE2Rtf7eHm/RFpoSc8ved1innW4Qz1EqlQnrEjucCeLGZoe2wkvrYQ+6ViWJOj2J4u5+
	UJ0YjQa0nZ+kzyuKNXookx996FbU1C/picdFd4Jup252wMqUa7+jgdGjLKGOcYmK474/2wKgJmy
	jMRAq2xDZv0U0eq2b+PZ+KPkaLF4C9ERO3nZdNYr0y7E90wi4c5nwqYm6W5u5T3MHldd5q2SvGM
	yohnernBSP6rD/uipfm+D9lgTFNDt6KTmRS6Aaa4gmd9yd3NP93EuNS2YCZcmFsprDKy4nGJZue
	7fAROeB2SRjpT
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr27684145eec.29.1798569767184;
        Tue, 29 Dec 2026 10:42:47 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:42:45 -0800 (PST)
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
Subject: [PATCH v5 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 00:12:33 +0530
Message-ID: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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

v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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

 - KMS updates still report success on a device which failed to resume, as
   their commands are dropped.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - 3/4 could instead be done in the DRM core for every user of the suspend
   helper. I kept it in the driver.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 5. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
