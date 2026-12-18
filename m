Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596755;
	b=xlOtfdAQVlSuAF+0NTIqloAiwo8CL8DIVyZ4kG76J9XcxC5+A75YAWSS5X6DrDfMwDEf
	 k1SXW+lUYoZbbeWqDHP8mGZzGTLz1bLfpFx8BEjH/VaoD9puoNIrfWK8cpXWfaVXG4Q2y
	 Nc5oNhb6tdPMkzgyaQMyocrIl+0rj6SccC+hI+rvKThCf+WObLegrhJnAJEllhcRgAFK8
	 Y6oZAu7RuI/CFsilXjAVLgdhkkEBMgQOVH/WKDQOmQrLWzgR4puyu2LUfu1eBqLWag3ng
	 frLrchqLA3nns+ypUTDObnocDhyWE+FddgmW1VKWizj36UCuekDlZk5Wc5BSlz0tbUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
	b=UC6siu2mdqG3sBi28iio73q09fJZWyAlcx+Q9BmZ5k4bsSCuS7NxNVesFYql84f5QWut
	 suKvbOJyK8NVJzU3H1bg4VRvm5cfNHMXL7qBmoIi4Wn/g9xRGkXkvJok5BdaeW06y4hRS
	 ioP9OPKkY/z38YJeQAw0TSqE1Yk6w+0o4vZW25XagMfLVikjoQj9XvLDU60lwIVnbrgn1
	 l0uD/mURwg1FN+xjwUalIDPnOLYJYMxvrLnz3vAXGnevud6QbA2wc19wSNje1W0xnUw5V
	 pomkw6dT6TrrMzvSKd6aIylH1T4UsI6fdhVJII3a1yrDTuXtkdtNvfs+VQcZoNBIM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Fgy/7vPD";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33440606E1CF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33440606E1CF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Fgy/7vPD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14282985e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596754; x=1798201554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
        b=Fgy/7vPDRDDUt/a01CXlvENvsa9T9678I8w1Bk7lZlfZWFv4t8eDkInLWQTm1mwEg+
         F0FOuwBdekTSVd1UyUBQJEBu8LRTG5bKgNoOHQMj9OD3rrayu2SgKIpDn9gqzo1/nUPK
         M8qBZjLtqNgmlmiKYbeuaY6ClWHfD5xGsfKEKWGGds8Lu4ui4EEBYiHC+1HFKdJxnORx
         lhk2CXBihXFR11r7G+vWcDGcm8WCJ2bS9t2jxrtfIm5gLmYlLuab5aDyj1ItmFIh7Hr8
         QptIiUuXg1xcy3LPVMlYDAV4IJCCP8/+H3y7YajX2zMVCiOW0GClXDujUCLNT3hW/hch
         3+tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596754; x=1798201554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9a+VEcU75TUX+Gr2Jv9BHXwqjG25mF/NARcjeeWLW4=;
        b=duhN2j8Ei3JlQTQotBCV7GecoeWaRvPVhIWsa40piJGqhZAgV05aKWnzjzhWwJR/Wb
         z8hhmQBfL8ohLt7fZpkdbldpEpgxC94wJVXJI219z1SwVo+TDa/EVXuokaaw1deazd+D
         gX44aCLv+2+/9hkw8dLq/kJUHGLuUbRNCIF0pxuqw2QgmdTBxW7LYXhvjyligQ0lc0Tl
         dSYr0ILqeu+F7z97q2J0OlWHj54Tb9TCX/J3DL/qdMJ0DR+XVGTcPsps4MsLfK4gmTDk
         4H58Fb2SF6sX9KbXPkGSRXWOAUgg0lRDxLeE8AjXvtBszpymJBUYTWQZFgjIvTr9C02e
         9vnA==
X-Forwarded-Encrypted: i=1; AL+hErEvEd8ZsennR11lY/ltc+J52aZDT7Y75R7vlh3JXOoGyqf4/RqTBXk9NrJO2/gZHSGZYHJ/jW7NotqEs1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHalTnjYdqBCL1NJtdezRbb4JgyQ8e2olWjttFMI7zfJLFrNO/H
	T+asMZdCjXW7Knau3VeFHLmPEtYJ6kEaIfTHBitaLQdx9VdAhiIFMSisyNGvwFFmOEo=
X-Gm-Gg: AZFdTZfFmF8BJUkCoVGke0ZerO0sar2WiEqQwnNTYcKiEXLh95To3s2OGqoiVZtYlXF
	62jVM/VXo885mFFbMVWNQthUDDy/qfhdRdqz2qSE9uChurWyvIIEnUARYK9TwJFkqQ6oee0HGiK
	yfn7p6aBH41ld+hBPx/PAUA1VDWQFliN9sdcpjj71hPIre3E/y0gqxOB4ULgphvHJZ981Rqd8kS
	K9EC/IJQSQ7WSuZjRM0ABN2Cfa0gCSIwIt56nBxuoYVu2CC49zJvVH6vTj2hGP1BlR0YHkR4FJa
	2QfD96l9LuILm3JNo6Z/9xePtax5NnvYAMP1kt3BcIrkuA8G9D8yDkKHLuntURWxe1Y2iofE74q
	DEXyvtRLI9qkWDAX6lop/0q5viVKkRaAZQholeWHTNVfo48vv3gnhiunaKW9cYRErjqfWmFvPix
	Tw4VE5VfWDByP9k6u1DZdDP6dItQnGHypIZa1NuDEOtk7zrq2IuN9d+/iGqXNe3rH7TeDG21tkq
	MQ/Kwl2XPuIm5eYHECaFa/+QZ4hURVT/4wXMgsma5zzsISrwKY+8E1BxC+3Qv6atjsp0T+JcRV7
	yMjbwKUgnr6YuIV/P4N15mkp2MUW9QMEwd9/+XnkMg+Lg4iMjxIlIUEEjYqd3YcLhrvHqrJ0aWL
	+jWLJPxc1gtrX/DaPVHT0ms4C0gZScPw5/S3bqpsUTuTyuOVPO3P0IyAK2TiLw7+W+Nknnuzx
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr94032055e9.26.1797596753713;
        Fri, 18 Dec 2026 04:25:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 28/51] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Fri, 18 Dec 2026 13:25:02 +0100
Message-ID: <20261218122526.3429257-29-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e5a96096a2d..f82abbb5572b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2007,6 +2007,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

