Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.125.252.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876546;
	b=NBRR05GoUEjHMMTaGSDwVuBoqV5qLfpm+sLQ7Msp1Za2MdQkP7GETWhm843iQgbscHHO
	 lOseSY4nLwyo7mFE3OxJ+g22CEDCmaVJHQnSbsG8qAi3GMYAyssabnaink3hfTZDAXiZI
	 F885gYqjftGvL/Vwzs7dd8h3p3181qU8Pg/BVF6XoaKb010D75doLe/aO7yXUDIfuci1U
	 jJykHzhEcKqqD0lmDGf+W0AJEtGc+BGvUazln8kuCbCruNckuKle97uuH0t1Nkj2ROSln
	 /Dq0MyyDjnM+omZpqZK27u3ORVnxq/CKezyrJljdZ8uvQpYI04HZhYcS+lviwspb+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876546;
	h=DMARC-Filter:DKIM-Signature:X-AuditID:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:X-Brightmail-Tracker:X-Brightmail-Tracker:
	 X-CFilter-Loop;
	bh=Muhm8zVUDCpCo1rHJF+o6csOgoPiVkasRxhdT1wql58=;
	b=RblBoJ1FqjcyktYhY6J5WTwYMgvYcHR5BbrhHzelncHe0jUaRYUcsP5EenAsh/GxjscL
	 1Ww4h6zn7xY1sFYCvsZNsKPx9SFznspqbJ4dIy5QWKZMjWIDJwv898uuRRNBDDsVyp4lV
	 0UEYDfGdyoiEOTTko33Qp2oQcNAMjfpBd0l/vU7W45RqeCx8ogRnSxp/Hdx5cR0oyYZD1
	 +mkFe4rGbKLStA2YuRQFtmhKzPD1knRuLrkBkdnzlyp6+01fBGWFOmrnjDlo+zkDCFK7V
	 NCYwanssU5Qpwm3e6PFRcywdahnz9Sru1eMgm9Ov8s4dRuEOpa+0BYYPP6aLe2OWSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sk.com;
	spf=pass smtp.mailfrom=sk.com;
	dkim=pass header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b="M/NUEodH";
	arc=none smtp.remote-ip=166.125.252.92
Received: from invmail4.hynix.com (exvmail4.hynix.com [166.125.252.92])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FC6F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=M/NUEodH
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1796876533; x=1799468533;
	h=From:Sender:Reply-To:Subject:Date:Message-Id:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Muhm8zVUDCpCo1rHJF+o6csOgoPiVkasRxhdT1wql58=;
	b=M/NUEodHbCYz3MP44+EpWH6vcD1hPLsgeZGiZGe5uBZAQXWcMWNKoy2XLOy93DOL
	O3TQREWaaakG7u37590zSHclypaS7o/HGe4R2TajFvZHkuwVWIR9pl0fkow5aX8C
	xGTQV7RBA2FmnIpCNYwaOwgZvxiHtOarnJyKr9jaAigqaueISgPFqUhM4htXGOLF
	zKswghEk35swewacAOFN9lP+3Ccjlm/u2Gz9N2FurPdQlMlMybH4U7/2Bs+8vELE
	guFRQ+TqItg2R2Wkym1dn/aAowpRI93pc1PaObNwmB/sDfCTOQ+g3ULibFNire8F
	wOOFz77PLsX+9RWCkJvBBg==;
X-AuditID: a67dfc5b-3ebff70000009fae-bf-6b1a28f1ff3a
From: Byungchul Park <byungchul@sk.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com
Cc: max.byungchul.park@gmail.com,
	ysk@kzalloc.com,
	yeoreum.yun@arm.com,
	kernel_team@skhynix.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] locking/lockdep: prevent various lockdep assertions when lockdep_off()'ed
Date: Thu, 10 Dec 2026 13:22:09 +0900
Message-Id: <20261210042209.61301-1-byungchul@sk.com>
X-Mailer: git-send-email 2.17.1
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFmpnluLIzCtJLcpLzFFi42LhesuzSPerhlS2waoLVhYrNu5ktLi8aw6b
	xeljJ1gsLkzsZbW4dGABk8Xx3gNMFi13TC3mfjG0+LJ6FZsDp8eaeWsYPXbOusvusXmFlsem
	VZ1sHgt/v2D2eL/vKpvH501yAexRXDYpqTmZZalF+nYJXBm/F3eyFdwUrGjZbNDAuIy/i5GT
	Q0LARGLOrMdMMPaJt2/BbDYBdYkbN34yg9giApkSz45dYuxi5OJgFmhllLjecoIFJCEsECWx
	etUNIJuDg0VAVaLtswNImFfAVOLW7nWMEDPlJVZvOMAMYX9llTjylR3ClpQ4uOIGywRG7gWM
	DKsYhTLzynITM3NM9DIq8zIr9JLzczcxAoNnWe2f6B2Mny4EH2IU4GBU4uG9MeVXlhBrYllx
	Ze4hRgkOZiURXjNe8Wwh3pTEyqrUovz4otKc1OJDjNIcLErivEbfylOEBNITS1KzU1MLUotg
	skwcnFINjOVR7EKxq1tSdk3PSLT8tepUyumvuxc85jofsSt16eeKm8Eu00JfLPqydTLDN6fg
	M3kxOo7r5dasr+g6eMXvyInyhC+ZjVF7fyX+zFvG9j3r7cc/vdN8X51qLJfXF8qelHFf5ULL
	yaDssq97m3P1DwbUhXhsWLjxqmCJ+IrrT55qZ77UttE/cUuJpTgj0VCLuag4EQCwVBcxGgIA
	AA==
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFnrPJMWRmVeSWpSXmKPExsXC5WfdrPtRQyrb4MZNU4sVG3cyWhyee5LV
	4vKuOWwWp4+dYLG4MLGX1eLSgQVMFsd7DzBZtNwxtZj7xdDiy+pVbA5cHmvmrWH02DnrLrvH
	5hVaHptWdbJ5LPz9gtnj/b6rbB6LX3xg8vi8SS6AI4rLJiU1J7MstUjfLoEr4/fiTraCm4IV
	LZsNGhiX8XcxcnJICJhInHj7lgnEZhNQl7hx4ycziC0ikCnx7Nglxi5GLg5mgVZGiestJ1hA
	EsICURKrV90Asjk4WARUJdo+O4CEeQVMJW7tXscIMVNeYvWGA8wTGDkWMDKsYhTJzCvLTczM
	MdUrzs6ozMus0EvOz93ECAyGZbV/Ju5g/HLZ/RCjAAejEg+vg59othBrYllxZe4hRgkOZiUR
	XjNe8Wwh3pTEyqrUovz4otKc1OJDjNIcLErivHNK/2UJCaQnlqRmp6YWpBbBZJk4OKUaGLv/
	ZC+0KbPNufgvS0It5GS+gYzoIZUFO/lNqsXnhH7fF+2ybd2lJ++camxNDy348bn+5p97wvJ+
	2ezVvIL37QvsU5usPieZnw5fu+rIRhNXqarZG/dxVN81uNEryhH2qeX9x971J8MPF/1u/ejv
	5jwvUm7H/3V3/5rWvEg2UzdevHhT2v44FiWW4oxEQy3mouJEAAnfbmsCAgAA
X-CFilter-Loop: Reflected
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

lockdep provides APIs for assertion only if lockdep is enabled at the
moment asserting to avoid unnecessary confusion, using the following
condition, debug_locks && !this_cpu_read(lockdep_recursion).

However, lockdep_{off,on}() are also used for disabling and enabling
lockdep for a simular purpose.  Add !lockdep_recursing(current) that is
updated by lockdep_{off,on}() to the condition so that the assertions
are aware of !__lockdep_enabled if lockdep_off()'ed.

Signed-off-by: Byungchul Park <byungchul@sk.com>
---
 include/linux/lockdep.h  |  3 ++-
 kernel/locking/lockdep.c | 10 ++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/linux/lockdep.h b/include/linux/lockdep.h
index 621566345406..446c8537182d 100644
--- a/include/linux/lockdep.h
+++ b/include/linux/lockdep.h
@@ -300,6 +300,7 @@ extern void lock_unpin_lock(struct lockdep_map *lock, struct pin_cookie);
 	lockdep_assert_once(!current->lockdep_depth)
 
 #define lockdep_recursing(tsk)	((tsk)->lockdep_recursion)
+extern bool lockdep_recursing_current(void);
 
 #define lockdep_pin_lock(l)	lock_pin_lock(&(l)->dep_map)
 #define lockdep_repin_lock(l,c)	lock_repin_lock(&(l)->dep_map, (c))
@@ -570,7 +571,7 @@ DECLARE_PER_CPU(int, hardirqs_enabled);
 DECLARE_PER_CPU(int, hardirq_context);
 DECLARE_PER_CPU(unsigned int, lockdep_recursion);
 
-#define __lockdep_enabled	(debug_locks && !this_cpu_read(lockdep_recursion))
+#define __lockdep_enabled	(debug_locks && !this_cpu_read(lockdep_recursion) && !lockdep_recursing_current())
 
 #define lockdep_assert_irqs_enabled()					\
 do {									\
diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
index 2d4c5bab5af8..de6d23e1e942 100644
--- a/kernel/locking/lockdep.c
+++ b/kernel/locking/lockdep.c
@@ -6878,3 +6878,13 @@ void lockdep_rcu_suspicious(const char *file, const int line, const char *s)
 	warn_rcu_exit(rcu);
 }
 EXPORT_SYMBOL_GPL(lockdep_rcu_suspicious);
+
+/*
+ * For avoiding header dependency when using (struct task_struct *)current
+ * and lockdep_recursing() at the same time.
+ */
+noinstr bool lockdep_recursing_current(void)
+{
+	return lockdep_recursing(current);
+}
+EXPORT_SYMBOL_GPL(lockdep_recursing_current);
-- 
2.17.1

