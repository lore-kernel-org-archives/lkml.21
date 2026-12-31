Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723070;
	b=0tgtPhMbBWEMEw9E5EPv/n4giAfr8JMFHOopQaUe3riFhvc0pKWzFvAtQYfsotU2QrZ+
	 pu3vC2sspEcqQ9xeiJsOsdJPxAUhqtspKP4fAEAYO4+gsIT7biOPxETJhlZuTl++fzWXp
	 tXZRJapBwTA6RFDJ6N3ekF5PcOtiWlze65VJ7Zr7v4XbryUAhBk358cLAEEch8cwEyJRT
	 Qus6A8xWZM+dAtDJ3d3pRZDjSmgcNN+c3k0/UgDBtUWEQtBX6lue+iAtw+NmiBJ4jUq/2
	 v/phZmapkV9Q99bmt0L2dNp2ISZZYrbK5e91D69/Pvl7jucjFW8a86ZdEsy4+r402/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723070;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0EX/PVQT/W0rs2LdIqUObo3eQm0/hPPpkYn2Y8Eb8PY=;
	b=Oy/CbuWRUB9EFj+MyBiaDQfdurP4J8I4+H7f7qJFb1PuUHQQ1cCua252DCJp0ZXGfTD5
	 HHXLhzkEHtjW3W0TZ0Iz4IUWUjaAN1uMKyonS1SGzXZ5M0kpdB+d3s9cKufIeul9oe2PP
	 dKquJ09YDLws5YIy3aScbxzB3N3/j7Pp2DG11ADa9NeSzNqsiUPyydsBWZlZuEHEVyfzJ
	 RkUW0NLoVQoUlM7p5ThwpT+EMJettB0ZZjoaRPUeMFdFnKlgY4J/Xwuz0r1Z4IrnoyYyL
	 z17N4gNt9iAmSA+cOhp0hJ8/DMKbDVNEpWoQR+MH/YdMITcroc8biSu2V90mEXYT/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=JUpOZnYw;
	arc=none smtp.remote-ip=115.124.28.88
Received: from out28-88.mail.aliyun.com (out28-88.mail.aliyun.com [115.124.28.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB54606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB54606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=JUpOZnYw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723058; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0EX/PVQT/W0rs2LdIqUObo3eQm0/hPPpkYn2Y8Eb8PY=;
	b=JUpOZnYwWFpR/uLUgVdlWmS+OSgrcrpveCk7BL294RweopsFxcBAAqcSlmuY2rrdwoo6172FukIy3sTiNoCgyPNzMICa7Uh5/GOsnYwytUsgkKomMJfCVrVwEA47W7KECCXP6P/5AmXNsaLs0RA2QF39K+PcnlIMPO11IuoFn4Qaisa0LLAK9/2TOC63Txya0N2HQzlg4RyXiDhtWs8CfwDEnHLuV4/czlvK32+sVNFkMmpq3inPqxQH8VtKhtOKfd4seibV3DsNKTzbgN+47RvxNiPcPZOkrcnri6yAhJFusYZw9cv6eqXA+1TXJMrOyCn3aDNMGY7/0BzhPLDWZA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08949784|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0317064-0.00122583-0.967068;FP=975587907385539198|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaY.id1_1798723052;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaY.id1_1798723052 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:36 +0800
From: Cao Kai <ck@hitmux.com>
To: Dev Jain <dev.jain@arm.com>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Hui Zhu <hui.zhu@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Thu, 31 Dec 2026 21:17:22 +0800
Message-ID: <20261231131723.567048-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
References: <20261230123826.288731-1-ck@hitmux.com> <20261230123826.288731-3-ck@hitmux.com> <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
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

Hi Dev,

Thanks for reviewing!

On 31/12/26, Dev Jain wrote:
> These numbers are unreadable, what do you mean by 720 MB frag?
> What is 5x 1T? What is 4.5%? Please explain these.
>
> Otherwise patch looks good to me.

Sorry for the terse shorthand in the commit message. To clarify:
- "720 MB frag" meant allocating 720 MiB of anonymous MADV_NOHUGEPAGE
  memory in a 1 GiB VM and punching alternating 4 KiB MADV_DONTNEED
  holes to drain high-order MIGRATE_MOVABLE blocks while keeping
  MIGRATE_UNMOVABLE/MIGRATE_RECLAIMABLE freelists populated via
  tmpfs/pipe allocations.
- "5x 1T + 5x 4T" meant 5 runs with 1 THP-allocating thread plus 5 runs
  with 4 concurrent THP-allocating threads.
- The percentage (e.g. 4.5% = 471 / 10,464) is the fraction of lockless
  pre-checks where area->nr_free != 0 (so baseline acquires zone->lock)
  yet MIGRATE_MOVABLE is empty (so the patched kernel skips taking
  zone->lock).

In v2 I will rewrite the changelog with plain, self-contained
descriptions of the workload setup and exact ratio definitions (and
include the 16-vCPU single-zone data requested by Hui Zhu).

Best regards,
Cao Kai
