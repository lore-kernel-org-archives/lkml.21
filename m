Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576981;
	b=m03tKwMR7zndTpgrK0lqB3ZPPsA0R2rnijHqQZBoXM7WPxfxXRJX3+1iwRYdWPjZuefx
	 nd+UdQCMtBqZZK9xQ4EtwGKiy6cjCvodZav+Fz5kBw1N4bRhJS3zKUosZzq+fJb0w+Nhq
	 dj3shIjx71hb/v0tW0KGLAycCC0sm/8xY3Yg2jzs2+qIM6I2gytra9F6qD73qoYocQWkj
	 5pQlFxexwQSWCjsVcL8W5s13E90ndiNQdXpgHxfSmNcaiQ/H2IZVPmKmBkI4JWuMKbIAY
	 oClPFZzMPIlhyNKjQzBzesm6NSexsRpWlFRk2N5O6GX1UgghiXJEgmL2kx2ULg4BgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZLPsxkgiVzFGrnsASszAlV+Wbq1WDTZOnUif9ifLZrI=;
	b=fMc5YBoQ2OQHdai3hZ4ea9GmJPb05s/QLYC+HY/bfqUjm+d64yJfRMAPwALzIZBGG+cQ
	 dBZoA3l/bEi6DcbMDNOdMztAs3VFTZ2iuWbu8hW2vi/3BucowhFaw0UbXZ8Hr/weRQvYP
	 oDNh7Mogx074tiB8W187KsoMxqenfmXTKOXf71A6ex1JYmKqX/yOMXuomM0SKnVV2xI4B
	 KI2f6SHoGe0t7rscghVvN+qeSSZTc0mbDOgqcWOfdSKeZ/GYwqhAQOMJDsT/xLwjLPFSJ
	 OlnYCm+iE2cDCkef/hES84VDREU3KpBRHl7YXBNBqjcjY2qIBhtmlAUas03SK6bddqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=khvMfKY5;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A06606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A06606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=khvMfKY5
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2216932a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576981; x=1798181781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLPsxkgiVzFGrnsASszAlV+Wbq1WDTZOnUif9ifLZrI=;
        b=khvMfKY5O1PTPsnX6p6tRMR+P9ZigT5aqH/mb97081YrtoMSWrMKJDb2Nb9cjKS9yk
         h7VRO+jtIDG9kVNXjG/gRp2CPyIqAS0pczjGLGfGwVw2uxtQtbQrJO4JEESGVtF3O3Hp
         gMBkElC1lL0if7RJQ20ySy4vhDnwP/wbE2W6qLZEcFieeVzTGxhlQjZnmrO2A/jvX137
         +Z2hKL0j0ag8FFFmZ4v0p/GEIdZfK+6OUTMbPB6wXu8LKvt+JCzjd11vCXQodiEf2im0
         5sPwmiAeWsjoTSfP7+0zZQ0hw57qnlrz0bdQPr+5KUeO8cwvLQIYuDa/hrw2j69U5Mqb
         rlVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576981; x=1798181781;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLPsxkgiVzFGrnsASszAlV+Wbq1WDTZOnUif9ifLZrI=;
        b=AVwgEXj3T0FV5EiiBfoQW/bC5Qzp7+ACfd842eBaoGcrXDWWMyJe0INcWvMipqQiro
         T9y2w2WBc/mgkS+cPTYYoB7YGNf05rnEP+s/cA5omnrDW6HVO2kakqLjHzfMDE9SdLVX
         BseUf9wU8jKz5hvkiMTRdZLCImiG8JunSaH65spt2NRyPIEyM6Fb4XogjLq6g/21vfIW
         kyerZkbTz9QntHFSnzKGw3BuVo+9l+CI/UEpv23YeTE8b3Ri8R06DLXAWCP0yZBT3RaA
         dig3Bre3ZJBvAp01UdpIQ8VLkij9VV9bBFYBG0DLfx2aAKrUuRD6xaVUb1MD0tZY6pLY
         Ku4A==
X-Gm-Message-State: AB4q+uEj1yWme4Izd0Uqbvl8bboDN3gClVTNSdNECoGOWz8VHnYyivAW
	lem+GHHsa7aEPfPwUSxuBtaZ0knYTCoSphaomzcpTLSURXrwPxHEuJp182x0ZlGmlBE5NXAptyL
	ZNiq5Ac0p3P5VRDpbnypWFQOoQ9eeR0yilS2rmJ3T+illaESh1XlqgJp2m+NSzVAOPbn5Tp/o0k
	oePkBMNpapOabBzZKKs4Tc/gm8fX8STXsyUOPbvsblWT+b+pPl
X-Received: from pjbci19.prod.google.com ([2002:a17:90a:fc93:b0:3b9:5098:6d6d])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2dd2:b0:3b9:60b7:c270
 with SMTP id 98e67ed59e1d1-3b98f6980dfmr1055255a91.33.1797576980546; Thu, 17
 Dec 2026 22:56:20 -0800 (PST)
Date: Fri, 18 Dec 2026 06:55:59 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218065616.865477-1-jstultz@google.com>
Subject: [RFC][PATCH 0/4] A few proxy/deadline offline-migration fixes
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Andrea Righi <arighi@nvidia.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey all,
  Recently I=E2=80=99ve been getting a fair number of AI review issues
raised on my proxy-exec work, so I am hoping to put together a
fixes-only proxy-exec release for that.

But as the patchlist has gotten long, and a fair number of the
changes need more polish and proper changelogs, I figure I=E2=80=99d
just share just a few of the dl offline migration edge cases
along with a push_cpu_stop fix (based on tip/sched/core).

As always, let me know if you can see a better way to address
these, as I do feel just in reading and detangling the AI review
reports, they (always with such persuasive confidence!) sort of
bias the reader towards a certain kind of narrow solution.

I=E2=80=99m almost out for the rest of the year, and I=E2=80=99m sure other=
s are
too, so while I wanted to send this along, I don=E2=80=99t expect anyone
to actually look at them. I=E2=80=99ll resend in Jan, but any feedback
before then is of course welcome.

thanks
-john

---
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Ben Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: kernel-team@android.com

John Stultz (4):
  sched/core: Make sure task is task_on_rq_queued() before pushing in
    push_cpu_stop()
  sched/deadline: Revalidate the task in dl_task_offline_migration()
  sched/deadline: Don't offline-migrate a migration-disabled task off
    its cpu
  sched/deadline: Don't offline-migrate running or donating DL tasks

 kernel/sched/core.c     |  4 ++--
 kernel/sched/deadline.c | 49 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 49 insertions(+), 4 deletions(-)

--=20
2.98.0.rc1.299.g237ac43ce3-goog

