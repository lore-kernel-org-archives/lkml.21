Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503799;
	b=KRr+iCqZI88coTKXVpj05CKaLNDMo2yJCaQOzslS386LpPRfnuu1iJ92VOoxVQ8bY8Le
	 2vOKNeFbA0le3Dn+SP3LXUcVEe3kw5wK9awwvFS/Vr9F1dKHPRH2zp2Nfoe1kZz4nB44f
	 +EWuTQ4z0tTyXyI4TKJG+jUxpajuH8W65KIlxGGqk/QoEktGOpFMrVfyvbfEUuDlkCI1r
	 CzbNyUa7aeSoVGDKwZD4pIuA7un9FmsHwxmHwhynOL+tcnoujlGds5YHP3BEm6KiX/Uae
	 QHx4RY9Mia8Dbk7lJ6FyY1vlM2BHBsbj4dcQB4G/cxKoXbOjBNTm9XLut8fbGSBxuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503799;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8A1IgdEEbII6uByvhXD/hKwz8iVq6QO8Fhyz50S2/s=;
	b=Q49JBKfSuB8THffkbCEqkY3itZOTuONhD1GewZATKPQHwCXhRra6NZFaooilWG5/9VdZ
	 pWjgOCfYyoiJZx4eNzpPCiuLCan20vCW9QUspJFMQxzryD7QIEG1WpBa6Xjiipq8nJgFg
	 0bVlxHGKLzWydwsF6d9tFVBDthk/fqfqIyBIX8nVmzOmX+KGGDNmzyBqGFEdaYO8qCYMs
	 AcWA+Agb9TkewGIO/228aVzhvgK4edSiJ+VEJs4PMJu2EGo+OgHBu+08p5HkZkB9pyEt7
	 0VnvDh1KyCoVUs52iBfC1oB5GbwpngK2aQSgCbiy58o8Hu1IBuiYRypjizfuAXTnnUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=nXarsUXS;
	arc=none smtp.remote-ip=37.230.174.42
Received: from forward502a.mail.yandex.net (forward502a.mail.yandex.net [37.230.174.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F67606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F67606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=nXarsUXS
Received: from mail-nwsmtp-smtp-production-main-83 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
	by forward502a.mail.yandex.net (postfix) with ESMTPS id 59BB4809E1;
	Tue, 29 Dec 2026 03:23:10 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id cMZTOteWAuQ0-dm9gZS7A;
	Tue, 29 Dec 2026 03:23:09 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798503789; bh=B8A1IgdEEbII6uByvhXD/hKwz8iVq6QO8Fhyz50S2/s=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=nXarsUXS67c6IeLPMjqi8EABSjiYzbMlvHO4GqVx/KM538RDBnnAGgiO1ma9VuP+m
	 cYj/2pPV1ycsxYBiI+YDObeRg5V9Xy5zi4g2DsRHKbzNuKYyJdWWWZoLSEhk/b9qfB
	 0tj/6rok7JcWnOlydegvjEKiHtbYAwFmU3kkH90g=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@yandex.ru
From: Butsuk Danila <danilabutsuk@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Butsuk Danila <vacuum.infinitum@gmail.com>
Subject: [PATCH 2/2] container_of: preserve volatile qualifiers in container_of_const()
Date: Tue, 29 Dec 2026 07:20:24 +0700
Message-ID: <20261229002024.733512-3-danilabutsuk@yandex.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229002024.733512-1-danilabutsuk@yandex.ru>
References: <20261229002024.733512-1-danilabutsuk@yandex.ru>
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

From: Butsuk Danila <vacuum.infinitum@gmail.com>

Currently, container_of_const() only preserves const qualifiers and
silently discards volatile qualifiers from @ptr and @type. Accessing a
volatile-qualified object through a non-volatile pointer results in an
undefined behavior in C and bypasses compiler -Wdiscarded-qualifiers
diagnostics.

Extend __copy_pointee_const2() into __copy_pointee_quals2() to preserve
both const and volatile qualifiers from @ptr and @type onto the returned
container pointer and the intermediate (void *) offset arithmetic.

Signed-off-by: Butsuk Danila <vacuum.infinitum@gmail.com>
---
 include/linux/container_of.h | 35 ++++++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/include/linux/container_of.h b/include/linux/container_of.h
index 97f0053b4..ca4eb04a3 100644
--- a/include/linux/container_of.h
+++ b/include/linux/container_of.h
@@ -24,8 +24,8 @@
 	(type *)((void *)(ptr) - offsetof(type, member)); })

 /*
- * __copy_pointee_const2 - copy const qualifier from a pointer
- *			   type onto two target pointee types
+ * __copy_pointee_quals2 - copy qualifiers from a pointer type
+ *			   onto two target pointee types
  * @src_ptr_t:	qualified pointer type to inspect.
  * @src_t:	qualified pointee type of @src_ptr_t.
  * @dst_t_1:	first target pointee type.
@@ -33,22 +33,31 @@
  *
  * Evaluates to type of an anonymous struct:
  * `struct {
- *   @dst_t_1 [const] *_1;
- *   @dst_t_2 [const] *_2;
+ *   @dst_t_1 [const] [volatile] *_1;
+ *   @dst_t_2 [const] [volatile] *_2;
  * }`
  */
-#define __copy_pointee_const2(src_ptr_t, src_t, dst_t_1, dst_t_2)		\
+#define __copy_pointee_quals2(src_ptr_t, src_t, dst_t_1, dst_t_2)		\
 	typeof(*_Generic(((src_ptr_t)0),					\
-	src_t const *: ((struct { dst_t_1 const *_1; dst_t_2 const *_2; } *)0),	\
-	default      : ((struct { dst_t_1       *_1; dst_t_2       *_2; } *)0)	\
-	))
+	src_t const *: _Generic(((src_ptr_t)0),					\
+		src_t volatile *: ((struct { dst_t_1 const volatile *_1;	\
+					     dst_t_2 const volatile *_2; } *)0),\
+		default         : ((struct { dst_t_1 const          *_1;	\
+					     dst_t_2 const          *_2; } *)0)	\
+	),									\
+	default      : _Generic(((src_ptr_t)0),					\
+		src_t volatile *: ((struct { dst_t_1       volatile *_1;	\
+					     dst_t_2       volatile *_2; } *)0),\
+		default         : ((struct { dst_t_1                *_1;	\
+					     dst_t_2                *_2; } *)0)	\
+	)))

 /*
  * __container_of_const - internal helper for container_of_const()
  *
  * Uses `1 ? _mptr : &__member_of(...)` to form the composite pointer type,
  * merging pointee qualifiers from both @mptr and @container (including void *).
- * __copy_pointee_const2 then propagates those qualifiers onto both the returned
+ * __copy_pointee_quals2 then propagates those qualifiers onto both the returned
  * container pointer (_1) and the intermediate void * (_2) so pointer
  * arithmetic preserves qualifiers cleanly under -Wcast-qual.
  */
@@ -64,7 +73,7 @@
 		_comp_mptr_t;							\
 	typedef typeof(*(_comp_mptr_t)0)					\
 		_comp_m_t;							\
-	typedef __copy_pointee_const2(_comp_mptr_t, _comp_m_t, _cont_t, void)	\
+	typedef __copy_pointee_quals2(_comp_mptr_t, _comp_m_t, _cont_t, void)	\
 		_qcont_qvoid_t;							\
 	(typeof_member(_qcont_qvoid_t, _1))(					\
 		(typeof_member(_qcont_qvoid_t, _2))_mptr			\
@@ -74,14 +83,14 @@

 /**
  * container_of_const - cast a member of a structure out to the containing
- *			structure and preserve the const-ness of the pointer
+ *			structure and preserve qualifiers of the pointer
  * @ptr:		the pointer to the member.
  * @type:		the type of the container struct this is embedded in,
  *			or an expression of that type.
  * @member:		the name of the member within the struct.
  *
- * Evaluates and expands @ptr and @type once, preserves const qualifiers
- * from both onto the returned pointer.
+ * Evaluates and expands @ptr and @type once, preserves qualifiers from both
+ * onto the returned pointer.
  *
  * Always prefer container_of_const() instead of container_of() in new code.
  */
--
2.43.0

