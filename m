Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997409;
	b=hVYf+KkDHUsnLXQ106ySqgu+nL7SyWBxyDmJhwXETdkLslnMhVws833UuNdp95bLQDGR
	 i3s9+HmP6RAc6IiZDhjJ+21R/HGYYspcL8Dh3ePi9FR8R3R+j9M8dX5UwEDo/0pNx/RO4
	 Rpyj7FdDA6ub3DxTQmid6hqjhRNw8gAY62Ioim8Px/GcjZGsOP7ty+WVU3mSofHS+aLp5
	 MVB7qWSIP9h6CAFRapZL3segCwvuZvUE5yggC4IIGrRgSnx0M+WEvuAelMGCcAuY2o3jQ
	 LwXQpbEt5qy0ealznBXUyRf9aW4h86xGG37jobXQ68fGrgGYC2PgS73LibmkenzbbqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
	b=dk/Uqal3Pj7nY0nM7EhmOK2V9hPVgkCRrlD26QRBoBbqY6JhqzRb+adBgBIGMfNcKNEF
	 VACtSsWxi6Nblvx68Q4lNQYFewEHh3/xPcfe1uYJT2/aaup3ELzOjSRAKzQ/SUnQ/MNKg
	 UUQbPpeOWorUfbO9tKYgPeKkz6KY4pMauPUW/KXMef5o3IC1ZCVkisMIpM6JO626MQHI+
	 fbA3FKDPOyGyUxdHbwp81AyqfjG4Nt5g2CfiwCJiE2C05vJYAVHN645Mj0QNDDGdXnIUb
	 hlinpvZ96Q4TbUm9U6EL/C0WAHARb1YfjVuAaZiWtM4oSuUbd20X8x8dblaL26l/hsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iboln1jZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08765606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08765606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iboln1jZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1045952eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997408; x=1797602208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
        b=Iboln1jZw6W3G0DlucsuGyhLsYqYhJhK35VeIYp5+fjP55KLkOeY4kcRHSNLZaZP85
         4rtMjeda0mXB6NNhNTmZ/OqpCqLTz3j7Q2veb8C7ghROJOkB8YSa0oZXnAmAS9XJRoHD
         gBP7tSWuX+3+CHzOPmyjUI3dEBhKIw3hyEyp6RDSCkmQG8EwuGUnz/MMmmB2d5Thbymv
         mhiVh17Hk23fbnliyvjMFGQTL5Zz8h39vjNApZ90bFGPx6SnKeLHuhdOaO6/rCDSWJJV
         ZGMi0gAR9Ifsk8GII0E2B+7GmXVuuS11q540447xywJHaTOO6tRKV9qNtJo6XL9nMTiZ
         iRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997408; x=1797602208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
        b=LQM0GeokBeThi4poRqQargkqedXfTgc0XDO0qBoWVtxq/cRQvVZem2c+OMnhKfUt0I
         XuD+Uwh+tTIk8m3JVldVt2gh7HXZuRval2Vzsn9QRRjywqQr0NX4bFOnXeUQ6ferj88v
         vH6xuGqJ0P29c0coC6zhiN58iTzMzrX41guxowlZleH+RZQv6Rp6A8HOnfg9ED87F863
         lciAxkYExzscnhSUaSIO9ZR7BTw5uuVbCAxEULOLH3/yH5NNRZWO4Do5dc/2cmy4p0GJ
         2RBfFIbv+iBjntImPN9GeiQuYaMEvqFi00hbnGNYhO6dyh7Y6OzlfNzVjkfrOXbus/gt
         iN/g==
X-Forwarded-Encrypted: i=1; AL+hErHQjfPQRbNKRqkq+X++8Sijf4ejuXi1I5ETgKaZVqhe3y2HoukXbiRXR/MdK2Unu3r0ECTVbxnO2ZmHE4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhYW0gFV1RlIam0e6BQ1lNK53zPW6+lr8wyUu9ea1jZHCEHkaN
	Il+s2h92t7wjVkSb8mBCoXnQXjk0xdhDSFdho6YHVCvphDGTDDFWHw5e
X-Gm-Gg: AZFdTZdRYaZfdGd4s2HvbvHKFQDo9CzOBzydc51JO26/7mJHkQQ/NVST7bOmz9713uy
	jUU2xAH5OUUhaBP4HmPS/GQ0m9XZkXBjW9ANzkwpk98ivBMjTcqS8dlFB6nvTrv4nRZLKoQrAPV
	dgbD9dvpN5SpORK+7nEDA5bSQ+bAX/iPfGRWd3B9cCVLqRdkRwnSeoGr/BdArAFTTr6Yr2FtoQJ
	P28EoZcYTGDyJAX5FZ6VRVBKFw++dDRUJxj0Hadh4urBbciukhMDaHB0spy8Urf0z2uHSFNoupN
	sZ/LeTAubEzttD19mmNt8RJcpjt06qvH9kWEwcaKEQR1U8Vi/qi6h6nMUoIgcbK5ZUueOINI4CO
	kLwjkzr3S/9n+fTHTHBReOoOGNiEwuHT0mA7ktgdwFxVyDCL5iuRCfWDX20qnlc6h+Cte8IXLnL
	IGZys/lf6+2NIJba/EUwVLxPxjYy11CAZzyBbAVXSRW2FpTxgxI3O4hTvaKsOOC2xQxw3dOOs07
	l/d77MP+7OFn3OmOOiBD66xkAej4yN4fG23MKBZXVMIOghQRS+F7tG2aBxn3oyz+yNIPaRVSUL7
	ck6UzgiOjPmc3Kk8o0syqhS7Y4cL1SZXJX5ioDV9JXv5TIspaOoFQB3qu6n4EUoLg0BetTOP8bd
	DtgehvW5fuK8F0gpm4vniXKfd5ssE7mPHigJityyqIRsWJNXTrj5lVTfOw00a8p5Q
X-Received: by 2002:a05:7301:9c90:b0:387:4b48:637c with SMTP id 5a478bee46e88-389e35f47e6mr2785258eec.8.1796997408029;
        Fri, 11 Dec 2026 05:56:48 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:47 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 00/17] srcu: Try idle expedited GPs in the caller
Date: Fri, 11 Dec 2026 21:56:13 +0800
Message-ID: <20261211135630.1294602-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Allow an eligible synchronize_srcu_expedited() caller to complete an
idle Tree SRCU grace period without waiting for a completion callback.
A cookie taken before the call still polls complete on return.

v1: https://lore.kernel.org/all/20261201161815.1637481-1-kunwu.chan@gmail.com/

In v2, a scan miss hands the original GP to the worker and waits for
that GP. A caller completing a SMALL GP skips callback work when it
can lock the boot CPU's callback list and find it empty. This revision
also randomizes writer bursts, fixes startup progress checks, and
hardens the NMI checker and its selftests.
 
See the individual patches and their revision notes for details.
 
With the v1 SRCU code in nested x86 KVM, stopped-vCPU memslot move p50
fell from 8.95 to 5.15 us and from 12.58 to 4.77 us in two pairs
without bus registration. With immediate MMIO eventfd registration,
p50 stayed near 19.6 ms.
 
The series applies from the stated base. Writer-progress and NMI
selftests passed 36 and 35 cases with mawk, GNU awk and BusyBox awk.
Rechecking seven saved x86 KVM logs gave six passes and one PMU-off
SKIP. Four earlier instrumented scan-miss tests returned on the
original cookie without a fallback callback.

Kunwu Chan (17):
  srcu: Move callback mutex acquisition to the GP end wrapper
  srcu: Let GP completion take a size-state snapshot
  srcu: Try idle expedited GPs in the caller
  srcu: Check only the boot CPU callback queue in SMALL domains
  rcutorture: Add selftests for console writer progress
  rcutorture: Compare console version counters exactly
  rcutorture: Recognize completed writer waits in console logs
  rcutorture: Emit the version with the statistics prefix
  rcutorture: Report completed synchronous writer waits
  rcutorture: Use writer wait counts in kernel stall diagnostics
  rcutorture: Add randomized bursts of expedited waits
  rcutorture: Check NMI coverage
  rcutorture: Test NMI coverage result classification
  rcutorture: Test NMI summary field validation
  rcutorture: Test NMI console-log boundaries
  rcutorture: Document how to check SRCU NMI coverage
  rcutorture: Document directed SRCU NMI tests

 Documentation/RCU/torture.rst                 | 109 ++++++++++
 .../admin-guide/kernel-parameters.txt         |   7 +
 include/linux/srcutree.h                      |   1 +
 kernel/rcu/rcutorture.c                       |  77 +++++--
 kernel/rcu/srcutree.c                         | 187 ++++++++++++++++-
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 192 ++++++++++++++++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         |  88 ++++++++
 .../bin/parse-console-progress-test.sh        | 140 +++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh |  48 ++++-
 9 files changed, 820 insertions(+), 29 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh


base-commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e
-- 
2.43.0

