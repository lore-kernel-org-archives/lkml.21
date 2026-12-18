Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571851;
	b=d4g0ebgcYsDsCVWjakqFfWdVKbgbiA91MFCac1o2wBE2cmqdNsz9i33vjAOPVRM7t0Xa
	 EvYTub7WlAE7Q1aIPo0p7VWKWVjy+Xd9uyV5PrM7TT7R1lB1KlkUaCFShdNm/VG58Rxfo
	 CGxfh0T/s0OqTqXvJyGE0wMnjaYB4ISsygABtyJj2HRrQoBXNiAg/1egQb9pnoB7hJwRq
	 szq9Z7vnLtTKy3od/JP73CKacdnXEpf94MA2ynPwdoE7/aMA6nCz0ykNAujoEhisyLsYL
	 r1G+2SwRW0r/aioTAi+9CqrxDsYa7T83wCACawuUXkLRDM3Mtr3kpYUO5UcJNj+VdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
	b=s6j4Tvh5hg+3zw1CZh4q/ULBv6hd1PDY5v7wFHKV+rsfT/5hEIrMbNs9RS96ipMDvkc3
	 i/PpnRva6J5EQJOWcHV/r4MmX33vziRQmK6Sf6AfzyW2orImUhDF3Z8S9pbWZyGfqJPdI
	 n+iQMc0SL5q01cx0N5bxitWe4NNewk6UpGkj5g6y+Yb8wHQnI1yA3zquQHlMCAHSuE6kJ
	 g3kMcx0FotI0H4/laSEv2wDwfffJx6duIp2p4CdhIWYcr3R8cUP9zjAbUBCyxlLWlXMP2
	 X9dw/AuqlnbBfdbhSrpM/Yht1aeFxzFXH2K1Ey5yqktpUHGCNaw5ZiIyO6ppb4vJivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SgZjFcnp;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7114F606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7114F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SgZjFcnp
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94f7bb4890dso135242185a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797571850; x=1798176650; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
        b=SgZjFcnp4A051vC5m8tHJ2VbeIz0p+uJSEo7+zfBnzSAkLeZ4w8TlTwsocLqL8cfSj
         uNdmUAUrXMRSRhq3UOXKrNbzw7dwsvinxL0tcaWdTGVnKTuit8t9rJfKkNZG8pmCAdTT
         21F5fAMok0uWD9FYn7qSnJgtcLcJT+f3APLsVn8svvELh5KnuSOHstRB0j9JlmvvGy8Y
         loyqyZouE4pHoiSxcks5oUgQh6qm4+5s6P6bC7nIe7SQuGzVV60ySv+IJCbrskB+41T1
         YC/O6VaGvtXBt5PPSdKL+ZCuzNZg/Ljpf6hwKJfsiMdduptVQzluhjKGyUU2OC4/hz39
         BWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571850; x=1798176650;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
        b=tPMj4sOyAVHMZkzSS6+/oCSbZkYFeNbOd40T5uCsEoCcqCJYIeWCU1oneXL2NmsPH8
         vdOaFkZYMITwkvZekXU6DdnSgA7k8c6nkbQlBOmk8DlOTECubQzb+8k2YkgbYl5mToDA
         BuFnP7oqPweCBgEdKjQLuVKq1B5vzidU/uZpWPYpYd3n3Vf1tqBLZ2Rmjn3SNguYPL2n
         VZAnF5C7hI8Q3rTdS2kwJOUPbVAs0zVHh3Rl4iDVJusXB7QmeIfmr2b16jadh5eMIEEJ
         /Izq9jG/NVK+112sTyyrTQfQzEpeYVDZpLbNtW0IEnwzv5cBc3H6zBdoyQigamRpDe1D
         76zg==
X-Forwarded-Encrypted: i=1; AL+hErGimElsH6US+9SHq3hlp4tmHfEZeSXQ8qs6SONxhkDD6InFP7vppEW769g+XLmZWARST84xaem0G9V5pbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGis1mdjJIqjABIXKaK154jTp5Rc1lX4z1Co1hwTUrdzhefjwA4
	KO15K5Ogz695P74m/A15wCweLQGHc0Um0eS7y4dijhqwO+sfrd1gIXx3vq9fQh19k76pSHYaOtH
	4zgx8uA==
X-Gm-Gg: AZFdTZcHIXRWfAiEsNAVOV7SI49zPlKnbV+ylanQGDS1pmnN8EXZPAC9K5NdBzmNsQn
	xjBS3mR/6ZoPxHK4UMef3xAsIZQnKOEyhvzDqM2EOzilWIt3eCSZFxylwO/dNYGKvAb5Yv3OCI+
	Q2LU6OzUUAWf2dp3TGyEAcFuB2KcDk8haGamNduzjP7UjeiLcXsoa7EjAu/1fJmHrwGDqZyxKfE
	0Ab3wZlThSpBYq70dknV6yBrmcsmCxVIVXhqFFZYfCLqZZU6tzx8nIOIVR6YE7ne4XEyMZenhaY
	ESvcqHQtc23pHmFrQGrRrn8M3QFTSB/W56VoFuLSbxuem438SXJqR9JODh0DLHO7iinOJyRJdnR
	oPKSLT21//v77hTc8uzONRDNanOWyDLu4ejgZCsnY11ti7KtL4oTPMyee1Q2YpFUPzPYWShvXCM
	sqeyUfu1S0QdVDU4uP86eHsBxpsgFbOJZXB1thxqCf5ZajD8LBhziKEEOmEpuJXnfLX2gSWpmbs
	5BMWEP+TSZ9eZNJMbdOvUUTEUgZmv+W8R8Pxk/XPyOMUUaoSLmRUluEbsJzloNdLUfbNaJMiBwa
	wUEj5WmPiiMEwSC9560nmFG9PIwo2bYw3Tj7T0bQ2Gh44EdWNqRxIvgbi+sxwCeVoFuRgUJrvUM
	gxUC4aVAbKV7VYbN1dp07nWCVTbO3lA3qsHs+06xf++vuL3Muk9FVvfRrcvLuiH+AFiTV4U56pZ
	Frb+HVr/JtLPs=
X-Received: by 2002:a05:620a:c44:b0:94d:3f5a:f95 with SMTP id af79cd13be357-94f12ba03b1mr771788985a.53.1797571850320;
        Thu, 17 Dec 2026 21:30:50 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm576469385a.2.2026.12.17.21.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:30:48 -0800 (PST)
Date: Fri, 18 Dec 2026 00:30:48 -0500
Message-ID: <6952721a2cfdebaaf667caab7f19dc82@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: audit@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] audit/audit-pr-20261217
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

Six audit patches for the Linux v7.5 merge window:

- Retain file paths for descriptor PATH records

The fchown() syscall and other audit_file() callers did not record the
pathname even though file->f_path was available.  Fix this by taking a
refrence to the pathname when it is passed into the audit code, dropping
it once the pathname has been logged into the audit record.

- Compact the audit_names and audit_context structures

Reorder fields in the audit_names and audit_context structs, and change
the file capabilities version from an integer to a s16 to reduce alignment
padding.  This shrinks audit_context from 928 to 880 bytes on x86_64 with
SELinux enabled, keeping it within the 1kb kmalloc class.  Even after
adding struct path to audit_names (see above), the audit_context struct
still fits into the 1kb class.

- Add missing syscalls to the audit signal syscall class

Include pidfd_send_signal(), rt_sigqueueinfo(), and rt_tgsigqueueinfo()
in the syscall signal class so target process information is properly logged
for audit rules matching on the signal syscall class.

- Use rcu_access_pointer() to for fsnotice NULL pointer checks

Use rcu_access_pointer() to silence a KCSAN error when checking an inode's
i_fsnotify_marks field in handle_one() and handle_path().

- Annotate the lockless read of the audit control lock owner

Use READ_ONCE() and WRITE_ONCE() to quite KCSAN warnings when accessing
the audit control lock owner information.

Paul

--
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/audit.git
    tags/audit-pr-20261217

for you to fetch changes up to ab8541ae9f34ad9254bad4cc9b7d611efe550e60:

  audit: use rcu_access_pointer() to test inode->i_fsnotify_marks
    (2026-12-08 22:08:48 -0500)

----------------------------------------------------------------
audit/stable-7.5 PR 20261217
----------------------------------------------------------------

Babanpreet Singh (1):
      audit: annotate the lockless read of the audit control lock owner

Christian Göttsche (3):
      audit: compact name entries and context fields
      audit: return the collected entry from __audit_inode()
      audit: retain file paths for descriptor PATH records

Jeffrey Bencteux (1):
      audit: add missing syscalls to signal class

Jiayi Zhang (1):
      audit: use rcu_access_pointer() to test inode->i_fsnotify_marks

 include/asm-generic/audit_signal.h |    3 ++
 include/linux/audit.h              |    6 +++--
 kernel/audit.c                     |    6 ++---
 kernel/audit.h                     |   16 ++++++-------
 kernel/auditsc.c                   |   34 +++++++++++++++++++++--------
 5 files changed, 43 insertions(+), 22 deletions(-)

--
paul-moore.com
