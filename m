Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922466;
	b=lM5RXGFKnVA4XmHj2RJ/kgzmTWvBZiGo8Od3EWAJZiapqG1Z2TZbOyquTIk/rFU0oLS2
	 xb04SVDN1CZj8HEsBopIEkJ1RBvcFtt/o9bByAtLde4gXIqv0wKW+t2nFts9NjesvvkDU
	 pqwBfStCX/3QINcpPmbtdP10UvzuAQ2udPuN3i7KmZUKK53hdWU1l5ZW6u9YS5K7dBSiH
	 Lbo2hrMMaW0Bf1DHIjs9HZJ3vuqvV9LC4Mm+dFyhaZ4HRrF50340eq2QCq6JtYz0fnfof
	 xtWpAiTWdlsWzBNlMWkR042OAI461Elb/JyVItcuVoO5SzfhJaUCZQJLdN6TVzk0qfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8qgZiZ7wvFE3HKfXqep8vDzyTGRqfSoIjLeovURa18=;
	b=woDAFuSASKh80bs0YJLQog0gV69FqvsBGSyE1VnN0El7nrkwhWid4ikGWQW+K4Bq+ZxX
	 xSPnwsmp4fINqh4HCYtENzPbgJk9Kc+elF7bcKWux+cFkmrzn2lJmgDTYQcf0KKX7IdIo
	 JlPcgI2p4T/t88JFXIR752JZrM1cxEJLxbUDhKMdePRh6o1h50pS/HkNyTNtuus0VEuJd
	 j8pGhO7nrK7mcuKFfwPp8A3bVXbiztjJRKvwPflH8tWX+9A8dlsfbpPxXBXL2Pxfb4Pnx
	 8RTzhpU0R55uQUiclEdXnX5arCJd1zlsFU18jTgdSC54Hk7Zjxl7ZVN7xK94itHGFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NzJ2Dtra;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6DA606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6DA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NzJ2Dtra
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so103755e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922464; x=1797527264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8qgZiZ7wvFE3HKfXqep8vDzyTGRqfSoIjLeovURa18=;
        b=NzJ2DtraAx6Uqcu4p6efLMd2hGFcw5H8C6PY+hhX0c5O+1R8ueT2QxFWgSLiyiShk3
         YiHl0mEETansRkO5A0LCp3CpG7Lv3e3WCyLPH07ESka8XKtbOzBcFyd7VjC4AkygUp2r
         WfywBwDVtbRTMtGFFsPvDJIZ6k9+mVypEmJNg1LrHvwPvqOMck3i68oJwezai+cv0WJX
         i1osGzryteokt5eK6bSvRLWSBFnGmnT0r3eh8Y37KstfH+OAaGzGYE/I8kaYli71qXiD
         zhn1HyMlu0CKNE+6Bo8RW/yrab8daGCXPekPxJiCXOqX9m80Ag80OdMIE6IQNNVKOZ9n
         Q+CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922464; x=1797527264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8qgZiZ7wvFE3HKfXqep8vDzyTGRqfSoIjLeovURa18=;
        b=r9ebOZtwoway7VXifxhZwbz9wOClViqSSx1NXFemdTGuu6EVUK76x618Aqxv0ZD82V
         unonQS1kIxNxqBjUAvlH4EiH9QAdcpFJUHF08kjbqmgJwAfMeSvv8CEkMV1DZQs+xDF7
         YznAptsEd3gCIjLR1XAf0em0E16a02QDqR7eaXEMcEBDhbWuS7NrKfoVq0T2HTLxbFWz
         zOxwMwOR7FgH44C6mqx7gUSG+F1HbhmyxKIMdpegz4aQZATASqHWa4sGcp33o3/JSu8E
         gxMaRCwdysmpp0p+BI3+KqgsEQ2OPOGK84SaZTHPG8MubsVmNrLN++en6j7WRM0Y5Jb2
         ubig==
X-Gm-Message-State: APuU4Z8ZZOvgdIcAoaf7iFyIVfKPhlJ+9Nv/P4cnWkQuK2AEdAiJdXI1
	tSXtNyTvW8kHwaIRqO+RBHSz2lhsupmo1H5ooa4GXioCTyF3iMBsj2BF9nDFC2UgVGmYercKgGl
	hFvN35EY=
X-Gm-Gg: AZFdTZfEv1uVpkfeSz1v331tjtV0YpOQLB1Br3ls/x6vEP+b3pClXCJ4j8hTAMxCun7
	aqJn+aVOVZpXgHCOUxNEtE0mCeCCV1evavurwiXbn/zetVzTDt33VDuMf+BvuRzTOHzN+R8rgR+
	WOg4ruxGNyJKG6MKPlHryAQndu4BplN/6pmhh6RQ8u0o6uKoYYADlNj15DB8mhBSCPLHUIXrC2w
	m7uGO7A1v3qaOxOtpUZzykmGZuDnvXjd8aa5fccrsWuNIWfweBf91Qc+DgFFnFbnJmopcBK5Ih/
	zupEkNbNGtbCRd/7eN3dyOgaFVO5VktJFeO/ohNwon0gE4ZitlbDReNRwk3kEoS3SIR/RmyxVjS
	lV0MgRjp0jQwFwbQWzIH7GW3bBhcN3BK2zhIm80QecHhZW9BWAyaMGVB3DUcR6xdtrla3M96LId
	tH2k7Iydqq5yYROs0cvW4L1njzJYlJwWXiDhcczFRykQUxz0fhvC+bB+uiIYFkMBJCIHFrRaTEz
	njt7dX00aSFDeVpzkhzME0vS15ypwL4uMSpqE+KNJwxoGRxYuyU5YCMGdB6CcbVIFYbYBJ2R242
	tOKpQZcpGx6m7ZohTI6YcdbJb0QkOyOYIfLYfDTF8G8PRoyAf3dP
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr16618765e9.17.1796922464166;
        Thu, 10 Dec 2026 09:07:44 -0800 (PST)
Received: from localhost.localdomain ([2a00:6d43:105:c401:e307:1a37:2e76:ce91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm29702015e9.4.2026.12.10.09.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:07:43 -0800 (PST)
From: Marco Crivellari <marco.crivellari@suse.com>
To: linux-kernel@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Michal Hocko <mhocko@suse.com>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH v2 3/3] workqueue: doc: Document WQ_PREFER_PERCPU
Date: Thu, 10 Dec 2026 18:07:25 +0100
Message-ID: <20261210170725.895691-4-marco.crivellari@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210170725.895691-1-marco.crivellari@suse.com>
References: <20261210170725.895691-1-marco.crivellari@suse.com>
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

Describe WQ_PREFER_PERCPU next to WQ_PERCPU: which users it is meant
for, and where work items queued without a specific CPU run when the
queueing CPU is not in the workqueue cpumask, e.g. an isolated CPU.

Signed-off-by: Marco Crivellari <marco.crivellari@suse.com>
---
 Documentation/core-api/workqueue.rst | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/core-api/workqueue.rst b/Documentation/core-api/workqueue.rst
index 8d12110dd1c6..dd0617f90199 100644
--- a/Documentation/core-api/workqueue.rst
+++ b/Documentation/core-api/workqueue.rst
@@ -189,6 +189,18 @@ resources, scheduled and executed.
 
   This flag is the complement of ``WQ_UNBOUND``.
 
+``WQ_PREFER_PERCPU``
+  Implies ``WQ_PERCPU``: the workqueue is per-cpu and its work items are
+  concurrency managed. Use it for work which benefits from concurrency
+  management but doesn't depend on running on the queueing CPU for
+  correctness.
+
+  A work item queued without a specific CPU, from a CPU which is not in
+  the workqueue cpumask, runs on the per-cpu pool of another CPU in the
+  mask, preferably on the same NUMA node. This is the case, for example,
+  for CPUs isolated with ``isolcpus=domain`` or with a cgroup v2 isolated
+  partition. ``queue_work_on()`` always uses the given CPU.
+
 ``WQ_UNBOUND``
   Workqueues without ``WQ_PERCPU`` are unbound by default, except for
   ``WQ_BH`` workqueues, which are always per-CPU.
-- 
2.56.1

