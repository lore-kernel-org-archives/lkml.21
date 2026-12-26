Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262668;
	b=AC8TO1iFDMEQgXBhO2f4mYvzy2zpHbnOp6QpGN0xzCW+wXXGZtMPhKu5whnQIuym2y+e
	 Eh9jDB+0VualMHtczooblE82hpAbeMKpAR8KBg6OmB2wyBhnfRc8HnTZbYCjaPKeDwm5B
	 BfRHieRClShv3xzzkXQj5jbggWJYE6qdulo/s2nuZWmi3RfsrchXsOcWAjdcS8nkD6rNr
	 XM6zbtB/Pr+Nvl2cXfEKlve6U8WHMXBnwcUaCAqlX+9ZJ8L89hCeISDUMTsSC8N0EXaIO
	 aZ6WP04NiPDpGhzPl2szejFeiUYvQbX8ejWYZdYiezkh8aTtHGQkg9Mwgz+h0uLHMZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gcNVpOwxoFRkZ01lijYHH5e0rzGcxW5ottG/6IxZRG0=;
	b=oMq9lEyPewKt4/FutotyCyksmax4Vhp1GYDeWtVXW8++X+BWIW8WkGuGO86aDTqAC3BZ
	 NFh/r0A2HHkOfBUf+0cgOXWNYJTR9iidLk2BKo+Xrei394LH8bR2qJb00xyUaXKGuw704
	 OCX0nBn4qLYz6cn4XO0j+SGTj8Laa6mpWTjnLMvTiXVA6FvrixzFPu1J3STImqrO9iXBT
	 o8Kujmgi6HM86XbP3n6ngNZqH5YPWIVt3OB0tHD6cZUKGlBYeCHjergWzD3MVHK13xU9/
	 VyKt435DowBbEcxQRO4/pJYG62dSzOoovDgz00zuVDMvCwb9ruQYIU+VODrKxLSTLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvf2M+uf;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BDF606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BDF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvf2M+uf
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so1684753a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262667; x=1798867467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcNVpOwxoFRkZ01lijYHH5e0rzGcxW5ottG/6IxZRG0=;
        b=Xvf2M+ufBfWBY6Sp9m/V3Zbk8Xkvn2Htgq0nzjvpEKS564RZrFyL+Xc5phImH42fiT
         kv5WsiVDL2pLN1euGPKaF5qZ/HOD3ih0M9RTNUnW/ebusPwOpzZEprFbzxgDcfDhv+2F
         BYzXBpQqIar+0r2Z+yBxRUri68qxzeMpLgSx/qZSyGOSWTZkpL0dAB7s1c3HoZw933hx
         3cFMS38JONXovu1RWQ4Zyk9aO/Px5sfPQFmtQP18zROJ7Z7x+0gMN+szEMJlHvO6QnbL
         pGWEMSGqYAf26PU/3dSrzxD8+ttb5WhPVE3yVT0TgZ8lsoAht7nZ2F80b6ZLcXEW6yog
         9PYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262667; x=1798867467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcNVpOwxoFRkZ01lijYHH5e0rzGcxW5ottG/6IxZRG0=;
        b=euyCG4jinym2K4U78EWBzfTMe0I16mqJQuJNo585qpz9+NIP+vNei0bdDIeKEhoqSN
         rp2Z8V7FJNQn6NJkb7wEilkuFKiH11nrVRQW9QUiJxLgvFmHdB7P1FtqaiCcXEK+64hd
         8SEDZDqDj7HcGVOw3q2D7ZtswRCzc1YvL57LDwrvzzO+mu4BmKDt6/GKeldgfDS+vJl5
         kymXkLyd8kYA6q2u1LOopUx/s2aMCvAZZfmiOq49/LftCUfMq3M2ScN+j7tKqhi3Zxbi
         2ZvXpayLlBoeVM1GYf2oQGQsJE8PVe9AWhEkQ+aj5QgI5QXtERFfm3b9tH6lIkL71/pm
         VRXQ==
X-Forwarded-Encrypted: i=1; AL+hErEzx42SOSVU1zmD7aDz0suNo+CPsAvCunGi7cxneR9Gl/jPDKnF2EmiDtnUE7c4TDXj8ToXA+S9Qs0IfRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4RMLad/VxD+HOLTVL1sdmLxkzExavcURxUF2eI0gzixl4oqW6
	CxD0hF7hoymq8paqDLvoeWRNsPj3Ytvxi7m3jnR4bjfka0EWSSFn+mmm
X-Gm-Gg: AZFdTZdk442tgcNXNsdLhyNykoj9RO5t00WjvjZ1aInuqOS8mTf8Bw6RbVUX2dup9cZ
	ae0w9gxu71aYK0KiLTyRyElAipOOeQykFkWs44F6HwuUiE9YfnVhwvLdTtwv0A4oa4/CRGVOQ15
	6GMHmAHSErdfhCzMip5vSNglLuWP2yIlc1+BeNSLSk2VXe1Ws1pZNpGvi/lKQ2uKwvrcW4GouIu
	7qw4B48TM+A2lk6r5eKmLCDAD48ZEtWy2A7Tfr45E/hy+W0CYAMVQUXZ4vbxVbv9DsrUQwIB3QN
	RDywal1EEjuLl5SySFoWguWEPs91k5feZEf70TM9RwZvDd195E/3jAoTEFXyi7794Jo/YOP15+S
	INEiem9XZfgqOq5T2Nd8a+D5hTjIe7bL/u4EcTaECI9rRr32DeehKaRH929CGf0I9RqlGyAKByf
	4itsHedX2QUrU1W9HmdzL0OD0V7VtjTanpaJdIVQC2O2T1VGi3Lp7/ubWpXpkIoX7iJKCGHKgwy
	LxliVSjP8nzJIuFGhreITSpvg6N0KnUv3mAiij6UKmZVzghs4TIBYt8/8QPq52JlZ8x9mngyxrz
	vnuOl1VkFEaRYTewx9EgKYcqxU3uxOsGrLOemqbsd+JyShiywHms2JBdOx5Ym2TGyCIzUKcQEaa
	yZlgWje6MKBlaRjw0ib3icf7nzxTILPAKOg==
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr11027834a91.38.1798262666555;
        Fri, 25 Dec 2026 21:24:26 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm14557281a91.4.2026.12.25.21.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:26 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 2/6] list: Add compact lists (clist)
Date: Sat, 26 Dec 2026 13:24:12 +0800
Message-Id: <20261226052416.87131-3-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

A list_head costs two pointers as the head of a list. That is a lot for
an object which is embedded in many other objects. So the mutex, the
rwsem and the semaphore replaced the list_head for their waiters with a
pointer to the first waiter, see for example
commit 25500ba7e77c ("locking/mutex: Remove the list_head from struct
mutex"). The waiters are still linked with their list_head, into a
circular list which has no head.

An hlist_head is a single pointer too, but an hlist can't add an entry at
its tail in constant time, which a FIFO queue such as a wait list needs.

Each of the three locks open codes the handling of its list. Adding a
waiter has to handle an empty list, removing one has to handle the only
waiter and the first waiter, and walking the list has to notice when it
wraps around to the first waiter. The copies differ only in the type of
the waiter, and they are easy to get wrong, see commit 0adc92b910b3
("locking/mutex: Fix ww_mutex wait_list operations").

Add the compact list (clist) as a list type with this layout. Its list
head, struct clist_head, is a pointer to the first entry, or NULL if the
list is empty. The entries are linked with their struct list_head into a
circle which the list head is not part of. Entries can be added at both
ends and before a given entry, they can be removed from anywhere, and
the list can be walked in both directions, all in constant time per
step.

The first and last entry helpers return NULL for an empty list. The
next and previous entry helpers return NULL at the ends of the list,
so callers need not check for wraparound.

The locks are converted to it in the following patches.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 Documentation/core-api/list.rst |   9 ++
 include/linux/clist.h           | 223 ++++++++++++++++++++++++++++++++
 include/linux/types.h           |   4 +
 3 files changed, 236 insertions(+)
 create mode 100644 include/linux/clist.h

diff --git a/Documentation/core-api/list.rst b/Documentation/core-api/list.rst
index df8b078bb366a..e69378ac188fd 100644
--- a/Documentation/core-api/list.rst
+++ b/Documentation/core-api/list.rst
@@ -775,6 +775,15 @@ Full List API
 .. kernel-doc:: include/linux/list.h
    :internal:
 
+Compact List API
+================
+
+.. kernel-doc:: include/linux/clist.h
+   :doc: Compact lists
+
+.. kernel-doc:: include/linux/clist.h
+   :internal:
+
 Private List API
 ================
 
diff --git a/include/linux/clist.h b/include/linux/clist.h
new file mode 100644
index 0000000000000..f0252d3386cdd
--- /dev/null
+++ b/include/linux/clist.h
@@ -0,0 +1,223 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_CLIST_H
+#define _LINUX_CLIST_H
+
+/**
+ * DOC: Compact lists
+ *
+ * A compact list (clist) is a circular doubly linked list with a
+ * single-pointer list head.
+ *
+ * Unlike a regular list, the list head is not part of the circle.
+ * It points to the first entry, or is NULL if the list is empty.
+ *
+ * The entries are linked with their struct list_head. They must be added
+ * to and removed from a clist with the functions below, which keep the list
+ * head up to date, and not with list_add() or list_del(). An entry which
+ * has been removed with clist_del() can be added to a regular list.
+ *
+ * A clist head is the same size as an hlist head. Unlike an hlist, a clist
+ * supports traversal in both directions and constant-time insertion at
+ * either end, since the first entry links back to the last.
+ *
+ * Insertion and removal need special handling for the first entry and
+ * the empty list. Use a clist where the size of the list head matters.
+ */
+
+#include <linux/list.h>
+
+#define CLIST_HEAD_INIT { .first = NULL }
+
+#define CLIST_HEAD(name) \
+	struct clist_head name = CLIST_HEAD_INIT
+
+/**
+ * INIT_CLIST_HEAD - Initialize a clist_head structure
+ * @head: clist_head structure to be initialized.
+ */
+static inline void INIT_CLIST_HEAD(struct clist_head *head)
+{
+	head->first = NULL;
+}
+
+/**
+ * clist_empty - tests whether a clist is empty
+ * @head: the list to test.
+ *
+ * Return: true if the list has no entries.
+ */
+static inline bool clist_empty(const struct clist_head *head)
+{
+	return !head->first;
+}
+
+/**
+ * clist_is_first - tests whether @entry is the first entry in list @head
+ * @entry: the entry to test
+ * @head: the head of the list
+ *
+ * Return: true if @entry is the first entry of the list.
+ */
+static inline bool clist_is_first(const struct list_head *entry,
+				  const struct clist_head *head)
+{
+	return head->first == entry;
+}
+
+/**
+ * clist_is_singular - tests whether a clist has just one entry
+ * @head: the list to test.
+ *
+ * Return: true if the list has exactly one entry.
+ */
+static inline bool clist_is_singular(const struct clist_head *head)
+{
+	return head->first && head->first->next == head->first;
+}
+
+/**
+ * clist_add_tail - add a new entry at the end of a clist
+ * @new: new entry to be added
+ * @head: list head to add it to
+ *
+ * This is useful for implementing queues.
+ */
+static inline void clist_add_tail(struct list_head *new,
+				  struct clist_head *head)
+{
+	if (head->first) {
+		list_add_tail(new, head->first);
+	} else {
+		INIT_LIST_HEAD(new);
+		head->first = new;
+	}
+}
+
+/**
+ * clist_add - add a new entry at the beginning of a clist
+ * @new: new entry to be added
+ * @head: list head to add it to
+ *
+ * This is good for implementing stacks.
+ */
+static inline void clist_add(struct list_head *new, struct clist_head *head)
+{
+	clist_add_tail(new, head);
+	head->first = new;
+}
+
+/**
+ * clist_add_before - add a new entry before the one specified
+ * @new: new entry to be added
+ * @pos: entry to add it before, it must be on the list
+ * @head: the head of the list
+ *
+ * @new becomes the first entry of the list if @pos was the first one.
+ */
+static inline void clist_add_before(struct list_head *new,
+				    struct list_head *pos,
+				    struct clist_head *head)
+{
+	list_add_tail(new, pos);
+	if (head->first == pos)
+		head->first = new;
+}
+
+/**
+ * clist_del - delete an entry from a clist
+ * @entry: the entry to delete, it must be on the list
+ * @head: the head of the list
+ *
+ * As with list_del(), the entry is in an undefined state afterwards.
+ */
+static inline void clist_del(struct list_head *entry, struct clist_head *head)
+{
+	if (head->first == entry)
+		head->first = list_empty(entry) ? NULL : entry->next;
+	list_del(entry);
+}
+
+/**
+ * clist_last - get the last entry of a clist
+ * @head: the head of the list
+ *
+ * Return: the last entry, or NULL if the list is empty.
+ */
+static inline struct list_head *clist_last(const struct clist_head *head)
+{
+	return head->first ? head->first->prev : NULL;
+}
+
+/**
+ * clist_next - get the entry after @entry in a clist
+ * @entry: an entry on the list
+ * @head: the head of the list
+ *
+ * Return: the next entry, or NULL if @entry is the last entry.
+ */
+static inline struct list_head *
+clist_next(const struct list_head *entry, const struct clist_head *head)
+{
+	return entry->next == head->first ? NULL : entry->next;
+}
+
+/**
+ * clist_prev - get the entry before @entry in a clist
+ * @entry: an entry on the list
+ * @head: the head of the list
+ *
+ * Return: the previous entry, or NULL if @entry is the first entry.
+ */
+static inline struct list_head *
+clist_prev(const struct list_head *entry, const struct clist_head *head)
+{
+	return entry == head->first ? NULL : entry->prev;
+}
+
+/**
+ * clist_first_entry - get the first element from a clist
+ * @head:	the list head to take the element from.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: the first element, or NULL if the list is empty.
+ */
+#define clist_first_entry(head, type, member) \
+	list_entry_safe((head)->first, type, member)
+
+/**
+ * clist_last_entry - get the last element from a clist
+ * @head:	the list head to take the element from.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: the last element, or NULL if the list is empty.
+ */
+#define clist_last_entry(head, type, member) \
+	list_entry_safe(clist_last(head), type, member)
+
+/**
+ * clist_next_entry - get the next element in a clist
+ * @pos:	the type * to cursor
+ * @head:	the head of the list
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: the next element, or NULL if @pos is the last element.
+ */
+#define clist_next_entry(pos, head, member) \
+	list_entry_safe(clist_next(&(pos)->member, head), \
+			typeof(*(pos)), member)
+
+/**
+ * clist_prev_entry - get the prev element in a clist
+ * @pos:	the type * to cursor
+ * @head:	the head of the list
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: the previous element, or NULL if @pos is the first element.
+ */
+#define clist_prev_entry(pos, head, member) \
+	list_entry_safe(clist_prev(&(pos)->member, head), \
+			typeof(*(pos)), member)
+
+#endif /* _LINUX_CLIST_H */
diff --git a/include/linux/types.h b/include/linux/types.h
index c4aa8cc4b1cd6..b48bfc4e10098 100644
--- a/include/linux/types.h
+++ b/include/linux/types.h
@@ -215,6 +215,10 @@ struct hlist_node {
 	struct hlist_node *next, **pprev;
 };
 
+struct clist_head {
+	struct list_head *first;
+};
+
 struct ustat {
 	__kernel_daddr_t	f_tfree;
 #ifdef CONFIG_ARCH_32BIT_USTAT_F_TINODE
-- 
2.39.5 (Apple Git-154)

