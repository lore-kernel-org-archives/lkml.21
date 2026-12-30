Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630625;
	b=mYMXr9MgRe6tcNTHo/Tq8rpVpa+luP5usog+4BtiNnw5Acs00I/WDhIghiSK1IDIOljQ
	 HdVz5UYi0brdaITncZV4Ncr/j9DWtb5y8/K/OADb/RcVDlq5fy78HnWwPWffiOH78R3P1
	 Ftb4syzUInB2iNAEvJHbAgh5csebjY/t1E9zw6z98JBg9wag0dRhh6IkTa20WGBVosZe3
	 ZMWRK4NgIW64ojoEkkXNBQLAzzzSizzEfV2eXc6buI4XIQDb8T/uA3XL1nFiXudDHDX5q
	 WxhpoOWx6Lw816Uy75FQx67j9Rdu+YGzXY/IPM4c1NhfNyTrJ8XuY6nhvD+6Z21Sfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
	b=B91PGHhTF/QP1ye5avg25zkV0a1r9gsij/xY9DXF2Ircl15PjUhNHMRcN8PW120V0C84
	 aMIcILIHAz6t74h7J75IGq6yTtsKQE9y7YyNJvHnxW13Co+98fD+4S/BBVsLHDR8Nyzfk
	 nDpUwOkmDLxNEzMRi9ihnnGzDbjzEqsIwfCmo9+OldTDeuEqyMJbYmaHQxVAKgfPdcAKs
	 4HnMBvlfGLJ5fo+bb3i/yF19qXstDLfN3S6Ac0pNBVHdkhvwArvfH/M3nCxqtYRhphALd
	 NmP/oA8UMi3unrJYpQh/X0lIptqXX4KlvEbaYXO27JV5GU02eSvlvViAKKJu7JjQsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6Kg0dCs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7681C606A6B0
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7681C606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6Kg0dCs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so1873245e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630624; x=1799235424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=x6Kg0dCsHAlzoYbMK1AY/t5AN//VA0fhM1Z4tcb48XDHb8BU/v0RixF9YqOLUv1beL
         BpRFCOy+hOtDbC+IaYePOLN6nlOOyjV2GM/it+F/g3RFAB4HqkuPCCRiB0fitvTxFcEZ
         1i2twSlTFOAb1wiatPXWS9JU244fm6S9EtbxYJAMiv/GXBJryWlUgRMuMVfrfbnpmvQ7
         0kgAALU1KJ/ZtfVKt9kC761HHVMPRKxg/oeGtY2xNUGejm1/knkSysDxjB9RJkAKXcoh
         Ad5BLJyK0ZUuII3GZ1cUx24ZTQOwy7GDOVJZgjwJi0hLleS9ACNAw4cFduVT2Lv5EY63
         7m+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630624; x=1799235424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=QPsl78tvsR0J0Bi8N/OP5U8R1ZjXqT5ZxdZtDFwgyXQiZF2634PFA9QKFpZIP4No4Z
         yGviLmbWKBKuXUJymwN0rscD45NJQldeHQTiTNevZgObMsWkWnQJVOAq/tGTDpi0gKbt
         fsDNyurCK95M7R2W75VV8klg7W7r2hKNK5OA4jnyPdarP3PbooPL/4TK44MYT0VN6GOP
         YUkLNxNCzIZxvRb0VZ65IbAYcQqlPGt5wK8XahUV0HZYISCCAqlBRd/yRCHlB+m51fga
         og5H3RW8iAWwzpr7aQxPyLDsh45n8+HbopmDao8fMAxbw5ckkX//i+M6jo00L1409OmZ
         5rqA==
X-Forwarded-Encrypted: i=1; AL+hErFREhdYyYKuHvJwO65jS9KSxvpUhNfK18Sv0SxnHkvytJcXIBvbKfPJNxR5myERCP/uFD0+Lc8J1b1fQTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlUMa5kpiQl2iVYWqS/hhdt2QM6IKuvpR/W0zzblKrt8gTOdwb
	vLanx9VqiR80XBlvka9Dgg62cMS7xAsJt3adNHwC+2uG/jfyduD2IAM+
X-Gm-Gg: AZFdTZd+hRNqT5EXGED3lrKd53NOuM7vfqLgV2U9O3bNfiIf8A3w8Fuj3fBu226PB9N
	ZSPP3f8sn06wb4Bj1AMpPl/VPCPdEKo5Q+wdbVX7Re2LTmQaA2nqEXabrcec70hTPHuOYrBxQQQ
	dgkb6Z9jCTjxyYQnnxy+RNLEr7t6dYmea985QMsOSoqHku5VE1bnEAc51JDWmsUtPCzqxFlpWl+
	MuYoF0WlVavXvftGo05qbx8BzcQLILcvOkcg81/kpv3QXo2vw/k5s+KnSNtqEmK55MkRdcxebxU
	+poIjTY2i8K5xRpUVPGjMJz2mP45Cjpx//3BH+WBsQD4tLMul+KhJ6/WKhJA8HtAYI6nrzaXPUs
	bElddGhglHUzkkVOYQjXxAzXdW9wROgzpYb+1NlScTNqGvypU/Nd0o8N0t+038WTtUsTBVrEJ34
	W4+9eInBrMQ5DEZn3Qf67qg5qxNzYfpRN860/7IEvHpqZsg+9A269ReRredcEOF6CK7htPNejqv
	eZLCQmdNUZENfhiAjRy8rQCLs4ldmLkjk2GHAi5OLRv4+pWBKslUj/wLN3gc2gnMDGzS2fv0zrU
	Pt63ORATD670klYOLQ6P8uecW5VMNUFya/kxam3TAqxgEOg2O7kSQ42UItniX/yldE4pk6ssTBY
	IrAIKG8HtO0kgUQtZ/y3EucTWEaDwgo5UEnDU5Kx1ZgErssbHQeW9Gtwy0avvEMI2hG9nNGUn
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr408454905e9.32.1798630623921;
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding on the RK3566
Date: Wed, 30 Dec 2026 12:36:57 +0100
Message-ID: <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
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

Hi Daniel,

You wrote that you would test the vepu540 variant on an RK3568 board before
the next version. I use your driver on an RK3566, to stream an HDMI capture
in H.264, and these are the changes it needed:

- H.264 pictures are corrupted without the "cross lines" bit (patch 1);
- the motion search uses the RAM layout of the RV1126 (patch 2);
- packed YUV 4:2:2 and RGB input (patch 3);
- controls that applications written for other encoders expect (patch 4);
- the requested size of the coded buffers is ignored, so frames can still be
  lost when the application limits the QP (patch 5).

Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets the
bit on both variants. On the RK3566, streams up to 1920 pixels wide decode
without any error although they are corrupted, so the problem only shows when
the pictures are compared with the source. I do not have an RV1126: could you
check it there? Patches 3 to 5 apply to it too, and are not tested on it
either.

If the driver moves to the DRM side, I expect patches 1 and 2 to remain
relevant, as they are about the register values.

The base is RFC v2 as found in OpenWrt (commit 5dfb7451eb7f, patches 183-03
and 183-06 for Linux 6.18), ported to Linux 7.4. I did not find that version
on the list. Feel free to fold these changes into your next version, or tell
me which tree to rebase them on.

Tested on a BigTreeTech CB2 (RK3566) with Linux 7.4, by comparing the decoded
streams with the source, at 640x480, 1280x720, 1920x1080 and 2560x1440 in
H.264 and in HEVC, and with live 1920x1080p50 captures.

Two problems remain on the RK3566, with or without these patches:

- HEVC pictures wider than 2048 pixels are wrong, from the first frame:
  2048x1152 is fine, 2304x1296 and 2560x1440 are not;
- for pictures wider than 1920 pixels, two runs on the same pictures give
  different streams. In H.264, and in HEVC up to 2048 pixels, they still
  decode correctly.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit

Benoit DE RANCOURT (5):
  media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
  media: rockchip: rkvenc: Size the motion search RAM of the vepu540
  media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
  media: rockchip: rkvenc: Add the repeated header control and
    constrained baseline
  media: rockchip: rkvenc: Honour the requested size of the coded
    buffers

 .../media/platform/rockchip/rkvenc/Kconfig    |   5 +-
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 120 ++++++++++++++----
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     |  48 ++++++-
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |   9 +-
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  26 ++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.c |  25 +++-
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  21 +++
 .../media/platform/rockchip/rkvenc/rkvenc.h   |   5 +-
 8 files changed, 222 insertions(+), 37 deletions(-)

-- 
2.56.1

