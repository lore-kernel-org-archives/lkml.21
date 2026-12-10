Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882058;
	b=1/psSaolVri1OnqkdkYDlG7I1Akh+SRhqX1NPONdjqFvbA0s1NsZZTQUa5PY5PRgczmJ
	 v7uwlS1IGANzloHizwpe/ws2EGGFEn8FVpht7Hp9dWV9Jas1nXmAMpTqqTqC8IQARA0Lg
	 tQS+F/seh5cvY34h/IZNGLF6jhhvZ/IZ6ehwmZEhvghrHDq9Jekpy9r9XEzQw3cGu0nlz
	 MGrGclJ3h/t6fCvKPJSD/JFYkJCxvV5+LaA8hg9AmXmfKHH9qVllSGoyLEMyutwTAskSL
	 I/U2uiRgJ/wQEuivMBX6Icbu9KSMTeZbL/j9Dv1+rXnyDUSkQuo47lzc55oCZFbHGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
	b=MLCawhzH4oG4tgeD7ZjMd6ea3eKdI3hKTEgkiVe/N5/sENCeCC+7WbjUngXNh/mX/TJU
	 WgRmkY7MX0FaUzGosys0DDHVwm9Utahuh+I5o51bQW+3k0fguwpT5/BnIThLVWoxfrpP7
	 1XliN7PzcbeIPh2tF+aAox8Kn0+wbz8pXWiZ+sVRP363T8SnllgqJZ0QUs/KWoUpYkQNO
	 dV5WBoReQavgzltD1XqK6ZywZoxYVgE8bXUyEH5YSBFXrs+ttM2Zifg6JnaUB6PZJp6a5
	 mRBXtigwoRVq1B+HhjvLkdwGNkuBqKS9kC1T9zLpSIzzD/tc7uFuxM2+Cb1p5EMXyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IO8FkjhC;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B687606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B687606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IO8FkjhC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so2746995eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882056; x=1797486856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=IO8FkjhC7u6OCPICo0TO+6AYzzLH4sW7nf4WQzmKOWQ1vUIFmSi1E3SW8LBclpGeYq
         gC/1ljPloDiHIXHFsFnV2nqfhVnSqoSIFBDGxujAhQ6SDaX+aMHyHppVie/bIRU+x7wG
         7JPiR0oI5gi4gqnNW/0mYVEvw2HeAqw0qmaXmZeW3JMzlqGnZb7nkOoYNUXaFnsFLttZ
         +6GgIn3GYKbhniI0BTpIAQV6t1l/mwbO2GDwjqL6PbzZ5WdJwQqKVEBFfjjacQlXMQdM
         YYFzhwIknzMcNtbstFQ8oZ5BKaUe0c+qZHw9eL9Qt/24kokO1o28SmPDTdopxXk9Dfaq
         DLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882056; x=1797486856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=q2cJx9bctMhoizT32JG8aqS/IoMTaueaqbmeuTSJm/fXEyKZQ9C1kESmtdYvv1lc/t
         BLmhe0LQu+bL9dFxOCJZQs5HN07vTVmdsemna6CBXIBgoI6XLhFKGxDYenS5ZBHna7NP
         NwbOIqGMEBUZ0diIP+wrRRYvZj+pHzyMcFhlfcz2euXCU810wz7L6xQ/2MpovWcFcThE
         z0uoKwymkK4uYbdm5tfHlGB3CKuXXc4hys88np84Pm/AxUy6rGOamu0tnWtWBVV6IVmG
         DmTdenplvNAYyR4bSiC3xbQyUyWC5drk1Rxs+4cA9sKbpzBXStuBJbyB5IPzZeAIdptY
         tPEA==
X-Forwarded-Encrypted: i=1; AL+hErH09D8AJT17+jg5Nl2MbcWc9WIamRQ2cEgTVYeJBCOHochEW/Fn1LFGLnJad8XH8vcXeedKDQemaSDzORE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs+gFGVC1Unns1nJtOrGGhvbt5g2qYB2Ryr26+Beg1Q8zilmYZ
	MT+N13VxnUiRd7dnFFfoW6j6daw0CTCWJ3ndo6lDet51mBnSoqVRf/JeSoGzOnip7gA=
X-Gm-Gg: AZFdTZeXzwSG5L3CLvVbFFt3NeCf3FBgsjbX6NlzLdq029EAIgF5bOcJ6cPrVhZNUUT
	BHIHdWFucJh0f3xbWzZquFyW8cGq8hVfztuR0yeSCXBZMglmmdb0UTLYInxWTJHygvczZxy4wCY
	SnGGZCLaQ4mReJ3xSPBkAZQqwybex5ZqKtxtbsrYsMJUyzMidOyCRVOx/mHS1ndEKFb6B/THOpZ
	aZxsBVIVO0N4VJR5DosgY6UkEF4sYwQ8DNBYVamu7ou/1I3z3ZBbjBnO1vMJLkew2AQdG26PneZ
	36A8h8sjmzsfzTjgZVd3+ajH3e+xUmnZvW27R8aUicvRxLIFJir/a9uKRoxV0BtemF1CtDdsJpj
	kB5XcEaBZZgtsBej59kuEvDENQdjcFAoQxAgeavmr5QrAqcz++V5ULNX3emn8LcX8o7wZOOBC7O
	JdFtm5X5mfgu8+HD+NGWDvylky6J+QCyp/zskhf9Km4dFYZC2eEqUsZdBNCk97eh/Ojj9DLBkKB
	kWAxTY7wsqJ11sm9gROI1SEoelyNL2NPZ1AUz8mV50a0jj9NudiQNxtgWUxsK9zQPtV66SS2h/k
	jGj0OVw4WKiQUYUg9HQUc6Wr8uFaqrzuD+hhJZfqRgWXW6Fq8cj9Y+4B8haGUtBq2MM=
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr5074255eec.31.1796882056448;
        Wed, 09 Dec 2026 21:54:16 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:15 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Date: Thu, 10 Dec 2026 13:54:05 +0800
Message-ID: <20261210055409.21985-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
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

Hi,

Patches 1-3 make the generic early page-table paths honor
architecture-specific allocation orders and initialization. Patch 4
then converts s390 to the generic vmemmap population path.

This series is based on mm/mm-new at 74c1390e0574, which includes its
prerequisite, "mm: Generalize HVO vmemmap population" [1].

Heiko's HVO series needs to be rebased onto this series before testing.
Luiz, could you then retest the boot-time case with:

	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1

[1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

Thanks,
Muchun

Muchun Song (4):
  mm: make page-table allocation orders generally available
  mm/sparse-vmemmap: honor page-table allocation orders
  mm/kasan: honor page-table allocation orders
  s390/vmemmap: use the generic vmemmap population

 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 include/asm-generic/pgalloc.h   |  11 +---
 include/linux/pgtable.h         |  24 +++++++
 mm/kasan/init.c                 |  13 ++--
 mm/sparse-vmemmap.c             |  18 ++---
 7 files changed, 134 insertions(+), 92 deletions(-)


base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
-- 
2.54.0

