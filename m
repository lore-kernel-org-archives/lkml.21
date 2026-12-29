Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503799;
	b=rw1ukZqT+djpXqIgrYeu159QZZ5rPew0qEb4j7ww3Ra4wnAjxLcm7pJBZvb+DYnVbp5J
	 JbVooio8WPu/JjfGqI3j9/RqKBSymyv5xB5+Nhit92p1kyYAXSM5PkBK+2fvvQLgR2Bq5
	 j1WEPMY1GVSSTMtnI/8u64LVioHGybjaQd7D5ZQacDZznOqJYBrfMLsMbnw6F2HK63bi7
	 CrbpX3k4+VOzsDW2y8tHzwoNS+elgFsiXlJeRJ5J/OSiWnu1QoxGWVmmN39y3efkM8Xn5
	 m7Mw28D+urg2MheYHWEkJei898hoDkG+OlpdbjwjGW55s2xKstkRSI7W2XU1Qo7deVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503799;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJbFchSHNHTxs5N2O6kvWYUfOCTTPfmptwCeb67Qv1Q=;
	b=Gr1LqYW+2LgoNj5Edp9EKXjo3gbWw3cLNJDqDW3lWWyCn5YEv+PqnE9R1JY8N+V9BjW+
	 Qa/eYBhj8VnayTU/LN/Na5e3DaL3zWmdHOzX+Tbzm8Q7nn5QE97sFpU6ye8x6Ae6GkC5q
	 P8GGAzsHvyN+75M7tGI8Se5gWuMkwXGukaBYyqqjqucs/obrbC8oFMgry5oExIE8RPg2Y
	 5+yyy9Jlus1ahbMzI50eMOgTpBA3pMX4+AYK4ofVbWbxnxecMVdhMqZxC3JiLD+Z8tmDC
	 UfdDqaL1ZDBwbBAPGLKrz+xQ7t4FtQfJlHwj/LZpvDDopTpdVMbRKUxwHbkNwbmsYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Vezsy1+1;
	arc=none smtp.remote-ip=31.44.14.17
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net [31.44.14.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1EE606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Vezsy1+1
Received: from mail-nwsmtp-smtp-production-main-83 (unknown)
	by forward501d.mail.yandex.net (postfix) with ESMTPS id EBBC8807E7;
	Tue, 29 Dec 2026 03:23:08 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id cMZTOteWAuQ0-rul19HiN;
	Tue, 29 Dec 2026 03:23:08 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798503788; bh=yJbFchSHNHTxs5N2O6kvWYUfOCTTPfmptwCeb67Qv1Q=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=Vezsy1+1i6fpAUG1guU3rKDXNsM03cOXqDITyUa55Uwqm22Ff5mdeQ3DgHrGMC31f
	 Dn57bRTesx8jC1OTh8q1nW0ZpmvLWtgas2EsfMy0SdS6LkAcrS7btvKw0kTu1l7ZKf
	 MHGU7FDxnNfw6hNnZiMSPNXvc3yB7jFjN9rNWBJs=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@yandex.ru
From: Butsuk Danila <danilabutsuk@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Butsuk Danila <vacuum.infinitum@gmail.com>
Subject: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
Date: Tue, 29 Dec 2026 07:20:23 +0700
Message-ID: <20261229002024.733512-2-danilabutsuk@yandex.ru>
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

At the moment, container_of_const() expands @ptr 8 times in total across
_Generic() and container_of(), risking exponential macro expansion when
used in conjunction with another macro or nesting calls. Moreover,
routing through container_of() casts @ptr to an unqualified (void *)
before subtracting offsetof(), discarding const qualifiers on the
intermediate pointer arithmetic under -Wcast-qual, and does not propagate
const qualifiers present on @type.

Reimplement container_of_const() using a statement expression that binds
@ptr once via __auto_type and uses conditional-operator pointer conversion
(`1 ? _mptr : &__member_of(...)`) to derive the composite pointer type,
merging const qualifiers from both @ptr and @type. Propagate those
qualifiers onto both the returned container pointer and the intermediate
(void *) used for offset subtraction.

Signed-off-by: Butsuk Danila <vacuum.infinitum@gmail.com>
---
 include/linux/container_of.h | 69 +++++++++++++++++++++++++++++++-----
 1 file changed, 61 insertions(+), 8 deletions(-)

diff --git a/include/linux/container_of.h b/include/linux/container_of.h
index 28db38e9e..97f0053b4 100644
--- a/include/linux/container_of.h
+++ b/include/linux/container_of.h
@@ -5,7 +5,8 @@
 #include <linux/build_bug.h>
 #include <linux/stddef.h>
 
-#define typeof_member(T, m)	typeof(((T*)0)->m)
+#define __member_of(T, m)	(((T *)0)->m)
+#define typeof_member(T, m)	typeof(__member_of(T, m))
 
 /**
  * container_of - cast a member of a structure out to the containing structure
@@ -22,19 +23,71 @@
 		      "pointer type mismatch in container_of()");	\
 	(type *)((void *)(ptr) - offsetof(type, member)); })
 
+/*
+ * __copy_pointee_const2 - copy const qualifier from a pointer
+ *			   type onto two target pointee types
+ * @src_ptr_t:	qualified pointer type to inspect.
+ * @src_t:	qualified pointee type of @src_ptr_t.
+ * @dst_t_1:	first target pointee type.
+ * @dst_t_2:	second target pointee type.
+ *
+ * Evaluates to type of an anonymous struct:
+ * `struct {
+ *   @dst_t_1 [const] *_1;
+ *   @dst_t_2 [const] *_2;
+ * }`
+ */
+#define __copy_pointee_const2(src_ptr_t, src_t, dst_t_1, dst_t_2)		\
+	typeof(*_Generic(((src_ptr_t)0),					\
+	src_t const *: ((struct { dst_t_1 const *_1; dst_t_2 const *_2; } *)0),	\
+	default      : ((struct { dst_t_1       *_1; dst_t_2       *_2; } *)0)	\
+	))
+
+/*
+ * __container_of_const - internal helper for container_of_const()
+ *
+ * Uses `1 ? _mptr : &__member_of(...)` to form the composite pointer type,
+ * merging pointee qualifiers from both @mptr and @container (including void *).
+ * __copy_pointee_const2 then propagates those qualifiers onto both the returned
+ * container pointer (_1) and the intermediate void * (_2) so pointer
+ * arithmetic preserves qualifiers cleanly under -Wcast-qual.
+ */
+#define __container_of_const(_mptr, _cont_t, _comp_mptr_t, _comp_m_t,		\
+			     _qcont_qvoid_t, mptr, container, member)		\
+({										\
+	__auto_type _mptr = (mptr);						\
+	typedef typeof(container) _cont_t;					\
+	static_assert(__same_type(*_mptr, typeof_member(_cont_t, member)) ||	\
+		      __same_type(*_mptr, void),				\
+		      "pointer type mismatch in container_of()");		\
+	typedef typeof(1 ? _mptr : &__member_of(_cont_t, member))		\
+		_comp_mptr_t;							\
+	typedef typeof(*(_comp_mptr_t)0)					\
+		_comp_m_t;							\
+	typedef __copy_pointee_const2(_comp_mptr_t, _comp_m_t, _cont_t, void)	\
+		_qcont_qvoid_t;							\
+	(typeof_member(_qcont_qvoid_t, _1))(					\
+		(typeof_member(_qcont_qvoid_t, _2))_mptr			\
+			- offsetof(_cont_t, member)				\
+	);									\
+})
+
 /**
  * container_of_const - cast a member of a structure out to the containing
  *			structure and preserve the const-ness of the pointer
- * @ptr:		the pointer to the member
- * @type:		the type of the container struct this is embedded in.
+ * @ptr:		the pointer to the member.
+ * @type:		the type of the container struct this is embedded in,
+ *			or an expression of that type.
  * @member:		the name of the member within the struct.
  *
+ * Evaluates and expands @ptr and @type once, preserves const qualifiers
+ * from both onto the returned pointer.
+ *
  * Always prefer container_of_const() instead of container_of() in new code.
  */
-#define container_of_const(ptr, type, member)				\
-	_Generic(ptr,							\
-		const typeof(*(ptr)) *: ((const type *)container_of(ptr, type, member)),\
-		default: ((type *)container_of(ptr, type, member))	\
-	)
+#define container_of_const(ptr, type, member)					\
+	__container_of_const(__UNIQUE_ID(mptr), __UNIQUE_ID(cont_t),		\
+			     __UNIQUE_ID(comp_mptr_t), __UNIQUE_ID(comp_m_t),	\
+			     __UNIQUE_ID(qcont_qvoid_t), ptr, type, member)
 
 #endif	/* _LINUX_CONTAINER_OF_H */
-- 
2.43.0

