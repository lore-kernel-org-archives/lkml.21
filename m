Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347674;
	b=aXXsMcKp23IA8u4+YDdZV9eyhFGyg3QOBt4fwf/pRE7gwKoh0bMMVP8Yhd9TwTaXjJLw
	 CpzSvgprgZ3GmeEq/vgmnEpBIPmVmQB0l1lHk3k7u/8+HuBMd4M9W2TYCKx60wsyjfAbZ
	 7MnJ/PmMwxELwZiA/28W2Q8A0S0nG9Sm/qZYgoB+EFkqMFE1K2dsA23lccjcheyLSR463
	 5OlFknv7uju8u3RMteoR0mD6c1a+tfahznKQPLkhNASinKuVqJoeeMf9SYqKO9CS3pVpn
	 cAzxm4kYo75fkr6tI9zODsMlTnsb8Ul5dFB6Tbo77UdijCfsBawzmdTb/XxadDiNJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
	b=fdT5tzvBUtit5vn454u44MhdmtE3RDpA4emEbedrPhXC7mqDyT7aX3kf/pIbiHiYqwSF
	 z56mLgFSxEbOL8snIq3/Pae7dXgIBlrL+p94QtKJ6JRS6COpjnQIDWgZhrBp70ji0arfE
	 sEMZHEf2qUZCvmy4rdOHEicSPrBP8MZWfQyM48GT8mA4n70oS2n2xjEEA015vblrAStjW
	 9Td7RNfccuPx2LCehnQSWEsORm11UOl8WYjvMR0hH5SlgHrl060Zi5OXD26rMPYgsGgJY
	 JddW3BsNIhADHelUerok058b9L5L7R8O/mZQSCXBBxhGS1ZRnnW54ATzY6nuidGrEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDwkG++B;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B5606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDwkG++B
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so449626c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347673; x=1796952473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
        b=QDwkG++BLMWD0siJgyIbIYBMNwzj5VsmVkjdsERIWcS6RaTFo3p6JY++SgmH7YrqR+
         FG8BcT1pefZaWpGVsGqQgHRuzFAcKavKbR+jJ+vNjoS9t+eX9WXH2cmi55UpicOmSVUK
         EF0JuzZLIwkkLVBri5kHZkwCK0mA8prK5fbesP/WHSvikeBylXjyHylq+eoC0zxQ+ui3
         Ks5sVqv5nGcrnTXC/G6RZh7QZubQ2yUzKjB6hcJy3FNTrmAAEUDByQ+PP8madThARlAt
         azdDgirxWNct50RG1fgBx+Z7luPxnU9vaDBCaGwmf0nwptX8sVNiHmxomcPsZosYZTQ7
         WHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347673; x=1796952473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
        b=lohsQSpjcm9bjsivrgWlwWij5gB/KJaHi1FIl/4w3UC+1NzrIC71odqBLBHTNIAaZt
         +S3g8OEwLM8yynfiEZUDUiMMFrYdyRUBr2t4j1rpcaHSUdwJgBlE7ydTl25viFffm23v
         q0T3iIDLnHqr8QI4Vh1BoL7oQbPnvUrdSKCO3JRenQea/wad3TyNyeBwUVhBlhxLnxwo
         /f/j13bJJWIVfNbAtnRvDPLFpYmGcQ62P+B8rnPlkrMjC6EKqTvgOn/pSUYgQT47cEgV
         o4kNdDb0KGFRkSxCqZEWpdNCTwoNQr+8pQbJzYRNWs3giaUfhohH9532iHq8OtfM2L/z
         PmqA==
X-Forwarded-Encrypted: i=1; AL+hErGY5Hc04eoNcZVYOsXRB8zUI/wKMet761ejmclzpcxCM1HLfv/Pcdk1C9VPXeNnn+hcvtxU8gQ/cEnChzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ogAbO+SBBkWNptakJ7Egf3xS25gaG9UsmEjyco5jMSwGEe1wK
	dpgW/wMxjY6raC1+hJqejumjySbtVFEIGZNUyPUZ9QAHxqg49x8BrU0t
X-Gm-Gg: AZFdTZcrJqWD74J+UOQ2OcjzTZPXjO+8QL0QqkMBLVoRPo7vOBHX6vgoYk/8YJqjHss
	xTsgST9AMVQIup8SZkUuNJM4VM4vTGJ3ACpsNRBLNmZVitu+D9dmZNrgaXe4KLqUqu2mYowQiR1
	jDQsYT8DlwFJI02WX2f8UV49xgL4hlj+w5ROX5r3DkDeUlWRAYj5X4naS8B4eLDDK//zIFykiOv
	GjhyxA+ZgbehK98y5tFnZETQbgy2wDpWs+fTKXtd66vmqyWsBXfaDwCcG7ynzlHsruVDTbJXmnC
	n+Ky2QUZoZHpGR4UsyhwLO//uTrUu8rZddFwnVYFfpTB3tQoALvPTe1Yk2e7dPSK2b+BrqLP0tz
	ZqAsqnlVQFly5uKQgpWoNilBFlIP31DygI9qCGfMZcEwZVuQ+FiHi3bZkofbZtPxKL0DF9QG6Go
	DUZ0zNKAhBDMOfwUu5M3B+tnxohNdO38XfJOM8TQq1kzWtoXiwyV8NnSob9nGXyHZQ4W9oeYN7L
	/N1GffeKZedVi4p8ErmHm7N4OcmbA++SlczgJoZhBt1FQbG9fsjsVWwapO6CM/6Om85LVvw0POm
	2sKYXs0144bpbRWr5WoRZVYzB8SCKFHq04Xd6KHSrCWjF/UK7hTmptrV+9VRMS9brQ==
X-Received: by 2002:a05:701a:cca2:10b0:1b5:cdc4:c43d with SMTP id a92af1059eb24-1b5d70ccb61mr614353c88.13.1796347673284;
        Thu, 03 Dec 2026 17:27:53 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:27:52 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes 0/2] sched_ext: Fix two races between fork and scx_post_fork()
Date: Fri,  4 Dec 2026 01:27:42 +0000
Message-ID: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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

Before scx_post_fork() runs, a new task can be reached by
sched_setscheduler() (patch 1, since v6.12) and by a cgroup migration to
another sub-scheduler (patch 2). Either can make ops.enable() run twice
or trip the task state check.

Tested on for-7.4-fixes with KASAN and lockdep. With a debug-only delay
before scx_post_fork(), all seven class change and migration cases warn
or enable tasks twice before and are clean after. Without the delay, 700
seconds of migrations enable 38 of 46133 tasks twice before and 0 of
44149 after. The sched_ext selftests pass.

Andrea Righi's pending "sched: Let switching_to() decide whether to keep
a retained proxy donor" makes switching_to_scx() return bool, so patch 1
will need a return value there.

I used Claude Code to find the issues, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  sched_ext: Don't enable or disable a task being forked on class
    changes
  sched_ext: Don't enable a task twice when it migrates during fork

 kernel/sched/ext/ext.c | 32 +++++++++++++++++++++-----------
 kernel/sched/ext/sub.c | 26 +++++++++++++++++++-------
 2 files changed, 40 insertions(+), 18 deletions(-)


base-commit: b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70
-- 
2.53.0

