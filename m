Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243357;
	b=coiT6CKsMvocapRy9z+7wKE8W6fbLZnYNDXxAHk5hDFu5mfYZtR/0cnKa8JJcqUcQWGo
	 rMTkuHxqGH08Ut6AQxirB9JNXirAwtfkqVdyXW8f/fhXZ8SJTT5VoZ06WmIpwUwU3Su6z
	 aRdp4mwzSg5G0UiDYOTuVF57Nfcp6hlxfUkElFtWLKlmgZqWwxwsp6An2W+7ZC9ti7ZuP
	 iEeAof7Jt9ksW9lcV4AYOSt3l8tdPsQzlkKpj8XKeZZ4dgaYYflctv3IgUtwiTQrfy+Oc
	 RIhVIqygCQZjk7QlMU8NRu0X4rpb9eThZVGGpHn9PWWVXXOaUifHtJHtY0ErA6Xxakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243357;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N70eBirccSoZPX+lLzhxb9ZbY9PykhDNkqAWiLlg0bU=;
	b=ZHFCdHfbLANI+u/X+15u1Uf/j7pnME/J3+ux7AAngHJ7C6FBvOew2JsXdMqb1IZqWo+j
	 SmffLWDvjXWyuAsqvgCjelk9EBPChBwgWYPGbMds5ouiZi+c91zh3Wt5uqAm8pV1W9vGf
	 t4XsCe55Pq7XxZb1vVET4WcT2W/ipIyTwyHatqv9hiZCfyLvyl3r1WLdPHR+FHPWyuom7
	 jIrWiLSefv5rmQ84ecaLqa7PvL1/iBPLPhsZMSiX8QgTwshqEL3n+odF0Om7fD4o30unt
	 iaBbn+fM802m8XuDuuivB6Rh1Pz5GPmi3IV30sRfpfs8LxKH7PpNT8mfhmuFvh+seIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URkClCME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A191E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URkClCME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27901F00936;
	Mon, 14 Dec 2026 10:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243357;
	bh=N70eBirccSoZPX+lLzhxb9ZbY9PykhDNkqAWiLlg0bU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=URkClCMEw09DpbN0WAt9KWzDBmrmsCIDWSLJeq3QIENKzLZ1OQfN+8trcWqsba5ht
	 Tn0qakfd/UBNK0hO7wpR0DnRQz/lmTsoegklZwG6VZR/Sk2UYdpiUykjvERZ5hzP2l
	 UDG9zlwRjeenuG/6wF24UFsJ29sg6v41pwJI2CbKU3wVTI2zPO8UL0Acgebx8AcT/r
	 qIt/OpEBBf01c7GUE++cpTO4FIf5gn0jgbqwhUafnoORlNkO1ZY3ENW/XJTOSo8TaW
	 mx1WE+ZVdymhAl7uyc/ZY+2fglQQrguzOA6098Trwe00RjhMOZUebjHU1Gd38SKrZQ
	 K0NuNe47CqaJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:20 +0000
Subject: [PATCH v2 12/13] MAINTAINERS: remove inactive VMA reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=880; i=ljs@kernel.org;
 h=from:subject:message-id; bh=OVtZqcr8s9NUc/YEO/OuKkcX2XwtoOZ1PBbxM42PWsk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzpETntVlha9y0Q0b+6y4xM3hP5d6vzX3aXG/5dX7
 olg04J3HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZiIiwcjw/yC4i9lotfbOcQX
 61a+L/q85IOLkN6VtFd1jfdmfHmpMJHhf8iauusFa2b8qtstNndDzxt/vVCZBe+uP1WvXCJ36Sb
 XUg4A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 526 series touched the VMA entry, drawing 2,558
replies.

Shakeel Butt - 12 replies.
Jann Horn - 10 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9a0fedd51f5f..baeb266423b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17950,10 +17950,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
 M:	Liam R. Howlett <liam@infradead.org>
 M:	Suren Baghdasaryan <surenb@google.com>
 R:	Vlastimil Babka <vbabka@kernel.org>
-R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Pedro Falcato <pfalcato@suse.de>
 R:	David Hildenbrand <david@kernel.org>
-R:	Jann Horn <jannh@google.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next

-- 
2.56.1

