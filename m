Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575237;
	b=T7HUwqVdRoHKBNTxDwAzxuQfDkGX5Dvbpu9st1NGzS7wQi1i9mr1JkxnH7+xfi5RBnnw
	 y3Li0Af69AxvVbkSXIjfXPtv8GbjdUuP7eC8Squnv1i6HzGbtV+gJA2Betk+inHLSrNng
	 qEysAQPP7WMUtnKrXlv1YaUd2Rv8dWrER2FP1RF0AJqiqQTobk8icUxJALxE4LJvIhV5d
	 bWXY/84FVLRBxyYU/KWiiCQ8kZNF+hQAlYrHNTkc1ccIJDl9MmI97X4ysqIdA/AgGfdEb
	 TTGrEyYkds/7jQMGdMWUgjSwfAsS5dIu2Nx3IljI4mJh65R172Hu2fu7lDAfLy07Gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
	b=d7hK1ufsqIZBZ3F+NFQw88fDHkIeCHJsGwiW7fU4STWWXecQJtK4iHuJCPoCrgGqolZ4
	 K8DY1viSRstPe09fVrb7HjVlk+sJeGk5IjEEQHIP5ErtYm/peHN/k0FaPnXzKuf9/hx2l
	 orfrwfICpjeyQoCo00m0mNWBA60HxRzCf6YZW+MC5LYYuDFM6L5WA+FKXHExe77L8KyrU
	 ke9sw09UXn+Dl42i2oeJbPHtoFuTbqr0NsUdtWerhEH7xf+qx4hcKKfbK3A6Knl5qy2Ru
	 Cs6PTHkkr9s936fIMFt0LD8toYfRt1ZKZa6wwdwF6PEbJqVg6/dAi+qULYtngO0hZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0jCJrH;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBC5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0jCJrH
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so917671a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575237; x=1799180037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=MZ0jCJrHZI3rKMV7e0Zh7kZD9B5NqQpT7ClTB0u47LHYRlFKmOx389ARGPavXrl7OZ
         qfXaL1XMfqYhYSGlAMB6tWN+ec84vBdNIGRT4bcufBP3LisXdhKEpbWPI9MtatP42HTJ
         WUbaJy+BB1gmTAKsliYf4WOy+rcF9vwaeZiuSPjvtgsIENpNnhfeWbzwkyxR5EAsymYO
         uvzovuH6QUXj2qO7zx9nxt0fKxG60rP3ezFQeYKMvcGCyNc/HkLs31qxgGe1I3iMmrFI
         5SFsJUNCAEXJAzfv/Kg2CnVW7RvNhJyHiQKEgx3Dm3NZgtMdYQxALElR3aX/BNYwvbzg
         v3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575237; x=1799180037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=UYaWiyVdp8lFFWRehT+pDZ/ljDen52JLZ4E0mgJQ7c1gCkBuK0E5SiO3ZVQpvO/DJz
         7h6VuOHde1tcZUhvoixmQRDBmtH4fzUXBjyL/Ehbgp+s5oAY7tcewA+UL8bF72iW0BnN
         WqG9Gzeg4/C1hu7rQwANZIvOGG7Ecgn1Q+dn8VAKEoaJYy05n8kA4LdnJheapZEWZx9L
         YAoUepo9aHw3u4hRNOpIuICtlF2+hMA79VP2Dnqhnpu7D5gLxmqahYfZbWl84HOObv5g
         m7+Hsuppzw1dfSeO+NA3WF5Y9iYxhTZJFw07hNEt3o410eLMxbI93moURUHNiZNDVtnH
         tvSA==
X-Forwarded-Encrypted: i=1; AL+hErHI9VcsqQDS09tVMnL6F9dKwbVCBxYwiCOxsQ0yI3Xa+TnG1Y9nmDCjx2FeMERTUpDprMB/NXt718+M4h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDd16AFNvQxPMijYGLzse/YEOCWL/bvcLg9ryCi6AN9/b72p9Q
	SjLxjLELL54a2oNC3nNzwVrji5QRoI5XsV8E/EPcGhSwzQRen0W4F9qU
X-Gm-Gg: AZFdTZcQilzMX1/A+8+QgVmP0fa4VF8eEdqwSsykeJDWlorryzyZSW4qL1gIBJEBpPQ
	BDhQR6Z6RB0D3/eADANQbnaWM8TTNHirSq0w6azGxzW/KnNAmJNKEe1fxu+xO1XHCMODdmUPHeO
	nPgAVf+vB0kU84oOyHkbmmjRYRnhCas1BWY16cWM6Lrju0NsOECP8O1/STs3K9pEG8dE0eKCaoZ
	O5bX+Id7NS5cya7GgpodhbMikQsEhHeAA3WFEgAiGWjTg0b1iVJtWLdJuVFzyT0r8SRRIeP2LKx
	VzB+Ba4iBtKHFCiyu1gkyJMW+VkEOwEFbu5FRsKs14+GqKOkpeC2wU7QzMwEUoNRucWiocNaMxw
	BjyZnoVel4cjmU+AV0RE2CqmK3xHQXf6WwA13ENbOqgE3wmqRLl70xUNNor89wRtWO9hHtVVcwC
	1SZFCeTSDii5FAUjw40rOZQCqCwNPD+xmzZtVvBjMHAFHv9lvTkBfcLgbVQhF+ZJc4yDTdol4RW
	Rde/bsojcdZlh3DiSH1DjeYy6ayxAkDY3zbzqNEGNjPX8YrHvEzV7xcrxk6T9o0+y8J60WH8hBB
	lyY+j6UgulrEODVGMYO12EKlSfH9fWr/nLP4n7elx9ANiCIAdi8ocpjLA4ySG08nxh3i/7bm8N4
	2dbvrT8U=
X-Received: by 2002:a17:90b:1c86:b0:3bb:98ef:916c with SMTP id 98e67ed59e1d1-3bbbae4f6a8mr31821211a91.0.1798575236607;
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 0/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:33 -0700
Message-ID: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

The rkcif driver replaces any bytesperline requested by userspace with
the minimum, and doesn't align it to the 8 bytes required by the DMA.
DMA-BUF importers that need a larger stride alignment, such as the
Panfrost GPU used by the libcamera GPU ISP, then can't import the
buffers directly.

- Patch 1 adds a 'max_bytesperline' argument to the v4l2 helper
  v4l2_fill_pixfmt_mp_aligned(). If it is not 0, a larger requested
  bytesperline is aligned and kept, up to that limit. Existing callers
  are updated to pass 0 and are unchanged.

- Patch 2 uses it in rkcif, with the limit of the line width register.

Tested on a Radxa ROCK 5B+ (RK3588) with an IMX415 sensor. With
SGBRG10 at 3864x2192, a requested bytesperline of 7936 is kept
instead of the minimum 7728. With libcamera, the GPU then imports
the buffers directly. That test also needed local changes that are
not part of this series.

Changes in v3:
- Patch 1/2 of v2 was merged as commit aeb54d6577bd
  ("media: rockchip: rkcif: Filter enumerated formats by media bus code")
  and is dropped.
- New patch 1/2: Extended the v4l2 helper to add new max_bytesperline
  parameter to v4l2_fill_pixfmt_mp_aligned(), as suggested by Michael.
- Patch 2/2: Use the modified helper and drop the logic from the driver.
  Only the plane 0 request is used now, the strides of the other planes
  are derived from it.
- Link to v2: https://lore.kernel.org/r/20261118203134.315591-1-faizel.kb@gmail.com

Faizel K B (2):
  media: v4l2-common: Add max_bytesperline to
    v4l2_fill_pixfmt_mp_aligned()
  media: rockchip: rkcif: Honour the requested bytesperline

 drivers/media/platform/rockchip/rga/rga.c     |   6 +-
 .../rockchip/rkcif/rkcif-capture-dvp.c        |   4 +
 .../rockchip/rkcif/rkcif-capture-mipi.c       |   3 +
 .../platform/rockchip/rkcif/rkcif-common.h    |   1 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |   5 +-
 drivers/media/v4l2-core/v4l2-common.c         | 113 ++++++++++++++----
 include/media/v4l2-common.h                   |  14 ++-
 7 files changed, 120 insertions(+), 26 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

