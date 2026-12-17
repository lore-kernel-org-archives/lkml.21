Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487008;
	b=FUaC6XoRDXdPJjNPyPKw7+7fbHzibE+f76+kGWZ1b7bWWfjIx0LG3BkaVRldRFIWrOkj
	 K98nbYATCOKS89DAm3jnDcHLBbVcYLYYBTpfDpfONlgsRv4NFwRjoA0nLsa0D33lbDygB
	 XE7Px817vUck750aKoGzvW1FMz/pN4xxvKY9lVbhF+0NMwZcU2GJWonWAoT2TkXNdwgQn
	 8qMxydbtquRKjC/D8frok3JutLgGNOJabbxqW/zdS5/JEkMzQJO9Ixj3e4rn1TDRrY+zu
	 obJrqoJAx3L0sMAAfl8CqMhYPCHNLpOxwZkO1ud0Ka+5/4vK6aHdZmmyPM2SpJptqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
	b=t0hoVLA6De9sLIl7PVUvEnWS/vZJ+ILCQ23YX8TzqnLXucTZRQMp6+Cq8i+TTEFkMF3i
	 AgoL7VohfFqTREHq8Nbmwq7c7eSatEutgkN5xle3oin90KfRf20fNA8LGwYk2n7n2NTaG
	 NSAUHvSeliPdiYtvzzVb2yRN4Yno+W2iZLY1pXntBvneUcuBYpivk8xeXInmyaIhtuF/Z
	 JUkgQBKV7zXnMdzr/8NZnuI2fXAfY27fNQyM9eb4Yqv9LOQMF1KSMSUQq8rAAxJATGjcA
	 W2/udkviP6IeJ3RxjlPRgfDwjsSi0NBHxDJEB+qkMX0KGVGlpyXeotQaiPeIaQHlSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RT2BBRye;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5055A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5055A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RT2BBRye
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so355376c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487007; x=1798091807; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
        b=RT2BBRye9cxVv1FQ0wi2+VRNgU3Nxem1Tw9J6yXin+iSPJA9Zs5KiBicGQBG3eivzF
         lRvuxLwQoaK7Tba7vd2Yxc5TLVLFJ6wlFO5UUP749DEKZl9q1vhy2CyfKS45R0DoCZ7z
         SU2FP8YENIA4eqhpx+mPBDZKAjSHgc1H83Ha7GC07sQZz7uk+TVdG+l6cqhI1GO86jaV
         xCOqiMKghM9CeeQquX/yvtR7+kE6+8spuotZkfxCJF28SnoaEH7XI8aMpUuZs+Ive1Q4
         loSnBizMlfAF9hmwRdmN6WP4BrhLx2iC/cBbMLSw7MPzyYTdYlpqRIEY6KXcn2gUqop5
         QKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487007; x=1798091807;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
        b=HC6R/uzHnTSRQm4O4Bv4uXtpzfDWAnfeROCfkE5AZcDaxsSLJrF7eaKKe8o1kmeFez
         bPXEGeG0e3bB6Kzc6yLc13pEwrUlkkN1k6MU3u1faTraNLzPcv0dJrILC5xZR3g7dxUW
         9hOi8RGO2uAOiuisRVRTwpX/RbQuUIUJApa3z1qXoXqkTfmUT41W4Z6n4l2+LU0P+ML0
         CHxT5rfALcxOZd8bm7rAjFG3l8bItVBjD2+9j4zzoykx4pSJDEKfq88Zk5ixV8Z/LXPS
         Dc73KMqxWWyvz2APy6/AwPdwF65//h5gx47eV7UJN7GsgAezcZSalJtUTHttTo49QTf8
         jYmA==
X-Forwarded-Encrypted: i=1; AL+hErGfH+gHt/lIMzRpD8cM2pr8XTTeQ5I35D/05XvnjpkUrHt/uJxleXPysSiMYC8Rbd9NmMgNpRjxEx7OXBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSX1+1gWpub+i+cUfOZlwcWJ1gDEx0NFYqN+Dd2cZFqU9krw+y
	D534BsqmFQr0BDB+JgYEYNllkEDarVWUmN5TMN5l2gt3fj3gKlhyvyDUz9IUuWVDLz5mylx5JCa
	aiTR+qlpHyRN4eL2KAd6Ong==
X-Received: from dlbsi8.prod.google.com ([2002:a05:7022:b888:b0:1b6:2b2e:6633])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr728133c88.17.1797487006996;
 Wed, 16 Dec 2026 21:56:46 -0800 (PST)
Date: Thu, 17 Dec 2026 05:56:43 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217055646.2906771-1-madhavadas@google.com>
Subject: [PATCH 0/2] usb: typec: ucsi: Handle composite error masks and retry -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Jameson Thies <jthies@google.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Prashant Malani <pmalani@chromium.org>, 
	Guenter Roeck <linux@roeck-us.net>, Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series improves UCSI error handling and transient CC
communication error recovery in drivers/usb/typec/ucsi/ucsi.c:

1. Handle GET_ERROR_STATUS Error Information as a 16-bit bitmask rather
   than a single scalar value in ucsi_read_error(), so composite error
   codes reported by a PPM (such as UCSI_ERROR_OVERCURRENT |
   UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90) log each active condition,
   return the appropriate errno (-ECOMM), and log zero/unknown error
   bits at the end instead of falling through to "unknown error" and
   -EIO.
2. Retry partner polling tasks in ucsi_poll_worker() when a callback
   fails with -ECOMM, capped at UCSI_ECOMM_RETRIES (3) and paced with at
   least HZ delay to bound lock contention on persistent errors. Also
   preserve cached connector state across failed reads via temporary
   buffers in ucsi_get_connector_status(), ucsi_get_src_pdos(), and
   ucsi_check_connector_capability(), defer publishing 0 alternate modes
   until no ucsi_check_altmodes() retries remain, allow
   ucsi_register_partner_pdos() and ucsi_check_cable() to cleanly retry
   partial failures, and suppress dev_err() for -ECOMM alongside
   -ETIMEDOUT in ucsi_read_pdos() and ucsi_check_altmodes().

Testing and tooling notes:
- Verified with scripts/checkpatch.pl --strict and out-of-tree W=1
  compilation of drivers/usb/typec/ucsi/ucsi.o on x86_64 (gcc) and
  arm64 (clang/LLVM) with both CONFIG_PM=y and CONFIG_PM=n.
- Runtime verification on hardware reproducing the composite 0x90 error
  is still pending.
- Drafted with AI coding assistance (Google Gemini) for patch
  implementation, changelog drafting, and build/checkpatch verification.

Madhavadas Pottekkat (2):
  usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
  usb: typec: ucsi: Retry partner tasks on -ECOMM

 drivers/usb/typec/ucsi/ucsi.c | 240 +++++++++++++++++++++++-----------
 1 file changed, 161 insertions(+), 79 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.299.g237ac43ce3-goog

