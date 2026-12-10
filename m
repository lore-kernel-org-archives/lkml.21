Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893764;
	b=BFrSm/JNfK+IOLFRkx2nix9kbKf+Ythowo+5cLfIzTvivU9zqyxZHGKB70GB02kkWHR+
	 +c2sc6SY6W1cFNoDqpVF/TdomPMkz/nUjLDXP/n9X5SiTxldYjlEz5aepwXwiNxXZs/qK
	 r+xqU8S2RgQFYvy9fgwlv2QJWa/+MRo0qy7VU5BK4YLAm6oOWowenJLvzkiNgST6V+z0i
	 RjOPOP88XPZzri61Dqam5ES39IXVE0o+x8gkwZzAVZxz3jBdfv03ye8SyPqgIjS89VthG
	 0oJSr9EJxLYHZaP3T43WVSxeOiKRRXA0N8pRFdyejkeNKQbtTtYpw773VXDPGm8nS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893764;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=s6zDKakrYDaVG1k2+3Qx/iLzYQa9PxcIE0TY7ChC9ds=;
	b=3TkCj1aNM2zv6rIhTcDe3i2iSi3iOitFMyaf2kj2G1UZgGnxVBFMs/asU4pgsayatstE
	 yUq68qfCQD33yS7CUO0V4/Ah40/wG8WZF0a96ploX3pFCBQeoWpNrVotkmFiUwXyJD2kP
	 4tsALkWHt9lTua40qcOLxqu0Sg2Wju4t3cHBWaLSXucTdSgSGpfyl5d5XzhhvQNuBzzz8
	 b8H/V4NtgLKq3jI2fy9gk3djp2w+g3iU4MxeRhuqV6uAk779kA0/1hhS/LUbNfEKYwCYQ
	 p5+9LnvJEFRTZuklfz8vnNaOMTWBPUTRLte+H9V56haL1VByaFqJtQeDPUM1XMEp6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJpIoEmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781A1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJpIoEmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0365B1F00936;
	Thu, 10 Dec 2026 09:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893764;
	bh=s6zDKakrYDaVG1k2+3Qx/iLzYQa9PxcIE0TY7ChC9ds=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IJpIoEmGntX7mseN/0sMm/+b5Qy2x4XLWJMWAx9EdHmKUw09oznKoCy7rIyrug0Vq
	 a5Gvz0N67iZSJbOB6RFCYGQ2fH2w4QGk7ScvRGM2FfIPimKfCMJjKrf+K/d+jF7whM
	 jd/FFZitbx0nnGxQN+kfsBeK0wc0ptKCWW3tAPNwJrWCdqeL3fG02N1amtmHC++950
	 SpuxskLizFA4nSTZ6tbio61nRLFf3IxmyqzeiVuBKSeN19lFr+igs3ZjZtmq/IsCpY
	 NISNckVfE2TPLDdXYZe3UYQ3618DjXo8IKc03chD7Dj9rSm2R+L9WSrShi2CKC88Tl
	 NEmwNK49yjy6g==
From: Christian Brauner <brauner@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Oleg Nesterov <oleg@redhat.com>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 linux-kernel@vger.kernel.org, 
 syzbot+0718f65353d72efaac1e@syzkaller.appspotmail.com, 
 syzbot+fab52e3459fa2f95df57@syzkaller.appspotmail.com, 
 syzkaller-bugs@googlegroups.com
In-Reply-To: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
References: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
Subject: Re: [PATCH] pid: use READ_ONCE() and WRITE_ONCE() for
 pid_namespace::pid_allocated
Message-Id: <20261210-embargo-imstande-gitter-cdbf97ae16bb@brauner>
Date: Thu, 10 Dec 2026 10:09:20 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Wed, 02 Dec 2026 17:55:42 +0000, Jiayi Zhang wrote:
> pid_allocated is changed under pidmap_lock in alloc_pid(), free_pid()
> and disable_pid_allocation(). Two places read it without the lock:
> copy_process() checks PIDNS_ADDING before it attaches the new task, and
> zap_pid_ns_processes() waits for the count to drop to init_pids. KCSAN
> reports the lockless read in copy_process():
> 
>   BUG: KCSAN: data-race in alloc_pid / copy_process
> 
> [...]

Applied to the namespace-7.5.misc branch of the vfs/vfs.git tree.
Patches in the namespace-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: namespace-7.5.misc

[1/1] pid: use READ_ONCE() and WRITE_ONCE() for pid_namespace::pid_allocated
      https://git.kernel.org/vfs/vfs/c/c299c09343cf

