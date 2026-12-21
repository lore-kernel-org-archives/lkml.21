Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861007;
	b=J9W7ZGU4+TKpduLNk8bCqNdaWQbFn0TABPtpo2dq5uk51mc8+Sv4sB4FvwSKpgxIa7Cr
	 uZRkGeiy+lsp3AZjBHbZfRcHtMTjT4Jt5dH0wW/+Obe81FC4CAVWl7Bs4/DH9ApLJHrZK
	 kjL4PSu0JxkBRiPLeIUUQYhF2OQ6dEgqgp03Vj89rLRdTt6mdWpdB8PiLHoJj+sTOyQ6p
	 snbJtZwjMyvXvcd5YCN2NmLYxE8QK/aIK2DnGvpfVbZmDTVeJ0CSJt3eacIx21FJ6K8Pv
	 MCnb947j6Jpf/bjPY9dth2OztrqSL76I7agvwBPxN425m+0sFCYPH2eQKL15Tg+m86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
	b=Palw2NCKn+rn5K5XqMvbn0n6iwIdOuZ2zq1MR8JUuYg/jei4IgQWgpHdENi9WfxWSLmW
	 6J++xAGzWu0gW0TKTX8oPedItvMoUBQm/zvnsbmqagAIV+pQK5dLBqPfjqPt2CelOBGox
	 9woUg2Eo4mSOiIEVbAwJtU8jzocMWga/0kuqZOuOMb6sdjgfnbxy2RGEyF9VS4bnm1BL5
	 qhH8P5zLrD5YFAFITxoMZPzkqW33isrMumJOj4eocWFxdO/xqKx0+dmPsvXa4YfbooTHC
	 kLTH57VHQ4z55SNfILp3+Swq4O1cRc17KbScMkLr8CCvcPnQST5wcKqnFZzWgipIoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ibpKmx6K;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29DD606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ibpKmx6K
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so9853455e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861004; x=1798465804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
        b=ibpKmx6KoLS70oVBq0Ea/WGpa1Bc8xQZrd+UhieRjPq75PFIQDU3gmykJG3Okptu5x
         2+wtfKu0Xfirx7YN+TUq4fWrLESeY8Pz69DESwwDuEGQg+sKLfFx4h+Oxwn5JiwOOyhp
         GoXK4/fIOfDA1oEaZc/in6bALOfRtqQJplS1elQON+JIEd9MWaiwbW+dSLNMDpZ/e8xu
         mZC8hpE+Dvlihzv9+B2ur33WKvG93ly+uYfiI8mKzQTyP66MX1QGO3zMAjS6RmbBswkX
         2XPM1cX3UGOE1BvQE/OmSZPKT/y2Q61KKsHr6sMGVf6LBEDXxP1xR9cy7kfujj2zD60T
         CffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861004; x=1798465804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StHG79A6nfwHJsy76SntY3VKZ4V/X9aM4l1kzBCJaAQ=;
        b=hSQPBzbL2gwtkrgb1UIxhK0PS7KXbTivuZaHFn0Oaes1v3KFYTZ4kWw/lZeeUHbjZX
         xMMYorbfLfieMifRPcfIp1okW1q0X/bc0hXiEmLuWd1kVz/eD7UmaK3RSZc0weh8niLm
         vy3l6MyChI5ltO9aZr3Oxeo7VSWhGLcRLK3mlGSltt2ah3mwpCd7dBoo6PbYi3gQcC3+
         Qu0wLYUtnYIDRswjg+6DcK9ZKP/Y+rICLE/9pGguXwXStRpUsVdACvqwqFbE+/lWyBEX
         O7bMYbhsjAo2VV8mduDW3aUhhalAiVj7mKIIVKfAlL3Gk9tOdGAqpU4IqBYNiEq7Sqi5
         pn5w==
X-Forwarded-Encrypted: i=1; AL+hErGL6nOwlUAfQqD0THBSeWlVpeyOk6D5KiqsyH8bWi/3COMBgm6QFW1vOS4iWX/GZnFK2l6K3UfQoQJxrms=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK2HZ+QPegAATpyPPOCpFExv0Y+LnhO2p6+gBN9z5lnUyLQTHh
	ZsXt6Q3rNc3ZAMiuy+d11+PBHF+iabA4gFj66P1/YW1B50cskNeKZrxsaze+80YUHm38QvqMkDj
	ynA0OoDs=
X-Gm-Gg: AZFdTZcxnESDAAyPnti6JN/5iVen6YsxlLcpPu2t8N7Cl7DiWpSwfCh3kn9qV6Vuj52
	qlByRDIOb4O0QhxvaBWNsUD/jF5nd9NOiCCk01p5rZG2BFwdrDZJjPUoZwK/IcSEqNhg3cUbt8x
	aEEjfNkLKHK/nsN+XXdE53EFisHyr26xOqRV0Y6A4ss4MreI7ppZkrNdFCjF1+DLlXb8z2x42AH
	o5I47jiCr1ST1DCiYHCVCQv1OmJs2PjitgUNA/pdLJ2es+MLyHwEGpMfCaH92Vc1sy64XmNNSW4
	+T4BgGZKgWzkmggoMKmS6jR7ajgJ0ENjl68NjDBjTzY4WblT7OEjT5yi7fYdTkAEVHEi6rG4fIE
	cJJprlSJoxp6v0dViE0jMdRHkSehNO6ZMZtCmjUWRDjsBswspuu1QDC1HvIiOX8goPPs1wm05qd
	EH74NH14lu+ZnBdj5K5vGH5tuFx9GCQ5fY+QIBOnibMnmtlfHYOa2ORPqzvjAJduU/D4+U6adPx
	kcAkh0AtngKIf+WkZwF/aWwKygVkjsH50buzvOf+dyvTVXLSAvqoczMOmClMOHHP7Vp51NURdHH
	23wPVKgUQIQSSAEXBUFVw9Tzj0Dvw3A8FitONx6q5lyeaqPRlsIUx06ehwVOcZmGOBCAx8M2ia9
	NUMwCeFYMuwDKkTKxTxPgawr3A2VMR4tFQiOjl4w7IfNNTRypWmQ=
X-Received: by 2002:a05:600d:1b:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdb2e49a36mr92597055e9.14.1797861004422;
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH 0/3] ceph: clamp the MDS reply result in the async callbacks
Date: Mon, 21 Dec 2026 14:49:55 +0100
Message-ID: <20261221134958.810317-1-max.kellermann@ionos.com>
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

The async unlink and create callbacks pass the server-controlled reply
result to mapping_set_error() unchecked, so a bogus value from the MDS
triggers the WARN in errseq_set().  The first patch moves the errno
range check of ceph_mdsc_wait_request() to a helper, the other two use
it in the callbacks.

Max Kellermann (3):
  ceph: move the MDS reply result clamp to a helper
  ceph: clamp the MDS result in ceph_async_unlink_cb()
  ceph: clamp the MDS result in ceph_async_create_cb()

 fs/ceph/dir.c        |  3 +--
 fs/ceph/file.c       |  3 +--
 fs/ceph/mds_client.c | 10 +---------
 fs/ceph/mds_client.h | 14 ++++++++++++++
 4 files changed, 17 insertions(+), 13 deletions(-)

-- 
2.53.0

