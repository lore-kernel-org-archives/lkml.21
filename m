Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749456;
	b=B4/KjziM/qCG+kvihG6LsiSnlioPPk5JreE73wnCdyIZriADl9RvNdXNyKU5nMr2lwNK
	 c4RVUgLNK/gIfepTfGrRu01bKG6HuyBcWkHn9m0CrB4ygerg2WcERAFxLmAM6G0c3w4jm
	 mo2YcEy1OnYFGmAzpUDikH9DTj2K7CYURWpYu0d2JwiZ5OtTuvprHfgAcYmNHKMjmY96i
	 qaCA0408MYe1DvhBtQ94G6P4pU3DGEW9c4X0/mQhCtQaBtYioDps4dVE/xFWQekuP0Ygg
	 EXEeLS1RqQG+q+Lvp0LBeWsYY6WwjDyktRhPe0MLv6SBdKrJUx8Iad7fJKRJLdnpcGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749456;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FNCpVAV6nHkXbsVMhO7LImZjOyxJnONh08epmnz3tPI=;
	b=ccNrJ3nB/cxfsHgqTVS77Oa6PhpLRjkhCItIEbPYKoRlcmnl+HMzTwlO6rg0HqqsX3g0
	 3o3Y1c11bkX6Z7FF2FAoU5jKjKHJ2G77N+z1yqSwajJCKb5hMZMeruE7fKQyxxCrNsi5u
	 dqoWg/zyVuPIGKPzWaUyhtjYbbf7sSGTdekzYqmSsUG/YVwLLLWC4Lr/MuEa6TM8LshcL
	 y0xpXuRloPYSuGmuymUYIbFEP5+42o2gmd/BBc5T+o/vbEeWwbJnvvU/Dky07ZJhywZit
	 UyjRAm8f5f8eRkGH5sDTcJGeH5j6dyzvNLyO91qvUEEvXT02yEn8zyOdEJE0n6xLwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=AfHWCznx;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08595606A333;
	Tue,  8 Dec 2026 17:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08595606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=AfHWCznx
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702efd098;
	Wed, 9 Dec 2026 01:04:09 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/4] misc: fastrpc: harden DSP response handling against malformed responses
Date: Wed,  9 Dec 2026 01:04:04 +0800
Message-ID: <20261208170408.51847-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa2569cd71f03a1kunm39e22d45a222
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaThgdVhpOSxkZTR8dGUJOT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=AfHWCznx5S4oljFnHbVtWAgX4wxOJUOzXnrwnrynSnb6149wKSvLzstqfSJ/kMQ0UZKq26ykvR63fGPMGZ4dstx5VL2xlEEOJcOZE0IvMpvPJnBIAzrZQeN9I5kPt09Xsj3qXViio1xQrVZsMvA9x6ZJHvyS4CaMxQTW2UatR4I=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=FNCpVAV6nHkXbsVMhO7LImZjOyxJnONh08epmnz3tPI=;
	h=date:mime-version:subject:message-id:from;

This series hardens drivers/misc/fastrpc.c against malformed, duplicate,
or malicious responses from the remote DSP over rpmsg and shared invoke
payload memory:

1. Validate inline output buffer pointers and lengths read from the
   DSP-writable payload buffer in fastrpc_put_args() using READ_ONCE(),
   preventing arbitrary kernel memory disclosure (via crafted
   rpra[i].buf.pv) and kernel stack/heap out-of-bounds writes on
   kernel-initiated RPCs (via rpra[i].buf.len > ctx->args[i].length).
2. Restrict cleanup_fdlist in fastrpc_put_args() to DSP-owned DMA handle
   maps (i >= ctx->nbufs) via an atomic claim under fl->lock and remove
   the unsynchronized take_ref=false lookup path, preventing DSP-triggered
   double-put / use-after-free on buffer or MEM_MAP mappings and
   duplicate fdlist entries.
3. Track in-flight DSP responses with ctx->rsp_pending under cctx->lock
   across fastrpc_invoke_send() and fastrpc_rpmsg_callback(), preventing
   duplicate or premature rpmsg responses from double-putting ctx (and
   closing the post-unlock UAF window in fastrpc_rpmsg_callback()) while
   preserving polling mode.
4. Track wait interruption/timeout explicitly in fastrpc_internal_invoke()
   so a DSP returning -ETIMEDOUT or -ERESTARTSYS in rsp->retval (or a
   failed rpmsg_send()) cannot bypass ctx cleanup, exhaust all 255
   cctx->ctx_idr slots, or drain fl->mmaps into invoke_interrupted_mmaps.

Note: Patch 1 modifies the output copy loop in fastrpc_put_args() in the
same region as patch 3 of our concurrent userspace-input validation series
([PATCH v2 0/4],
https://lore.kernel.org/linux-arm-msm/20261208132907.25686-1-hujt25@mail2.sysu.edu.cn/).
This series is based independently on mainline master for clean testing,
and we are happy to rebase either series once the other lands.

Juntao Hu (4):
  misc: fastrpc: validate output buffer bounds in fastrpc_put_args()
  misc: fastrpc: restrict fdlist cleanup to DSP-owned DMA handles
  misc: fastrpc: prevent duplicate or premature responses in rpmsg
    callback
  misc: fastrpc: do not treat DSP return values as interrupted invokes

 drivers/misc/fastrpc.c | 139 ++++++++++++++++++++++++++++++++---------
 1 file changed, 108 insertions(+), 31 deletions(-)

-- 
2.34.1

