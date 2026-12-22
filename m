Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956697;
	b=15FXv/+6lyO1A1T8ycVjHyx5jn+AZRUXUlXFAy9UFjsKfzdQ919KW17Ttuz3IhAA/GrH
	 VySVaqQmZCtrcpwGmrkxbziswv4xFMfOURCjm5ApuS6ErSHIS+0HsOguSYSwO959RC5DX
	 UusLKzX0/IgbhO846yXRU8VUUSCtJu8M8C0kBpsZYoU7rISwRT8uhNUa/Gv//fxy6XWDl
	 kDlYiUhAzGeiU4HVKtm2KL9LrCbgNbX0Ve8QA6g85yumsRtrw92vDcV+LiH8NuX3rwqO/
	 wUw/FCPdzsilC3E2dos9q0Gi1j5tsUYFiAluKWcZGrbvSu/eT3hnYE55ADC5fTPLUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
	b=d11UyF2SonpEyJxkoKpVmbvfbpsi6btgZb8kZszxENrDqz7nV51lVmxcKyVSIN4nXJvI
	 iOzad4rMM9jqefS+f1AxkfjCxeAE0r0lHvBMublO+xZJboqBf1E/fcAd41tb5nmXkxvKL
	 Fy+kDoS3U8d1Aq6QCxY8cIyLsz4OmTaigY2CElB6J4VbCK395H1hH5XPc2MIcZer1p4CT
	 FNK5+Ir/OW+VekZ+klimq4dHSLXSfjbKpYmvJGX9lfcPz7QeAiLThosp4KRM69dGr9YUA
	 jXf8l+xXuRNbvb/QX8TtRDhNtpkBqCH92TrW6Un9FLTQwb1vnwPijhS0otx06WNis9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tZpZWCvE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FE8606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FE8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tZpZWCvE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee4098b973so609955f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956695; x=1798561495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
        b=tZpZWCvEgeXtHQ9Gc+KU1CPdBXV2ADmWC3TmQ4llGCgS7+8DfAtBS13lFOJGtX45KE
         uZYUTDtGTUuDcu5xe5PpI8jLjmMJLpHPHAlfVqs9fNcuV4JZXZ5v1GsU5I8yuC6XlTKg
         k6THxqBYyp8m1pXOmXWJDVQ44igXvyFh/qPkNDCTi0cMi3o0y3xHxkDpraVmLsovlj/T
         xWg9NfaY9WCkSKXvm+DgRXXLrcHo/CUM3254ErGfpvknvIwWKJlQSyUY2EsKnpKDdkUt
         13CMXEqj8l4AcfspspRtgg6h9FeChdKTNtBd6HZ7VbqRVL+3MFxC//+i4vBJrGudURZk
         UAuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956695; x=1798561495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
        b=MipH0nymUtGvJoNR1ji59pyZ3paqUt0vAjK0vCQpBlHl807NpGHwCzvEa0UQY7bZy6
         tO6M5SpS8hzsy/7Ii7o9BANg6tTbo4d7CmswRU6HlqsLF4ZmLk4FtQ3ZPMOaA+6zzIVF
         D+JsDpakpkOk8Xk4j6qWBmVJv+DoovLUttlY77JE8xC0BhmA/7SqSq1uMMfaT90hbRCm
         ZMfIgILdz92VqiZBC4rwV4pEtPUy25OXZxdcydd5kiljR+zzeaP17PgDD7amN0vvVaIj
         K6zfXwQ/p2rw0M6IOtNLrTTWcrII540TZL9AFDlREZYn3Uyvqi3O5PSPpS2g7wcUBQpD
         axkg==
X-Forwarded-Encrypted: i=1; AL+hErEo5unDSkBz3V4vEccnm3zT14Eqr1tPKEwW88Jjue0o4BGmwTmkLDuPBhHblAbSIh+6xFI0IeTHtp1zQIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uElpHH0OdK2jLXCpNIJxPSlNS9grnzyvPkaWvY8lYDxLgIxz288
	Ek91KU8v2fnfIqG5GRiPd4THnBLpau1XyJeM52dkiOfzY9rA4N1E7jJFhLsUUWOjsLE=
X-Gm-Gg: AZFdTZdnd1u6NcEWm058brFTNlKQzkfQIdbgYxbhXOF1sBoAF73r2zzATZIuMxTTQal
	lWBECUVJosl5OgaBp/KcUpym3OCAe2/+tDxwdznW48F+OnWf7rA5MkiV2RYA4Ro+BA8VJGsGrh/
	vdR0v4o7B9V2HY2NGysHp3o597Dr/SEvgGXFMbPIVibpOdqjmOWvpBWtT6XUKoteMlhtzA/OjGk
	WUpVX1YhlNdADzMT9R1kQZZhT19+aJGSKFpz+u/u5/LMRsCVa7t/WbcgZmKL73WA7NAxmZmQ8q1
	AZnwmhgZ0DV8+VoL6YIp8CIoVJFsgkIIvbP4DFjOUy0Hv/HYsm38rqJ0HadoS6mbtkwx0XRL57g
	Mysr67O+gFF8MUHdC0q1/vuSA1ruSNU8wuychIL3Kvl04fPaGrgxfUKfWxQnlTdsTC7qS2mn71W
	vi/ZYgH5eo77yxV2i4iTudetZS5Vgrf0B/lv7MGMBhk38lWl8yFBIWhLC8RR8Qrh6Rg2N8Oukvo
	kHW+/v9AJH1Jhuv4uL9qIDETREaFeNWhYIlz1HHUP7wIb4J3dnnO4JkEcqo+fzfh4FRLyGoYVMu
	qxc1R0TeBpqbQS2vSAsnlQgIJS/UcmjbpTxFpaj77REztGBoWuCTg3czG2V/2mrR2ilAT4R0Jkk
	jvH4=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4f00dbfd842mr5320152f8f.18.1797956695414;
        Tue, 22 Dec 2026 08:24:55 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:54 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Tue, 22 Dec 2026 16:24:42 +0000
Message-ID: <20261222162451.986282-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

__drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
stack depot save failed, the handle is 0, nothing is written to the
buffer and drm_printf() prints uninitialized memory.

Allocate the buffer with kzalloc() so a missing trace prints as an
empty string.

Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended locks without backoff")
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c0..c8efa89c69daa 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -98,7 +98,7 @@ static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 	unsigned int nr_entries;
 	char *buf;
 
-	buf = kmalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
+	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-- 
2.43.0

