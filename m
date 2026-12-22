Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970860;
	b=X8hWj8bMbxvaS9L1wk7tr/YiThyJ0xvGnqlNCXhsq4VHtaBgCEamwXdf4GlsH7O0CH+o
	 B2fNZguR5evjp1aRJmiDFlZoJ4k9B4jmBaxRbRan2wqJdciFh3vZ0OIADN9bbat3tar6I
	 aYCtH5aFZ7m4TAPMPcP1jcI8KLzRdU1KLkj6gNgnJNt5yFJv0x3rnL5bFyMuGuSQtdIAi
	 8QRjY0qLTK9EbY9T3YxHJ6hTLqSVieUDPGQ2HSXNKxh8Hkt/Qa1HQLRfZL4Yuud5wM/qH
	 1+bpyciuGcuiOEeTgAsV8feK54Q95GeBYSg38P3mFPMly1HS89B27bodsEsYpXsxndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e+eQxPL8VMa7joMR/A6cqUgSVkTze6AajaiTwjqVCaA=;
	b=gxiZlU2hPLJ2O9JGMnkR/29lv37l+9I+4yA+O3Ze3VjjXF8KvLP6yCt7TY2VLd9pALjK
	 9PaKROwLdV1TOqxxGvwRxmPmhbgx5+s/1pNb0ghO4phBTKNwq3cNXq2ZH6hM0gZtIAOsS
	 B7PiuymgEj9+htB5tfJo1yQcH+gGwkPw3s7D8mqxkTbbZkjAHWCVQH+Fq6TosrUuuS7yQ
	 tzuFjAWPOIT/4seMSEqw4m6T7tfWPTdG8ScOJlzOdfPR36h/iDn3wjjaKOFuhUwYG4eyH
	 fqr/gv2xOVygOC9JnwOb/uy5lzGrOYu9r/LnP0nybVZWmBNOv4ihvVhfLy5am32o41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5exqYPS;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA31660A2608
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA31660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5exqYPS
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b91ed58f1fso6901847b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970858; x=1798575658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+eQxPL8VMa7joMR/A6cqUgSVkTze6AajaiTwjqVCaA=;
        b=c5exqYPSMlaDXGHTpnyatExMFy2fzT43tznbpNx86OPPV/Y3Mb44iapYeuZQlxyxDK
         QCCFMTkKSKAwb0Wx2+qnAkH8v14BK+2xLuCUUEE3BC2DqDzzB3/rXoWnyZPurLkV7I2M
         SCMMeZjf/ib9jlVO8fZ5PhHYMUAXxgYJfa+RmDiY+MaCMaMbWztDw664i+3oH9VQfAuP
         jZRaVj11YfzwYHK+5SYShIJxavMgqQ+rxg2NXAxIJYxHCbLrmNmQFm9gPkq2kfVwD+aL
         GDtMbVxfSWAz4UhDqU1CMsbYDccHHumggbFYYZtzLuV6PUMrq4pjQBkuDYhXC1sula2b
         Rh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970858; x=1798575658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+eQxPL8VMa7joMR/A6cqUgSVkTze6AajaiTwjqVCaA=;
        b=cbgQfnULMOMIwWMd0nS1DZvKrqCtA8uWhPX6Nvb4zUhlEMaX2ja2oZDdDFo6NwFEx+
         kvWZ+lqK4yQ1x3miFfufBJq379fLUMYoLeMc7EtkCNeyw7GcYWH6+Tv63cXpgAG2EDsa
         ksHLvRkNS9lz1AnXVHqLGxlwy0Gkejyv8Uyofbp5ekWwUfkw4a/VMb+oQb5SQ4IBn35j
         9mVqaz6TCwLW9On/dkLgRqjYa7Bmo+hO74srkDugEEDn4C6iNQfa+v1py72kTAl3hWGZ
         EEzo4D4xAYmcmbIdaie4Gk4tL7ZndczRGzgZA1OI3kwcAz7gg/f7OisexyyBMSJVt6/K
         yP6Q==
X-Forwarded-Encrypted: i=1; AL+hErEZTzUEspsHIQXUCwU8bRzUz2FLsUADaPQNfH2uiW23W/woZ+QyvRw+EUFmz817ZGl7l7Jd68Z/dEeIQoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRdOzIfsex62NLQCXzlDebdtb/QUJi6p4egiMWC72fN8eTBaWk
	YwsMpNB+hoLciguRsT03u4jUc1rT2OrzELLSyQnvvZf8ARO7fhhrf43P
X-Gm-Gg: AZFdTZd0sDP2H/NsvhMKpcM1UDd9R2zSrglAxQtPgd0t8cO9vkL5tQVvGNSkGOBH8Dg
	XFuiSwx+EIwAaS9pz0QhzNVR+toIyXQUl8Dz+GVL56ksYivYNzmPh1sdrqs6ch4gvhornrnPh/J
	pXlG02TXjIL9i9DBTVI9vMxT6jx3V7hMCr8ofqXu2B1oepxNByHhp9ykf/SN5xPUl38okjVwJup
	OyuVVRc1f9UnIJSdhHPZP5LZ+RuJwQDWDo51mJYZz/N2Z5n2iovF40ymmqAC1Z1l86Y/XIhyGfp
	NiL4OGXyFfMqMhzmS2Q21R2XixwyykQuDyz1XktrWQkswhqqynSubHG4sR0WhZnIzlT/RwI2gND
	mKCjR7D4/E0Y1hgN4VpD0mjlvxgi5lqC9e5NXGszNdVxfe8VsmIbix0kIDFbIpR9UelL6GOLTWE
	ZbgOj4NXuCO8yv1+HvAYwqy6lu7+a+FPAoeFGvXN+OV5Jz7ubXP3ITWoYZauegmNV8fxsRX7eYb
	HJObfLkL7KWgW8RmNSkXtfJv0BKGMCI9D0qXzTrhme+g66bru1d3PzTtByDvR8fpYjLyWpQM6Us
	u1slndEWzBJGgvqGZqH9P8//06BjyvOC77fPtCLc0jFQj6c3JeziEaAm1J5MN5B4IUifePo16pC
	9JiBbjUpN2WP9pk8nPPkTRWAlHLuBmNhMwPiFHoSDGnRPSreVOGCkPfY2Syqj3dEK
X-Received: by 2002:a05:690c:81:b0:8b4:ecc0:2fd with SMTP id 00721157ae682-8b91936b90dmr12403937b3.31.1797970858182;
        Tue, 22 Dec 2026 12:20:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm52930917b3.29.2026.12.22.12.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:57 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:55 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:47 -0500
Subject: [PATCH 6/6] drm/radeon: don't soft reset the r7xx RLC when
 stopping it for a GPU reset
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
Message-Id: <20261222-b4-radeon-reset-v1-6-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2188; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=3tm3gwAXBJYNpSVBj1KnNi9nfWJsgIwbSHjQ9tUoHgs=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs8W/n7UYGUn30KejYzxzS8D02MyF8zV21hufE8qJ
 OUtT0hex0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqg3cGBkubxGded7ZJmejrpAHa9aJE6vnPU9MKCopuqcYW3aHXS+bkWHxYi8hTS1
 Xpu3Nbt7+pYeshFb33+L3VPT43/FVRfiULTsA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

After a GPU reset on an RV730 (HD 4650 AGP), the UVD ring test passes
but the UVD IB test times out (-ETIMEDOUT): the VCPU never takes the
GPCOM command and never writes the fence.

Repeating parts of the suspend/resume sequence by hand, each between
uvd_v1_0_fini() and uvd_v1_0_init(), isolated the step that breaks UVD:
r600_rlc_stop(), which on RV770-RV740 pulses SOFT_RESET_RLC in
SRBM_SOFT_RESET and then halts the RLC. The pulse on its own and the
halt/re-enable on its own each leave UVD working; the two together, or
the full r600_irq_suspend()/r600_irq_init() pair, do not. Skipping the
pulse makes a full asic suspend/resume cycle, including atom_asic_init(),
and a real GPU reset pass the UVD IB test.

Skip the RLC soft reset in r600_rlc_stop() while asic_resetting is set.
Driver load and system resume keep it, and so does
r600_gpu_soft_reset() when the RLC itself is reported busy. Why the RLC
soft reset breaks UVD is not known.

Found and tested on an HP C8000 (PA-RISC) with an RV730, with "drm/radeon:
always soft reset GFX when resetting an r600-r700 GPU" applied: two
consecutive CP-hang GPU resets now end with "ib test on ring 5
succeeded".

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/r600.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 57c351887e27..c0b0029485b4 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -3536,9 +3536,13 @@ void r600_ih_ring_fini(struct radeon_device *rdev)
 void r600_rlc_stop(struct radeon_device *rdev)
 {
 
+	/*
+	 * r7xx asics need to soft reset RLC before halting.  Not during a GPU
+	 * reset, though: after an RLC soft reset there, UVD on RV730 no longer
+	 * completes IBs, although its ring test still passes.
+	 */
 	if ((rdev->family >= CHIP_RV770) &&
-	    (rdev->family <= CHIP_RV740)) {
-		/* r7xx asics need to soft reset RLC before halting */
+	    (rdev->family <= CHIP_RV740) && !rdev->asic_resetting) {
 		WREG32(SRBM_SOFT_RESET, SOFT_RESET_RLC);
 		RREG32(SRBM_SOFT_RESET);
 		mdelay(15);

-- 
2.56.1

