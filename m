Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675257;
	b=idq5d000so1Ux9wtE//7nzTjpKepXhiiwa5b+ER1dXmt7cK5mgx7JuD9eX0enX4tOJqC
	 B94eftjjqfLOwhsvGPgsrR61JbyyllMIA0av3i6PMjpm+1cVet9SHeZuyDqKW92Hrjg5O
	 rHUb9zDQ3x2vriZUWlpoR09EhFiFjOw742Px0Kk87pEYJ5W+r+epsENfUSCGHpHlXgmsr
	 zhaJl24S0iREAqAGPq+1eXO+iMjFAV/w3GQ1nHcfoSyqIfCTr3WBc3YgjFqPDuqGDTOdi
	 xBMReUW4h9XI4iDVdodfHN9JBFD2OKhGFwlP6814KYWOpSgjpAE9+kFnXjr6+ohED+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
	b=4SY76cwd2LlfV4p8WMCflw63OWLe2Ab+J4jVkijC9uXk/EJURjzfIIVn1sRRMZLS1viL
	 FUXN3n1w4aU0ZWXdl7F8RssjyX598noO1fVdoB4m/1D9AVLwk80ZCDgZV9SbGa122owcN
	 h1w7nx1LeM10LDml1FnSXIj7tQr9NS8Gyep80KFZRpeHMSq4Tu1lfnQYFSbvjG8Pv/n2N
	 Xb+O9WCBVZMnY8v0n1WvRkmPx0xeWSqrS5v9MfcXYFnoGsRZMOQ6mY19lupt1aJBEQgUB
	 FPF361WEuW/gXkylTAxCdu/YvwTkGR632GwXn6j7cFwENXr5GPYsEkl431m/BuKW+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzpddZOO;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473DD606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473DD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzpddZOO
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so10178455ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675257; x=1798280057; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=IzpddZOOt+QWcse4eiM8tEhrw4voiOj64B6l2UTcwYWg9bebUhclb/en8S2WfPHRhL
         MFG0ohasKmBvvsWXvejOtMiSdNEYt+b6un4t/CryUY9CtC4tqhxS8aTTeCXcazBxKwcH
         8eTSLaQligfduTz4fA0oouNHnWokWPc4I0emaE8ld3dA72j4THghthMC4h27PFmzw8mv
         F0FhKWunOgLATpvpB0H7YNsi7ZXlV+GFJgBsbrHhu6gh5pDSQwcBUSe60/lSkRszM9qt
         hplrt2VUw8ICLireS/yY6PYKbcolVBMzRkvjT+9uBbqzOoziRLY8td2qTeygK5OeK4pw
         xDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675257; x=1798280057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=MrZL4PBzN+65Y7EYqnO98AMe3ObsdJlNyLmFLZVgIzj/Tc/5av3c+XM+8+mV+YYlqM
         W8DrPbWinG3FtlXIqDY9ciUP4eITXIRsf06yKGQKaVTUklk9VuEQBBreOgtCa/15MUZh
         5X75x7aA88w9pwbLb1v0mP+DLpQpXN1+9fyBJf5Cbg2cl8gs1kg308qpJ21JZBwpXRgE
         DUvmMD9Dar2sjbgOqRmW5FxEf9/K9ec4eVbwZXS0BOXY6rFMBu/uAOfaD7fAsRo7kR2v
         h9uBzblNgAPelKUYtwp5deaRgd0Lt++7TCwgZ8R/XacHFuqlaUeL3u1ICUNHTZbZUDJd
         4KmA==
X-Forwarded-Encrypted: i=1; AL+hErFnD3NBYVWB0yzOnJcDl7A90EIaNWS7BpUuS9w7GXCfx9OxeOjDilJ4OMFTfazgFtpc+SEgnDhp8krl8h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvs9sUlJd8OeKrTXBInysgx9c25XP3/GhXjenz2mQa47M94U5B
	ePIVmF1NxLAOrsnq7TNpMoBKjB6v2wl1/kse9/L5uMMXxuUd5o/N3nvr
X-Gm-Gg: AZFdTZfie+t8CCxvNFLhhi5cw0+8RWS8d97DxlJv+oOA5Rp8BjFyS2DHtuTtzLr41u5
	g6tUwDa48PkkLGdzC7Z/WKJxg+ESCvvuq9QfPet6PmHiaPha7EsxhRVvoA7wc4CvyQSrPwL9L0C
	lrsYMJ88s4rHadEOcuGdV6Rki+ytg0vk4cPipUHbd+ubtVUHZd3XnXqCVSKIh4nTU+LLQsVVigi
	aUggVo73RDQ9oZthaD80Rtzqxn+sV00vujCEEQ6QT1IqLhilVdUSrHL42EwuLwJtUFVPQO/HBop
	Zp7V0TpKxn3Oe4Ezdcuivoyz+k40ke85a5Cdq4aMQ0/hrKvn3UrXqAKrQva4uQrgnLS4zxRcIWw
	95GSC1Qmsgtm23i5+VhAfE2dksz0g0vx2I+JxEhxUoEnEQ33fW9vPhrDqAwhwJ1QEB0JfAKgLWE
	nbRPPjU36/cUQ35H0U/byYYOWFwVK215GFg33L1ksuDShA10d4/6w/7ku6X9gaWTK6MAdWyhJax
	DBXhuxJvQtv2wvKIx8/NR6v4wqIwDNIitXQd383afsOZ1IGNjiSJV6AnIG/HGWooCww99uvyGUY
	QLk5tb+VPW0hPs7U3CvRPGy0TmSxmKZ/HdRug69eJBm0my2ea8eMIvE4iOYLDne65PYO2yjDT1q
	ehRojKj24Fns5tSgiFq6QmxqgzMQ9LNxDkFTfmLVafiqJLA5Qwwekpa4cJp35ERKMGdO7Jk1+5r
	UaHkOnZQEsfyhMT6JzyKENmErE8ZOseg==
X-Received: by 2002:a17:902:e5c2:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f58cfdadb9mr10819045ad.25.1797675256487;
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm973849b3a.42.2026.12.19.02.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 21:10:02 +1100
Subject: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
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
Message-Id: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+MAPEVOdGFoCXfvMeMwz5BiDMWDa3s6gehLWf3sCjud
 GFijKNK+Zbz4sNfq5W2/VJ7tZ3klNQRUIKRyBtGJQXTgZc/qRBiSgnXbTaF/7wgWD8jsG/45ZE
 BDKJC14WieizPJra4Tuj2o0rNq27Q0JIE5/8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..b7542c7591aa 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,17 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(struct folio *folio, unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#else
+	/* On 32-bit, the idle bit is stored in page_ext. */
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

