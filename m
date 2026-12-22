Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951205;
	b=iJhK5CtfaM7aGTPDtZoBgz9BP27NZHhrsY4RW5jlxTmAduEfHOC4PUMWPtqQHO5UJNCK
	 sGhAlyeUJ9VVSwkuSsYzVcCHpfiJT6eNcDxy+4eUFM/77DEDwTv7xD4ZkZpAhvDncgsCL
	 QP97KqnqJRWLUcohfmbSizl2sWSMT8uH+byX5+YdtQDy3Pcl8wUtmq5eA1jE2mJeC29Be
	 sDvw0WbmsxbKnfWnIrRG0RN4itmqALd/RgtaIeBjB9UMssg0NJtRzvLxlFASR6fIqBygf
	 f7mY95ZAApPScmSVcrzryfkOHvWneZU/6M0FUZqyv4o88EErY4jwaC83WebxwL5kXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
	b=IbiBlSIFOvaTokBZ+zlJitNGrMKEAa8MwMMwD/emJitSBD1/TtOsXYwEFzgEqOYDMD0E
	 nS3jqN/eurQjdxjSpFC2tVrPdRnnsTenT2635ZkI80dV2/p+JPmtJIbqwbdjQH+TMd3gK
	 9X/NUIHPlLn9u6ADdFnXWVqzc/n/5PX67dQxw482vxxhE3oiyE4cEM2bvBgUQPTXhU4rV
	 fjY73izu5Ct917q929S+XXZexK0MsXLgY95I8Gg4YU5TbsM/xJ+9sRdBPkwjroTNTatYy
	 SZoo1vpkpZt3hfJdv8D+PiaDAwi87DLEn2zP+pv6b9ECTpqfsIP4L/SsQNs24IqN/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGaVCKTQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E82606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E82606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGaVCKTQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1605520eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
        b=dGaVCKTQ5uOZ5/2hdmlF6lcCqZjemEezBnYLWPzMW4sj1w75HxiiHlx+xwXENMADi9
         Bbd9kjdVj7N+h0HSgMtq8V6dIYEsRe2jZa5nnpsW5pc+D/0ZYK26NHnkzdgVyNz18vjY
         W2mHAVYoFgYShj7bcCx6j+5CGN1cyrNSpSDL/sSfO1l0Xya74fXsiJ4WLlyLZO1YJMVo
         MXqBV4GW33BvM9fECA/20vThMeH7msRc/xRv1cxC/a3DozBuv+TUEjM009lQz2d+XGXb
         67D89LltzimSPmTdFBRaktfcdF+VxFPBqLX1ADEfyTtONcV1EHBkZK8neutCdabKMXHD
         1ebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
        b=2USfKqvUaCYh/1hkiCs0EdR1JI8TUlOm3Jq3XTKjq8b09mC/j/fWmmvvTMNo2wrsDr
         bMmFxsiFvBMKdc3qtxi28y+z//r9x0/vdNPko2FZK75eQZ3D48isMElyg1WjAbLE5B/u
         a/YFmcklNn12FV7G1PG1sRibgbOtMOe+WmLehkeW4gLgY2/QXKeGM+2LCXMRf1aI9ZJi
         WiXD+1qy8jqOASboQhTsLgoA6+D4GwkshMdlp6AHFgknx5mzu0AdHSMeCWmMTuWrhGmq
         iCYpUisVopTtkGXZKLiE+0INKWP4i/Y2RTFVe2csXqC/jMK31FO+zq77sOoCajDSDvMq
         1lng==
X-Forwarded-Encrypted: i=1; AL+hErGPs8jQD/8A++80OVNcxxZ9DsfcsPZ5UlAxuZJNJwc4ak1wrTB9oA7Nzzgfh7ezmIqS1075LudsYNBKdFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOsaCvsf51uW9U3cQS8TvqD50Q95HfCYjdEZnsYNwXMG/as9Ys
	SBphfbcz4NPtP9KupHvLktrgobNTqZTbazgP8Vx3kyJQ/2MYReCxkGio
X-Gm-Gg: AZFdTZfpKM8uDZd+pc8ZeTgd6reviWKdmEgvN3Bfr+hL6KKB2UldhVticCHAckrTRqA
	tBCL5u/NtKEXmo5D+kxHPLvyLrz/lrPBMsyALM2pPSdtOsar6adVEjO3mTJgaFmC0iV09+8Xkjo
	vAmkZYoIrmBKPdWSiM91npfCaUga3RaSpkVKTPPHYI+SIpWW6xHy9s6OHMdPFhHnIQek6qjzVLU
	Fr9Gv12pGISaJSJmo29XrAiTQrGkWM4zXLeaGc06+8Dz4DcaMQFfujYMcVw67SPKNPquTwjUvrb
	Ud2ao+s6M22Pi/KprVyqSDuPmt7RlUKJjb+hALR3IM6dFGQZBFDNs/uUJHAiuT5RVYcaQXE/+8f
	gum9QQvKZl+/aor3lDlXDrHZYI2sNsqxUGfzS6IhQLp85TXNnh/O28SJheEhWUFPk2/EY1rwF/3
	XXJvpKV6A5ba48KySgFc4bnS9YElACW+mEMIlbXV8+s/I37v/INJKlW5brTC5nBFXeuXYtPA2OE
	LzgGRnGFhWzOzc9NJOWh4jTBNjuoS04OSeU9Xn5MeS9HagBNRfrOfnb9LlFsxGBnwf91bYPv494
	JtRYuydJf0tjybSWoiJVgmhjsKkzxieCAYSH4ZxKDhkVseYGDSQiEB4/QjdBthZd+h6L6yYi56i
	034ft0uJz9ugkT/MJ1b5eg/aKxhGKRubfdCfAF/qZfqzY
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr2885136eec.27.1797951203794;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm33932584eec.27.2026.12.22.06.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
From: soovwv <soovwv@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	soovwv <soovwv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
Date: Tue, 22 Dec 2026 23:53:12 +0900
Message-ID: <20261222145312.54636-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

pidfds can cross pid namespace boundaries: a task can obtain one for a
process outside of its own pid namespace hierarchy through SO_PASSPIDFD
or SO_PEERPIDFD, via SCM_RIGHTS, or through file descriptor
inheritance.

Commit ee8323fdc827 ("pidfd: restrict task access ioctls to the caller's
pid namespace") made the pidfs namespace ioctls fail with -EREMOTE
unless the target is visible in the caller's active pid namespace, and
commit 0a5864ad213c ("pidfd: restrict pidfd_getfd() to the caller's pid
namespace") did the same for pidfd_getfd(), following the rule that
operations which hand out resources of the target require this [1].

setns() with a pidfd attaches the caller to the target's namespaces.
validate_nsset() only performs the ptrace access check, which does not
take the pid namespace relationship between the caller and the target
into account. For a pidfd whose target is not visible to the caller,
PIDFD_GET_USER_NAMESPACE, PIDFD_GET_MNT_NAMESPACE and
PIDFD_GET_NET_NAMESPACE fail with -EREMOTE, while setns() on the same
pidfd with CLONE_NEWUSER | CLONE_NEWNS | CLONE_NEWNET succeeds.

The pidfd_getfd() submission noted that setns() accepts such pidfds and
left it alone because it requires CAP_SYS_ADMIN over the namespaces
being joined [2]. That requirement is met without any capability in the
caller's own user namespace when the target is in a user namespace
that is owned by the caller's uid and is a child of the caller's user
namespace: CLONE_NEWUSER is installed first and the remaining
namespaces are checked against the new credentials.

Apply the same rule to setns() and fail with -EREMOTE unless the target
is visible in the caller's active pid namespace. Callers in ancestor pid
namespaces are unaffected. As the check is done before the task lookup,
a reaped target outside of the caller's hierarchy answers -EREMOTE
instead of -ESRCH.

I led this work and used an AI coding assistant as a tool, including for
the patch and this changelog.

The problem was reproduced in a QEMU guest on c912c0c963de, and the fix
was tested there. Of the 39 pidfd, namespaces, pid_namespace and
filesystems/empty_mntns selftests, 38 pass both with and without this
change. clone3_empty_mntns_test fails the same subtest on both kernels.

Link: https://lore.kernel.org/all/20260925-gewischt-auftrag-tierzucht-c153cb3f9f74@brauner/ [1]
Link: https://lore.kernel.org/all/20261117152332.1221-1-arpe1618@gmail.com/ [2]
Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
Cc: stable@vger.kernel.org
Signed-off-by: soovwv <soovwv@gmail.com>
---

Notes:
    -EREMOTE is a new error for setns(). The check is done before the task
    lookup and before the ptrace access check.
    
    On whether this should rather follow procfs: in the test the caller has
    its own procfs instance for its pid namespace, so /proc/<pid>/ns/ of the
    target is not reachable for it either.
    
    A reproducer goes to the maintainers separately.

 kernel/nsproxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105..0c17b87 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -410,6 +410,9 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 	struct nsproxy *nsp;
 	struct task_struct *tsk;
 
+	if (!pid_in_current_pidns(pid))
+		return -EREMOTE;
+
 	/* Take a "snapshot" of the target task's namespaces. */
 	rcu_read_lock();
 	tsk = pid_task(pid, PIDTYPE_PID);
-- 
2.55.0.windows.2

