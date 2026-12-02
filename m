Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206332;
	b=TcIHFvSguCd+mSaV5Zy98pji3tn89dfPTT8PdcWiFHNJbHLKnhHWgnW+fCSGc+p4x2Ab
	 +5a2eWDRmuKfxwhqzgz7K8oTOflvXy6AV0pzm5TjMCyME3AcUUwm+GtJBgSUN7uV+sk6U
	 737K+Pq5cR1JTB9zSwf+g0vRsBEeUIxsotHDRzkCvialTqG3z2euIsqfhByk70MgUr+NC
	 jd+EczxufF5ywGqPFAVR0jlLKIj73h+ZPBtWnxmA4frkhCOj/B4M1FdqL12DHw838GG5X
	 gdxd95YQXQNmdZ+b8EG6ZjWXfQkLyRYHaQAjXkForOZoz3OmxUbpcsAhaPvevOlzzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=y1WGjR7POHSRJ5DU0B9vWYmXHYtQSTGZlZ1+G4vHlNA=;
	b=QerGt+5nX8yFY/Czcyy9RQZWcuWGzb6YFjZPEL1iJlU1t8CKVWZBE5v/c00avNKpv2gd
	 3YWpFB+CwwdhRKKzSHS3xK75C4Zf6UQ1AFdl6Vdi3G6wwnUknKx/omv7smP0HpWS4nXj8
	 Yt4lu+tBb5pGgpbx+h3tn15RIfXBnmm/dt2zs9IezlIrJ0sBcO6+jFqTtaNo7lzw8bwiz
	 5puewuKHejhCSXFrqh6Q/8oRZw72S5IT6AvI3it/WOMd0j8+o0vfdRlEzhS/U0+au3uyO
	 BIcQn5NP8CY55ZNiveX4hTNLPRvLnbv9GEYCTAF/CSrj2TpnVGaQz78JTgMf8Cypdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewBKBkQj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7315606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7315606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewBKBkQj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso129978245e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206330; x=1796811130; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y1WGjR7POHSRJ5DU0B9vWYmXHYtQSTGZlZ1+G4vHlNA=;
        b=ewBKBkQj9rHiROwYIVI6PFuh9TFrDzM1pgdfN+EEVMaNnnIhF8OgnQ3gv6ymLYx/ng
         Ey8DL9v7VhY3lGFVt0ChpNoNBajGc3D5GoFQW/vV7moT9MvsCAJM3Mhg5tXeoP6KN0fl
         Yivyv/KVPnhAL6/AWbylZhAdwBpKUJpc6NBSD18FqWYx14mmtkZY3jH5AbgpYfaxN7hA
         AkAnVj140/IvkClz2Zm6l1fcCpWXGx4WiXXxEgjgfnnkdRa9XAO+O0iQLXxCP0HVLyaA
         9L4mbmZS9f6HXznxfnIsmq522M36JOKn9+A180xiZt11SZxhhoQNQ5+FrQki1frpHq3Z
         in1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206330; x=1796811130;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y1WGjR7POHSRJ5DU0B9vWYmXHYtQSTGZlZ1+G4vHlNA=;
        b=isxyTfBaJjCb3lpT+fVVcTwOqS8AMewwSfAi6P5xhg2LpclPAFbAeAcr1YELIxU8TB
         L6z6g4+ewlQZ6BW+0HVm+ZkISzQ9CVaOlk+OsD5FAG055azOFE2ggCVxd1I8sIsBhRWC
         99m7cQUCK1jGNlAnec7YLoXFUda4KAebevW/PUwin0NUFZyXhBkpafqYxn/peyFI3HOQ
         liBR8jR2JyxgceHHqYb/PgGSJMUKg5ITWe0ja35LB693AD2VRQ1GYC+OJ5RBfc8489g4
         WdwoqFe598bIbQbNC4QV76dkYNABsZtHSqXPtv6sxq/SuISTSVfj6I/+m0VIpC0sLcu8
         RGAw==
X-Forwarded-Encrypted: i=1; AL+hErE/GOm4ziJlGxxa3Bxxl5rqf6vi+tqgj4v+Bt0bUL7bAtyaDXadkV1XvU0DtO31qRDrmGr3PhCfDDk5zM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DCyJVSsl/gR7qlTAqA3K4iw/208QPXf8lYmaRlTTEU7yA5suB
	H3QELy9p9flc4heDBy+OyqNamzrDHEvaRlNe8xFUu9F0Bj3cDgdNXIcs
X-Gm-Gg: AZFdTZe6hSlFFD2UvGoPvZ8ne9sc5zZeS8NGndJZvMnXdBr7gzG+bO4JYInk3pFhawX
	fCOKd7GvrAVNG85SIUFt/mmc0WKJi8JMQAJRmYdaIc+5oqFOvN3EacLcNFJopDEZ06vhFzy/95/
	dcul0w+sh2Kw+XrDuRPUarCDt69fqkV84b65adXTP+a8VmarFebTjvUqbRDiJJPUUNxNqtdu1kU
	RatYx5CvkPqN1mVYO0C0f6LITr+u6SCVqlYigP3NRXifdZPxK/6LnH4jyH28c5nmket3cXMrMbv
	No6mQs/YM8wfF9h3W2gLZuJvTHjBdep/BuRZ5TVWOB5T/Z7D66sn6tnBJD8GlNyrOJg8Rvsiapz
	4CshHXkFesI28NEXa2DO1ygitdmh6XWWjlH87Y9hcvB7B+Eda8nl3eoZ7wAoyVVe/d9k0pNWAbi
	ToFUsnFa/d2gvKS35DQ0rqX64BMzeRhbUsGQQv3qJs087xvfRJs12HdzWL1OilLbVLsMs9RspOM
	YMXMkoelQ4RzF5/O+e0rGo1RdQn9q5TxUKi3OojzRwIP6d5T+gXyZ4NDFJSMejUleFq79psUo9D
	6RG/DAirVYCnV0TaIoVXy2WoZLtm1w16S3JFZM1HlKZYeWo7VV0e0LpsVdc=
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id 5b1f17b1804b1-4bb8882a66emr865841045e9.32.1796206330016;
        Wed, 02 Dec 2026 02:12:10 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:12:09 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] drm/vkms: guard the empty-plane path, re-enable the
 cursor CRC tests
Date: Wed, 02 Dec 2026 11:11:55 +0100
Message-Id: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g0402HQXqV00aYZjVItiUpBv
 HtHXb7F/ysYq7DBrVhBeRGTcchwlwKofQ4No7yzwZc+Onctcek/hjSrjYokWAcfA1WpTiFCjr7
 KSX7H8P44bfOrY5r2C2zbH71FpfhyAAAA
X-Change-ID: 20261130-vkms-cursor-ci-94264c8f9f46
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

69c0d83f0eea skipped kms_cursor_crc after a panic in
compose_active_planes(). The three subtests pass now on 6.18.63,
drm-misc-next and a vng run on 7.4.0-rc2, so the skip is stale.

Patch 1 drops the skip and the expected failures. Patch 2 keeps planes
without a framebuffer out of active_planes, so a later change cannot
bring that state back.

---
Oarora Etimis (2):
      drm/ci: re-enable the vkms cursor CRC tests
      drm/vkms: skip planes that have no framebuffer

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 3 ---
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 1 -
 drivers/gpu/drm/vkms/vkms_crtc.c              | 4 ++--
 3 files changed, 2 insertions(+), 6 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261130-vkms-cursor-ci-94264c8f9f46

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

