Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496855;
	b=t7/fg8+RljIdu6Yw/Uqu6X6/tdmfhtssFz0r/dx1v3WP4gxsQyNwTJrxKY5jTWAVOL0F
	 WQHDaDLMZqX02Kd+Z0WKmCWaVOAEYmu8+bX6ZCwaqH5y5L9stNLv+MtyfgtLd+yqGZbQS
	 3ZvSd34+23VMEoaN2P7rbvOtJM39FxYyb4TUn1V3ln/GDEPslQS0ayFyTiZLZ6IXB65e5
	 f/O7dndyiBq4HclqGn2JCzMoA36w/E1OO51k9uoXzvocTKXf8gxlH8XT1+nFXCm0jL2Eh
	 AzwkBhSePTMv8t9KxppZqppql99F1wxWkJlCH4LCVYeaW5M7vSqrxx+haM3ubfmTFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
	b=3MCiUNX9QkTua6Teh5hL3Lk7nMPqyfkKZg+pfEWqNqhT/PsNeDMzmPEF/xCKWxIBIMgw
	 l7wTAm/bsF2Dp8de9R99ngXXgRq3VjorJ8ATU22itjMPouWUDyp9a43Bz6Q7mKgbmX+zt
	 mw0V54d9k0ysm9JB8cNnCObPWNt+autV4Wznmc2LP8qJdCGIHNst5k2LZBKzbQR+BRdL2
	 zpvD5HQhb8M76GDlPHUSWIsK7y2kuCcwg9my+S4Me3I9exCup+0piQSCruBg0/DHqJaLU
	 gbXU+cNQF325gWSzYb71k0DwqmtJqo0UAfuXspmy0JPIqsCUQ7c4U3Lzfv9sE+R66mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/2IkIWw";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8708C606A6AE
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8708C606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/2IkIWw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4206975e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=k/2IkIWwF/T/57VUtymau/ZzTJ1ffx1mQuEvy1zplo8HGBcr8/3MNVfdjQhZJf/Ozm
         t/AXiG33WMcGhhikCwrht+NHOC7Z4fwort81v4D0qbUVTioeXq9eknSGa8/Ovlwa479S
         F64a1tYOX1kshc9dxhzYUoKc5lH9xt/P7LevHbFfUvx9moGqzav2T5cIDi/fMNCQVXGQ
         5A11ZRRl9T31XU+uuthOlUUPGgo2me8O91qUghRiBq4KMpRwntvHkZhdyHZ5HfL5uB2O
         Dbr/H0tVPzKjWZi1MExiQDKQ4o47HjMkouH/YjMkl/67vLOT/v/wQmHmZJU4eS9bJlza
         0bwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496854; x=1798101654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=l6Qw9HskpCPvwYBiTh0jXbsQIb1gT/pSuZIVg5pEl73z5pEx6Mjd8dFY0ioIOyTHE4
         GPrjxMlAShUkTBIi0+iWOFqpTEjFv/BGmWXiRfIAqdx46ChMAkkEyY/QIlQkdKSw069j
         Sitcz5dYlgKvKKmd+hz6KEdqHJtyB6wJd43qyi2nR/vvwG7fUrxSDqFOTd6Uaz/7YB5V
         ld126CPP8wsH54n34d3SF7iK/dnZMjI8haDkelMBopvyPkfQfGBAIkKLO7JA0vqqdZZX
         hR9wS+Yk12vSTmd1Gly8midvvo3E5+BOBHQtXKDcxc+5WM2gKiaR7c5WUrluucAXZk3n
         sFJQ==
X-Forwarded-Encrypted: i=1; AL+hErFDG4+QjnwByQLjjyq78/OLUcRs563NL4LELeVBTbeKyaNRyXKVpmcfXf48bF+JctWBg4mWQMcWrVqf458=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7fcedreKUH5yAd3eYdTswltO1lCSqTouusFjOTGPKfJF4JSIg
	b83lduR9NdYiAFL0Wd1V59Nkur/3fgJmp4j+sMjuqWY25WT3ODKnCZ+b
X-Gm-Gg: AZFdTZfKAFsdTfPdFyDjDkC4btxlXJzcQdi8vMKFNYz3TR6nLcWieFb9ULKgNUZ6G+D
	xFvOC4VfVDqgiZ+GbqSIixw/y05FCzGY2dR1GlK6UVtwtFH85UX5SbaZYasn6kx8nhv3SBT/Bbb
	CwuJDDdMc2/O+v8vpt2ts5mZh2RQUURKxLzfQ3NM1hBptuP1eepetM/HHyPs9fS5aYCAOIjuYkV
	qYdVV2XxNEk/UHlEicKudGZQA0XipybxR5KBkH2MBniYGEnIvU1XFfm0hziWhoJ/+g7EX4rNDfP
	i0m4tgyLkqPIkiqGHxcbEcQh/bGcvdz3LPL9xER7380mDbnSkQaR44VuEhFJQxu14ngdFVo+mzZ
	cSRwMEiSYyTXSyRmhkYud5m5bew0neDUbzr7H+oEn3Lb2GcfBfp8JVse+Z5krrbI/683uDqGcMz
	p74vVMUTIEvrIbuTV3D3fsQVNok4Q4lujAr5Bm0SkA02bfwkEkGk3OBgIlcLUlhCaSqnyc+3QYw
	83RdHzYTgdYCvwu0IWBsni5GXh1sIfU/wSAelEKT1OqXYe03Pvpj8HJeJkMWLKHqANnqSBG74py
	5wjkmQ/edY25KpEQCWBzKMrwEufDT86gvLZtiuIbNpUWAbxkuqBQgXZk4bTRpJL2Aat4R5pjmLl
	2Lg==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754;
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com> <20261116002156.1027726-5-maximpedraza@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
