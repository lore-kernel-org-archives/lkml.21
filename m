Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727490;
	b=pGfQYOjdJe4wFBXNd6ONVrkKBqwjoc5XaHHjPjupqGVu/qDqtcdYbq/sGHoUW1ZTnxYP
	 sJpyrcEk56uRKD1omG30kzNq3E/vre03mI71AlhhyWoK0Nw1Fs5O0/YTjJbtMOTz+1XPK
	 VcQsDVgX93DhxpOfwgKvqkQMiWpWKkiVyUXzj+hTDPa9xHUWvfAp+vxO6lWXlD2Pm7aR8
	 6IJPWu5NnKcSw0/ZbDrk7ucoI50gmHOammvzIvE7e5zQnwYbCmN7hFaIbIiEYLP1Vz7ai
	 lcp48X1BZj5Pvv9oLaFo7PzjPAC2X7+swDLGIJI14oo9AnPm6r5kFwEE/7QI16I6gTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
	b=sP1kHIETaJGaozO5xtIe/mot+ejf+feMhx4BvR/hfWaFlK0VZY4PWx/7cjpxcb1kPi6/
	 n0en8PVF3AcNCsOdYdESJFMytKIZq4yp79GfybQEBmUo2dwvY/icN3NtnoeYgDIRzo/zy
	 tdm5RJ+JBVJwcRHDQNskXWDf0MmZwBUOozeJPbfDOpwgDMXcw0fJoXgMjTDE07zJGEwiB
	 yzLYLC4eEenaq1uIQrKLW4xU2PCXqxLc47A1VdRBGaAV+LnLYqRRt4vekiFzRApTZK1aK
	 sMD2hrmVmLU1Qi2hXGnfKn7ahmzonmxBhRI/NMIcaUSZYGig+nB634t3885nxqVJ4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCFIqNl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8712606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8712606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCFIqNl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30944355e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727488; x=1798332288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
        b=cmCFIqNlef7KwD++pg+DIkhYDqff8boAHh65Cco8ZfR+ysXMaLwWg+cieowsBDP2se
         pQuQVOJuAOIIFMJ97vbzD5wV9XFKyTkrVdhgOYigpoRxgQ0WnxZdqYCfhNHDLvkZd3WT
         OfUf068ipn5MuTF52AZnZrzx5rUg6cBXQwxK7Xi1ip/FdZFYVeiJ9YSb9W98vqbrmQW7
         sDeQ8q1XLvm7o4EpIDNk8halQaz76j/Hrp2z81W5eajoUVj4S3Jvprey1BlJ/GWgCHjR
         GSXbVF2pcp0tB1HIT8DFFX+Dw5327FBrXqjYI1WYFchBGH1ePQH4+RpiBhVWbjXYnc78
         aUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727488; x=1798332288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
        b=KKk4aDi7+2XUlL3FuuAqw3cvLU0dtsWDquW3IuHhISauYDyJkhRWjpanwHcSx5Yt8S
         xHC2uSzxmd5Cp2xFxPTYB5T0M7Lrf0CGV1boFHPrq4zWX1mbIhgwgLpmZ8m8wO5rDnjM
         8qb0UKh9xtIWWMEp0ZwF50cegE6I+BVexaaRurzZVuKRr4ge2ha/CaWu3Kpl5XFYgFrO
         QQBhefygvAza38ixLigCTj49KwMkpYKrZdm+oR0dx+P3GWYbzU/HIkL0rWzPhNqWxLic
         z/FD6xzYCldyz+gihVAALsM+X7XOEVkfaYp7IwM4Qx/AKE5suTwOGNiKPOayRNHp3NaW
         0iww==
X-Forwarded-Encrypted: i=1; AL+hErGqPaO8zEmaHUFVFk7da7fVLDPXEyjWzHqi9heixy9Qe2mahs/IBOu9ZwK/3RdK4vwQwljfcx/SCQ55fCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGbYRRQdz2NusT5yBFa2XqY4LyOdl2zWmMhQehyG+6XIRBe6GD
	cfPFNq7/0qEDF840Jhe9oR7HbmpuuJ8d8iPLpB4k+j+sPQw1rFM3jHfY
X-Gm-Gg: AZFdTZcR5yxmVBAIWFBVCZ96hW06AjnxRVFjWdnkTUkGK249qFRUTQFJEVzjVK/Uh8+
	Gt+d66QR/XpZMRWyJhTSvmugyz+Sr8o/wQxtT4TgnJFGK+U0m1Xjt3HFwUo+DTKXx8kujkNsEzc
	n+ELRfwSd23W6PTNjZ0YdclBpeyEo2VR8/zr5sFR7bR26w8pe6Q9eypcoYPe8lpmA0MZWGJ5doQ
	ft75vnKrJzt4BXURcNJZJrFelsxBQM0wZ+JHWezwwyIumkk+IbwxOE9DU4cXgL+ZZ288CtFRee3
	j3ppfhwGBMy8nLS1PhUowmKvJg9MIC4HyixjZ6Lh10dwvmO0J4DKbo+sxY0VP4to9Umtx2uI3jx
	d4TMF8UTy6HwjkslV4PfU6tUFxP0KC7wV8w4V5PDVzyIuXkzv3P0hj129/+x2esSelekRY2/qfb
	NMxJvpMs31KCzXW/ax3ZZaV9V36qWuoB11ytxoENAbgO82yLinhPLwqcuuS/I7kfjhy5rQ3sxBv
	v7t7qNzbZ7zN7c74cUAkr59ovpC4aWve67iTVmxl4rg5EqI+8Gbg/IMkj0ElM/Luv26JdFSxLJT
	9vpWpAxGRKZ7O9AzUDtdZqV+oWWGcA19DLZpDM0c/0S2kUT5LKMZBBld3CyGgOmYgP1QM034+V8
	chr6gEgiMZAYG6U82vyfDG1aMgvO+Qe+OlQqU9NQIVUPbFl8bJeXDM8mKQFpQDQmdjOfQd3fOpN
	J6bgIwfdz4EYTISyYA0iTjrIuxbbTlm7FLmvrePdxreqFN+lZ5yM+LIKIrpYyufBi8xVW7nAghw
	/HWxA8La59PpVdqFA==
X-Received: by 2002:a05:600c:a47:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdb247f059mr54482875e9.0.1797727488108;
        Sat, 19 Dec 2026 16:44:48 -0800 (PST)
Received: from [192.168.1.51] (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm7350934f8f.47.2026.12.19.16.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:44:47 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: pcm: Check buffer_accessing for pause and drain init
Date: Sun, 20 Dec 2026 01:44:46 +0100
Message-ID: <20261220004446.47725-1-divittorioluis@gmail.com>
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

Commit acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") added a runtime->buffer_accessing < 0 check to
snd_pcm_pre_start() to prevent trigger-start while a non-atomic PCM
operation (hw_params, hw_free, or prepare) holds the buffer-access lock.

However, snd_pcm_pre_pause() and snd_pcm_pre_drain_init() still invoke
driver triggers without checking runtime->buffer_accessing.  In
particular, for a PREPARED playback stream with a non-empty buffer,
snd_pcm_do_drain_init() calls snd_pcm_do_start() directly, bypassing
snd_pcm_pre_start().

Concurrent SNDRV_PCM_IOCTL_HW_PARAMS (or HW_FREE/PREPARE) can therefore
free and reallocate USB-audio endpoint URBs while DRAIN or a
pause-release transition starts them, producing a use-after-free in the
USB trigger path.

Add the same runtime->buffer_accessing < 0 check to snd_pcm_pre_pause()
and snd_pcm_pre_drain_init().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Notes (not part of the commit message):
- Process: AI-assisted finding and patch; reviewed and verified by the
  submitter.  Per Documentation/process/security-bugs.rst this is handled
  publicly with no embargo; a plain-text reproducer is available privately
  to maintainers on request and is not posted publicly.
- Kernel tested: 7.3.9 with CONFIG_KASAN=y, CONFIG_SND_PCM=y, and
  CONFIG_SND_USB_AUDIO=y, booted in QEMU/KVM with QEMU's standard
  qemu-xhci / usb-audio device; no physical USB audio hardware was
  available.
- Baseline (unpatched): KASAN failure in the snd_pcm_drain() path and
  panic in 2/2 runs of the hwparams/drain race (500-iteration harness).
- Patched: 3/3 runs x 500 iterations completed cleanly without KASAN
  reports; overlapping DRAIN attempts returned -EBADFD in 58-70 cases per
  run.  The snd_pcm_pre_pause() guard was verified by code inspection and
  warning-free build, not separately runtime-exercised.
- Patch applies cleanly to mainline
  14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0 (7.4-rc7).
- Scope note: snd_pcm_pre_resume() also calls ops->trigger(RESUME) without
  checking buffer_accessing < 0 on SNDRV_PCM_INFO_RESUME drivers; kept out
  of this minimal patch to stay within the tested DRAIN/PAUSE scope, and
  happy to include it in v2 if preferred.

 sound/core/pcm_native.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b7..d9854bf 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -1729,6 +1729,8 @@ static int snd_pcm_pre_pause(struct snd_pcm_substream *substream,
 			return -EBADFD;
 	} else if (runtime->state != SNDRV_PCM_STATE_PAUSED)
 		return -EBADFD;
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
@@ -2169,6 +2171,8 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
 	}
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
-- 
2.56.1


