Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442704;
	b=SgZk+I8buRAtu9CaAo3V8RYk85f4nAhU8EJKH8ld1pE+x4FqKbv621acwA2uh1gkwGjS
	 QQG+jecSVaqwhpX83i5pGjD84ZrJOQraCP33koNRKxGTljAWYvHEv2iqtjtkJcc97KRws
	 8d2LoOiimPJ45P8NdDjf8d8pq29J4jh5v6JRVkjlo1p3OUxsEPAxYhDhkH9R3ZTufOuGP
	 a9q/ylwggMgRv6VqNOLetSXZZL2HbRU1kvlFp1ROi0cGjH+vACLIdceryM95/DAJMSAeW
	 MU2KZbvznxg4fUtybyn2JykQKJlEEng5y9quXRMY0uZvkjVlTY8VYIhHj4h1Ihgfugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
	b=YPVxeHExIlUImwo0Jd+rhE0aR6YVv83ZvTOUtGaJcbLXcUjs1c+Rjmn38Z9nMxsYEDBI
	 KGoEAYXW9TEMSiW2jN3CwJI0ncOWLhbpdu3/aRNpqpewyboiGHIiO2sHyp0u8toC3NTMs
	 lpgHSj300RhygHGUICgmlZ87G9urlwHVux1jHMzbu3A0BdkXI98oQZWYAABq3IIeSKutv
	 JzMCt3vtcvmAqmaXHNVCYDZh/TBN4EZDKNUWBGN1u2fauoNoy39bep4LCyFgsytQ5BL4I
	 /VLqQtkNrmV89abAE9BpkHCplezhP/itOnABu0+mJTS9IdMESVPrbAfy9xrDe+oHrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gFHZFjTT;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1752606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1752606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gFHZFjTT
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1703340c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442703; x=1798047503; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=gFHZFjTT4Sk65eHLGgyuZZdc1tzDTaCFvFSTtnxledXL425V93OFFRaFyj9EM7+Z7h
         dQmZHRQXH7Z7s199Bfpfr4H1HS6FxqBnAzd1CQkBGm4twarRfFlZqPZhQwqiptDPO5Sp
         WJ+KhOyHTEM8GDXiob+uJmRxwDDtCXn5jV3bw9p6Hw+uf1vvrS+as89EIzrbo2vFP+rr
         w/89qytddNdJAJ3u99kMM/apNfIEraH2DaqzXm+URNO62GFB1AK8LNp/IqhCi7MYsU3j
         ZMW4GPjfDVxSEsolcBOxJunay5yvmL9Mpz1sLN1vxV0yh6xDWp6/qSkeGYU1OjlILbSa
         VuUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442703; x=1798047503;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=OpHleTeMZsJQwEK7E2hIFdzzW3cCibsvarHVw5RSGbDKNB0a1UwdqLdFKUM//xuwxH
         lK8ikuk5HCo2F2J3D+CAfStDt2H1zHuPcYEzl753nZUAjUtg92CTMQ5JWAJlBZzOT6ug
         BIseOGNR2Y/+/yTWK0+yuPJzXdQCUhArXMRl/4+oCbmRgm894MD0LvmOqFRe/XuJ3FE/
         tumDHRwUN7RuZ0z5kgztAYcuDfIAl5WBuP20G+UpRIm6iXVnBaZLr8k11NCeTUBJmp+V
         8UugZADocvKMF9pyqq8hq5KJPQo5mWD+VlPYp+SvnjCm/6yB1E3+t5qLVCGMjxDPAxyz
         6Oqg==
X-Forwarded-Encrypted: i=1; AL+hErH0DlNCANJpEa4RFrk7JYQ4+dWRVq7paE+9+HqYW8daPT5upp5IHNUguO+BYe0EX+dlFrHBij7+2zTzhpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXg6TrsHvb3IuweWDQhNiDnbqMy1jHOvJxs81O8LmdGDOIYWma
	RqH7PrGaYaUndJfdPuUZ6ouMNhmohhqdsGdW4l8Wi5Wax5wYyWUCIXriLhLu0YD4Y5ECdHPftEt
	enw==
X-Received: from dlbro10.prod.google.com ([2002:a05:7022:158a:b0:1b2:4b00:1331])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc19:20b0:1b7:7e58:2643
 with SMTP id a92af1059eb24-1b858f4d6f1mr3446693c88.14.1797442702801; Wed, 16
 Dec 2026 09:38:22 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:17 +0000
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
Message-ID: <20261216173820.59433-1-elkin@google.com>
Subject: [PATCH v2 0/3] media: amlogic: c3: clear src_pad on error in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Expanded into 3 patches: c3-mipi-adap (2/3) and c3-isp-core (3/3) after checking all other C3 device nodes as requested by Keke Li.
- Patch 1/3 (c3-mipi-csi2): carried Keke Li's Reviewed-by (code unchanged) and shortened subject to <= 75 chars.
- Patches 1/3 and 2/3: clarified commit messages as defensive cleanup and dropped Fixes: since the V4L2 subdev core currently guards .disable_streams() via sd->enabled_pads on single-pad subdevs.
- Patch 3/3 (c3-isp-core): cleared core->src_pad and called c3_isp_core_disable() on media_pad_remote_pad_unique() failure (reachable via multi-pad pipe.start_count teardown; keeps Fixes:).
- Rebased onto next-20261215.

v1: https://lore.kernel.org/r/20261120192432.2873409-1-elkin@google.com

These were originally flagged through a new Clang static analysis checks
for kernel bug classes I am developing, and they flagged this code as
possibly buggy. The findings were triaged/fixed and commit descriptions
were drafted with help of AI, then checked against linux-next (not
runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (3):
  media: amlogic: c3-mipi-csi2: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-mipi-adap: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-isp-core: clear src_pad and disable on error

 drivers/media/platform/amlogic/c3/isp/c3-isp-core.c           | 2 ++
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c    | 1 +
 3 files changed, 4 insertions(+)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

