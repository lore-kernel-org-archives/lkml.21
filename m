Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=GepokAE0LOAcuhmnfVs2ZxQ6CozHCfMyI5ZKH7OwQXWJJrm4ecJMvgJloHxpOzY/wAr6
	 +6OOBWdZQoIjrLip4He2r34TJK5iwmEPrO0hVsrcmycdvRX789T2cmsJ4wGWT4k9BW+bS
	 aNAorZKW1wyQ/FyivCHazDZUNb5u+aTAHyyyXN6hTOftRq3pmPUSJU0BSobMBLONb6GeZ
	 I0aHDx9Sbipq0XXcb9ihnbDURwHUqpanWbwvyIlRp3bxjh1sGexX96IxWGp7/Nm/W7NeF
	 fqH9LlRn5BsYmQjtG1xLv/Gm85SWAxOXdp6JT0yCGPNp1J+W6TKuU0g9YrcDbEkPsBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
	b=pjrMzNFhg6uq+9x6Ik4irHy7Kzkbgz+FJFdsj09rmCJ0//eGjlAjyKA1tF3LzbxagQsG
	 LSuS7JRMPrEWRAbDMmOcKJG1EMg8WFoZ/LIqtIHrptEOK2x2L12Cf+1GHDA8uwYJhSwYw
	 oXSNURTp4P/ouDEE21hJe+1bD/EdVVR4L+EFcT7vXVVVG1PorDrzPILFhKzWjpQ11xMJR
	 E50vHjE3mdUyygXpKkq0NhG8CLvaiNlKGLdNMwQqgD8hAxdLtAAc9RecbvROVGOmp2Wvu
	 ydupBIuvpph9WRA0lsdSiPXCnGc7sKVmbWzfpCKDF2EWrEwcrsw+OkK9dJ+xLS3BKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JssLP1X7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14430606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14430606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JssLP1X7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7020595e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835285; x=1797440085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
        b=JssLP1X7MSrioByib+gebDKQiEtOij7sPDMbG3V3AQ09jIotM8ttpDSbM3vAsjxBn3
         A9tY2hr6Wo9q1BKuZFiBMlGtfijQkCw8rdGy+vn9b2KBHDuT3E7FS6q1Ey+7AKVnaH4o
         j7hT+qk1gCJdOXBrRFJVyZjHl112Rwh5rO8qe97GyVyKon/9suZrH/mZPzhmhs7uWKd7
         xAAF3hHDM+3E49OHgl6cNWZqou5cMYwdSx0S2rY/qzEBPTMSKT+cL7V1fM2uz6KEOxY7
         oa8yAYTOMUR5BuL6eLwtvtoy60LRRxaLH8hPkrmu3dh/UpMAlvVkUw1KQGrgaD9sN9bD
         HGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835285; x=1797440085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENyUt0WI+RPfIejGNcjO1Jxi7MLIrS/5GgbJLiWAbg=;
        b=oBFXxa6wQ1DMg7qeTE9vEQkb1u5RmvrR2hWCANxHUSqf+Lrw9kXY1owG+ziY7HEm57
         HeZg65y7UiLYWG/NDbpYrvoR1l0T92w9nMsfJrP8P0+Up9Lvrks3tHJS36TJH3GccEEh
         3EuiA4BrwpKfxVglNM9mmEu2idxgCZsSUos2ZQmzm4yH+7JypjECmmdbZRVLiK5EOHf4
         2WrrEJPTA0daY2Acd6nEBgavcAnzeDzlRGchsdGh61jkY5hBSfPWCMg4a/3yd3P0cnQp
         9oPxy83LnYfFyQyQCeePbu8PFecdzJEOf5MQ0+r0N5xs5lMj5suAW7481nJXlzbos4I2
         XE8g==
X-Forwarded-Encrypted: i=1; AL+hErG82WSfEIwL06SLm2gLQd+ivsRZPR+6R3Dc3GrSNNnrnbBjV+saRYMpGiQSdVlWZidqf2XlRtNsD4UeiIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uwBDVuQmegLqoQ4tPJc8jAti2QVhR/RXUSfbsYJORotxmEMZ0
	YbAZqMr9bZTgatBA59FGfVP6CkFN/N1EHyZaDRllCBMM9TWXd1budQw+b23EXLdrjNM=
X-Gm-Gg: AZFdTZfcuAnQYZfw7o7IBCghoOfw6bbfrIPcKqFsHcfoLyJs2wmgvysGIGrTHMeWEPR
	VDx+hl6zvWDUxaydzmkLcYwUCPeB0DnqVSxdQMCzKbBF7SCFuTjwB7GeqTCVtfTFNGDmun2GSvw
	WTmSwDICIi+GcgrsHQwVTDWSFI84u38xh0s6/tVWy0pIBBZx9eSseHBF8LZKdwW4pA6jq4U8ieE
	6Mk6/oaKQ4JaKqj72P2Zcw5OPLpLLprZgv2Cn6WL+EBSzDdmA44EOLMV678d7v7XQOVZP6M1MDj
	bKybJl25odNv0vEYpI+X7245Q3HePCpNm9PujF6N3NXoOvUv2tnGJp7qqcj5bFypKxWWb/r6iG6
	bWVNXg/Kq9WfNkZC3y67BJziQ3G7m3YLk+CQbd4E1klZRS+wPVNAzzDoUlKKfq8oG7DzI97ucih
	It24c3AsJBlD7nj/5EiT5AjsrAlkpYop5PgQaThgZCleeOJfZGJ+/K5XLCBy8k3HswVdfBxbjLs
	d4WngKHsjjqp9166qWv0cfwHp3vYlNBOrVDfETRbLlTNpVzlgYreYx2vSGf7Ip7hEBu9sg06kI1
	Wwo+SIqltNmYjXMEN33NI1nDAIVKUF+aeyjj/db36u/vOgUUQy27lxc/dWuwgbP6uvak
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr64450035e9.30.1796835285431;
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 0/2] crypto: engine - two fixes for engines without retry support
Date: Wed,  9 Dec 2026 17:54:45 +0100
Message-ID: <20261209165444.627291-4-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

While measuring what crypto_engine costs per request on an Amlogic
S905X (amlogic-gxl, an engine without retry support), I hit one bug
and one wasted wakeup. Each fix was reproduced before and checked
after.

Patch 1: when do_one_request() fails, the request is completed without
being finalized, so cur_req keeps pointing at it and the engine never
starts another request. With a test build of amlogic-gxl that fails
one do_one_request() in five, 10 requests out of 20 never completed;
with the fix all 20 do, 4 with -EIO. It also completes the request
with BH enabled. Cc stable.

Patch 2: every finalize wakes the pump only for it to find the queue
empty and go idle. Going idle in finalize, after the completion, saves
about a quarter of the CPU per request on a variant of amlogic-gxl
that finalizes from BH work, at the same latency.

Both were also run under QEMU/KVM with a test build of crypto_engine
that drives virtio-crypto without retry support: self-tests, a check
of every ciphertext, 8192 requests queued at once, and engine stop on
module removal all pass.

After patch 2, the "Only do teardown in the thread" comment in
crypto_pump_requests() is no longer true. Its branch was already dead,
since the only caller passes in_kthread == true. I can remove the
parameter and the branch in a follow-up cleanup.

Chenghai Huang's series [1] fixes the retry pump loop, which can leave
busy set on retry engines, and moves HPRE and ZIP to crypto_engine.
The two series apply in either order and give the same crypto_engine.c.
Patch 1 here also kicks the pump after a failed do_one_request(), one
of the cases their patch 1 describes; their fix is still needed for
the retry side. I had a fix of my own for that side and dropped it,
since theirs covers it.

Based on cryptodev-2.6 master, applies as is on its current head.

[1] https://lore.kernel.org/r/20261208141644.433987-1-huangchenghai2@huawei.com

Jean-Michel Hautbois (2):
  crypto: engine - finalize a request that do_one_request() failed
  crypto: engine - do not wake the pump only to go idle

 crypto/crypto_engine.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)


base-commit: 99f506c86bf8b6909564fff64eeaa64dec5996b9
-- 
2.47.3

