Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336593;
	b=r2wMwDcGYdi9VQupFLJ4iZsFPYMbdKMOq3pa4UpMvfukiINqQ3guurvdyOBC29eJVeeU
	 obOhwe2KXiO5JTgbxBaJoSqP6ZWCVPYbWKMbjBqx1PLmm8dGzHo3GIe5eq5xndS29gy+2
	 PwEUswFYw0L8hEJXcAufAJCWQUGCLujQDTbsEdJrHojIz2aOQkYmgGjJpw3pzKBDrIqHM
	 c1NiZyIOSjoUEF/keKvNuxDvWcShqeXJ/kZNhJgh2ZnYD2pb2NcIPvcncUwUAA+vYgzps
	 60p/RLEQTJUTpbXpqQlPueDhup8HArqB8YBT6QXmpx52pkALk4Y+pU2o4DNS3BRSjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336593;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=h7LIlb9iy68MAe2ejfs7ynAkqh01TUu63JBcjHmjj8Q=;
	b=33KYejwnMeQBmDzECEuCEuXRrav5YUHLlvWIasCcFdDjXHHQapcGGytx4yQZJSIosYpr
	 JTYDWazPyxrs0vCGW4bNOkfO6jtpEIVlUm2yy6xAuyUCCgHFB+rdD1HxXbv6AQZMMB2+4
	 57k91VnQC5EjBdnJscMtdcTZQEVCYiNiA07rsgxDS1KR3WhctgR4w3l9XuVva5xKQhmsn
	 1ytQ9bUdBplXHmSSIhLuEh/RXBLCbOkHSaRzaXd2mtq5mHOTqD1RF8JvZX6J1BMwNqWdZ
	 M1+Oik3NqCkLOAXgLmoNxgdeL+QXQSVQjctHyNB9rej6Aa5VF+wPb3LuHlZKGmw2GAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QW9k0nWm;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F024B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F024B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QW9k0nWm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=h7
	LIlb9iy68MAe2ejfs7ynAkqh01TUu63JBcjHmjj8Q=; b=QW9k0nWm5q92gLGXY0
	8flj8+j+NDQGcO4GM8LSqxmrqN9wir71ojD6Fn0vxuNnCjiTemSKn/3uuxXGc5Wx
	Vez32ztz+US9/jzHV5cIjhU/ScwHy6VHuBs/eKAWKfLSW64em6NBqv50NDF3QCsV
	j4R7qvDKF0iQ5i2WrP80NbOL8=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD331bALSFri0eJPA--.8413S2;
	Tue, 15 Dec 2026 20:08:44 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization on parked CPUs
Date: Tue, 15 Dec 2026 20:08:27 +0800
Message-ID: <20261215120829.744277-1-evers_chen@163.com>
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
X-CM-TRANSID:_____wD331bALSFri0eJPA--.8413S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw1UJw1DKF13Xr4kAFyDtrb_yoW8WryDpr
	ZxKayjvF4DKF12k3ZrAa10qa4xXFZxZw4UXr48ta4Sv3s8KrnakF4fKFyjva47ur4fW3y2
	9w4Ygrn5Zw4j9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRvPfdUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7Ayhq2shLczDZAAA3m

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

Hi all,

Can KGDB use the debugger wait loop to synchronize instruction caches
when a synchronous IPI cannot reach a CPU parked with interrupts off?

On RISC-V, the CPU writing a software breakpoint may wait for an IPI
to complete while the target waits for the debugger to release it.
This is a possible circular wait. I have not established that it
caused the original hang.

Patch 1 gives KGDB its own flush interface and preserves the default
behavior. Patch 2 lets parked CPUs execute a local fence.i and
acknowledge a request. It synchronizes the next KDB CPU before a
handover and the parked CPUs before release. An incomplete roundup
restricts debugger operations that could modify instructions.

Two questions for reviewers:

  - Is the restricted GDB command set appropriate when some CPUs
    have not entered the debugger?
  - How should KGDB handle a CPU that stops acknowledging requests
    after parking? The wait is currently unbounded. Simply timing
    out and resuming could expose stale instructions.

The series was built on Linux 7.4-rc1 for riscv64. QEMU runs with
2 and 4 vCPUs passed kgdbts V1 and KDB CPU handover tests, including
breakpoint changes, rejection of go on CPU1 and resume on CPU0.

These runs do not establish which cache maintenance path an unpatched
kernel would take. The RFC assumes a stable online CPU set. Missing
acknowledgments, incomplete roundup, CPU hotplug and physical hardware
were not tested with this series.

Thanks for reviewing.

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

