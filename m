Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452394;
	b=ehxRUX8igeHrJjpctjNeYW2wtpfdd3aA9ql4p1LiVmqc0/1K80CII0GhhuTIC1rQXAMr
	 9o1oaNW6Mpl2vtcjR2yX5/9Dllgp1QoM1YRO6hYNIodZMpJHZAeCGp8jE2jb+fFM53xcm
	 uIBJE0Pq1MYPW4tTetoGXmq2gS0TyOHKqs7nqt32goQAHW11mdvclLP0ghOKz3Igvf5Zl
	 0QgJkOi7axw7LZjw71xNDHeoW38omDDMGkwBG+a45KMwxp/VG+peBeR9I+e0tpUrzheCO
	 Lw5yIvFb4lfJM+3LQetfdkcQUOQVCL4x1HjiNNH/QhA0u8mvT3BtL4lDw0P0OMp/deQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
	b=ZByHlovC3hT+evI+/COsQDz8WqVA9Qd5FMhFiXwMvZw09LpyDMxQ7/AcX3fLmjP/UD3B
	 DHfMGj+TEXFxLF9GWPXaMyvzZuc//RSqgsOjiY/nR1nEoQghA04C9whKbudqA4Zhx4DAn
	 Xkx6trqzVrfKbtCeV1WwT/NyqJpgR610b1SuFIpa3vpkTRKG0NvFUjP4FBqPDwcAMnD5I
	 pXGy+Qshl6rZrxkhDaGvg4olh/2FrHYdd5ixob79KjUT8sjtep5axIjNGu+Pupo20H+w1
	 ERg4//ghglnUygHyUjxzRxK4YmDYdBcOm+D6Iw947+kLrv5ZU5gS8CuMYxY71mCvTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F69606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOjFQ1DF
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2758646eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452393; x=1797057193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=nOjFQ1DFQxQA1j8COKpKBotRm8fHpRq0o1GK/h8/oqnSOpA9c3GS4Qf1/UFI/Tk3Ew
         c9YhH1gYlGcDcsN/ttgaBaX1D4yrlxk37DZloVzcpnBo2+ZGmdDqCM9rwEJX4QsFARCH
         3NQh8BJPJPPMwdsCYbEFIIDRvGxLoL+t7qwKcuM+jw6wMga+7+1nlw4OR2/DGvRsxp5+
         fe+8SIQtn/pMrLwWdgX9M4kJDEgzgMkQQ3E9fC44S6Mrd1sRozllD4vMi0WDxZOfJ0Ea
         Q0xMbuebEYeRYB8X/u8G6/HnDm3MboqXouO5zJGbIe0sEoGzPfmJbVuGfC048luxPMc/
         4VKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452393; x=1797057193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=up8Z2N3CoksAKJuQdY/hDjal4fZoI2iyCn34S6HEhfEvzQmbtHrZ5EJfgyQfXm5Pjy
         dldMPrdZwExg1qVBdy6WYo3M66wsMGGKWhyysNqTZkSEtxAnOBTLTvjlLhZbXrG9/Imv
         XmrUdwFAgSO0D7sH28d+h2s2DMGIxrSr2kZeJjnkJmKMXTLRONV+Ua+peaWHg0tQ463I
         iPaImKUD5zVV4K3GoARzclrRoxeE7HPcAo8h0KnFc5kbAF7bYNyYL2y+v5v08keqvE3K
         NC5/PdwYzJgZfjrLM3udbA5xZ16rgwmzlgA6SFE1aeG48vAZVS8NiByAox/CUuhEwp2S
         YM5g==
X-Forwarded-Encrypted: i=1; AL+hErEpduElZKLLZsBd+az5rgOVN/yUSj6jKKdjo4AGohWFeI0Q/hoHDZ1qW4lMtD2Lk2W3oum0cxd3rFGGvrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1iXAlpeDEUPR4CfAA96/dWZmrt9PkKe4vyOCdsaRwYSByc4vO
	4ncliYkbf7jDKgi5M6RXHHvhfj/mPaxVnaaAxL3i0hM8yJXzWgCNKdVF
X-Gm-Gg: AZFdTZfH8L+uFmBZGEerf/P7f1SR1Zw92Cab2xeraNfaAb5ORZbQUJyvXBB3jFC16/W
	kMCw+Eq5i42q97Hyj0UUr8oJ+hmdWVywkmj4OmwI6D1n803LWyNvnAGMcJHAoTgQP6RsZ2kLxPi
	OCumRc8pn/oUUqWI2ntqve13evbxD9wca2NFcnz6V5pRgGWoOEUG7hPF3+v+HE+50cncsOUhU4Y
	zMLRWvchBCIf1+v/XvELz4Y3TiK6PoXEWCCVZOgQ6iR4OKPCGy38Q1V6fURN9xS/j+DD+97gx/i
	HWVojau6sgGBL1fFY3Wl4lYd9pSp+Oxf96Myoa9SRKeBdPPqtqBQt3+K3ASGL0gjqm8Wuxvm/rJ
	dfX6m686xjXppKRkQxmiQU49qPQhAqU98HXcPKZg8v5Yv5FFtNeMTMSCUiX6DOBuh7yn1/Vrwo2
	bI0eR5smhKMGpAYjVgyCHIea79N3TaUzoGRfCzxWQ0oCZGOhlvyXGjnmWzEmdO6tsBmTmNhJ4ji
	h0GfvuUyxUB6F9YzcTOJnvaQiZjM8yZVg7Cw3evF3Tfe4nW4CtqfFqQYeY+asLl7EjnYJe4ONek
	qJXu0xALJzawG0Pec6J41F85f1pBYnOhJ3gtBqTUxKCF2i7UIomQ9/kJTiKl5m1G694=
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr5398598eec.7.1796452393097;
        Fri, 04 Dec 2026 22:33:13 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Brian King <brking@us.ibm.com>,
	Russell King <linux@armlinux.org.uk>,
	Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	GR-QLogic-Storage-Upstream@marvell.com
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/9] scsi: fix missing locking and dump length checks in several drivers
Date: Fri,  4 Dec 2026 22:32:20 -0800
Message-Id: <20261205063229.2518424-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 9 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f), except patch 3, which needs linux-next.

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (9):
  scsi: bnx2i: Hold the session back_lock around iscsi_itt_to_task()
  scsi: mpt3sas: do not keep an enclosure pointer across a host reset
  scsi: pmcraid: Take host_lock around scsi_report_bus_reset()
  scsi: ipr: Skip dump entries whose length is not a 4 byte multiple
  scsi: arm: Fix eh_abort race against the interrupt handler
  scsi: csiostor: hold hw lock when issuing port stats mailbox command
  scsi: fnic: Hold fnic_lock for the oxid calls in the FIP timer work
  scsi: qla2xxx: Hold qp_lock when completing command in abort timeout
  scsi: target: core: Fix PRgeneration race in REGISTER AND MOVE

 drivers/scsi/arm/fas216.c            | 11 ++++++--
 drivers/scsi/bnx2i/bnx2i_hwi.c       | 11 ++++----
 drivers/scsi/csiostor/csio_lnode.c   |  3 +++
 drivers/scsi/fnic/fip.c              |  7 +++++
 drivers/scsi/ipr.c                   |  3 ++-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 38 +++++++++++++++++-----------
 drivers/scsi/pmcraid.c               | 13 +++++++++-
 drivers/scsi/qla2xxx/qla_init.c      |  6 +++--
 drivers/target/target_core_pr.c      |  9 +------
 9 files changed, 66 insertions(+), 35 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

