Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648279;
	b=dujKw+FAqH4r/NTz4qKkc2pwtMuirhW0SH/gqFXw56SYeslpwXCkUeWpmePiGfWqNwkf
	 OLWN0H9pQG2ObyGV8FLEgX7ceNeKpG79yK2gwy7RDK7L9DOkgmvr4Xz4VQ8oF4ntbfdJb
	 5sHx+TJQMO2Y7267zxGC/A2MGrat3c9Z1cfs+gHEYKy9WZCVZukA9DYWCtlmbfZj01//6
	 sbmn+45j6/xoF6umGxXUzhvMa4Wh8tkzvK6Bpvfg1UCDpAJEMxAutyu0x1pidO6adh7nj
	 ALHDP4x26aI+1Nb10hxsTA4iUbr2xubmU3FHm5NNr4XiPgMx8QsWmsyp0/b7vllX0jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
	b=MDcsSo+TtVMzhW0eMprnLsYweaweDvGn+eRPH7eo3mdpohi+Fx9qK/26eAbfwxsRcJ0B
	 UsqYWT4UNrDMl5bL+1PodfqOrbTksOduF1KKavCDoAWSdoXoLZ6EL6eVS3+S0SpNKLQrn
	 8oMj6U/1R77KrU51rEgiiFmQxstve+H5M4IFb8hZwwqOwwrmg+MplsBFBP9o1kJaW1xJM
	 L+5wGJkFTVH70NwbPwvvoDtZv/Va0sF+mADEnhuZ5j+yRsnBwM3+zDMMVe7ZgPudbGYy/
	 i5Cw4myYLmy/gVIP5imiKvXoon/XFBWN1oyzAnJQEsCR11TvXvSg3LNGDF7QW/I03cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09121606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09121606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so6153564a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648278; x=1799253078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=aRA9QJ9AB9kkdljtle2om7yh/238RX3RtONKs0XA/1lrGlwcL+S0FcYs6neu7oZNjk
         V0o/VxCGlVurNtJOFumSLf07+usLLtI6jJZ3kYCqZwf9NSW5S4q2gxFJKTp5u6PSwWy3
         U9+esBkbR5eErZcXNDBoZNDCkSMh7DLAX8EWmOpkQmrJ8CDEh/O3+w4lupyCGGyM13/a
         0AnAbWUY9zKDT4xPohiqhyNBEbl8TQGPj8Bo5D6THwb9brZdiWmq5/hHIURSfH1EPLPg
         Y6kAOEJvaBpsQ0nWFn+VurImK1oXLR/VEgS4s7ZHunMtbYrtNKxqKUqcZdoLvqU8Lcfd
         RgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648278; x=1799253078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=vTBBaGk9mNrqhKkbFIArmS4/KEJIc+WCLNbDs3vp6Oj1jkRX1fXjE9OJxgeu1+pQlj
         B7p+NpjAwa1mbB6zCwmBihhiR91gaEDRUuFgZ0khWSNIXMajCQrnAVSREAcJFMnZQt8V
         MRiiv/OsUFOrFHEjdsqboiBulVJhP9udNvuhh/Ploozm0+CUvR1eTcsGRa2zAdrcwGJ1
         4GCeZwJz6hYCYwXBdZpUcozSHCGv1qViLilYk3fgQezPRNygDmi7Uyc75CC3/6v1zpPl
         0p+LymefNLGgD0HdcBaHGQtQawA7Jt/NDsQOxYT/NWXaTSz2HsbxAKcD7U0Qj3MbDQtZ
         9Ksg==
X-Forwarded-Encrypted: i=1; AL+hErGibVZWDj2tXRFlDStZgkHFg545wi4ppWC1uZJTRRxhrcrAb+bs22IcpOGunmjnjCVQSyOF2DmQPGDUKHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUvWOOLw5wi8xI2U+w3kyXdovx/v55/EI0oLQWbtsXmEdg7mm+
	lSdY9VUFM5Lev13lhEx0aQhrr/jh+rxFi4DWLcIfs8vablszVFUxlOEN
X-Gm-Gg: AZFdTZeBxe8Y7polIs0DfH56HuJZ9HaGR9nQL3RXfSKUOHeK9KdWe6dkuisqxYDEd7E
	zC9e9CHXWbyukZTqT0glCu6S+9QST2Cpq77mic9BZVn8Q+pfHFNbcpoHYz4nUq/qO9WmSMSJ8Gw
	mklS6f8CqTPfVJfS4dywahEMU2z9Z2JrzXbU/PEhNyAn6SwBR8K47CI128rvJNfhdZl7Xrav5Gv
	9VVSlfD/QF3Ue4mUixpeu8FAImreaIP2F/YviWr83TXcPVKtdLCT6U1zuSbjB+rMPgEg2pvRjsw
	ow7+2kyo/lWf46loGDAekKaqQPLRLNCjtkbQDeNnpZkUMUyOSLIhsz0L56ytN4siM4rBlGgwt7H
	65h3AopB8TMJMGjNRMrytA9N0UlkG9IdT+A+HMC3uQbqPhxUQIMNgQEabLQKx9TGea9GwI+Qhdo
	j1DhkTaZDp6ecM/r1Wxhz4smdJY01madXOFGyiqy7a+Yi6c11eUfvoMbEgrRz6KgJrmWKsiTak3
	F0iqasnyeor9Dx1gRUmDKUYRTcOCmNvTjp2I0y3dVT1DjMM2SGx1GQZEWxnHqxPBKioglJAWXOk
	Idrrv4ahCtPcS/N77V9UaXVYBYI4I8ziElQut/9bHIGMNcnpdrJEA1hNPY2ELXxESuxSZCYBZrU
	sOmBJLI4zzE6f6wtZ/K35zhIoKIGrkMMX1IF6PeqYZXDz+ASmt31mzeHQbGSIsn6ETP0KXQbC3k
	7mieA=
X-Received: by 2002:a05:6a20:2586:b0:42e:1cc0:452b with SMTP id adf61e73a8af0-430dd41b2c3mr25147857637.33.1798648278094;
        Wed, 30 Dec 2026 08:31:18 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:17 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 23:31:00 +0700
Message-ID: <20261230163102.1899-1-ihopenre@gmail.com>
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

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
stops /proc/keys, which searches once per key, from holding
key_serial_lock during the searches.

Tested in a VM on top of ec4bfec84a86, also with KASAN, PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key and refusing a cycle work as before.
/proc/keys gives the same output for different read sizes and for pread(),
and was read while other tasks created, revoked and invalidated keys.
Unregistering a key type during a read was only checked by reading the
code.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v2 -> v3:
 - Patch 1: no change.
 - Patch 2: rewritten. Drop key_serial_lock during the searches instead of
   sharing one limit between them. The shared limit could hide possessed
   keys and made the output depend on the read size and on the keys of
   other users.
 - Patch 2: corrected the Fixes tag.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v2: https://lore.kernel.org/20261230131743.1916-1-ihopenre@gmail.com
v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: do not hold key_serial_lock while listing /proc/keys

 security/keys/internal.h     |  2 +
 security/keys/keyring.c      | 15 +++++++
 security/keys/proc.c         | 77 ++++++++++++++----------------------
 security/keys/process_keys.c |  6 +++
 4 files changed, 53 insertions(+), 47 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

