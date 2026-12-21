Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862614;
	b=dx+RWeox/PiTqgnWCJOVypxTMf6H88JogtRdgZul/QncImH4zwG3UDT1tE3wPSdwE64z
	 8ERoggE+n/VDBjfFPD+GHG4vg6Z01/zFpMbEyQcH2fW2+V6uZ1v5ctnBBCk0BopiJ5H4D
	 u89URbwPePaQTqPNjDsicdjr1CsdM812RqLdwFRWOOzwTQA5LPVf2kEQgGtgExdOGECrC
	 7c65Ljzw//U9TL3fw2HGAJr2qI2/SPQixCzff15SO2EKyspnK751qIT5Vpr/Km2Ntbdrc
	 Dbm1R+v+1wG4IsZqD9nDPALX988ochSyGJePLaLEtHyYtnmr1LYIYcxJvnJFX5l4USw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
	b=frZprSR1/kBq8n7f4LJH3k08Q47ZNtu+LeWFM16etGI16W+1hyf1va3OeccyrF+lhsxI
	 Q6JRpyCEoDOcfVbrK2Alv0Xz9JK4Cn77ihDaNTa1GWwPr2InTXwj7L75M/983Q+42A1f0
	 cSYNiTR4kw/hEpYhchdtuJH+mNrP8ndJkcMensnYI6879F7kg0sS1K3lOSBbKFE4J3v4S
	 WvYSbaFeIDDpfPkzKbaSpIlatKa9cV2qtuRZ1YHwNvtxOcp1hZg/wnxxWzsQpqlHF3PIf
	 jVyHx7t8BZMjYpkNkP1AFyKMRZjyapAeOlle2HmLaDn0AuKF3SKrJmT9unBcaZhSc7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIWFdky;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70879606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70879606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIWFdky
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso24276955ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862614; x=1798467414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
        b=bxIWFdkymR3zgTYrzGS9Uwz55zp+qsCDaAUrZvIzE54YvWnk//kgOLl9aaXYkyAut6
         vxvfYbQPIuHA+J7aTAKeYF1DPBaUIyjaEqCLOmUsog3TM1Ef3HNSvtiTi8a/JUf1ey6j
         QgmWobTVIVHUicb/OvtHSkpa+5skW6R7KM99IbCmK3DnLHe0FT+Y6yxAAu54WRBYmgX0
         lZOGeB/hFWXxKp5Ku12kMfmfqKdTiD3L60f03ORDVImfMwr3T9cKMkSLc5eBPeyWmrPN
         RHpVRKZIhl4P7omfO7ISu0qTH3d3OBiMrt/46rWUOsenndrGmtapW6MBr0sVni4lgqlr
         TZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862614; x=1798467414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
        b=xZ2fQ0ZE0kYvxfT2/eX0/yVZtEshVZlUbce6Csq17KJRnC8fuTKBtWswDklNqwBIlr
         liTCDndNqXOFosLuPrKC5oaVsKbchoQcxWGp5xR6W30v3ACM42q2OAnx1IDQnHcvI239
         BoukJ5+zh9aO/76o6iIzpSXMfmfI3tTmEeeKsGVlzBaIzhyOE3+vYNGNoMMTVYWRfOzC
         dOLif9y43SHWQTj1G55CY7eoVMyvqRtWb10kZPJXfKSVjEVqxN6sf1jB3sh48UClIJkm
         CVtfebH0Xn6xvjx+szRtM1iR7VkA2zGsEgE2P5KI9LIjUvc3AVA1PI/P1ovBnQt5IoPH
         tZEQ==
X-Forwarded-Encrypted: i=1; AL+hErH2cxir6kmB5KffppRTauCgVxrKfHCIlMiwRGINWyxuCC0VTYBfhBUQWqJ4KavWksltJuCuQsHdRIXzv2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAjANMD9Xwv5nHEsVI8mmKTTICeQxbdlzoXMlv+KrmcWFgEvXm
	nIPfJFrS9Il/59i+jP4qUY1QYmr47f8W98Tq1+r/Yt/8Sy0izToXXuo=
X-Gm-Gg: AZFdTZcjwVIWNgoJZrglFsl0v/sw7WqltkD+k6hs086jEl4Fqc6fRN35TdWjxEpx5sQ
	vT6hQT4tXy4sp0cRvt2mqdbtorw38HP3OU8j+MTLbAsplSrYY7liOTyvtL8Rbrat/uzUq54b6k+
	K37B7xt34Zu4fXWI4NK+oWo/cbjsaoQM0oUqihn7gk7nAZYdLCtJg37MZzHo0rXXrYZnca3+O7n
	6XbaYN8P4LGGJqmkGbG4xjyk47bmvxkPvIEebEN/KLXWnaLP/oB/0c0C92huDTUX2Cd6M09YESk
	w3OqU04FU7gebolSEBf4EAgq4AH1T9HcmhuZwVukuoANIHJG4cFzTAQrpYD8YJOn0JnUfAoeaUL
	D/TL59MoSUd5eb1O+HvsD+m5mK47XYrxNz+0RXi2qRql8AvUdV4NP9XHQTWWgabU1DRQExCQ8ZR
	nPaflbWuExOc3mSbM4PUV/nK6bWYK5eVT+Rkf+fGK29756I6YbZVn7XDFSTr0ULgvqdncFmT2Ix
	g2YVQDGQv+Ijna/zRguJWmxx0TcClf7ILPNibq9CrBqkkB9/ERBeDXEuEdzhQORC56vb671CTWK
	TH1fIyokQKYGLsntYd5s96sznmnJNBFxVrOUb8+rcXBvNa5bq5S4trzkrxrE+rSP25y5pOpmMUs
	/6XNn8IybFwopbQ==
X-Received: by 2002:a17:902:c403:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f590d75ad8mr57137935ad.27.1797862613734;
        Mon, 21 Dec 2026 06:16:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] media: microchip-isc: fix media device lifetime
Date: Mon, 21 Dec 2026 22:16:49 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-0@gmail.com>
X-Mailer: git-send-email 2.50.1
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

isc_async_complete() registers the ISC media device, but the driver
never unregisters it, so /dev/mediaN can outlive the devm-allocated
isc_device that embeds the media_device. This series unregisters it on
remove and on the sama5d2 probe failures after isc_mc_init(), and
keeps a sensor rebind from registering a second devnode.

1/3 unregisters it on remove. The async notifiers go first, so that no
.complete() can register it again, and isc_mc_cleanup() moves after
the last entity removal.

2/3 registers it only once. When the sensor unbinds and binds again,
.complete() would otherwise register a second devnode and orphan the
first one.

3/3 unregisters it on the two sama5d2 probe failures that can follow a
.complete() run by a sensor registering during probe.

Patches 1 and 2 are both needed to fix remove after a sensor rebind.
The series does not address /dev/videoN or a subdev node held open
across remove: the video device, its vb2 queue and the scaler subdev
are embedded in the isc_device too. Nor does it make a sensor rebind
safe: isc_async_complete() registers isc->video_dev again after
.unbind has unregistered and released it, so the embedded struct
device is reused with a freed name and a freed device_private, and
behind the sama7g5 CSI2DC a sensor rebind runs .complete() again
without .unbind. Remove also does not wait for a /dev/mediaN ioctl
that has passed media_devnode_is_registered() but not yet taken the
graph mutex; that needs reference counting in the media core.

Compile-tested on arm64 with GCC 14.2 and W=1 against next-20261130.
Tested in QEMU (arm64 virt) with the unmodified driver code, RAM-backed
registers, fixed clocks and a fake v4l2-async sensor wired directly to
the ISC or XISC, under KASAN and lock debugging. With the series
applied, remove and the two sama5d2 probe failures no longer leave
/dev/mediaN behind or warn about the graph mutex or the IDA, and a
sensor rebind keeps a single /dev/mediaN. Not tested on SAMA5D2 or
SAMA7G5 hardware.

Found by our LLM-integrated static analysis tool under development.

Yige Jiang (3):
  media: microchip-isc: unregister the media device on remove
  media: microchip-isc: register the media device only once
  media: microchip-isc: unregister the media device on sama5d2 probe
    failure

 .../media/platform/microchip/microchip-isc-base.c   | 12 +++++++++---
 .../platform/microchip/microchip-sama5d2-isc.c      | 13 ++++++++++---
 .../platform/microchip/microchip-sama7g5-isc.c      |  6 ++++--
 3 files changed, 23 insertions(+), 8 deletions(-)

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
