Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199300;
	b=PxebHX2BW0Nj6ugWNMSYlyJ8lDF++5i+YwvCqr3UKgqkmi4B/NNULibNF09VVyo0V/VK
	 1mSqq8qpKp4Imdqpg7ZlxtTgDkscKQQxnYL/f40bFvgPgS/6Dgji0z3zIY4fs2HHa17FZ
	 gA3YVe2NyHKd+H2/YjLh1XpeTk1Y2YWVrzxNrLbUbRYtHacC/5Jg+eWn86afUP6HQpnbH
	 5EifU2elQrL2zS2Cd8fyrplktlAYfG3xmTV65rfucTcl51FwV6tdd9znR6xd/WjdjJkgX
	 5+n3pvWvVikXsdBUI8oos0x6S2j1sWzzq84+ieIn6qiNuID+l58w/hi/dqKWB1N92Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199300;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=CeKvHLetrMU4ycw20V4GEr7pXKIeYqJ9Q/blZj6KKM8=;
	b=yI67bEkRC3v2uWbpKnEdSLiCrd4kb4qL1tLkqiAJO4C7eknhBraDH4HMgeHgXIXxH76C
	 3TxmBhpzwPWj0XYiAFklAqRChPNUpcLWd3FC32XB5SO+kN8bvZmZ1ArFIj+UrCJKpjTUk
	 u1HnYeoFxJmuieDwQl4XnWmQglm0ExcVpjmu5tAiNVWvrl4NJHXflD30p4OcYDmJlnNxO
	 f44EJhgx+yjVOKApbP7kdZ9UswiKh+hwlp5QdFzLhulmZJ2WuLo0ClacdsPoN6usvS4GS
	 LlwZm4raYGdgFSKL5MYP4u+MHE/REI164ZNEFXjeDU3PfoNOt7oJuoNTTp470AWjuoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+jzgeuO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D74606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+jzgeuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2531F00897;
	Wed,  2 Dec 2026 08:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199300;
	bh=CeKvHLetrMU4ycw20V4GEr7pXKIeYqJ9Q/blZj6KKM8=;
	h=Date:From:To:Cc:Subject:References;
	b=R+jzgeuOor83gsl6b/+HAuwXGdMriSBiA1LcivaORECageIe05aFZAbItuIc48dO+
	 DKIvxEXd09Kg2Ed6JIjTQrdEC7IGAkLG/DaIMm2Uv7Fh7mV7ucKVPEdnsTVObMDgfE
	 TS6EyghLayvBO2x5Qs6g09Vh+VkglxFkio8bTNjc+82jLJVKVniD7Yu2Jxb6mmIV44
	 U3+QV4dbSTk+yrxi2QeyoLnTa3DT4XloUlWom/O4XVFHtf6wDIdFhF0CXrviLWwTu8
	 YIr+ZL2NHa9br2yhW2hxWwzInSvtrj4kQ12kmxK/rjFlenXFUh1zLZU39xDFnzbd4g
	 2kZk12YsMoDIw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUR-0000000AFAW-3zYs;
	Wed, 02 Dec 2026 03:14:59 -0500
Message-ID: <20261202081459.758448912@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:37 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>
Subject: [for-next][PATCH 1/8] tracing: Rename __dynamic_array() to __dynamic_field() for ftrace
 events
References: <20261202081436.100375310@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Steven Rostedt <rostedt@goodmis.org>

The ftrace events (like function, trace_print, etc) are created somewhat
manually and not via the TRACE_EVENT() or tracepoint magic macros. It has
its own macros.

The dynamic fields used __dynamic_array() to be created, but the output is
different than the __dynamic_array() used by TRACE_EVENT().

The TRACE_EVENT() __dynamic_array() creates the field like:

	field:__data_loc u8[] v_data;   offset:120;     size:4; signed:0;

Whereas the ftrace event is created as:

	field:char buf[];       offset:12;      size:0; signed:0;

The difference is that the ftrace field is defined as the rest of the size
of the event saved in the ring buffer. TRACE_EVENT() doesn't have such a
dynamic field, and its version saves a word that holds the offset into the
event that the field is stored, as well as the size.

For consistency rename the ftrace event macro to __dynamic_field(). This
way the ftrace event can also include a __dynamic_array() later that works
the same as the TRACE_EVENT() dynamic array.

Link: https://patch.msgid.link/20261130144941.27cdb72d@gandalf.local.home
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.h         |  4 ++--
 kernel/trace/trace_entries.h | 12 ++++++------
 kernel/trace/trace_export.c  | 12 ++++++------
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 2efb580d7a15..ff08474d6e79 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -97,8 +97,8 @@ enum trace_type {
 #undef __array_desc
 #define __array_desc(type, container, item, size)
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)	type	item[];
+#undef __dynamic_field
+#define __dynamic_field(type, item)	type	item[];
 
 #undef __rel_dynamic_array
 #define __rel_dynamic_array(type, item)	type	item[];
diff --git a/kernel/trace/trace_entries.h b/kernel/trace/trace_entries.h
index 54417468fdeb..4981f21267a7 100644
--- a/kernel/trace/trace_entries.h
+++ b/kernel/trace/trace_entries.h
@@ -63,7 +63,7 @@ FTRACE_ENTRY_REG(function, ftrace_entry,
 	F_STRUCT(
 		__field_fn(	unsigned long,		ip		)
 		__field_fn(	unsigned long,		parent_ip	)
-		__dynamic_array( unsigned long,		args		)
+		__dynamic_field( unsigned long,		args		)
 	),
 
 	F_printk(" %ps <-- %ps",
@@ -81,7 +81,7 @@ FTRACE_ENTRY(funcgraph_entry, ftrace_graph_ent_entry,
 		__field_struct(	struct ftrace_graph_ent,	graph_ent	)
 		__field_desc_packed(unsigned long,	graph_ent,	func	)
 		__field_desc_packed(unsigned long,	graph_ent,	depth	)
-		__dynamic_array(unsigned long,	args				)
+		__dynamic_field(unsigned long,	args				)
 	),
 
 	F_printk("--> %ps (%lu)", (void *)__entry->func, __entry->depth)
@@ -99,7 +99,7 @@ FTRACE_ENTRY_PACKED(fgraph_retaddr_entry, fgraph_retaddr_ent_entry,
 		__field_desc_packed(	unsigned long,	graph_rent.ent,	func	)
 		__field_desc_packed(	unsigned long,	graph_rent.ent,	depth	)
 		__field_desc_packed(	unsigned long,	graph_rent,	retaddr	)
-		__dynamic_array(unsigned long,	args				)
+		__dynamic_field(unsigned long,	args				)
 	),
 
 	F_printk("--> %ps (%lu) <- %ps", (void *)__entry->func, __entry->depth,
@@ -260,7 +260,7 @@ FTRACE_ENTRY(bprint, bprint_entry,
 	F_STRUCT(
 		__field(	unsigned long,	ip	)
 		__field(	const char *,	fmt	)
-		__dynamic_array(	u32,	buf	)
+		__dynamic_field(	u32,	buf	)
 	),
 
 	F_printk("%ps: %s",
@@ -273,7 +273,7 @@ FTRACE_ENTRY_REG(print, print_entry,
 
 	F_STRUCT(
 		__field(	unsigned long,	ip	)
-		__dynamic_array(	char,	buf	)
+		__dynamic_field(	char,	buf	)
 	),
 
 	F_printk("%ps: %s",
@@ -288,7 +288,7 @@ FTRACE_ENTRY(raw_data, raw_data_entry,
 
 	F_STRUCT(
 		__field(	unsigned int,	id	)
-		__dynamic_array(	char,	buf	)
+		__dynamic_field(	char,	buf	)
 	),
 
 	F_printk("id:%04x %08x",
diff --git a/kernel/trace/trace_export.c b/kernel/trace/trace_export.c
index 32a42ef31855..f0060bea2dad 100644
--- a/kernel/trace/trace_export.c
+++ b/kernel/trace/trace_export.c
@@ -60,8 +60,8 @@ static int ftrace_event_register(struct trace_event_call *call,
 #undef __array_desc
 #define __array_desc(type, container, item, size)	type item[size];
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)			type item[];
+#undef __dynamic_field
+#define __dynamic_field(type, item)			type item[];
 
 #undef F_STRUCT
 #define F_STRUCT(args...)				args
@@ -129,8 +129,8 @@ static void __always_unused ____ftrace_check_##name(void)		\
 #undef __array_desc
 #define __array_desc(_type, _container, _item, _len) __array(_type, _item, _len)
 
-#undef __dynamic_array
-#define __dynamic_array(_type, _item) {					\
+#undef __dynamic_field
+#define __dynamic_field(_type, _item) {					\
 	.type = #_type "[]", .name = #_item,				\
 	.size = 0, .align = __alignof__(_type),				\
 	is_signed_type(_type), .filter_type = FILTER_OTHER },
@@ -170,8 +170,8 @@ static struct trace_event_fields ftrace_event_fields_##name[] = {	\
 #undef __array_desc
 #define __array_desc(type, container, item, len)
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)
+#undef __dynamic_field
+#define __dynamic_field(type, item)
 
 #undef F_printk
 #define F_printk(fmt, args...) __stringify(fmt) ", "  __stringify(args)
-- 
2.53.0
