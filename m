Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768666;
	b=cj8c5gXlsMeNUv6iOs8bUOtwlOIZNevqjSDocURjLLV3OFdnvi1PtF8zZ0ha4rm97+5C
	 YiaoZ3D0obODXASYp3R2Xiij9E+k+KsGu/NsXESaQGl9b7fq+VZJxO7/pzEcw8xbmfYtT
	 jdZLcXbjiGOG/ps4jFG8lIgDu1m2C0H1eMtIcRQHipxRLCtdUMs0AMyXti26MB6jthCeL
	 k02SEDxFLYcNwW9HuhlojjqvWyrnW0YSgGlRTtBAwvcLFKsRCklVGWmxsDVzF0roLPPWS
	 djSfBV5WqmSbl1y0Gk4uFOxUH01Qo0/Tqpe2zo9rs8gn0l+IChnVT4/I+kKCl3Y825w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utt9bYBSmZj0yUmymN+rgrQNoSlQj+rEGfSuQ6gSGzo=;
	b=tP4Dwx4h3i7/fJeDhREjBqK5En2bu+iUKH2raf7aifbqpIhPlGy49nT+vS8hbp8PycUb
	 iQMZiOP+dKmYom7MhQR9JOesQxSZ9nSedVL19Jdqcpt1+BqxJ466SDsmcV0NRk4TfMonZ
	 CHYp6+8hYTLoVJHhzgLrojow7yO8dCFPyBAxEKf8lQzNguCO/Jvx2v4woehNhxN3bDEKo
	 6epfE8vj86NGlqvoO76bHMqeK67GADM32uvDTQ+D4QvIGppwkNyz+Qst7yuU753bOuU+G
	 k4Psbk5jTLBCeUORoVTVHSl/4PSIDZNGC26eQ5napFl0BsIysrZms8tE9zZ08HsQhEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV;
	arc=none smtp.remote-ip=95.215.58.27
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7654D606A6AC
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7654D606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QHwnZcKb8LluBCyOJBDrQchLBDrvQq0ZTUkkGk2shGo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768663; v=1; x=1797373463;
 b=s0bCYWuVdPyhxyzjnZxw9PICifq/UD+umfxUC3J4mmOPB/vdJgAuui0+K5yeAbp1j/1YGnF/
 1p2ONz7wBJkU6ufQywu4w0kJsQ2vvAyNLwyXonsL3wVSC/vGdHtwHGs2NxbZReLqsuaiqPo2VsO
 etFUIxyrZAIFUhaZDXizwc2Q=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id df341fcf120ff439;
	Tue, 08 Dec 2026 22:24:23 +0000
X-Mizu-Trace-ID: df341fcf120ff439
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 3/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue,  8 Dec 2026 14:23:34 -0800
Message-ID: <20261208222408.67218-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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

The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
status and cgroup files, yet nearly all of them had a 64K buffer.

Start with 4K, as kernels with 4K pages already do.  sysfs still gets
PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
A record that doesn't fit grows the buffer by doubling, running ->show()
again for each step, and a read() of a multi-record file returns about
4K at a time.  Both already happen with 4K pages, where nothing changes.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/seq_file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/seq_file.c b/fs/seq_file.c
index f4acbb8f9f2d35..d3fd283fc43043 100644
--- a/fs/seq_file.c
+++ b/fs/seq_file.c
@@ -18,6 +18,7 @@
 #include <linux/cred.h>
 #include <linux/mm.h>
 #include <linux/printk.h>
+#include <linux/sizes.h>
 #include <linux/string_helpers.h>
 #include <linux/uio.h>
 
@@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
 static char *seq_alloc_first_buf(struct seq_file *m)
 {
 	if (!m->size)
-		m->size = PAGE_SIZE;
+		m->size = SZ_4K;
 	m->buf = seq_buf_alloc(m->size);
 	return m->buf;
 }
-- 
2.53.1-Meta

