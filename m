Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218523;
	b=G5J6N9HhGddHVPTZHQnqk0UcR+8ZHuuMOp9LwmcLBDJ2mtomd8mEYUOlQWPHKygJNINY
	 D/3+ygjly921Ytg8a7BBvi4MrJy8ljhqPspLUVfUG0F6oIuucrRxkhelfq3/92UGGEcr6
	 iXgBVPgoTmcxV72AfEvTka9qqbiM9Ne33oKIG1/JPNQN/vWzs4PjsU9wQaujOFMmDkRdm
	 0L9vAqsPSEtBpo2v/FsM73ybiFHCwOvIgGS1RkYTyZh51FFqezLJXAw6WP/MDhYvDTlQZ
	 7zUQMNFy32kx/bE0lkIbmtKVo6pdllqE9IwhmUcgnB4ztkWcVrNz0vZhBJmE0cmxvhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218523;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=29+Qb6wt6hfcOpMDq3IaqLSbFdXky4AXg6OPVWkzf0o=;
	b=auIGMceUgKOakIfLZMvDm/xgbT7+wmBdxjNtAf8Wb61zCjpB+bo3UvnT987GPjvRifgI
	 /5JHGoI3rYMHaMuBUHbHHnKUjvRB3UEGWfEUR0BSfyedPzM2ky064ZifqwvbVILFy7XUM
	 i/gALykIBS8Q06yrngnYChoX/bi1TJr6c8CY/IRlvuYeAwA2ZHF6wgMy3wJGwbYU0WZie
	 r9guafc1It0pDsb9/7UGgcrDAzhbtTXZupZ+mEaSectQWbvRi6oqVcKPQwvGD9/KGeT0Q
	 SeEUf5JO/Q+kDuAfhDGhn9gxfvTXgro0QUNE3iTaF4VzHZ2jAmi8qU5U4rxrrYd8PWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwPPTfmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7C7606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwPPTfmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EACB1F0089F;
	Wed,  2 Dec 2026 13:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218522;
	bh=29+Qb6wt6hfcOpMDq3IaqLSbFdXky4AXg6OPVWkzf0o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UwPPTfmEvySKprvj9+dyyy0T1P2Sx6WcxhQRm/yZRZFTU0LkR5S9rp77i/fuID50Y
	 Rj7MVhAhw9s8cz3sXSy+LMdV6SP3PiTocHWfVjafCHgMGze9NZMFHBNmeFN6DNEkOR
	 GyP3UMBW82bcjQkaZ47GapeB5sxNOpn8CKXB3P+a0IMl9z0Btp55FCYB49EZ7mY8AY
	 hZltd8Hr/70YKGOuYX4xz1mAO8LxeaQzfflZ7oX8cjLQZnABE3R/O/9iuFEI+GRwc7
	 CdrNntRtfgL9c8I7IXoOQMOEc0et2aIhj3K1jB8gGtRnZ+CmMkSMNI6VFa3o0E8XsC
	 r/OXLw7UEGx3A==
From: Christian Brauner <brauner@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Oleg Nesterov <oleg@redhat.com>
Cc: Avi Weiss <thnkslprpt@gmail.com>, 
 "Eric W . Biederman" <ebiederm@xmission.com>, linux-kernel@vger.kernel.org
In-Reply-To: <aww3-2LIfZqiIWMK@redhat.com>
References: <aww3-2LIfZqiIWMK@redhat.com>
Subject: Re: [PATCH 1/2] signal: fix/simplify .si_signo checks in
 dequeue_synchronous_signal()
Message-Id: <20261202-klammheimlich-bekehren-infoabend-4a3ae1f0f5b4@brauner>
Date: Wed, 02 Dec 2026 14:35:19 +0100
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

On Sun, 29 Nov 2026 15:34:35 +0100, Oleg Nesterov wrote:
> - Use SI_FROMKERNEL() instead of the open-coded check.
> 
> - Pre-calculate the unblocked synchronous signal "mask" to avoid
>   checking .si_signo twice.
> 
> - Use siginmask() instead of sigmask() to avoid shift UB if
>   .si_signo >= SIGRTMIN (on 32-bit, or on MIPS where _NSIG is 128).
> 
> [...]

Applied to the master branch of the vfs/vfs.git tree.
Patches in the master branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: master

[1/2] signal: fix/simplify .si_signo checks in dequeue_synchronous_signal()
      https://git.kernel.org/vfs/vfs/c/3d9b28bf402b
[2/2] signal: explain the still_pending check in dequeue_synchronous_signal()
      https://git.kernel.org/vfs/vfs/c/b6801d3e012c

