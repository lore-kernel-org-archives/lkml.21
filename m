Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456074;
	b=NUV1C/My+TSfokiCdyv5Hw7wQ5oK9BkBkU8rqG/RwyR5QCjHBhgNsIxNlGICVw9eltc7
	 vOBJz5r5vK7Og5ny4aBQayyhq/A8R7FFhGw/CxZFVUJUJGBsgSgiX7VqUe9OEr8GCMUBo
	 pt0GYHSImwbFJXlb+YM87PQno5bm6+siBvkxCR/r3PzS8yftf2uejRlVdPOJ7i2/IrCKh
	 lhWxqbK1b1r6dWE6v0Q7XOVGdCExnDyB5OaZtd8k4R1jkUfkmut1aGfEY1U53vOuHMudS
	 P6KwxLrkxUV4//gfiV97A0v7QHpQQkhGFZ77zxbQdzf7rdsRAlypTbe8AtwbulFRiIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
	b=HenlN0CJT/SSyPMPyBCtfYuyYgxlIZub6uPmJRU5hMPfv/GsAsxf8uw9r4p7fYsjKGcn
	 FNKApnWF47eSbjbWlXQVnU3aDTJ1edDrWM5segWvvSV9bzKyj5nnGi1pYw6grSvkfftDe
	 y4v0Qta2GiZQBl/f2gpaIyLt7Zc9TQefT5wjrIwFmfAU/kLrhfgN76Jyaf/8PpWILm7uu
	 e3TmPH2+8rx6nO2C8XobYkz47tYsboAAc/ocFPKafHZ3VmC0QlSr0hDmgbJGC3NbOSXLM
	 2UiOrmT+vpGgUPwFYbP+Bf4OHqIICzN4wFoXAOC/WaccqSQKNHLofEo5h4O+o9IuMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZzTc0Kx;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29073606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29073606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZzTc0Kx
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so993610a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456073; x=1797060873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
        b=CZzTc0Kxy4vwtNet6wPeTaRiV/i4vLeKweDLcTpAMAZwqbOcRePIC5RBSMJbuf+KqF
         MIg0/naXK80pJxR0KufYdeU8JrTYjqYTTGMgdAH6iXJtm/vIQfpQH+4BB1JIS547Thg1
         EpFBbkSx1fISZMMvQmbbbArVZAxPdMQzwbMIaZTJxYwksVd6/VEfL/F8/Ufp79PKz5si
         5THlpALnL1t358CaptozEWfdPgaJZZRuUnzLykH6XBzvZsRo7ZMs/3eD9D4gYGzccqTF
         aSZLu+DQsmr7duLt+oa7+gWs3Y9UPbgnCaO+yZsHW9Gvka9hvBExR8nc+T2O08sp5gli
         4uqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456073; x=1797060873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJAB43ZWcTbB9vWVncZhGYwCOH89ngrDLH0x9alDytI=;
        b=cnqDNKVeqwGfYEhSSL6P8HZzcel2fQwfQ8DLME1wZ3md95mu8JNZWefyXdob2ztkHl
         +Hp+vYkFZ+sOECkfAKTPqfV1KwFxQgksStlwSx+uXGT9m+i9i3acg2Rvg17w7Qq+W0ml
         3WPby83pXrWyokvMmS5YPJjjVaXsqIW8AlOtlf71rvePSj4R6rW9ZqPCiQfDSS/OXCvd
         ceeLqRv1sv72kqKog9XN9Vz8Ih9Y1YZ8pXhvxvgbnRFMyLZgFJW7Dg8uZY1vu+qWBt40
         hKFG9BBCG2i+sJ6eZplQNZH372BkczMIIF6NlrRW3AqjNizW4rSAkWgv16Vtakx3IU6y
         GvUg==
X-Forwarded-Encrypted: i=1; AL+hErGlGNSgaQKXu5C+3Ly4A25V4uzevfMivBjRQeCBZ3NFmKDzn+rADBOcak3Q0hpSnznIqjNDzPo8/GeY4hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKMiixrCPn58IBJnmgetTFBLpNGWj6/V739uUByqCQbbv7jJ84
	LgkyXwBbNFpVkPsJX63UEKmhJPzzXNoO1dxsuAsZEcMcDqa41f3mxkz4
X-Gm-Gg: AZFdTZfRdUCTQbKJXMdi6FMY6CYbY7cIebbLSjzfm0iMlHVPCkNyi4hs2S4z3T7j+Tv
	TCvIbnvc75+6ZNOasReR8JMhWnjZom46qVJaSwmZYUBEKMfBH7u+qo+E5KVk24+15YEIf4FDIBy
	Nz4WQNh5Vc/GTjvzqRW4cwyt8nME2qVE3it89KPk6oGry9ps+/k3sstgxFje7SCENFfeA9sxLC6
	xHkX36Oi64vI+CbhjtqXQqcnydBsOrcxL4TFXRSkMbJ/G2+XDI5DORk6DjE+Rlwx/zsPYWUO5DA
	NkhjvvtqxPUkNLVD4X8KXsW3r1TsKKQYDVbwG8SkDAovTEBZDkXO5dNfzo3w1A4pjwXGuFCyP+S
	LoL4OnGfBPyC1D2MULdH0FZD1oaZG8jrGBtMh656fjtoP9GTEPQoEkx8SxiYb5TGgXY4kLZPKXU
	+iHpbROtJ4hlaCmhcs/o0YMPbBpazlt7DfXOD6Fgg5fppxCC+HoZlW4TvnILRDJ5zsKdx8w7fEd
	GhlpxswFxSuE3xCthf/uzctg35w0dKUWJyM+8Lh5hFYNzZAyolEsAQKoxWHo5w6C5l4qKtx1daE
	2Nso3A==
X-Received: by 2002:a17:90b:5843:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b5e06f13ecmr3965286a91.63.1796456073426;
        Fri, 04 Dec 2026 23:34:33 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:32 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: vinicius.gomes@intel.com,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	victor@mojatatu.com,
	mhm.dawod@gmail.com,
	esalomatkina@ispras.ru,
	andriy.shevchenko@linux.intel.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 0/2] net/sched: cbs: fix 32-bit rate conversions and slope tearing
Date: Sat,  5 Dec 2026 15:33:02 +0800
Message-ID: <20261205073304.86227-1-163wangjack@gmail.com>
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

This series fixes two 32-bit issues in sch_cbs:

1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
   arithmetic to restore software CBS shaping on ILP32 kernels.
2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
   64-bit tearing on 32-bit kernels.

The separate 32-bit overflow in len * NSEC_PER_SEC in cbs_dequeue_soft()
is being addressed independently by Mohamed Dawod, and the pre-existing
watchdog busy-loop and timediff_to_credits() overflow will be handled in
a separate follow-up patch.

v5:
- Restore the problem description and user-visible regression details
  in patch 1, and scope its title to BYTES_PER_KBIT conversions.
- Split the atomic64_t conversion into patch 2 with its own Fixes: tag.

v4: https://lore.kernel.org/netdev/20261201085406.228-1-163wangjack@gmail.com/
- Drop the partial idleslope < 0 check (watchdog busy-loop will be
  fixed separately).
- Cast BYTES_PER_KBIT to s64 for signed 64-bit math on ILP32 and LP64.
- Convert idleslope/sendslope to atomic64_t to prevent 32-bit tearing.
- Update Fixes: tags, remove the blank line in the tag block, and drop
  v1 Acked-by due to the atomic64_t change.

v3: https://lore.kernel.org/netdev/20260813060256.28748-1-163wangjack@gmail.com/
- Reject only negative idleslope (keep 0 for tdc test 1820).
- Defer timediff_to_credits() overflow to a separate follow-up.

v2: https://lore.kernel.org/netdev/20260812080204.32373-1-163wangjack@gmail.com/
- Reject non-positive idleslope values.

v1: https://lore.kernel.org/netdev/20260806155253.50252-1-163wangjack@gmail.com/

Jack Wang (2):
  net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
  net/sched: cbs: use atomic64_t for idleslope and sendslope

 net/sched/sch_cbs.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)


base-commit: 7b53449540502cb21b32bca62a6258e22cd97bbe
-- 
2.53.0

