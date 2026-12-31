Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709202;
	b=GWNrbv48nTtnMiESBKyqlVVm96FUVWXYvkhvxyA8oN5N8moRdBSLVfzrOOTyYUDlL2u+
	 daGsiznBmiKt1g65rCB9j1GYc5C7j9TxKhtywvvcTTGRByR1jbsY25R0QcdvYTN6M5W6A
	 AEIAm7rWqYktLBkGxHi+pjWH8oVJywuf57Od7DZqMm8poabqC4ojC7GaS0Hq3lP4POpUs
	 yM4po5dITXTIHPCzNl586XpBbKOdDttf13corUie1GwhDs8/6F8it77Uw5dxW3eS36AvS
	 UvoeoYvOt9iooKZmUXq/qkpPGAI4UXKx/gSjIqQMe/fa8FImr8ovFqeUHYq+YuXCLIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709202;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BJw+Wcpkz2g04IhJOX8GS1cgpv/DfrpYpOJieN+Kd+U=;
	b=beStk86H5Ci/R/cbxoQOTi0UHb0HmQPd6GnqLCpe4n8/MhaOZshTishq1Nk6nJqF5aiC
	 zgO2rB9Vf6LLBoPolFwKZH877tp4AwDYFEaUIGFNk4y3mOMJYokcy1ctUbPuoo2NrTTxg
	 udqV2euaq4MYnjaOiC0rcHHRtqw39Vwp7ctK6OILAsGInz9qK+KIkI7MxGvlbX5KrZMvh
	 K5UOA3hPQtstb96la+XxkA47GEEL8PyZciPhngxEMxHbB3BqmZBUINcXlB+Lg2ZLyBJ3a
	 JLwmYVIdBP6k5bOr/uV2g/xuGnwjD58qOSbHqu/6Tewqub9bnKLrY+9OGuleXScbg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="YBHJV/NF";
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADCC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YBHJV/NF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798709196; bh=BJw+Wcpkz2g04IhJOX8GS1cgpv/DfrpYpOJieN+Kd+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBHJV/NFNOlnEJULWXzNG0YUV1TrBZX/4QHQX0b6bojIIslxogfkzxsWjI/PzNFXD
	 43GjL9N1vGnhJ7KaeJY2bArhwyAsu7pEvaGlSx7VLeXsI79RUyFgNwrONH4HZSyrk9
	 amxPiKJRBq1HWXj7BewdPN9TQbf2co3BzG20FY0M=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 6A284E18; Thu, 31 Dec 2026 17:26:34 +0800
X-QQ-mid: xmsmtpt1798709194tzpgs58z9
Message-ID: <tencent_4B7A85655B1EA0C91CD7428C7602C05D5805@qq.com>
X-QQ-XMAILINFO: NwU6Bou9okj/Y1n/u2gwTvFsDAtNaEAV8cGcF46T+efSQQCR5lmj5i8yOOFey2
	 fges5el66dEvILvOs5VZjw+sIoyi5i89r2XOv69neYXUQYchFB9dqxa5X/802n+pXMJyAMjB5vz4
	 zPimHDJ3pwyjuE1glbqfJP4RKKpdStegzTdZnSICJ/Phw4nWASgBF3dZPVuDc21fFkWW5Vv+Gk9W
	 EtwpAR+ZHbiURZa/sDre/i46kcdUG9bDDrGjr32BOvDLXNUPazT7qCYhbhAyC9H23AkJGeKQ9zPn
	 MuTG3EZVcdFtFXme0UVwtVsIdYmRIvfvf8aEE7Z2ClwvoyfvIX6ivpjqU2vnQx2NgMBpamwrQCEY
	 iXjcPGxcsAElJxAQ3jDZUsBQ8Zg/8zCylCLnCfJJqOGiysikufYtLzmNeeZUqgZyDTAwgcyFH3qd
	 0ftQajZrhYSSyEH4fNlcqvi/dUddpKKypnYSykdD9SABnCdcjx+sssHTxuUQwqiB4sEKhWyzC6A9
	 j07HxLrbkq/Tf7P5PAX9LmZuIsY5OG3ZsSUkmFylmI5QlsekC7dTTQP+LjO6Dyz/nf1bgUPHvyoB
	 7G6xooqccLEDC9gkD9kv+OIKEprmhLOnYMkmsP8D0BVbYVZ1BdPT3oFpz07OLbEoOM4glYKsRxmR
	 A8DWwnv7VxEDmEM5jkniHtVwi46xJx2N5L6SzMZU36uvJVX6c62jSnhkoZ4ErkusegXvTIxlXij8
	 yaOKXyihm3IQwl3w5vjvMBKCx5z3VYx7EpNO98RrNacA6RwCl/sbgAU7b061wHOumjkByJ6N3+lN
	 ufRo1mbrrq/Aq4YM09dvOVoC0diw6ze4qIxqsz/Ure97T+3MhEHayva/xLR158De46GPThuA+tYZ
	 V+O+ZP2BOoYoCZKAN5eB4otqBejsw8+mOGBBfkJYgAAOG8pzcmLUO96TOlO/v1n/beFZzF0vNK5j
	 CxqWCMz3AAdpGVs4TL4dPI30Bbm+tjiKwlXDuUHE2MkVZ6yQzzgvWD/FfHaqZeaqW2fF/kLsVvsh
	 nFTMaRC6XTcsJuH1NkkHKjbDK0ZZNatuWW7mREOCH9C6KVDQXYoVDwrvItRWAH6/iNRvdErL4iWc
	 SzinUD
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: linux-kernel@vger.kernel.org
Cc: syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com
Subject: [PATCH] sched/core: Fix KMSAN infoleak in set_load_weight()
Date: Thu, 31 Dec 2026 17:26:34 +0800
X-OQ-MSGID: <20261231092634.1773128-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
References: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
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

Commit d32960528702 ("sched/fair: set_load_weight() must also call
reweight_task() for SCHED_IDLE tasks") rewrote set_load_weight() to
build the weight in a stack-allocated struct load_weight lw and then
assign it to p->se.load as a whole. On 64-bit, struct load_weight has
4 bytes of trailing padding after inv_weight, and lw leaves those
padding bytes uninitialized.

When the else branch runs (update_load is false, e.g. from
sched_fork(), or p->sched_class->reweight_task is NULL, e.g. an RT
task updating its priority via __sched_setscheduler()), the
whole-struct assignment stores the uninitialized padding bytes into
task_struct.

/proc/kcore exposes the raw bytes of current via the NT_TASKSTRUCT
ELF note: read_kcore_iter() memcpy()s the whole task_struct with
append_kcore_note() and copies it to userspace, so reading /proc/kcore
leaks the uninitialized bytes. KMSAN reports:

BUG: KMSAN: kernel-infoleak in _copy_to_iter+0x377/0x3550
 _copy_to_iter+0x377/0x3550
 read_kcore_iter+0x1711/0x3510
 vfs_read+0x903/0xf70
 ksys_read+0x23c/0x490
Uninit was stored to memory at:
 append_kcore_note+0x1de/0x340
 read_kcore_iter+0x1508/0x3510
Uninit was stored to memory at:
 set_load_weight+0x237/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Local variable lw created at:
 set_load_weight+0x48/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Bytes 672-675 of 11988 are uninitialized

Zero-initialize lw so that both the whole-struct assignment and the
reweight_task() call never carry uninitialized padding bytes.

Verified with the syzbot C reproducer on a KMSAN kernel (QEMU,
clang 18.1.3, base f69035c81d74): the reproducer triggers the infoleak
on the unpatched kernel (2/2 runs, identical signature) and completes
cleanly with the fix (0 KMSAN reports, no other BUG/WARNING).

Reported-by: syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a00750b3a4f09c3b8092
Fixes: d32960528702 ("sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks")
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 kernel/sched/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0547007085be..d190350b2029 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1565,7 +1565,7 @@ int tg_nop(struct task_group *tg, void *data)
 void set_load_weight(struct task_struct *p, bool update_load)
 {
 	int prio = p->static_prio - MAX_RT_PRIO;
-	struct load_weight lw;
+	struct load_weight lw = {};
 
 	if (task_has_idle_policy(p)) {
 		lw.weight = scale_load(WEIGHT_IDLEPRIO);
-- 
2.43.0

