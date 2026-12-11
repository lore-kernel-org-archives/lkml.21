Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016116;
	b=I3BjI9J2GEx4jnK4AQhUhS8OpiuKvNOsZ5MMZ4zRbHNlEDSTh98MxPxY4c6iFL8bg1gq
	 PnTnOF+sUWi1yRY9Nki6PAnkne4kwQJ6UlRmxXa14f5s1WPDr1ObNBLthtcMFaslVSv1K
	 iQCxX17ma0wbA3yEMyozNCi8LQnLN601YypF/HTFHLvshOuZSyjQRatZEkX85ks/FXXUG
	 SKFYS+oVY9K7j+2yD0GgWRSOIdGD5LeBiy47mJubTdqtJ2asIQzT/RTPHXPIl/hdIfbse
	 98e4F0zn17nMsDfchZ3AQrZ3Ld1wu+iVUhoNP5gC8XYeGA/qqC1SbQcCeotQ+c5X7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
	b=B07Fnf0j8U++gK/yJB3+84pyc2mgdj+3WhGh0AcZ4/Y9NLFi/aq1sM/axJuxE+14SEbS
	 4mWj6VQUX09wedfbHN98kF/kXBAAuTHdRzzOsPayPdjfmJILNE4DPodUE0twkFy+cibdy
	 n19a1FPwZZ5O89SvYZAtfmV25VCUp9Hqpr/Dffz8tPbOoMoReIa/dvHmUhAUq+waYuvCY
	 Oo29gMqheop2P07NksfiQbJ3s8Gz8joVGOs5VEcCvbpbk80Is9usacm5VIHWTOc9ecxcS
	 AgqSw/5FEypmeZxmkoqMmr+Bp9IN+51jHJaxjiHnd7a0fmj4er9nsEhX6lhRWNUoPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HsiFeoNu;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3DF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HsiFeoNu
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bb639459e8so1406169a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016114; x=1797620914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
        b=HsiFeoNuHznm0NYLkjcwbuUpD7MnGp0FW0PMb/5K2Y5DXtD/JOxA9XbxMiQ2IOYD6q
         dV3ckyq4fBTOXGsX1KXGascWHKe3fMJwRFK/Z4X0hzksxeVDojMJ0V1z5Abr2lqi62Ym
         cBAtC4ZymuHptJ3iqkDxxVZAEql4dh7BBRTl+gfk4iRj/Q9N6mBApFj21GGEhHZv8+as
         AVVnugLYuux9M7PH16DAlOcvji6sXMOGsfI0ywi3zdmCAjiJo44fcFWLI38Ojqi7zROc
         XqngunSqYo+AQ3wEyqZlKHGFJVForroxXyNCMBbn1Cdz4tDwSzCiF35XgKu3e4z2rFcK
         OGOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016114; x=1797620914;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
        b=2JroS2Ad6B7fYOLKdlBSGoYkV4p5huVbEaD11SZKbkoCmOBGSP+LafCYgtkYWVC8ui
         xoUQcIdI5hmqfohkjnpn66RB7H0zxELXoEiFPd5sU9Mt6jSJ/tMPNJLd/dFPJ13sYA/5
         DAK0xRdT8YBuIi6o8QSkj8fs+qDZMTYTrn68LDAz+zmHkIeQmqgHuCeVr+e6tyIYuQgp
         0KcRn0yogk7u0vDBT5G2a1ew+yf8kDlZUqEWLFTxeH5uHJgAaXO4MPW/kBxKHgPdd5si
         BJjHn8M7ZdwiB7+cEbERDYhtVlAvZZbU0hoSMJ/nu50zO7EiiVZ47YZd2LHj8WzNeNZL
         ZC3Q==
X-Forwarded-Encrypted: i=1; AL+hErFlEF4/pPNhi+0OR9TwjHSgLwmHc14xd5WXzC0Y8P7Xo8NYEJvdKJN9WjlPh3Iryj/IQeOB02SfzK1AeHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyaQR2dXHlhN4wHiioM1DqNF7DYWqyiVcgGXPzyDRvwiluk7q1
	qk2nnJphgLmahVIsa4CtHPQsgEKt4MRVhwt6TauIn7npT89nWHu18QNbK/9Hm+MQCzmbo/15X4z
	RUA==
X-Received: from edbbe26.prod.google.com ([2002:a05:6402:1a3a:b0:6bc:5f82:9d38])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2110:b0:6bc:b491:6e0f
 with SMTP id 4fb4d7f45d1cf-6c16dd1e4e5mr2580823a12.42.1797016114223; Fri, 11
 Dec 2026 11:08:34 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:18 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACJKHGsC/03OTW7DIBCG4atYrIvEjIEYX6XKgp9xixqDA45VK
 crdQ+q06fIb6X00V1apRKps7K6s0BZrzKkNeOuY/7Tpg3gMbTMUqAFB8C9bbeJ5WePMt0L2dMq
 eowGLyoOaNLGWLoWm+P3Dvh/3Xeh8afq6H1/42O20GJ50C18wBEdeIAYBatyA/X/rt/x76lFe0
 pJjzYlv8y5I2espHJyxCp6Cs5W4z/Mc17HTJIYBetCgTI/ByF6G1jhzII9GDNIpMtordrzd7i6 g8gguAQAA
X-Change-Id: 20261210-kasan-optim-vrealloc-291a25c15f6e
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
Subject: [PATCH 0/4] kasan: hw_tags: optimize vrealloc() grow path
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on my recent fixes to vmalloc [1] and vrealloc [2])

This series removes unnecessary work currently performed by HW_TAGS
__kasan_vrealloc() for growing reallocation:

- patch 1 moves __kasan_vrealloc() from common.c to hw_tags.c & shadow.c
- patch 2 removes last granule unpoisoning, as HW_TAGS does not use that
- patch 3 calls kasan_unpoison() instead of __kasan_unpoison_vmalloc()
- patch 4 streamlines the hw_tags function for better maintainability

This also prepares __kasan_unpoison_vmalloc() for the next series, which
will be able to exploit the fact that all of its callers now pass ranges
that are page-aligned, as __kasan_vrealloc() was the only one not to.

[1]: https://lore.kernel.org/all/20261211-kasan-fix-unpoison-vmalloc-v1-0-e=
d7a0adbd1cd@google.com
[2]: https://lore.kernel.org/all/20261211-kasan-fix-vrealloc-v1-0-609635090=
743@google.com

---
Pierre-Cl=C3=A9ment Tosi (4):
      kasan: move __kasan_vrealloc() out of common.c
      kasan: hw_tags: skip partial unpoisoning in vrealloc()
      kasan: hw_tags: optimize vrealloc() unpoison
      kasan: hw_tags: flatten __kasan_vrealloc()

 mm/kasan/common.c  | 41 -----------------------------------------
 mm/kasan/hw_tags.c | 28 ++++++++++++++++++++++++++++
 mm/kasan/shadow.c  | 23 +++++++++++++++++++++++
 3 files changed, 51 insertions(+), 41 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-optim-vrealloc-291a25c15f6e
prerequisite-change-id: 20261208-kasan-fix-vrealloc-1dbec022d015:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-change-id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-patch-id: 86731ab96f62280cb6679499dcb9d1faf28ee7be
prerequisite-patch-id: 954ac20083eb325bf20db6781b808859321b95ef
prerequisite-patch-id: e262535378b888c696b738dc90125a805300c61f
prerequisite-patch-id: 8759d9b27c7f09d2b354ba73ec7dfba1eb91d4d3
prerequisite-patch-id: f095873f0c94dda30c3c6275d94ccae244194b4d

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

