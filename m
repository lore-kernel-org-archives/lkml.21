Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015736;
	b=CVYWXBt9G0AM64j5l0hYq4+/YTd3jtb5Xad1iAbahOVzu0RXQy6BYOkTkwrFQdX7iY51
	 yyKwN0d/NIiCzUex2JEKoxMMIKxkbB9M0EEnhiLAozFK0Qhk1nVk3X5d3M5AKhoCiLx+I
	 wKFCSuD1JDqn1eC4M3yxdpf6Cf65WmAEpjABL33kyivDH+AHLYX5CimCwaDNuYsB3cv1U
	 Al7snZPbRYs7AWeT/kJhRh/Z2b4q4gsHZamTGvhKUEr5YdCAyDXtHqAGxtPQbLsfy31rL
	 o5TTwT2WpHxlEsuXg/eCiE8Bfn8If0EjLJtU7bhd8GOsGzsX9gFZvTehk1wrCg5TfAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
	b=sBTyCqyzkGTCwdBvlWtpTKFH1QBPtDxpU8ZHm1ElIrdzUJZurWvSaHKOmaiQQ/HOf+Mk
	 +xVgtRzJ7NZZMyX5RnHlttmxRnZIXQ7QB/vE/Ku20FUF5Is2/cnr+k3iId9pqDmYULO7E
	 OP7Yeg5bDM9v+Asg5FsnkgTUPLFjr2/6WSJY0oNP5sBQgNA6j2SFpdMjc3nPW1J4n8Dga
	 cIHMDs4fXv094U+QgU2JZ2W5QMtVHP4YAEkP7DP+qF9/NL4iyyhgOrfbe85tFH/ino23X
	 PWQyTHCwK2+svYjw51BZiJjNK4tEYf+0sL/Zf5P4ZwWdnSdTSvslOHfjkMspOsQneuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VgtqJKN4;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AF6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VgtqJKN4
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c558b447cdaso75310366b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015734; x=1797620534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=VgtqJKN4bXj+kpISpK8kfE/YRRda/LaUxezp5kG0X4gMQpfYJEx1jwyA8vMRaHvt3g
         avCf3iPJs3kUcPsNbGGQbgIed/Z13FP9eOiVknZ0LHyGGLVbwJRZ6DorE1TpVkE2Wa1f
         YVjBXTBxMZjEivOUNxK06hkNNuOD/nAPW4JPCOhUrbfKT5B7o+WTPoL9S66mWMEQS4Wy
         o/Kl6Xe4zAJLQv/7wThTppe4eKuu+b/lovnF429vF45IcO7eDA1NuQn93n0ZiTx4hjxf
         V07F2WYAeeLxs8KNtkI0M0c1w0zRDMbghGGN7Hk4vjlrNdvl90Jx2++q7oJR++qeMxi9
         ARcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015734; x=1797620534;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=tbYLJNrroPuEeWUisMi2dMnPXSDq9Jj46J4TXiwIkern7KvNPq7Xfmfb6WCA3P6Ipv
         xBCYASksxgDru/r0RJIMnFN4PrYca5o8ujuZmgOXo1ErP0KbDJ8xnGzuuvHQqoUhS/mC
         6loeU3rqMJqnEv1TcILp+yQsEl4G8OjFX+P7ouZn+rAXH2r0ajieOzSPfYmr/QGqiqz3
         Yt661IyNTz7A6QMeQmYSAEQbNtz3emN/+N8Uq8fM0IzjyVKcP9MGB+LXILH8y6objqBT
         4nFxQdvsTBPMMLxPh8SIy5EsVu87SuN0oxJuh8ZpIDXTVsF+Qpgu3S0tXjwC6F9twygV
         eqxA==
X-Forwarded-Encrypted: i=1; AL+hErHkHUsRiLPO1L1zyKwSc+9JgHVhc7UTZHCNeABCZwtwF35tsGCKmc7CwipatSITrIDW7qF8upfkT/eRy9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn9wgN+iWQq0R7XhgrlNtRZHofJc5dLAkYPeohZyvlHfL9B/7K
	lh+S38vF5XsnS8z2vMw6SntkrKW0uHMyZB+5UDHG0IN0iA3vDfl+As2HRRGKN4q80pOY6HLPGi8
	h9g==
X-Received: from ejcdi10.prod.google.com ([2002:a17:906:730a:b0:c55:88b4:9956])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3f28:b0:c51:8c15:7eba
 with SMTP id a640c23a62f3a-c55d10f84cemr277241566b.16.1797015734088; Fri, 11
 Dec 2026 11:02:14 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJVIHGsC/x2MQQqAMAzAviI9W9gKivgV8TC3qkWZsoEIY3+3e
 AwhKZA5CWcYmwKJH8lyRQXbNuB3FzdGCcpAhnpLZsDDZRdxlRefxO48L482LOwNUTC2Aw3vxOr /6TTX+gEYwXHvZAAAAA==
X-Change-Id: 20261208-kasan-fix-vrealloc-1dbec022d015
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
Subject: [PATCH 0/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on mm-unstable @ commit 6e0881316159)

This series is a minimal 2-patch refactor + fix for a bug in KASAN_HW_TAGS
which fails to poison the shrunk part of vmalloc() during vrealloc();
see the fix for more details.

The issue can be reproduced with existing KUnit tests on an MTE-capable
platform, with an IS_ENABLED(CONFIG_KASAN_HW_TAGS) kernel booted with

    kasan.mode=3Dsync
    kasan.vmalloc=3Don
    kunit.filter_glob=3Dkasan.vmalloc_oob

Before this series:

  # vmalloc_oob: EXPECTATION FAILED at mm/kasan/kasan_test_c.c:2029
  not ok 1 vmalloc_oob

After this series:

  ok 1 vmalloc_oob

---
Pierre-Cl=C3=A9ment Tosi (2):
      kasan: pass struct vm_struct to kasan_vrealloc()
      kasan: hw_tags: fix shrunk vrealloc() poisoning

 include/linux/kasan.h | 16 ++++++++--------
 mm/kasan/common.c     | 26 ++++++++++++++++++++++++--
 mm/vmalloc.c          |  4 ++--
 3 files changed, 34 insertions(+), 12 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261208-kasan-fix-vrealloc-1dbec022d015

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

