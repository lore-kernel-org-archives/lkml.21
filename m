Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414834;
	b=GvkeoBgON7wMxNdIgpVlSHo0bBsFNZCntLbRonQNKTCJeKJ+aHlypDds2G6aIKie5Ry/
	 6CV+72MlUutDpJanNU0uqcQ5UTGpX6/tiEux3ADohuXgD6v8XHj4YDL2Tx+0OJPbv2ctO
	 j53v47I0O8ktYHHwmHO9oV0jtFj/qx3jh4DIA9GQ3YAgdE8jdaec/7vxC6yKmOqmhk1Dj
	 aSE9llKic33tXFZXjfbjC64wZ05a/eOxGTYHUmWd88nJ87tbM7ihl9LssK4hmHBIc3/7H
	 hHao6cTkut0h1Ti96tAolRrbIDPeRvLhU8G+G+34vMD/1Hd2gG0mNtM49Q+89Hlzh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
	b=g+BkNh1kdQ4VJCwaqnnmKpUZ1r+rLqqi+7XG5LdK7+41OEHAe1M1Yb/A/nvzH1IqfxLN
	 CM7dakhtGRw0x/KqcmMiwyHo7LU48z8dc2bf3s3C1DiqquyX3kpF4lpVsCuq9/kxGr12w
	 o+QLsufNYhnrAhCrBU0sNmlYYn03bdFVCWeegdFgFaiIUCqCzRtmHqzDM8b+JkXWoK6sb
	 l+NuTFs/WZ5DdMTzVOXoWACsEgkaWiu5nvkqe244fGcCRivB4CW0HfZQ1ycaFIQ4ktc3B
	 qjkI2/9wGhQGqd0AwsTd6rGz2c5Bn6xWF5/CmmmwCcdxPm6lzFis75LRtrrRpGEf7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjyFUcwH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B262B60A263F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B262B60A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjyFUcwH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso16819715e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=cjyFUcwH5Diiq8eIKjJKE53cLXZzvBApTN2b9DnUmR4rKsc/RWTPMKpi5y8unnaVJt
         bguYO2Eo+HAwn/ChDGKK4wZApmiKhJcfSrsZnBPLYj/L74n3mDFC18H4OYHyY5B2FZ4n
         fdomSxdSQLXmkXkP90WfVuESC347gzFwj2Jl3dRCZGmgWi3YyzXwvNB/JvD8VeyQmWmZ
         CJc4Wv7PeplVtvNt8azJjl658/VZtR3Bje7xQjbKCXcLX++KhiwjGpKTBOMKDO+dtCN6
         4iF9gxEWPi6wHfJqq/CrVAKu90beryb0DKmXFYV038h1IfXVyLN4+k/LPL7d5EgU5iEq
         wSnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=ljyyL8GqZQKJ/vYp9tE8R9mOe6YP3cAfazaTKvJIW/Hq5DWs60t8KLVEm3XFU+YMyA
         6r4X4D6xoXdoOaTp9BnQEiJTFYASKQ1OWW2/UrsXyvwIWngJjT8cFWu9SW0EbEJQJ4QW
         kHtOoqMJKew5JizwDfrFIbQhCk5EkC2ainuBnkOrbTz9Spvd7x2Ld6XlzmP3ThWuR5yF
         hoZecyqoKy1zvlt2ECnqMFp/8Utiw90wbdlS6b1X9RQzOh/sw/uCGXgvB2fJITtRTOlD
         21KRmaShad2oiKO4MT/RDgZaitYX2HG3k2EFUXR646T8cLE0loHsPoHwCxQxRezdIzdv
         aPvw==
X-Gm-Message-State: AB4q+uGj93fKeaCiX7O8X6v4lIEZT08CynJAwiF46DYhgPq6TBxJUNXN
	+rsJuDfPKIxwrdbkCbG84xmNC62cOHnij17gDgKwsjayepM2oDtN38RnjmDTUmVY
X-Gm-Gg: AZFdTZfVvA24d5JGOKSOfY+AcOugTfB2M+n5FLa/mQO5QklDKIcGIM1ZJkr/1M6Y2TB
	EdeF0lvD2gyoENo7+HKeBPW4F886+5wl7TJVITF/LWZbal/YuSpjDCuEKtl3MpeD3s5XiNIkCKD
	t7WpVt/aGExuLepCsq8uxPDNa+jyrGAsaVvlzw4nsjnbm7tJRJVLG4EnoUMxVlcpoOETLoI2xgS
	TLSG7D6lbrLaINBDqYH6eDi7KNwIqoiEfOURAv17bKTvLn+e/5c4yeomU/8dJeX1cgMtrxu3V+q
	O9CqgGS8YS3iFg5zntqmN3l4bSU18zqbxhIrqzDyENzoEbP4ekq0sJVhF6NqgSEL6D3MYOmcXg6
	QxZ/UgBkHEUeuwxSmocRLI21MlhG5Sa5k4FnDZSEwKbrUnGwzzohrPhgmmAwJBLJe2UvMQpzHBL
	Tg/xpVLFqrhzUC8QvpI2nr+mfR22Q8ZqqakNDh3THKp058ezJFHyRAxEOSGz00NxcCUwLh0JKeD
	x57L+cvBmZRg/PLFQCGOV6/Ir5ef+z7MnFhErw/MCdB2TGZsi+qNwOn/CaxH52ltB/BPWaecb67
	w0oEtd+U5aE5+QId1fGJCb+kyk7TPYwRH81wcDiy+KYXVY/MhnipYuQEsbIm+FiOvZlqOk0+Lla
	Q707lIPNWTDX7wpPipeakw+rjCWuxJNUGkKGKrI3BkQ==
X-Received: by 2002:a05:600c:698d:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd92d26193mr35602865e9.23.1797414832064;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 10:53:42 +0100
Message-Id: <20261216095343.2504526-13-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before, so the returned
error must not be one that makes the DRM core restart the ioctl: per
Documentation/gpu/drm-uapi.rst, userspace restarts ioctls returning
-EINTR/-ERESTARTSYS with unchanged parameters, which would replay the
already-queued jobs on the NPU and can corrupt in-place buffers.
rocket_job_push() -> drm_gem_lock_reservations() can return
-EINTR/-ERESTARTSYS on a pending signal, so map those to -EAGAIN
before returning.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d37a235e6..a594d50d4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
+	 * ioctls returning those with unchanged parameters, which would
+	 * replay the jobs already queued in this batch; report -EAGAIN
+	 * instead so userspace does not restart the ioctl.
+	 */
+	if (ret == -EINTR || ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

