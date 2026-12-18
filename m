Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600651;
	b=tgupHPpevTgEa84t/ptCAhbK4JegVgGcJsK4f45354uDEwD8T1WOL/qswmH5s9TF2DCV
	 Pi3sepjGiSSsEM9+LJKZo1mM6Toar6OUraNkWjPkNocWCthJzb8qcya66Xqiq9SH646Zh
	 WgGhzXVjeVCSj2idtnmsTgoLbaX4uCsXt2yaKIQ92wxTYQ+5wccRcBwXahS3EsMiOO9QO
	 iR3usSB9bYBKwR+PqqbFVcini8K3pab84894ukGKlwBtKIwDJ1Qw5zuAu7K3OLxRrv6Y8
	 RtpmV8wTP+f1nO/6kaRhH8VVc4LdV7cFmsj+xG7HEhrEGpyFLzrwTP/4JZt6jR7u0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
	b=t59gj+KZMjcQeLRUCAPtwXorFWHAdQ05VENWkbs02gplwJpWOmowIeCQMKCVjKI4G7MF
	 mH4pd493mQxinzxy8KUJxDEB1C+9ATrwR/Xf5Zqv8/CFMoZ/bjItNvpotLE5MG7CTev1A
	 2lpXOdxAs7c/ZlqVUT2X3YUD9PpskGzFBeWXStcicqyDzehYbPWGXZFl/L3KjDYgJLH9a
	 HjoG9B2zfx7Km0gVABsaBysgJt/jGkVkH/dgC/R6UJtDcHg93VcdOd9li3a8OL/yKIpzj
	 VQ9uWGG09zGKxmHYUb9KhJSLc+skM7BQSOKEFGdcF8hQxsOXgpervZnzhVhJGTw8aRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaOVRc7X;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB92606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaOVRc7X
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so19182875e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600649; x=1798205449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
        b=SaOVRc7XDk7yzVIiwlljBdRa2XqynyQuqVdChwoziOZkmJcE8VmEDldMgViDRMkEpa
         S70SZl2Ksceiz9XyqxjMoHPQSObrU2SqMMWN4ab+szxkzvrBGqXVBu1Nxmz0LwjVZ9Yk
         oDv2jNoD0hSHDyCDlyyg8sRmL7N5kUQlWEMG0Rr6PoZXqFvErqPegf1r/obReohXWoB3
         4rp2PlqnyjxvlqSMo6tzyEw9CTLP++2AzUwxokPzT3TcvYBScEA25eNHAvqlaTqG2kRk
         BbZYmJJOVueqyfMO26+2548CtSCPVMTCrscWkYgvKtCyAI9qH9sgE1skZy3AFO8vXFbI
         ulag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600649; x=1798205449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
        b=1mkuI9vdovaBdnZBtuBjmtVnUmOSC/NAujdCSJ4nonR649VWqtPyFiFyZwO+Z0SFW7
         qr74yOqhro/iozLbRpimaTmBLH9HU1ueZVAKnXUMHQYm0gdOVZX1h80LdRwUG+neJ60F
         8w/kQz6iFCh6MEiZ0ymwJGo158DgvLc3IaKAP3g0sX7eGGn+oU5Oer95puglIW5VhkzK
         L20fuWV5CGX6LUStdi/l9PoOQWDIuWL+185VGBS9VSECweXxBNpaRQfw6C0oz34/hIvA
         K2U/Ntbywoy/Y+xXS1eXtRXVaeBbkWH6RVZJWaJi/HFKScPTqmGI8bxTabZfzD1JANiY
         2VKA==
X-Forwarded-Encrypted: i=1; AL+hErEvoLjK1tFQVKtz9PbBEn7G/YJH2gToa7hZga1gnhtvIx0aDic5fbm+mp2hOfxmZSOeZO/t278Yrgl6Y0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJExD7ji+7DH+Pc4RkxIkC/JeODqklF8jHvrPUh6bsGYt+NvXY
	XZugZjWfe6xAZPJltaImiQpvK3w4aeq8g72rnuNEEGsRIUzotkgmxNAI
X-Gm-Gg: AZFdTZdLn7ACWlohuZNQNIwsLMAdGkju8OJ0D2vKuFg0689dvP2bzYlhwyIpJJCQCAn
	TLVYp/3TdQfYOrwS2uuzKABvQWsmiaPIHNhRaXhD63qons6F3k8nEpFMLER5mDz2y7MXXy9pNY+
	QYfDAKJtkCio8LVR/ZxzINqAyI34oiCcEXGy5sqmokDPzC7SyE57IKUZ0fjFp9li7vrR/MSEMYB
	gWRAGOPV1QdQO4FW3CQKVYezRIg9SwwtErCKu3Aaz52SQvuYO/aul+xcNlIMGHkQaTRJ1tt//Xp
	rr/qCxK54cm7gZQuGjR1Y7hhvq4VIVZl/+K66fnKQdP9KUcyzjOjQKmID4sZ3Po5sQBEqE1kEsa
	dq1bdW3uXSjmtMtJBUkniHTmyd9HR2SsyJZPhWSjI2cHA9zhnEshdoS7+/AEweDW5PzL2WXYUVU
	h0TRSt9qYbhaaP76r/IDTN+omjTPBW99h3gx0TwMUUzbj5jdX7DNS4dHrDprs5FZ0fLxPmnJCa2
	+v5GtJOsJl/3l9jzaSrpprIvb2yL8vwWwsEpuux9pUBtSA2YxR17M6wypjzSdc/q1SpbSDrywDC
	e1BVDG/If0vvzZ7P4bYsOfo/VaUCcR851MEFTGLiuyRTMKo=
X-Received: by 2002:a05:600c:a0b:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9df4bc16mr90982805e9.1.1797600648966;
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm321708455e9.8.2026.12.18.05.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Abylay Ospan <aospan@amazon.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 0/2] media: netup_unidvb: fix timer UAF and stack frontend name on removal
Date: Fri, 18 Dec 2026 14:30:22 +0100
Message-ID: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Two fixes in netup_unidvb, both on the card-removal path.

Patch 1 is a use-after-free: netup_unidvb_finidev() deletes the DMA
timeout timer before it stops the vb2 streaming thread, so the thread can
re-arm the timer via netup_unidvb_buf_queue() after the sync delete; the
timer is then freed while still pending. Reordering the teardown fixes it.
Reproduced on a software model of the driver with DEBUG_OBJECTS_TIMERS
(ODEBUG splat with a kfree() backtrace).

Patch 2 is a smaller issue in the same area: dvb.name is pointed at a
function-local stack buffer that is read later as the vb2 kthread name.

Andrey Misiurov (2):
  media: netup_unidvb: stop the DVB feed before deleting the DMA timer
  media: netup_unidvb: don't point dvb.name at an out-of-scope stack
    buffer

 drivers/media/pci/netup_unidvb/netup_unidvb_core.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

-- 
2.43.7

