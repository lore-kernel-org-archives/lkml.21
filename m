Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640532;
	b=fpGq5TVGaeCBPIYdxW+z6P7QlRNsZXYieGyY1fcZ6qDdvU0bQM+uHuRlSSJxX1rLaOaK
	 A13Qi2zVlE4CKrEapPGdMB90NL82oegV9IcHi0V60nvfWE2NOet4RX623sWQGAo3R2M4t
	 DHN1KnTev4Rs/ZC4LyGDOhvNNXQGKrSlfHobmIDu+nAaQbGOaQu2W7o2/RlHuttkc+OhD
	 ajFUiOZdg+m+II5Dx6MtYHkyP51V6JeTQbfqf69NpwtflnIkXPDrPfShAffDAO0Q+GrKI
	 e7ClAs3lJH+hz1Jz7E4bl+rTfjEE0xp62y7c0YqRb9bSC0boY4941oB1F5qc9/6gNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
	b=SK3j3r4ohG0IsZX3c8iLp7/8p6FeYfpb6XBlDY81ee3G07a+Bzfv7WaeO0rbCEX9H53i
	 z6lbIbIYxhprw76ZruUvAZtq+OqjYWkay4NkJbYGs+wRrrpCfTsDrDbAcnZog8M8GGQ8x
	 OrBpc9e9Ju24K+ErZSviwFlIeI2EOEqi2T7IrUx/P3KNK3l0A1bNtloGZZu6GhBz4Kbzy
	 plfFdiJPnvRN1C2oN7jOYLX1Daw9/3rdVdVsoJA2CQGV+U0/0L9UTySE0XHqLahs1VIIr
	 qDTgJr2KtdY/vrGCIMRN1Sh1QXwzK7j/nqccWBpNcAT87lyuP6NkZdsBeR+di6bwWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwh6t6Ov;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5318606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5318606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwh6t6Ov
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce48c455f41so1629637a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640531; x=1799245331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=Lwh6t6Ovj5mM2WvoKW/9xbFLsBOK8DFzHU60yRfuc31A/g5sxzO/3WVDblgi9WiB6q
         BBxcFmRDB/EcWkLg30gfBahlmnHlePk3L8WGCGEckmPiQfPSh7utyyeQJLpBZxQ1eN2O
         IfdRjkbP/135ApXW98IGDt0DqXhqFfu1rQUosTWpbWCLnp9RwiZQm++wGfFv+zYlFp2D
         TFFA3RW687dpwSQibBY9ORKodLWBPVbVk4ErX+9pauSnojZerQaeDHQiR45hv/nza4z4
         WGPaQp0hhZJydCqXLN68HSy9eUOcGURt8pg/DG083CjRufaOvDKxtiufqHKmdotLcUqo
         NDUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640531; x=1799245331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=Z2tuxHrrIr9dRkTaExZFgaREaugXsn400VQelvbw9eFt44VkXKD4bbhy5VyG0QNiHG
         lZSsBjhF8IgmGGP5gntb4fXy/EZwXrN03KqaJayCayu0kpj0O6neSfRXROjX5Xtb1lpj
         YU+xkG6Ibyi0svwdWnmjAAfdA6rRkkgm55+0sOFG9akY0uWHvUXkcTlftnKbheg1Gh9A
         EmephArC59XvlOpeNuGszcMBf0SRYEkpFMm6DI0nJ9G4p5v/jfn9okw3UDSMgxJsjNbx
         JnmH5X1M7S9iv+7CfjYw8YvP6zr1nzxEDGB7WJSyN0qE8CoctXAHV+lj5M24IzihTVJt
         8Avg==
X-Forwarded-Encrypted: i=1; AL+hErFfMq3LPz74jjWDeORgenmtKS8QOqs6z/6Y+CHZEU9BySn3d5XgCiBzrzZMyFvnur/Arg7Q0bI7g01R+YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV87ffaAwuNU/z22XhUZscxaCja78vUELIimkCV2xdqfWSi24Z
	ZI23w9GPNLTgsZ9vt9fr0FbRN6wiVqjilGFaddPftpVv0gtMnOz1gvGY
X-Gm-Gg: AZFdTZelwwcQ4t8gDUnDCNVR4HmsYCwTHMe0tDAiPAGoBQ2ZNIt/IICXl6uDieR+3y7
	PW554ZhCkTHgolNM6GagYkc8Fo0xSpSEv2o/XsNgQYgSGEhw/TzvV+iKMQ53LVxZJS9UYoGhxw6
	D1+GALmpVa2oIYaT2vOip/zwA+ArWrNR10mO/JO7fdDIXBpSmidtcCK1cRMVI0Z+eTCSV6Nth4P
	bkGALKlYh/1B5nT86Q0Fi/11PmGMT8V/D8G3MIR9v5GF7Hg3yu8dki+05pLIZ5XMJD59jeXvEh2
	GzWNnBAQ17jLE8WLYrtXMgK5N7Xs57g0uQ1MPNA5rznvSRGonnDLsrgrdoWLBTkiGZQJQuJVQ0t
	w6nMA+n5cZ/FrxJHPF2EKw6bDzKJMTy+fhuAs5XSa8Efv1xQsKs2/3oZHCgW8hCcUiJb0oMkmzC
	a5h+g2iQ5LpFobsg5Iq2aHNgYx+vYfgigt20NRuLbaAjMeqD/4+ex2SftDxj9e3bkO4/QaWrh6l
	udL1+fkMou5F46VH/NMlIbHvuSKIHGlTJr437errLJicE/MOn7k5gJRhRtM/6M/Cbo4rBLT5CPz
	v+lVeMVy+ETlvYmuWhao8nAw665Gbf5zNWUfpN8O+4oI6LTRTCP0H512zBE=
X-Received: by 2002:a05:6a21:8a84:b0:42e:7dd0:12d2 with SMTP id adf61e73a8af0-430daddbcccmr29855529637.8.1798640530817;
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bfeacbf6sm361103a12.24.2026.12.30.06.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix invalid private_data access in glockfd
Date: Wed, 30 Dec 2026 22:22:05 +0800
Message-Id: <20261230142205.647388-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
including O_PATH files, FIFOs, and device nodes. For those files,
file->private_data is NULL or does not point to a struct gfs2_file,
which can cause an oops in gfs2_glockfd_seq_show_flock():

  BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
  Read of size 8 at addr 0000000000000098 by task repro/73
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   kasan_report+0xe4/0x120
   gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
   seq_read_iter+0x29d/0x790
   seq_read+0x20a/0x280
   full_proxy_read+0x9e/0xd0
   vfs_read+0x141/0x570
   ksys_read+0xd2/0x170
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Check file->f_op before accessing file->private_data in
gfs2_glockfd_seq_show_flock().

Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index d22a088..eb44110 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
 					struct gfs2_glockfd_iter *i)
 {
-	struct gfs2_file *fp = i->file->private_data;
-	struct gfs2_holder *fl_gh = &fp->f_fl_gh;
+	struct gfs2_file *fp;
+	struct gfs2_holder *fl_gh;
 	struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
 
+	if (i->file->f_op != &gfs2_file_fops &&
+	    i->file->f_op != &gfs2_dir_fops)
+		return;
+
+	fp = i->file->private_data;
+	fl_gh = &fp->f_fl_gh;
+
 	if (!READ_ONCE(fl_gh->gh_gl))
 		return;
 
-- 
2.34.1


