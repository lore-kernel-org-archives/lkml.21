Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442077;
	b=FaxVhs5kVxOoy6PTkDFS/1+Q+ELl2M1Sqy6hwywYbEGMu/As4CewGwtLGxlTAZjaAeOU
	 zObGmS2F5N4aMFIhPQhpYyHxORcUIGonIH+2XYltWTMUxN16GSMIglU3H2J9Sie1I/Yrl
	 LfuJeSF34Xob2T4CIIHYsFVlF3E5ssNHUp86xEMhW+9Qpdf6ySFB/z7+Nc4KnR7LyTUfG
	 HGmSG7s9kuTCKmLzfUccLO+8Pjrbond1WeWlMeWeghYS7c8sVIwCe0o1/C0IE6WKtki4/
	 VEytPKWwL9+J+ls3obY27EzbrF8WNebHMEX4e+0vDMpM42iNhIblRK+eJzDmJWenIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hZvPZIgFsu7tYpL5LLJDBYDWffp2o2PXSzMdzPEZu6o=;
	b=oGXt05rjNaT5PrxuwAOiBG4mknMdQwRYgHi74UdSimvAM0EBT1SFVtiWRIweDnZn6tKU
	 4uSo5ANxRHeYzqmvtOvOBexKzqsF5+FxMctl7lVMGq5lEQHzRfpyI9T6jqvdKJjNBLU2/
	 +6CnoPGUdIzt1DIgWCcxfZWOHYBtSA89xA1LWdBlt8QvV4yn9KssvbB0GL8SzgriSVpbz
	 Gsv8gLexQN9iNfPhkGdVZ4TBe+4Xj5eFnetrBtxX/bAUXwbMHdWw5UWwcRv+TLjdDgp3s
	 avCfRAgX9XyJ/tt+B+QEX01fziIuRh6cKbU2vBvZBfnCf/huYEp4phOontbgJ15vgDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cKrSqnvL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C37606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C37606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cKrSqnvL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hZ
	vPZIgFsu7tYpL5LLJDBYDWffp2o2PXSzMdzPEZu6o=; b=cKrSqnvLIgkBOcUa4/
	bU/i57shThU0N6bQM7gmIMQ2RZIOqBfILJuWdvs6Jsq+wq3Ny1PqSKC/D+wQ8yjp
	qQ4t04W8viVArR2DWCyv/bTx/wiyiTj8oRlaJEkdGBzBvv7niuSDFboC5e8HVe8l
	DHl21FD8wXelg6SCGgMn1faow=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxqAhxNrO+nsMQ--.19368S2;
	Sat, 05 Dec 2026 11:39:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tglx@kernel.org,
	peterz@infradead.org,
	mathieu.desnoyers@efficios.com
Cc: luto@kernel.org,
	paulmck@kernel.org,
	boqun@kernel.org,
	dvyukov@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rseq: Clear stale yield state on slice grant
Date: Sat,  5 Dec 2026 03:39:44 +0000
Message-Id: <20261205033944.2871328-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87o6b1mbsu.ffs@fw13>
References: <20261202085026.1020727-1-shawnq1@163.com> <87o6b1mbsu.ffs@fw13>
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
X-CM-TRANSID:_____wD3XxqAhxNrO+nsMQ--.19368S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFy8Gw4rurWUCw1UKryUWrg_yoW5Ww1fpF
	sIkr17Cr1kCr18CrZ7Jwn7ZFy5u3WxWr42kF90kw15ZFsxJF95trs0vrWjyF18ZrsakFW5
	Xws2gr98uw4qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrXo7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gGhr2sTh4FA-AAA3-

rseq_syscall_enter_work() can set the yield result before ptrace or
seccomp decides whether to dispatch the syscall. If entry processing
aborts the call or changes the syscall number, the syscall body does
not consume the result.

The return value is valid only when rseq_slice_yield() follows a
grant observed by user space at the end of the corresponding critical
section. Clear the result on the next grant so an aborted call cannot
provide stale success if that grant is revoked before syscall entry work.

Document this userspace validity rule.

Tested on x86-64 QEMU TCG with
CONFIG_RSEQ_SLICE_EXTENSION=y. The regression returned 1 on the unpatched
kernel and 0 with this patch after a grant was observed and then revoked. A
live-grant control still returned 1.

Link: https://gist.github.com/shaos26/525e502547c0fd673e93067aed7f6d88

Fixes: dd0a04606937 ("rseq: Implement syscall entry work for time slice extensions")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 Documentation/userspace-api/rseq.rst | 6 ++++++
 include/linux/rseq_entry.h           | 2 ++
 2 files changed, 8 insertions(+)

Changes in v2:
- Clear stale yield state on the next slice extension grant.
- Document when the rseq_slice_yield() return value is valid.

diff --git a/Documentation/userspace-api/rseq.rst b/Documentation/userspace-api/rseq.rst
index 8549a6c61531c..475fb023f4a7f 100644
--- a/Documentation/userspace-api/rseq.rst
+++ b/Documentation/userspace-api/rseq.rst
@@ -191,6 +191,12 @@ leaving the critical section to relinquish the CPU. The kernel enforces
 this by arming a timer to prevent misbehaving userspace from abusing this
 mechanism.
 
+The return value from ``rseq_slice_yield(2)`` is valid only when the syscall
+follows userspace observing the granted bit set at the end of the
+corresponding critical section. A call outside this sequence is invalid; its
+return value must not be used to determine the result of an earlier or
+unrelated time slice extension request.
+
 If both the request bit and the granted bit are false when leaving the
 critical section, then this indicates that a grant was revoked and no
 further action is required by userspace.
diff --git a/include/linux/rseq_entry.h b/include/linux/rseq_entry.h
index 31ce349ed42ce..7806fd8c51bde 100644
--- a/include/linux/rseq_entry.h
+++ b/include/linux/rseq_entry.h
@@ -174,6 +174,8 @@ static __always_inline bool __rseq_grant_slice_extension(bool work_pending)
 	rseq_stat_inc(rseq_stats.s_granted);
 
 	curr->rseq.slice.state.granted = true;
+	/* Clear stale state left by an aborted rseq_slice_yield() syscall. */
+	curr->rseq.slice.yielded = false;
 	/* Store expiry time for arming the timer on the way out */
 	curr->rseq.slice.expires = data_race(rseq_slice_ext_nsecs) + ktime_get_mono_fast_ns();
 	/*

