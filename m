Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796614122;
	b=R3DDAwNPB+goX7u5G0CEDtr+5SRw/U4JnipyryJqwTXtI1lzJxLdKsTZJ2IyxuEXGZvA
	 5wbOqnqSX6p9CKl/b4M+3s+qaTqwzKY9PMLzCc4cEVaM5sDZ6EKDmVBV7vO225sdh58/h
	 p/9CCxfqFkicUW/KtvW9sNl9a+YPLTYMnoFflTj0L5VRH+I9WCq/gHUfiXKTQGGb8E2aE
	 8BjCFqg823H/T3lRttJQeEnjL2OWMGUbl9ZCkBbEPGW9l0P8ke1e5hTTcOORPhbVUEkJ7
	 +K1K0mzU6Eruk7q0IEeaCxmoRDcV65gFL7hDkt3eQWToMwzhX1sCyJt/7pKN6WQl12A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614122;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I2nxHL/UQKyvXlJ1sPcEJ0zidhHxEvKOBNGkbOUwHn8=;
	b=JsOfkAmnyRveRlFjKt2DIbx/hrqaXh0VAb7+2RG0weSdrsTtmTFCsWnjGaYhmXdmDWRr
	 Uwu2GeNoyizPTg4MPeF3H97x4MgPWki0K/cXWO31zmzusgVzxuS1gA57Y77/ntDZrXlwO
	 B85rJpiViljXTv8tvZprmGbJ/28qnb4y1rxK8nipegHdIy9O309Ku+/ynokh1pFMwJ/mr
	 89o84nBR/l0Kwmh9PH7YoKu//Ogg7p6yT1MjWH7diCQDRbubWokkrS1R0drMjdzRNmh0u
	 DEPcCAOIX5DO6GiHnOMmvmvIFjgW3WGjKpyl1m2bOR5SA3FS+Sbha5gnxkfWXLafg2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJpqQMMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A5E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJpqQMMG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614122;
	b=JejhORkC3nQUILR2Aey40ZoJiI8VeVaeuEyvv/L0akcx+uxRa86mYBMqLAAmeboUfXiq
	 6RzkTsfwSvnEJ1D+o/gZgnsU22V3Ua3fG0oXNswKAhcHwNEsZ5CsqmhtW+nC6n+aZ9uDt
	 miTMwinGrOoiJYl54JONQJchtq7NRALqCZcRtm2LPMYjV1gaiyFi8TnhL/h3DQmeztR47
	 uU3aav6nMfz4sidHx0sdVS98LKF1hNOoc7/EtnNcrvALT47y8vM+D4BdKC1BlhDaP5i1x
	 8qi/4MikvOlo9yYn6RR9CAc+a4t/3SIy+T3Ev0qiWqKpknHMKiaEIGiVxpgtnFLhUyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614122;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I2nxHL/UQKyvXlJ1sPcEJ0zidhHxEvKOBNGkbOUwHn8=;
	b=Be75C7ypDaCxNLQkFhDYuJXc+I6/ypIZfUXlLavj5//LEvIE1ezPDZNU7aIkmVfq1XtD
	 dPiL8srlZxwVpOBZobJn+S9qqrWHJKZCxQLH3XGdzNJHYRcpjAEb2Vu8ACTlT3ST2XBee
	 v843l5vM4Kor5LZADDg/E7gl9LKpXMlzc12Q+wEIXIX/PtKRKwgdPAd4DdETZc64GwL4P
	 iNjEO6TNZLVktvoKuaYeOvQ5rNwoho0SPUTABCrPQnajJS2CQlGWyC4LuMzf2KQ9UofKI
	 sO0wjTwZEqMBtqtFvfwFDjJ0zKUhCJ0djMoilFBHX7GSKVGKga9+BglGLQ071185JQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C80021F0093B;
	Mon,  7 Dec 2026 03:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614122;
	bh=I2nxHL/UQKyvXlJ1sPcEJ0zidhHxEvKOBNGkbOUwHn8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IJpqQMMGwXYsNoUqXiUadlwVOaGYgr3fiMZY3Bn2kf1LYwXPbf+qj8nq29dFZQhVh
	 QwXz3RnDRToDXXkQNj6lcFiW9JexvM2gNbpS0p7o22sQGmF3fU4gaaxZwns5IlztB8
	 frQgwg/TldMG8MHaMCJbgdQvh/7vxsld6ekWYLnVdZmTMmbL/iNqFXGdPKG3gP6bQ1
	 sWoStnQnc4gzUEKBc6+Lod6knfkaPm3pRFgprICuqnsv+IfZbhP9iTfCi5eoa96ztS
	 MDccKBXovv1dRemhg+uWZ07oyF2YOUsd1oR3UNbw4hY79JvLoicKExQI60XYw19xMo
	 rNc5HQ+QUDKHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 267DA50AA0;
	Mon,  7 Dec 2026 03:28:40 +0000 (UTC)
From: Angel Gabriel Crispin Valdivia via B4 Relay <devnull+angelcrispinvaldivia.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] drm: Add Fresco Logic FL2000 USB display driver
Date: Sun, 06 Dec 2026 22:28:36 -0500
Message-Id: <20261206-fl2000-upstream-v3-0-b5988e9788c7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4V0bc3MVAFd+R/GBS1TqOGVFoiG8
 O8CbkiMy5Pcc+4kAnvHQVyjSXgeXXBts4A6RMKUWVOwdPnCgoBiRDhLWxEAyKELveeslsoaYrQ
 AOZ3EYnWerXttxfvjy2HQTzb9mlkXpQt969/b5Yjr7n99RAlSa4wVG00KLreizlx1NG0t1vpIO
 x/x16fFJ0CbJgmkRsPen+f5A+qMlM0AAQAA
X-Change-ID: 20261105-fl2000-upstream-3fc2e1f00d24
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796614117; l=5275;
 i=angelcrispinvaldivia@gmail.com; s=20261106; h=from:subject:message-id;
 bh=qyHpYSZC2ZTfEeQyiGn63B9LxP/VCgdXM8vI0Wmygh4=;
 b=LIbgneXiaCV95DmvmzeGoQnU49Vvs0QBdcxORB1n5rZwhQp9ZPvtUyE/xY1+6178slRitHOyF
 3x+CJa9nfcuCiZWDzxub2fOZ5S/RDjXflhmKLoMsoY8FPy5pAxE9lkG
X-Developer-Key: i=angelcrispinvaldivia@gmail.com; a=ed25519;
 pk=80bQU/p2R0pLIfdfJaB5I/2obI+RxQHondq5DEM0tbg=
X-Endpoint-Received: by B4 Relay for
 angelcrispinvaldivia@gmail.com/20261106 with auth_id=1425
X-Original-From: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>
Reply-To: angelcrispinvaldivia@gmail.com

Hi,

This series adds a DRM driver for the cheap USB 3.0 to HDMI/VGA
adapters built around the Fresco Logic FL2000DX (USB ID 1d5c:2000),
which today only work with out-of-tree drivers. The HDMI variants pair
it with an ITE IT66121 transmitter on the FL2000's I2C bus.

It started as Artem Mygaiev's out-of-tree fl2000_drm driver (whose
copyright lines are kept), ported to current kernels, fixed on real
hardware and cleaned up for submission. I intend to maintain it: patch 1
adds a MAINTAINERS entry, and I have the hardware to test on.

  1. USB driver, FL2000 register access (regmap) and I2C adapter
  2. IT66121 HDMI transmitter bridge
  3. frame streaming over bulk URBs
  4. the KMS pipeline, with HDMI and the analog VGA output

Thomas, v2 and v3 apply everything from your review of v1 (no cursor
plane, no vblank timer, no EDID cache, XRGB8888 and RGB565 only); I
would be grateful for another look at patch 4.

One open question: the series has its own small IT66121 bridge instead
of reusing ite-it66121.c, which needs a device tree (CONFIG_OF,
of_graph) and a reset GPIO that a USB adapter on a PC does not have. Is a private bridge
acceptable here, or would you rather see ite-it66121 converted to
fwnode?

Tested on x86_64 (amdgpu, GNOME Wayland) with a UGREEN HDMI+VGA
adapter: 1920x1080 on HDMI, 1366x768 on VGA, hot plug, system sleep and
USB resets, on Linux 7.3.5. Unplug, unbind and module removal also ran
under KASAN and lockdep against an emulated device. Each patch builds
with W=1 on drm-misc-next; sparse and checkpatch --strict are clean.

Tool use, as described in Documentation/process/generated-content.rst: I
used an AI coding assistant (Claude Code with Anthropic Claude models)
extensively while preparing this series, for porting, cleanup,
debugging and drafting the commit messages and this letter. I reviewed
the result and tested it on the hardware described above; the
Signed-off-by lines are mine.

---
Changes in v3:
- A USB reset unbinds and binds the driver again, as for gud, udl and
  gm12u320. .pre_reset and .post_reset used the suspend and resume
  helpers, which expect userspace to be frozen: a running compositor
  could race drm_mode_config_reset(), and an error in .post_reset left
  the device without a driver.
- The register helpers return their errors, and the probe, the chip
  setup and resume check them; the mode set logs them.
- Log a failed monitor status read before leaving the bridge guard, as
  the I2C client goes with the USB device.
- Send whole frames after a mode set that keeps the buffers but changes
  the geometry, instead of replaying damage of the old one.
- Report the monitor events that a status read during connector
  detection took, and acknowledge the IT66121 for them.
- Patch 2's commit message no longer says that the EDID is kept.

These come from the Sashiko review of v2. v3 was tested again on the
adapter, on Linux 7.3.5: VGA, HDMI, system sleep and USB resets.

- Link to v2: https://patch.msgid.link/20261111-fl2000-upstream-v2-0-201f87708cb0@gmail.com

Changes in v2:
- Sent as a regular series: v1 was an RFC.
- Everything from Thomas Zimmermann's review of v1: no cursor plane, no
  vblank timer, no EDID cache, XRGB8888 and RGB565 only, mode_fixup, the
  interrupt endpoint polled only once the device is registered.
- Bind through interface 0 and claim the other two, with no component
  framework; the DRM device hangs off the interface.
- Fixes from the Sashiko review of v1 (IT66121 detection, mode limits,
  damage per rectangle, unplug paths, and smaller ones).
- Link to v1: https://patch.msgid.link/20261105-fl2000-upstream-v1-0-bb163ecb2309@gmail.com

---
Angel Gabriel Crispin Valdivia (4):
      drm/fl2000: Add USB driver with register and I2C access
      drm/fl2000: Add ITE IT66121 HDMI transmitter support
      drm/fl2000: Add frame streaming
      drm/fl2000: Add KMS display pipeline

 MAINTAINERS                                  |   7 +
 drivers/gpu/drm/Kconfig                      |   1 +
 drivers/gpu/drm/Makefile                     |   1 +
 drivers/gpu/drm/fl2000/Kconfig               |  19 +
 drivers/gpu/drm/fl2000/Makefile              |  13 +
 drivers/gpu/drm/fl2000/fl2000.h              | 159 +++++
 drivers/gpu/drm/fl2000/fl2000_drm.c          | 940 +++++++++++++++++++++++++++
 drivers/gpu/drm/fl2000/fl2000_drv.c          | 217 +++++++
 drivers/gpu/drm/fl2000/fl2000_i2c.c          | 179 +++++
 drivers/gpu/drm/fl2000/fl2000_interrupt.c    | 241 +++++++
 drivers/gpu/drm/fl2000/fl2000_it66121.c      | 801 +++++++++++++++++++++++
 drivers/gpu/drm/fl2000/fl2000_it66121.h      |  18 +
 drivers/gpu/drm/fl2000/fl2000_it66121_regs.h | 284 ++++++++
 drivers/gpu/drm/fl2000/fl2000_registers.c    | 334 ++++++++++
 drivers/gpu/drm/fl2000/fl2000_registers.h    | 276 ++++++++
 drivers/gpu/drm/fl2000/fl2000_streaming.c    | 814 +++++++++++++++++++++++
 drivers/gpu/drm/fl2000/fl2000_vga.c          | 223 +++++++
 17 files changed, 4527 insertions(+)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261105-fl2000-upstream-3fc2e1f00d24

Best regards,
--  
Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>


