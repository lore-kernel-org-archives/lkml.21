Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818394;
	b=p8XqD7Am+fr3PorjKx2sb9wvx/1IIEfBrwhsTf+Ba16sp3w2mELPaI49fWQAg92Q7dd1
	 HvocAg65ZGVMYu96LLOPUhNimdJ3ZxMmSI0FbjPXrt4QXIgZIjrwxfGNxjytrXHmkMzF1
	 h/+W2j+rOFnMJgS88MPKVFDbcyt8OBI9yP72fIYjqOCqFIFnWduzJ3SP3yxihMuEx+MKB
	 jklCFdZ7Dvlpyq5YSbv+PHKPh1qTQwb+AIMB1O7tHG1xyd2btMv4uw7TWXoISmF8nbGi8
	 ahJSg7+4LGlDRQQ8POOZ7tBs/MaaTzAJqJxPeISk0eMolj76KdUeX8E7g0w3JcPyMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Otv3w50GTp01g2cXtd2R53V6o08j6fuIyq+Foj1/u/g=;
	b=StzYcG2encUZCxGgkBtEoK6FtxqKjTCMGOy2/pQxx5H19PDM55kY2NIOpguiyKNd1Hh3
	 v1bzk8VDjnf61SBdVwGMXk6WAVAye6Tlhs1Lx5qDQXczC5caBhMiK5EM2zMR1rN8Q9SI7
	 aGm9E8JjDD1oM82mJE+obS+S6VXmX7OrRBDhTkPOxc6UUR61CPwi8EcyhNwGzf5XTqTpA
	 TvPp5yc3WDXw8GaeyghSheandotNVx1hoDoGKRqNWPwg+GabAKsdMREY6AF0hyugfjzlx
	 PkGrKp3JnOQNtsJbqjCDe/iqFNPL2874n5HHbOP0NVcX2nPPiepzlWvjQn8cbKgFVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH47i+8d;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C04B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C04B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH47i+8d
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc751eddf25so520883a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818394; x=1797423194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Otv3w50GTp01g2cXtd2R53V6o08j6fuIyq+Foj1/u/g=;
        b=hH47i+8d/6G9M9+Omuo+5VBFmHcDzjPXSWeGJCMfJxh2zYh4Qp+KPXvN7xgi72RLSU
         fZtKQv9zgSH9thgeiA6BLhlPsZDp8V0So64RRGNSvnEt2t+HSfhmqhZaI0JjBVbtAZSl
         uCMJwbVkfD3JhvOkkMzbweMzgsJLk46cx9BvO39o+vG/Bvvn4HReIulVHODrTHnr5Pxi
         B6H/ws+XrdQUqK4m+gNBmynW5xBCNJvEzoxUeoSGq/s6fa5NbnkcpKP+IbXxfoUbc9gI
         Vng2VgDTq9k2ue7ozziIOUmzzJrRatllirn3ceGG8FcNjl+kQdJXdEh+f4EmV74U0Roh
         GPdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818394; x=1797423194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Otv3w50GTp01g2cXtd2R53V6o08j6fuIyq+Foj1/u/g=;
        b=H3ktwZF1TfN97/4hIE2iqO9SBUsi8gUFAviqDVKDtK4e35d7n404ntX6+9NilNSXi+
         T89sL7LLCSlIhyxfatu6AhpJByVaI/VdwhPqIeAr+2bK7Gu29WfUdTE9E4McpFJdyjwE
         6lyPmPoN0JLYtuslD3Ss8l0DmZxHBEPDCz0k6fEcfiMOJXCuZlOkd4lhqhY6tTNdrBWr
         oSMRpz26J3hQogZkkZj6mhBD0rgXfF4DEZQTvSZxLcqgIaHD4wshMRNAwgqyScK9TCKH
         hu5/e/x8QXRj9sdt9hyzyOZBua92zcjcSM0WW2Xep7/5tKIwQbsUP4BHzQcrWRmsDF4w
         6UzA==
X-Forwarded-Encrypted: i=1; AL+hErHKA1l1vM8P70ykZVquyE6SXZJgHdlL1acPi9KQd1RK7fRALTOdqRN0+tTj5sD94FX9d4FU2eOHCaruJVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ5KXFd8lQNZ5ZEhRXkjjBDDPVDr8BjsSw5iwTGm6hi18f9eDr
	HNpp/PqFBpCpB+I5ZD2EcW69eHw0JQ4CVzuwdAlvjwUZjUqgI4drD8Ak
X-Gm-Gg: AZFdTZfnBnHHXR6vNcFrrj0guDGzg7Deh6nLnLSM2P3UEMS3M2TxhXQ8J/br8L7ICUU
	ejWOEv2FJ7cpmAsuLAWgzAPz23gDh3bVbtNRUz++fwmcmHKXiSEXO9/BnDTZ4Ka6whzr9V6iq9b
	3hfb0kCHykte8Va9CjEl6AXwT/FGE8Ctyf0Xp6bHg9DhwGsEnBifmpv832HzbeaVIt5FR7wXwRR
	nrneVLO1rkfmgOnmEdDHU1zttTfgotCDhWNvFDVsi7vVMsKuwSjJtc56ZUEIvoymTsMxT9z7EjK
	/iduTHgRWn920GqDHgjNRLUbowj6sv9LIWdI1rxD6KxX0TzIFDQLw0jID7rbi9rS76mIVvxZv84
	/v+Mitspw3uMzcTPDAtXDDCuitiCXFeJLo8SAUyQmrKzGbamkbxF/DAwJUMNlH9K4dQojpTnb80
	N+EJX6dQAGLwC2Vbw3K8zM4nqzR0Gxz4GAvq6dDCK5dslyuE4ayK+0qHyBrhqt8xBZaaLus5Ikh
	jFcGbar1fYPCRv+TyGs5+8DxVktUM95AtQFozUubIIo02RAn09pteLDLcbB9N7QRe1PPjkQS/fV
	jFTbz7hvNnB1vzXYy63bIGvaV9tXHL5betJZR66KAtuvfLgUa85s1+hS6LZ6
X-Received: by 2002:a17:90b:3890:b0:3a5:147a:3b63 with SMTP id 98e67ed59e1d1-3b86f17bb1cmr2849000a91.8.1796818393693;
        Wed, 09 Dec 2026 04:13:13 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm1646249b3a.33.2026.12.09.04.13.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:13:13 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Elena Salomatkina <esalomatkina@ispras.ru>,
	Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Victor Nogueira <victor@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions and slope tearing
Date: Wed,  9 Dec 2026 20:12:59 +0800
Message-ID: <20261209121301.66308-1-163wangjack@gmail.com>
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

This series fixes two 32-bit issues in sch_cbs, found by manual code
inspection:

1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
   arithmetic to restore software CBS shaping on ILP32 kernels.
2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
   64-bit tearing between cbs_change() and cbs_dequeue_soft() on
   32-bit SMP kernels.

The separate 32-bit overflow in len * NSEC_PER_SEC in cbs_dequeue_soft()
is being addressed independently by Mohamed Dawod, and the pre-existing
watchdog busy-loop and timediff_to_credits() overflow will be handled in
a separate follow-up patch.

Testing (ARCH=i386 SMP under qemu-system-i386 -smp 2):
- Static: objdump -d -r net/sched/sch_cbs.o confirms 64-bit accesses
  in cbs_dequeue_soft(), cbs_dump(), and cbs_change() change from
  split 32-bit mov instructions to atomic64_read_cx8 / atomic64_set_cx8.
- Dynamic: tested concurrent cbs_change() (rtnl_lock) and TX dequeue
  in cbs_dequeue_soft() (qdisc_lock) on dummy0 while changing sendslope
  between 0 and -1. Before patch 2 (with an injected delay between the
  two 32-bit stores), cbs_dequeue_soft() observed torn reads:
  -4294967296 (0xffffffff00000000) and 4294967171 (0x00000000ffffff83).
  After patch 2, no torn reads occurred.

v6:
- Patch 1: drop redundant (s64) casts on BYTES_PER_KBIT in
  cbs_set_port_rate() and cbs_dump(), and cast qopt->idleslope and
  qopt->sendslope instead in cbs_change() (Andy Shevchenko).
- Patch 2: combine the credits addition with timediff_to_credits() in
  cbs_dequeue_soft() (Andy Shevchenko).
- Patch 2: identify cbs_dequeue_soft() as the racing reader since
  cbs_dump() is serialized under rtnl_lock(), and update Fixes: to
  585d763af09c (Sashiko AI).
- Add discovery method and 32-bit SMP verification details
  (netdev-bot+sinfo, David Laight).

v5: https://lore.kernel.org/netdev/20261205073304.86227-1-163wangjack@gmail.com/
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

 net/sched/sch_cbs.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)


base-commit: 3ce88c9ab2caa47497304451bcb34a00db43cb3b
-- 
2.53.0

