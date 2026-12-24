Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078697;
	b=4d1IwoL10KofVJL9Hvdsr/Wjl7lworjTgZxqQkBB6pDDELkMk075YGehIggoedNFVprT
	 4nG3xUa5cFoeFbwiiZ+v9PCOcL1hs/J3sEyE8V9D8nqoivnrR7RlRPexu9Miu+dmnO4NU
	 DgoIrf6SNT6LqYaYGqiSTt+Yz8h8E+u1eM3XBCbFn0xKOJPxa436HQmyt80U8/fFNdQ2X
	 2sXnVtubl9KTDAGJJ3D9930Jh+bZUY50mIFAB5Zzf4hQBL4UIfq4v3vBCmjUNNXqCLnud
	 Z/IfR/qDaVmMqmVxfvxqp5t2pqvf32K+Z8z58oW6iWbDOTEx+kirog3JHY7H2vAYnog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
	b=F6MDSboRv5bLPLm2E/LIEEa0xYF0uRRxEmafAD6QTirlpOYcp3NvMc+E+x0kp62rkKK2
	 PzoGuZdEKKZ5augJ+m1hEyqgMjQsbLBDDKokSRj2xiHWBS/U4FejmFBniWcp/dhF5xq+p
	 7DJeqbbJqiYkD0ZQejW4Cz7mWbDmn2ixuMFI4BktXjWBtVZl/gMG3p+6VwYDfsm2h+7cL
	 NnYFKFPDroyecU06gooZbbCZk+CNY7XEqyjrlwKclojUYo2UOZ3SC9OUSm3wSxQ77Dxc7
	 cn4OJnPQw2Mh7jSU2oFPmJ5BE3GE5+6AWlVK59JetWRb4fRPNKEDwwMkCJqoBBnoEvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG1FpsWl;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C723F606A339
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C723F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG1FpsWl
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso425371a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078696; x=1798683496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
        b=qG1FpsWl7KWKpCmzNKeiC4ZqoAWpcqlWNillvvIVdbEujnfvA3ZBOQyF50jCqlUMM7
         ul/8KeEHmEv0Ajga6l6mBVbYkrtWd0SPnKee2zQBelpmMxRpCoPKW5YffDbPt2rx4iI8
         X4o7SrMNKAyZ5mSMCxQAMb4cjUoX44CTvaqWBwC5dWlRVtfjw9rKkyu6a89tkWcbn5HY
         dfFj//QccK2M/qk+7E8LNCyYnvwZnc3KBWLKO6N1L6gJsqde65t+ZO3MEjB2KoygoCco
         b14C9FYoOLbHrJBapxTrPF1QsBVN8Sw2pFbLo36g+DvJdlq5pRP4r2CFCJxeG7nTW1s5
         0IQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078696; x=1798683496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
        b=FLnsuf/LXuPpRLxK2fWiN7DHHmtK6NOmaXkN+lIbIDVXgGk8KuNH6YYpXR2EgpVa8R
         isv7XrIPIq7watGzk1Et0ohDcPn6AZGVeZ4FJizXL7OZK27cScmtaG0jpceV2gsM53T4
         e4dF0HPJI295PaUoNJW0VHNSzDNu+FNLpQW3FIo5woN5wqjP2aBpdb5/yH1sNhTdG3Wi
         mBk+3IzKxeL7lbTZI9SPw1OOB6OGYzfxiCHAQx6secJHJy4Pg71OYTjkuPspPgffXPNZ
         WGau6f7hIVTbUe0LOgNo8eK/sew/4YN1CW0uT71v0TCzlIcKG//dtehpjFcyGsbB/rZq
         z1XQ==
X-Forwarded-Encrypted: i=1; AL+hErH8NNIi8sn3qGN7aIgIQqrP8nh8pyR4Kut3JeN8YGHBJCK2kf0/7SYR5Tc1TrhAeUkvKtbwDzCTH/0AFP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOCKpZ7kufJkUha2a6tWz/XLanGlPEdUPadmxI1/bnS7Aup8T1
	S+4sTzm8/SUdDcJ2yINgh2D6F/SXNkryxPvu05AFQzFjpTXdMA4ORc3Z
X-Gm-Gg: AZFdTZdNVp3APPXs86B2R6fhPn4XcL2bifeem4g58cRGdgeAfN2XNUWpn378332Ge2v
	cW6aUDSYw/BWWhf1AaWGjkg+Hp3XquvhseWckLyWI9iSFtkRMmv5+tGkbMl3694MiNMhOLFt4Mf
	d08q/BcfDqSQ6TMbh7cy4LhngKpoL+NzVEpzONnEmOsDl1U9MNia1XliFVTlmopHoHlhUXIr1QM
	IeZ14o+dCjiPzBwSJCphjQ1H/fjCNkkp4yK8OuZek7ZZKIEaUsNOa0ypO4UkrockX9yq6CbWAOJ
	QlyuxI69ilnLsZAsbNsjlD3kLR94MV1/F0sDBt4ExJ1dmLzjMMg2CEplk/3h6iLrhV65aWX+f3Q
	Izur0hxpPdw6kghj9Ug9TlFm3nrnwupJBNuOULPn3djYVf97DcBHtOIQJaYidlXaKBwJBUSaxMe
	2O/wln7jvjA/TvQAbD/BFhF9Yh0zubqmnGQNoeKZ7bOOzY7Oj6dKP1bReql8YPiFLfunH2BibP3
	zJ2Ipu/kcKDOvWuqlPPVumkUu709aNI0/+R3QWx8ktYLFJ3+hWEBNR9gCFqFFT4y9lp+CZEgmdY
	rLFZoSiohiutPszyuPuRz2RG+fmLz9+zzC2XYPMWz18a9RtPlwS4if3RrkRlbEUvvYYCFbJhnd0
	YW1bBTNQ1EJOJ/jy+XlH3TeJ4YamjCs+a
X-Received: by 2002:a17:90b:4c45:b0:3b9:b949:1379 with SMTP id 98e67ed59e1d1-3bbbb7d39demr6938615a91.56.1798078696107;
        Wed, 23 Dec 2026 18:18:16 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:41d9:d74d:bef7:e815])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm12286895a12.14.2026.12.23.18.18.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:18:15 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v5 1/2] livepatch: Disable preemption in klp_try_switch_task() for current task
Date: Thu, 24 Dec 2026 10:17:58 +0800
Message-ID: <20261224021759.37443-2-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224021759.37443-1-laoar.shao@gmail.com>
References: <20261224021759.37443-1-laoar.shao@gmail.com>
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

When klp_try_switch_task() is called with task == current, it invokes
klp_check_stack() directly without going through task_call_func().
klp_check_stack() relies on preemption being disabled to protect the
percpu klp_stack_entries[] array.

On PREEMPT_RT kernels, rwlocks are converted into sleeping locks and do not
disable preemption. As a result, running livepatch transition on PREEMPT_RT
triggers a lockdep splat and allows another task scheduled onto the same
CPU to enter __klp_sched_try_switch() and corrupt klp_stack_entries[].

Explicitly disable preemption for current to ensure preemption is always
disabled regardless of the caller context or PREEMPT_RT configuration.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@kernel.org/
Fixes: 383439d3d400 ("livepatch: Skip task_call_func() for current task")
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..ed3310f3507c 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
+	if (task == current) {
+		/*
+		 * When called from klp_try_complete_transition(), only
+		 * read_lock(&tasklist_lock) is held. On PREEMPT_RT, it is a
+		 * sleeping lock and does not disable preemption. Explicitly
+		 * disable preemption as required by klp_check_stack() to
+		 * prevent another task scheduled onto this CPU from calling
+		 * __klp_sched_try_switch() and corrupting klp_stack_entries[].
+		 */
+		preempt_disable();
 		ret = klp_check_and_switch_task(current, &old_name);
-	else
+		preempt_enable();
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */
-- 
2.52.0

