Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861646;
	b=JvEc6fbGkoZuzAAmw/MiUlhEdExiGSdb9ZHSJZCk4kAPpbHbw05Tkfgmavngj6pVcXYl
	 sdNYYK7zd5URuMSuiW9oxCMyr1RV1+edihivQVkKQJaZZtx8OkTJaKTvlsMorxYX4H/q5
	 pIiV13M/9b1WasVLk59eS+j0yVI1VsQlR5BIFruTCAsaM1E1C7r5GMccWL/liUD5vN7ey
	 P8Vmd3AcpQxKqyXv83brodyuixd/yTXdc9MXUPI8JqdUca3I2ZyDPzJ8+LMs8dJqRjH8C
	 PZz/MEhmEwNtZnyLt8QwSptqDTCf2OYBoS8uJvQipxP25U3FH9U0P2BzDCcaG0oeX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861646;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
	b=eggxYGPnflJ3O7lCBRSoqq4cC9L9wYEKXNzOZCprKGQ8Z9bbmNT6mgp5WEOJjVcvnURC
	 aha19SXGhVL6phNSj5JYPJ1lJW1hea95GWqhPQSXeDx8GmGWl1MQwPFmZHXgiCIjAeRrN
	 9mWBQS79oPQUPz/ON1cqJYOUQDPVjy2gR4vc+vqYyGIJnZRth/xX4lHm7M5QqYYiOwOTf
	 a0A6uMlFlaGXm6TLeKER2uqAJDmkZYqh9eoeirsXdj/Lx2lvz8KUZlu+6d3z2ZGk9WyEm
	 8p3pOF6/s7Z2H1oeXu8uuG+agdWF/JNMft8Q/o/EksH0eqPQ67eGWtUWua8TF/YvYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPXi4jeC;
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5184606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5184606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPXi4jeC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797861643; v=1; x=1798466443;
 b=HPXi4jeCvVjFha8ubuIYpmBZ5ezDcxg1l8HcDWtYpQBXcTFxqkWmz9nYeXlL9ryOXAnuDheh
 jZu+7heayqYblkdajWiWcYlmpM2LmhHFa4YAXIG2kD0tM9ukUTlkPCdTgzxJGKVJO5p5QkzCleE
 7x5d0IDCOZifn1cNDQNaWebg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ee0190c104cbc56;
	Mon, 21 Dec 2026 14:00:31 +0000
X-Mizu-Trace-ID: 5ee0190c104cbc56
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Mon, 21 Dec 2026 09:00:20 -0500
Message-ID: <20261221140020.40770-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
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

On Mon, 09 Nov 2026 05:34:10 -0500, Qiliang Yuan wrote:
> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it.
[...]
> MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
[...]

Hi Willy, Jan, Andrew,

Gentle ping on this series. Patch 2 fixes a regression from 7.2: a
backward MADV_HUGEPAGE reader of a 2 GiB file takes 42.23 s on
v7.4-rc2 and 0.58 s with the series. It still applies cleanly on top
of v7.4.

Any comments would be appreciated.

Thanks,
Qiliang
