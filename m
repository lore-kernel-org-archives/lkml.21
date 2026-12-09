Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801325;
	b=4OXtmKdKgdRAEZGlRkYD76fNqhDML9WgNDhU9op9S5telBp6qcKsRixbUH3DUshhEr1k
	 8n/S8TUBwMHGyIj/FawAT2YuW4++7GGVcRk6+so1V+wk/zYJ5ozvcSqsh7968Y9Mg8qg7
	 rvVMfL6C/Nmojvv4Eb5OjWhlEkUb9dgxy+cSuYO7i+BIS4Iw6Cfv/Zz2GPdkfhUvX+KmW
	 DV9yzFck1gku2S4MevmJ1RTrI1LR/voPjpQhyOagAeqlQyvyez2B1DxjZLflYtuaRymMs
	 jDJAh1UGs+WPiL8eYXJgasvJVNfLtCnIP5BOBhNFktgKTvNHUa9Npa4yu2m2y2Gqv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=9JSyIXdqKSUY2rkXg9Bk63GyhJgpssqCjJct7yGRP/A=;
	b=fGfvmEOIopssvO0PY/2la+EWhaFenwwSM28Q7B1viryWia4JmIP/umzkc759vHIUtT15
	 vDWtZtyJVrtKzDbygV4XzvxxTvfiCsKtfdGBCD8DVwXzvop+ES9s1JSFKIHsYW/cXrkBm
	 r3h9NgSdTcfrMw9X0IFGlEv+uzyJUSv2rAgAfbNObTUtL3B0MLvZFLsHTu9VptAH4+bCr
	 Izy+yYokagOc753BmvV4N15Sl5SwP+9HmYouk/L9nRuTaTYSspBy2HgVr3IftM1v30dUt
	 eab+DAyCwjjZVGnSiKJI1M5BDeVBtZ8vNyNqr1Sjb2XJSHU0kr2BjnBbn5yzUhHJZ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7zR8XYG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214A6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7zR8XYG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so1756105e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801323; x=1797406123; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9JSyIXdqKSUY2rkXg9Bk63GyhJgpssqCjJct7yGRP/A=;
        b=o7zR8XYGoxgIogC1ICVQNyvTrO12R2BawzX0hgpTKZty/56MhlmE5dGDjFnebWmb0G
         QvgxWKFgGk9eiIr62aDUCGUzCz5lJ4MmwzbOp51ybU5SD7f8lmF6rr27sQfnjHYomIop
         jZuZcSWjS9PO5AHbAocpGCVCY40cvqJ8ewpuV+koJrW9trgM4w++Mnf+ODEtRZ5p+3MR
         /GucAwaPM79RSkfD/o5N+IeuNMrPnM8aKfPr2V8QyZRf10R/cif8esPaD6hE9hJZ3qq0
         dgdZl/o8MDzOvuw7MaTL2Imhw7Pqicr7rzNe3sm8HBXqog8GibDuSxFyi/klanYSNN+I
         spgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801323; x=1797406123;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9JSyIXdqKSUY2rkXg9Bk63GyhJgpssqCjJct7yGRP/A=;
        b=iuheAkWLyYztcdJeUsdYPpQ8J7t366AtxQqtVnwXa0lnPiHOJEwLSfJr3rgh67iPEW
         A2yi2kAqh3mYdPLHiAUPkmbdZYtpB+pn/BPJdbb8AB782H1oCwiee+5ohNn1DAruWgIf
         oL2HGKqrkT32zaH+oxns9PTt+yPgV7WTwtX4jodTGxe46eW0N9rvmO/VUQMsPLtgLRFG
         11wh/6aDGDqmGO+AEgDomAKAPXSJYx1ZtLmMBbsfAYnkP2VNXwskobMnW4l+Xk0Aay/8
         tIkuaYLnHozMuPMfiJjHsS3AOQjVZtih0qS8jPlzTUlZuRCdHcZ8wKgZWqYD+JfE6bsn
         Cu0A==
X-Forwarded-Encrypted: i=1; AL+hErHfjivajp7S/eNIwqpcwj2zOhuuJe871tLAYdKVN8OiDAutNgRkvYFjdZw4cCySTE85djKpRSxE6A0lwVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W8iI5akrIZdrvnv831Npg0f+yirRAUh7XwGtFglPpRW2ZHQXc
	wfzYJNRxEkrj3wQ6RWRaY5nd6EzHCKJfyLVdpilPZJu69KSkXjA+P9B9
X-Gm-Gg: AZFdTZfGzhYzldkIkWztfD7XytmYRJ/j5oI1eBnFTdPZ42AL++bWlIu3wGpoYag8Mow
	ifRNuAvFZgEA1OXK63MHe5shyInMFTc7PTEgKHZWKaoDsjYtp4c+WpHbfjdO6lmdmAuBwLwUnui
	I2+CdMja5mdnwihWm9YRCdBTQJl3+wxzZX/Znp7lmmoY0j2dU2Myg2u4B1UoahwEE79TQt+ipXf
	emx6oaHYyKIh7PjhjsyLRa6i2Ewr2FtCod8F0xD02Qu51VN4SagXNo2wmyTfUBhK6n2HZqFQ+b5
	cpECMlDvi8nWCj+5rHr36on8y2uiK5WrBKSP2q++quSKppoy6rkKROs8t+PO4m2fEGd98M+5T30
	fs2/M3iQlG6vGIfC9H0NHCDU4wmXyLVVGb2hSBAvKR64AGFzjs96XbJB1c4QJCF3nYRseE9/D4B
	rWMnolIFAy+qtcfQdSY/fOTzj6AZ18WJa78NHBmlb/n4nBQImbKjGvkVRN53LwbpJEih26zocmh
	scWfTMzd9VD051sb4EzjqmwG1VOk4FhYTk8sI3chJYhGBIgQKFDSA19E8BxOcfhweILIHvlK8aG
	gbZ5s0tvxz+oqDMi6fn5Fp5TOcNaJmirHvkykCljW8jGWmWtAQ7x32bvAnY=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr32879335e9.4.1796801323497;
        Tue, 08 Dec 2026 23:28:43 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:28:42 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH RESEND v2 0/4] drm/vkms: speed up composition with a
 precomputed gamma LUT
Date: Wed, 09 Dec 2026 08:28:33 +0100
Message-Id: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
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
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Four patches: a fix so that a frame uses the gamma LUT of the state
it is built from, a precomputed table instead of per-pixel
interpolation, a KUnit test for the table, and the CI xfails that can
go with it.

apply_lut() interpolates every channel of every pixel: 2.36M per frame
at 1024x768. kms_plane@pixel-format takes 160.1-167.8 s and
pixel-format-source-clamping 78.9-83.8 s; both are Timeout in
vkms-none-fails.txt.

A channel value is a u16, so a channel has 65536 possible outputs.
Patch 2 computes them once per LUT change into three tables (384 KiB)
and applies the LUT by indexing them; the output stays bit-identical.
The subtests take 9.70-9.84 s and 4.87-4.90 s.

Patch 4 must be merged with patch 2, or the subtests still time out.

---
Changes in v2:
- Rebase on drm-misc-next c157bf895df5.
- LUT_TABLE_ENTRIES uses BIT(16) (Louis Chauvet).
- Re-ran kms_plane@pixel-format and pixel-format-source-clamping: 3/3
  SUCCESS each, 9.753-9.903 s and 4.870-4.902 s.
- Link to v1: https://patch.msgid.link/20261108-lut-v1-0-f762d70ae4cd@gmail.com

---
Oarora Etimis (4):
      drm/vkms: use the gamma LUT of the state being composed
      drm/vkms: precompute the gamma LUT for every channel value
      drm/vkms: add a KUnit test for the precomputed LUT table
      drm/ci: drop the kms_plane pixel-format xfails for vkms

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |  2 -
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  | 54 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.c          | 47 ++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_composer.h          |  3 ++
 drivers/gpu/drm/vkms/vkms_crtc.c              | 24 ++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.h               |  6 +++
 6 files changed, 125 insertions(+), 11 deletions(-)
---
base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68
change-id: 20261108-lut-4fde3dee44ce

Best regards,
--
Oarora Etimis <oaroraetimis@gmail.com>
-- 
Oarora Etimis <oaroraetimis@gmail.com>

