Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498077;
	b=dm0W5sfUfkuT8clnA7sLdN1JI9olUXv4O44znNFTjhk/lzXUEIqcJqPgezegUqtKZR6Z
	 nSepZ6VP60e6BqC6Xpow1dwJLuJUsX6MR4Dvz95lZul1uavwWc4xI85tQteG+D1cNcpyO
	 ewTy5fCFMbFnVFoQeZmSzSZc2UMFa16EIGIq/5npuTTAHv50oaQQuWOOb3F72YQE7rkLp
	 VGmqgvohffIDtWHIT2G8oaB2c9VbsyRiwz/BY0LSQQZzQdgpCxpVLitMmQEsetQjOYSEC
	 IHR+mGgn/hQ42okPv4/EfOMZhzpGneZ2hO5ls1SLDCvQxIoyz38nk+SUxI3yDAxyz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498077;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=o9Zg1YF6+RMjyXd7dSjDNU/+Yn84TZ1fu6hXq6PXyII=;
	b=CX9xWxmnn+oLibGJJ+3MDQXYPWs5rtsAVLSm+UQFAR+cMBXgTZwt1yh1GCNCFs7M1O+d
	 gLPr5Des1ch38Lam3meopsL9cutE6cPl+mvjetRBVDG6eFI8c0l1GNX6m/+MkbL0P+XI0
	 LD/g3TCOHxCyEs2ZoZwuMOtN1dx9AM+ns8G+/Zi7uTXVsPwQFlrB5Xr2tkdD61hEOVSAn
	 gFnE5zGnuYIsl6G80UF2BFj96UsDzEv7oL7M38+eHO8+03OOGA8ydueA5l/GYzzYB/PVX
	 qObWR2osaHQS5nq3alARwwa/5WEQPaNFCIKvEwkutjDw+Bum4zS67AslUehWam0Sf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FwmUZKu2;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFDF606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FwmUZKu2
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38aa699ce1cso9564527eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:47:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498076; x=1799102876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o9Zg1YF6+RMjyXd7dSjDNU/+Yn84TZ1fu6hXq6PXyII=;
        b=ZsBZCknj+OwP6OaXBoY9WCTfy3yBZpZ+AuQRPc/mrkf5dZUnxpm84XkexEWasJLAZa
         ftEDr9Dmu8wEAyX/H2lkqpFea0SDHhb7MNaLZRtZ4/mxOVioM+OeeUOBV/CMp4MnltCU
         tfIioZnvY8joIKrDRgMH2/nXskl9B5ZFZUq2193UMTIItWYjfOF8SJZYrKA1UfCuC8mc
         jCJ4GQMAz6SjHFUo79faiAr5tfeaNjQxQK4TW/7dbWS47Ieqyvd5AkBCQPjARPC9TPkC
         Ne9UhNHYbXVDjLDpHXvbY/nmg1HlYrIXh6Sylb5U+ZuNofnkhQyXBFvmF7AEdNY8iWw/
         dbIw==
X-Forwarded-Encrypted: i=1; AL+hErFtTb1LZxbKMudR8nbxkouu50YtRJohDWZFC1XyLyXhM6AaN1YoAnXuRcafCLVpwnLVJwvYy4TpvSJ0Y1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXKNDy9i7N4GyhlfW8M1UgMfjdQVApsXQK9QBBXDyU2Q66jkx3
	yZCOOnqVPwYN7gCQ80KkqrMNf19V99kmkocjDJoGKBB3q/kiITLmRxJWJ9x+KEzku5o+Z4ML9LW
	8+3ZWQ1GX1Z8h+MFBSaPVSeGUbBkw//zL/+aa/pTHt9tgLZ6F/CWykrXAGtQR6/Q1Y0cfUtUhTm
	V0KSsb2Z9oQWvwXSF6BQlTyGwDFm8V2z/c2beNxrEMhJJh2od0VZNfCoL4a9SaC8NGyPgpqdgZA
	o2mHboF9b5djK+p
X-Gm-Gg: AZFdTZcV79G99GJSqxcVqqrYWP64wcNjVlZDMST/4u2subtFQLtGCRv3pP3LUBDIPe9
	5jYtUatBT7WyV3OFRL9HPR+OAi7DjPoFR5lIALqdEeieotxsNEx4nMPowgdbIqMB37MjTXw26n2
	bm7cGtgtBWXetjld+cv89QbSYt1GE8rNDbmPnNifY3ja2yMBxmQnYlPPgmulqFnXLCwRzqoXCON
	zYHXR/SAoxEs++XZFFB87qLM/6x66QNRPOgu/309BwIvBOdUx9l/xK4R8FCIrntPYL/O2otus6f
	uOK0cAph029nN2HRykPHNbgJNp21v9wfVAAAeqKjTojtWhWxmdA+jdk8EZrOMcfloY8HujVejS6
	NgbJzf39SgQoul5dZfKlLLKoAxsg7BZAKBhkEBta6U2wA692r8u6hZMG0yXKJN8aKNth7lPPJe0
	ywVeuryDGaMN2XjUX35f/xm0L62Phh2ilLz+3VS6aYbss=
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr32216766eec.5.1798498076042;
        Mon, 28 Dec 2026 14:47:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38d0a8c7085sm873262eec.18.2026.12.28.14.47.55
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5621f3d876aso37863831cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498074; x=1799102874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o9Zg1YF6+RMjyXd7dSjDNU/+Yn84TZ1fu6hXq6PXyII=;
        b=FwmUZKu2x5zLdwFWbZHR4mHIhsiom5QJNiV5Z/VwWiZQFsxXHyil/anSRLnNNptfU1
         72gRKGdS4ZiXNYWDje+yr7DcQDLEBy2ObOMoy3AF8WjYIvTjzWQB0W3u5t7rsylim1iD
         VbKaS1k7RUEsERl/zo67SlAGw+idgvwmSoSb8=
X-Forwarded-Encrypted: i=1; AL+hErG9SQ/tWlPT4IbKTcs9H2dMqRm7BCvyuPVXNC8B3iEJJoRc+09W/v2EwG13aXYzsh76Ttg9ZbfkOYN7paw=@vger.kernel.org
X-Received: by 2002:ac8:5cd2:0:b0:562:3e8b:2057 with SMTP id d75a77b69052e-5623e8b2200mr60164611cf.0.1798498074252;
        Mon, 28 Dec 2026 14:47:54 -0800 (PST)
X-Received: by 2002:ac8:5cd2:0:b0:562:3e8b:2057 with SMTP id d75a77b69052e-5623e8b2200mr60164441cf.0.1798498073901;
        Mon, 28 Dec 2026 14:47:53 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:52 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 0/3] drm/vmwgfx: Don't let the device write into the next kernel after a kexec
Date: Mon, 28 Dec 2026 17:47:44 -0500
Message-ID: <20261228224747.1196706-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A kexec doesn't reset the SVGA device, so it keeps using the previous
kernel's object tables and can write into memory that the next kernel
owns. Martin Minkus reported this and tracked it down to the screen
target table being reset when the next kernel's vmwgfx unhides the
display [1].

Patch 1 resets the device on probe if it's still configured, which also
covers a crash kexec as long as the next kernel has the fix. Patch 3
stops the device in a kexec-only shutdown callback, so the next kernel
doesn't need the fix at all. Patch 2 fixes a FIFO space check that
would otherwise spin forever once the device is stopped. Backporting
patch 3 to kernels older than v7.4 also needs 14c73a2b061e ("kexec: Add
helper to report an active kexec reboot").

[1] https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com

Zack Rusin (3):
  drm/vmwgfx: Reset the device on probe if it is still configured
  drm/vmwgfx: Fix the FIFO space check once the FIFO has wrapped
  drm/vmwgfx: Stop the device before a kexec

 drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c    |  4 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c | 75 ++++++++++++++++++++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c    | 53 ++++++++++++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.h    |  4 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_fence.c  | 70 +++++++++++++++++++++++-
 drivers/gpu/drm/vmwgfx/vmwgfx_fence.h  |  6 +++
 drivers/gpu/drm/vmwgfx/vmwgfx_irq.c    | 41 +++++++++++++-
 7 files changed, 251 insertions(+), 2 deletions(-)

-- 
2.53.0

