Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245587;
	b=TSbe6NXVuDK81V2FSjEm5r+QUc93mYva5twlKoJs1ig/gF5JCW5PS+pSNsVcS7NvDlzG
	 yODsXLOxO6wmvr8UrZHJEEPAahGrBvM0JQ2wM4ejmoSHeggQUkyNGIiIYtiaUGjTbHRcW
	 ZA0tSol+NnxtgpNofKkNyzUUD6X9W+0EHpLhuwtR3UVtzRnQ2/G6RzAz8cFNY5QOOQHnT
	 WA8zxcTw6fv+Zh0QqNxxyMp7SVUzexMX3vTjjLHTW/CAQ92FF2YFtrKX0gwF+sfbqo/+h
	 ophc2ZEs2V1tHw3mrEwYoJZpprI2X/SstsTm3BXxORKvHa2M5vRPSX/ZhVTb31uW64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xr558uYs/Bsc2z4H9gkWD+LzKjnFlcT9V5m0z61hPJE=;
	b=f90h3IqnkZC0Z/D6/l+zLvRV9tdtWCpiJ6UgYbHtlvAj6QNc1AymPyeSzpFiq1ujqGAO
	 PZ8oVMbKo9k8IqdkpRk4ixfEhwwxU7Cr1RLENYLmKEHMm9zgpPhCKIh2d6ZB2uW1ou6eh
	 A4Gwh7lf7OFsc2b38vxL5jR1HUXyBuZGC6EXZtgsQCGf9x1oUcz/C6vKF18Gj95fKqDef
	 YQxNLv1TfAlfCkoNqwF5NYr532Kwla4jGAumOBCJpejF+uV4Vr1V23AC10rsMLofiHixw
	 EKIWog1A4+WPDQXY8GDQeIbskJoIbb3dFfV+8VxwfQLC3m2pnLNWYtB0jbQwR8buMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2lL0ktv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D62606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D62606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2lL0ktv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6410679eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245586; x=1798850386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xr558uYs/Bsc2z4H9gkWD+LzKjnFlcT9V5m0z61hPJE=;
        b=c2lL0ktvtlFBya12WdaRhGC6H+6v5TZSXpH7IZD2mzU3e0pMk9eUKbAuoxen34f7MA
         7MXxAQNsWc6tRfb4gvAxriTO6SpJqqQENZARUVr/58St3WP0gg/4IhidS3dBI1+yURPP
         f5NtC5U5eqx/9TExq6BCeSx5T551/gcAwISCDZqeXiyoClJyUjLR8bvsE/3w5suMs0RM
         1fPI8luRjnUxoYu2HH/zPncWj19JEipnI9T+zcANy0211UtdmIKf05nYSaIHxIaUazc/
         B/Bf+re4E1vDPFfI4gG5KMnZeR986y91g9N95Yrm7tQS+HUCUHMxlDdxdf5/AX/n04XK
         B4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245586; x=1798850386;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xr558uYs/Bsc2z4H9gkWD+LzKjnFlcT9V5m0z61hPJE=;
        b=b/wiMHcQbzpC3hilxuK77MewYOpT4QHqSoi2OKNfjJKcOcPyW8Mhq+2kaIAeiwobeX
         apDSdZhsGzMa0PLVdJuCu4yJsyAoYrRz+HkEM0yhkI7UKcSqzpy3L3STZwglPbDJzG2J
         S/uOn0fnT9COMBrreSWd+7i9yFdg5OGlEpxccmU6sTy7obXwqXwZEYs89yB6zLr4sKoj
         OWe9jd7PeKSNQPRdP0bRZ3VPM9wcFzeFY0sS4zBGTFWy34YY1ZmQoF4ILbM+Ld+OtK22
         TzoBCcqM6iFhObzu+/fwVBZ+4XQjJuziSZ3uwiUa4Cz0pzsm+mNbyw4JcYKCxQ8mHcWW
         eRfw==
X-Forwarded-Encrypted: i=1; AL+hErERMz0VhJu538ARq5HqyZqtsoU4gjIeJhkfWlZQDW2/PBuT8jykCaZPIjU7ZQiarD042pJXLLIFSIn1JwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu0zBWGNdc0uRllbcd/2dKfvFNH44nK081Do4OGxl2xf5+Ro/k
	yEFG/kmUyQoXOy7Zgkb7xcLwg/W0tyWQMRgMUDo0uACeBIFKOoghUZi6kQK4RFpr
X-Gm-Gg: AZFdTZdwYpZZMaHYSDbgqeZ0MJYsbJFq7XEGd9/sJmxpYG2hVCMgSjpWKHQtZP8blJB
	O4bTjvOAL/C5ZcLBQV71geIZW7FGE9FkyjHqOYZegPDTScjIU41QfplTQDQSgGbvlls6v/4M4gF
	jlg6n+YsNbYO1V4Zl8roq3rGdQ8e/5pilZNqIz5vYp3qihZYpCThabfT62DtP1SVfWwQL/hWf4s
	U2lsx38LVf0XdQhzBAvg/ENnvz/V9A8UkUJJ0r8nqzkkoIDRUzkNgBXKp5WuZG1aLDwePvQcjwF
	FHCML1AGkfMBMMZ2wg3vCpmm/RSHB0Buq+EsxqwMYPYkPxuNmGgcWx8D8eHqZ36QbT0H3beknWT
	IU+6v9VzcRQD6xfxShiUdXSXYmbxLP9hhYNKr66LFoo1zuPdnESExR73saBKznppVTqeVk0yVSf
	C9b0jcE5XcSpuUMt5BMAZ5y3YNKbCAEshRyGwNSjMBDaJhRCh8DZzQAX4ADU03Uev49LwSVq6O2
	4If2ydASDxkBx1l3rKmFA2JgXQzujCXON5Pn74o12tu44g6/a5bFZfL2N5GBamvNNopLoAD5vLb
	E+66ONOh9uvB+HwSJZvgg1nVbhIITobmRsYX1aGHHJvvcsvCmTeMVXrAoguiMALrpZv7j7OK1Iv
	xcLrhOs663VXzMkl/CA==
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr18467339eec.17.1798245585578;
        Fri, 25 Dec 2026 16:39:45 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm16317825eec.22.2026.12.25.16.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Fri, 25 Dec 2026 21:38:17 -0300
Message-ID: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under a Write Exclusive reservation, core_scsi3_pr_seq_non_holder()
lets a non-holder through for any command it does not list whose data
direction is not DMA_TO_DEVICE (unregistered) or is DMA_FROM_DEVICE
(registered). The direction comes from the fabric. Tested on an iSCSI
fileio LUN with emulate_tpws=1, without [4] below: from a non-holder,
WRITE SAME with UNMAP=1 and no data-out discards the holder's blocks
if the non-holder is not registered, and WRITE SAME sent with a data-in
buffer discards (UNMAP=1) or zeroes (UNMAP=0) them whether it is
registered or not.

This series applies on top of Sujal Tuladhar's "scsi: target: sbc:
Reject WRITE SAME without a data-out buffer" [4], which rejects those
WRITE SAME commands while the SBC emulation parses the CDB.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, plus READ and the
read-only SERVICE ACTION IN(16) actions when they transfer nothing,
and keeps the explicit PR OUT conflicts. This also covers passthrough
backends (TCMU), which [4] does not reach. Patch 2 rejects UNMAP with
a parameter list but without a data-out buffer, the same check as [4]
for WRITE SAME. Patch 3 allows VERIFY and START STOP UNIT (START=1,
POWER CONDITION 0h) for the SBC emulation. Patch 4 validates the ISID
in iSCSI TransportIDs.

Changes since v3 [1]:
- Patch 2: the WRITE SAME check is dropped in favour of [4], which
  makes the same check and was posted first; only the UNMAP check
  remains, and the patch is retitled "scsi: target: sbc: Reject UNMAP
  without a data-out buffer".
- Patch 1: changelog only. The WRITE SAME reproducer is described as
  on a tree without [4], and says that passthrough backends still get
  such commands; WRITE SAME and UNMAP with a data-in buffer are left
  to [4] and patch 2.
- Patch 3: Fixes: c66ac9db8d4a instead of 1ecc75869226; VERIFY and
  START STOP UNIT already conflicted for registered non-holders before
  1ecc75869226 (Sashiko).
- Patch 4: changelog only; twelve hex digits are the only ISID form
  that can match a session apart from an empty ISID, which becomes 0.

Related: Sujal's "scsi: target: core: Reject a data buffer with no data
direction" [3] rejects, for every command, a data buffer whose
direction is neither DMA_TO_DEVICE nor DMA_FROM_DEVICE, unless core
sizes the command itself (TARGET_SCF_UNKNOWN_SIZE, as the USB gadget
does). This series covers what that leaves: no data buffer at all
(DMA_NONE with length 0, which is what iSCSI sends with no R/W bit),
and a data-in buffer on UNMAP. The two apply in either order. Neither
direction check rejects the USB gadget's DMA_NONE, unknown-size VERIFY
and SYNCHRONIZE CACHE (checked with tcm_loop changed to submit them that
way); reservation checks still apply to them as to any no-data command.

Tested on v6.12.113 with [4] and the series ported, with and without
[3]: iSCSI with two initiators and tcm_loop with two targets, the
probes above and the zero-length reads, UNMAP with a data-in buffer and
with no data-out, the no-data matrix for types 1/3/5/6/7/8, the
TransportID cases, and the PR suites from [2] unchanged. With [4] alone,
UNMAP with a data-in buffer, or with no data-out from the holder or an
unregistered non-holder, still completes with GOOD. drivers/target
builds with W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, keep [2]'s
registered_nexus declaration (adding read_cdb next to other_cdb) and
its lazy lookup before the "if (reg_only || all_reg)" check.

[1] v3: https://lore.kernel.org/all/fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com/
    v2: https://lore.kernel.org/all/5813530f-317e-4164-b85d-9e03d36290b3@gmail.com/
    v1: https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/
[3] https://lore.kernel.org/all/20261218123026.88326-1-sujaltuladhar1231@gmail.com/
[4] https://lore.kernel.org/all/20261218120334.45074-2-sujaltuladhar1231@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: sbc: Reject UNMAP without a data-out buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c |  57 ++++-------
 drivers/target/target_core_internal.h   |   2 +-
 drivers/target/target_core_pr.c         | 121 +++++++++++++-----------
 drivers/target/target_core_sbc.c        |   8 ++
 4 files changed, 95 insertions(+), 93 deletions(-)


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
prerequisite-patch-id: 4f83706ea2fae814baddca671250c231e850cdd7
-- 
2.55.0

