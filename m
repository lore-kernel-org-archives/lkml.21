Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599036;
	b=XRjXaBBLaQAn4dbJZMTRSct7lx6WINseqOWRZC10cNdMgf+lSmyWtO6sWdaRJEIcXHcM
	 xVTZu6LyoNc0T9tnP7Ewyi++XOgZ54xhHg229RPYEAedSejTpNBpNHXqKc+Oy/70u8Fht
	 tMp6DbbN6indQLjhZ6AUwWDp2UWSThUCeYgaPMP4kmoJkMj+/0ZgSo2nfjEAmtxuBOwlp
	 CCHIkgqrNcIC9HH0OOBRNdFQQIWWy1VoenJ4bIo7TVALfseY+qgHY6eUFuNP/ebcZLHiS
	 ocOQFjMupwhDtAqdGVoDNCkMXGg3LKfgz91ckR4b4wqHt8/znd3SBrIh+K6tD01GbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
	b=FEsMdonUxkbJ5kyJi4WDZ6aDDa6+GPhn2+ugxb3vfHruKGSExzswZCc8/v7pjRJr/gH/
	 e+llB8IQ7ufIK05ZOjN0UbqK5bdaCpLVBDgj28ebOoYrBVIWOkytdZCtH673UB1DB4BWL
	 +PFUvWgKI5J015nLHfrlnIiaHF01HQXRM65JLSvE8N6BMju9g/Fh4wg7MhZpYBfbE6R4A
	 1EVYWFUOVQJuVxs9yQbffbgyt1L2uSSlQm/LMWDcWTEjk+lTmn+JnFCcP8gPEvberVdEw
	 gVUlk73nTuxFb/E2yX1En6nycArFI/vD0IajC8Kofm5xXqJ/yepGhwbNXf44MHSMwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iQZHfl/0";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BF1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQZHfl/0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so28002145e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599035; x=1797203835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
        b=iQZHfl/0ZPK6avaAKb7qPaxr2St6GvLsW5TjUTb0SwXzyrhQQFZMftKFhSYUYZ3eHV
         ib9n2ktWV0/RDoT4lP66R2ywpGOkF4RBfbxqZNA1/9Tu5kKhpRPILYeQw78ECAByyHRO
         n/4LeXH61iY8bL3c1pahnzTG7WgZ1TZoFgclqBbS30y2d+uxkdJqbWHI1KOwVSP7/sjP
         bpJZiSMn9dhdrBc32+GtsUNcUSA2GKvb7gvrBpPHUr9NBAcQwo47EynM2k2N8obc6MJE
         3Ome3fe+eKiy6ZKicsg4BBZYVjozIikIaiG7oB5Q5LQoajGlXsCfWW0BBSNw+QzfzmZG
         /MOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599035; x=1797203835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
        b=UfdtsuOXVsNkH5fhjBUcmIv1RbKwvn30X8zZ9KhgRtRHScnsmO66JBum8UAikrru2W
         utmiEqsxDy6OsPfEu/7y9O1v0oKVTK16Gr1nBW/Jxenoh3dz96OJ86bGK6SWDqy9QGog
         kdkBPZxUjsZ0AJo7mFVmODU6MIYq2XIowXbYh3Ie59RVjL3GKFlJcc4qq5qOjb/90DwE
         8yYYpQex/Yz1J8BaOT9pwblRnFt2wp7XqAVkDIudNN518LypU8190uY96hKRQTLQB64+
         LqmrDcpUVnCvxz7duzq4UpvA5KZnQbrfaVpklugKUvvNTpMnD1CYyAPc26aSUsY4VOwl
         cxOg==
X-Forwarded-Encrypted: i=1; AL+hErGGW72F5Tlq96bLhrTjtLQIOacLGETBdJQyKSnpGW3ynYVEvU12KgSl0kylIJHUIT+JGKapHjbqYOt2hp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8opfisYbWZUfYjCWQRK+09WQqrQCSzNbCq/z5Oaor7inaBBM7I
	drYxf4ytEYNfDeRm1cK+kCM4GRL/i2DlUKz7MDh16KYRCpAxm8NoYHS5
X-Gm-Gg: AZFdTZfT4nwh6OlpTqMPnvvyaK09T4ZEbYgscJdNGbhsJkMljqg/TjDsj4g23NXNJW1
	ppXMzoUa/mZpp4fAJrTz3p7fUp+VgJ1ql6x7MtBeKxQQf5ejY0vfi/yzSX1jzWqukagJb1DyzNm
	zedOeO4t0R3hQiQcikfIEa+APlZtMRGYBevKZUw9MHjPSev1b2NNqW8Qi9UtoS3zNMbiTInP+FO
	zI5PoVRS0AnahzAsgMNwZXUcg6FYoosbhOlhbHhj+FEr29P2GeYAQQ4RPhlikP2skTJSMxPxmUK
	0GWp7R8FjvTesJaSh9Z8Zg1cp7U33+w9ECTuCHg4RZSTZu4sGdOtGrbKYVkE9lBtZyr27Ue3miO
	Aes+wmJVunNbCN5QowalY3CYJJFPzHl79QJxRDekq6P4mDaLZurSiS2Z22dfGcSBEZZYVvndTOu
	8JKwAZIMSO3f8kIJgzC5dRTc0XZPFXlXBt8396VkJtPEhZhrEw68fHkDWjosQcS3082e4IR1uqr
	M9eHyd2irlangbLtvF2XgC2aBqeQjbTfB0SdeHuO0tvShO4jiF2sj4mgCHYXSslEUuUXPRAqj7H
	5OdYgg7eVQnXKpncyrPfgTb8HOYW9MmqhuuH+TbHf0B86r5w4RuWJqDlKobxs0X/DIqFOkKKHDW
	v15Kpis3Wh0zJ6I2323vav0vg5OFvhecuK8Kvg9nVqNP2EI8wq5a8okgMBVrAKbkYQkO9gz06qp
	A8rb+Kz8Ludm3OwwVZoHx426CF3aoxf2Xjbcsn5vJwM291YS0uFvBuptfrEfIF4iP+Ogs4YtC7r
	x3xNGoWZJ+tnDMR2w==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr183212725e9.20.1796599034727;
        Sun, 06 Dec 2026 15:17:14 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm19709978f8f.25.2026.12.06.15.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:17:14 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tools/bootconfig: Fix command exit statuses
Date: Mon,  7 Dec 2026 00:17:04 +0100
Message-ID: <cover.1796599025.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Masami,

Thanks for reviewing the earlier bootconfig fixes. These two patches
fix exit statuses in the bootconfig CLI.

The first makes the display modes report a write failure. Redirecting
their output to /dev/full used to return success in all three modes.
The second makes an explicit -h request return success after printing
help. Invocation errors still return failure.

I tested the patches individually and together on bootconfig/fixes.
The combined series passed all 111 bootconfig CLI checks.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Report stdout write failures
  tools/bootconfig: Return success for -h

 tools/bootconfig/main.c             | 13 +++++++++++--
 tools/bootconfig/test-bootconfig.sh | 17 +++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)


base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0

