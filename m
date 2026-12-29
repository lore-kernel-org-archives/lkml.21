Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519770;
	b=4BSJoY6O+/spjg7NqsuqbIoE/qtJVsNVOPxSLgykhPMcsgKQ3XKdeHmAVm+//cyyb4x5
	 gzv2Sby0GZCY9k+eOveM+2/83gmWDVFak/gr5lQKnMGq8iMcYID2VHXGlxGGraXKnHsDx
	 5/okmdmDbTEL0oyPclCYQMc7B7/H5bDwPcZ/o6uONaggYvqyxfGDugguYr4g03SaQrq5m
	 us1jW0ILlhPo3Ws66IcBCZfR6Jf8o3VT83koKGYf2W1xfQ4TFiFgS5dFet0Q9Q83NL2rh
	 VvFq00MeckG2MlQx81DVhzk8LCgzYCe+xBIatvYdVx+8UJdnioth9I14fz3RNkxQo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
	b=j5IA4gvXrF+VFDoX7rnBzuocZZwvAoZZdzZa32iQuQ1I/gu7s+Q9B9z0ByZOdwWwgVUp
	 UwJflGp+08C7UorgNl7YF2/RY+paDazeUWjXEI/gUmnxbGuMYu/CBxTpzdnCjEOnGOP+H
	 v2PsgWtGZfef9SOomHsblN3tS+nok6xcOv7DenThBVSk3Q9GieyZe338XRmZCQgFm+H4C
	 ffDEysN2lM/wVY7HtW0XHsnLnVGZeZwnVmvLJjmFb+Gs46TtEaki5mxLW78+aGzY+SdNl
	 JtKY/C1qXUtN5sWjgBalIAoSkcih6or6CGB6NOQVcgRiU8I+OWy4HchCmFKP5bgvFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDB3606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDB3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2468a852dso2500987b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519769; x=1799124569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=s0evzmMEt27DYgeOMvyeSuHsrbumUboWGE5T78900/CmJJoUWaHP0alrej1KexVDw5
         VQRCoDsBFaKLL63vFIP2ZbYyrkm4iThyi7IIf7FkefB/5eyxP1mBIe0BAQ6k642IS21R
         HK7RzdUHX9vLx9IJUfLQt6t97mSWXIB2E7mseKJXX6MRcmt80mAGuqoD7+zfX5bw+y3D
         yQ89P800CgP0nOLGcNL6YmnlrJK3MR0d2i6Yi+cj2GEAG1dTLxEGlAMYaHlWYfS9/jOg
         jkunMhWPwLZ1M2jQyQS4KUMIqukS7IRqUbeR+vnRwb0t2lmbTEUtTo8E1bTlWZH99qoi
         I8pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519769; x=1799124569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=s5CCVy1x1LrwzdL9N0/hPkF3d35kjgoYA5AJEw7mfq/8nnmoSPd9KLC57pAzNrKiwQ
         9LcvPKWxLiOuwDbGL6e7zgN0Iy2cROxXwf5tP2V1B2Q7ZcOErJpBDo7U9Wr7wCBfJVWz
         oNNw10HFb/eRu1mmh3W8afE+m491VFIblYE44gl6SAZIE40f+eiTGeOUNHVb5OQAhiK6
         W3c/E/OkKgTh3jzAdZZ8CYaAOqvdWfR9EirYQdtJghQsFLjTIH2hFRfHtZGSdcQbzN5R
         WrSQpK8QO6hhFw8T8HSAbNpo8R6sNjO/EzjWecAGQZhkRVR/p2GkcVK5drLk0sJGbG7j
         cDrQ==
X-Forwarded-Encrypted: i=1; AL+hErGtlssXlkUEP8+Qxu+8KBXFw5Jr7I/C6dsDyx3kj5MPXJo6MD4L5W++vqzkrGn8qcSFWPZIAyhHo6oSF38=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP2AzJXQriGVcSRJ7LQLCrZUFYpo8TzEh0aL4wxKi6I1kc5w1H
	8y4c8vfzec8kx8ujA+IAqp2hvnH82Dl0uphJZv2Bb8dy+uLEzcUfwK0z
X-Gm-Gg: AZFdTZfTJC9MAno+f8iJIfrM95iKmf2tS9waC5Kfxas+vC3R3/bBD3ggW+Nugm7E/2V
	ZITVnst5wmo1oNEUoVOCd4barva7HAEmnrJPLftI/NcYqG/ld1LxXVrWgvM+t5pvZ1eauRoxYXX
	sXGfOFHrFQDzntjaZ+ZUhOZekYVVCegPg5G886avnGuotDWZWiRrzPca6qiuBc83t3wTBURg/6i
	tCJHCZySVFleBQ7dDrsri2xuHgl7m57L45ez32Dzo6Rohv1zvS+TG1bAOsIEo0OfhQPkeFKol3g
	Hd8c/WTyU+CbuqgOxDzn+pAUhbTrG4/YjL+31pmQHRc+ItJR2dTifTRNybwdgnVwgMnB5baL5Hu
	/sSNm3kUhowDKH9w665GLyLqJfEtU/4Kb/axyS8KaumbsmI5vUpphfVdhANRsLCAMu3ip1iwkJ0
	ZTqhrigxXe0b+VkBmrXYnv1N6ZXYE4Wgs+nJu2/2YGnO+jcu6zy6Ia0P/byLDpAFFKV37rpvdUD
	QL+vd0OEWc4Xtwy3mHRDYlOaXeuvUXsBvlqg7Ora/eilR88nz1i9FZYB3SgjWS+Vr65Y4MUR2GX
	JHz7mL4RyjMb5R4UEtCXO0xqa6kJvF0j7hLhYrtkzH+kLqW5vLZfoq2kVvjYKQKTAt6PHDMBxX9
	2y2QSuTPuEDogsV0OPk0=
X-Received: by 2002:a05:6a00:4fd6:b0:8f2:2617:d67e with SMTP id d2e1a72fcca58-8f274de81f3mr17245160b3a.24.1798519769322;
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm21122726b3a.5.2026.12.28.20.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: hva: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:19 +0800
Message-ID: <20261229044919.2618443-1-0xbeac@gmail.com>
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev). Because the video device node
remains registered in between, a concurrent open() can enter hva_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before releasing hva->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated hva_dev and its resources to
a reference-counted V4L2 device release lifetime.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/hva/hva-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked MMIO, and verified
  10/10 iterations reject post-release opens cleanly with this patch
  applied. Not tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0dd..b3f0e8a1a 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1336,10 +1336,10 @@ static void hva_unregister_device(struct hva_dev *hva)
 	if (!hva)
 		return;
 
+	video_unregister_device(hva->vdev);
+
 	if (hva->m2m_dev)
 		v4l2_m2m_release(hva->m2m_dev);
-
-	video_unregister_device(hva->vdev);
 }
 
 static int hva_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

