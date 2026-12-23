Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064785;
	b=41EGwfdCLJKLSxs0Gvk1fS1GylRFfffBPwtioSoxBSdPnVShMsnTmq3xMaY6IbPbwb2W
	 sY88UJAxO0OkJs6hDUaVxPgLQnpt1u0Qn9sGYtMRSBeiCb6scnz5pFqy0zD33HgpAxVGF
	 e5JNukjM7Stopo1MUOkte8CRO6QTficaIf5xYNrNQWzHMu4x0fHTgxsqGnz3dZdjh2fr+
	 4OMJD7QRpTOIq+RRfA8OaalqddLv+Q3sVkX1f0Pm4+ddqD0T3xh2/0lfkbAd8FFMlb3tX
	 bxA/ebJ4NzQwH9RgWsGqaUfTslJ41Shn+Us6Pvi4ebJ8pe3sHdDKRv+8KhE5lbTYDTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=in+N3TLOfQ2h56rMUtXHEfJxEikRMr0lapkS+r+IQ/I=;
	b=QkyWImmGWpcJHLekTmlkFwnKxQ/9hQ/CXTDjkPgtCwZxZBJBCUfKVYU5j7Bkj0bipGj/
	 IWbGKsmtKBa6DxVzC/i70rE/mvcYtYmz7TS56Rwv0x8pYEy/1fMdYMnM9Zq8tdCpiZbyG
	 mCuW3GRv7YUdqMLcgePZCVHOrNU+Uayte7xulZIGkfEz/0jeJe6FjKK4Sd9BTBK25Rh22
	 dOgwCoY11quHHti5HrwkOLM4FiCooywQiICcJbx53INsTlPkqSbt5YatIUq0R0ZUEOaaA
	 me0V5ngmoqkpl5Yx+GYHEx6ZhlLlnsilybzaFVGn448JzYZxxUJMJOIExTUjENK7CgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bq/eOtNN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A3606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq/eOtNN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064785;
	b=qGkvXdyD5jJIvjw1qPrZmXjqAPQ+mi/QCbYb8ORj42LqUeiog+mKMJZf+X2Efff/6XvZ
	 Zyua9i+9l0/GOtRf53ltQzLb6qhF/2413xsnZSGOMLUnA/NBEOITZ16aauEpRu7eLOMVX
	 G0vsz26/kZelWVjPgrqTkNDKEYjb54t5NI8QlF4QXjHEVBcKbnWMcqZ5z3T3sDxuHey0o
	 XrCQnTJGaLTAacshUTa7Vrqemus9UOtnoQPrzWhw4cV/tFVEK6MnZ08K129bWchQa6Myr
	 CmkTyDsQ9ydl73kosgFv0/cW0n3KHcHYQGVkK4W7V8vgFjlXrS3LcNkbshGe/s+rGsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=in+N3TLOfQ2h56rMUtXHEfJxEikRMr0lapkS+r+IQ/I=;
	b=FDe648l76RRWNZkW+0kK45DtQ5fAVkjPHrDFXgUVckoqMjQ3JWW3Ti5zCBLaExUrTn0D
	 P+Ea70bin+bgnMl1J2gUUbeTT9fVPFXjrk9H8gsHsvN2UE800TdBZLgPlSn6V+HF/KbyT
	 SxvNvo9Wfciy6nWLFRus7/Qs8vUWCvPhq2pW48kS43vuMrHuqKAw+OAY2tw8kLZtzCfhm
	 zl7bSJQc3ebOfJgwjZjcJK7AJG5leM/CK6ASirfSczt7TN+4gelqH1ZmhGK+DrE1b+Ds1
	 OdlP8h5nB+9mNUwV5cw3IolCHCJzCKdD2ygmCljVOsKfvG6Lf4w64dVwiDTpnV6WGNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DFBC1F000D9;
	Wed, 23 Dec 2026 22:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064785;
	bh=in+N3TLOfQ2h56rMUtXHEfJxEikRMr0lapkS+r+IQ/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bq/eOtNNGrPTz20jdcH/3T9HVU5EDq/Dzy1km5lC+2ZfsgmKHHj+WIy1+d87spwO5
	 PatJO/ycK7GSoO5m4/lb/EoTOAQIo2eodqrWDFU1fQAgVb//uBIV4iL0AuuQA6amRh
	 lfTD+ajCwm7/NIrmnjubHuo02A86itt3CKH23dv6l8Dn915xZPaY/g0gQbrHjCDxWZ
	 WWTt8JZJmHbLzYJukgK4xt2zIoVwQR2mCj26cCiE+lGwnR+HOSN7vN+FGGweQSvYRj
	 mJMAeOYymYhcENSb+ZNOQHEsmV+JkGJLDKHdBW88061r0OTAt+TIA39Jl3VxWqFPO+
	 Y7QzizSrbze4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B9D7571C4;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:26:13 -0700
Subject: [PATCH 2/3] dyndbg: avoid 128-byte stack zero-init on every
 __dynamic_*_dbg()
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
Message-Id: <20261223-dd-rc0-v1-2-0d4179c6a38b@gmail.com>
References: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
In-Reply-To: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798064782; l=2587;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=x3Vodu4eXkWjiz/wU2ezX1SLZkx/p/3xO2j2CuCdey8=;
 b=kEoURq34pUBIR69lC+vH2ICL7oPv4cMJJXSQu0CKQ1fxkqztbupp0LTaJCAe54zPDxCC55p1u
 U74GilJa8GzAz0u3iwfuAykX0lKm8frZZDeQK8fP9GRou4+WGECNjyX
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Avoid zero-initializing the 128-byte prefix buffer on every
__dynamic_*_dbg() call when no prefix flags are enabled.

Currently all four __dynamic_*_dbg() helpers declare
char buf[PREFIX_SIZE] = "", forcing a 128-byte memset on the stack on
every enabled callsite even when _DPRINTK_FLAGS_INCL_ANY is 0. Leave
buf uninitialized, return "" directly from dynamic_emit_prefix() when
no prefix flags are set, and NUL-terminate buf[0] at the start of
__dynamic_emit_prefix().

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index d0c31a05b0b6..194ba61af252 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -827,6 +827,8 @@ static char *__dynamic_emit_prefix(const struct _ddebug *desc, char *buf)
 	int pos_after_tid;
 	int pos = 0;
 
+	buf[0] = '\0';
+
 	if (desc->flags & _DPRINTK_FLAGS_INCL_TID) {
 		if (in_interrupt())
 			pos += snprintf(buf + pos, remaining(pos), "<intr> ");
@@ -855,18 +857,18 @@ static char *__dynamic_emit_prefix(const struct _ddebug *desc, char *buf)
 	return buf;
 }
 
-static inline char *dynamic_emit_prefix(struct _ddebug *desc, char *buf)
+static inline const char *dynamic_emit_prefix(struct _ddebug *desc, char *buf)
 {
 	if (unlikely(desc->flags & _DPRINTK_FLAGS_INCL_ANY))
 		return __dynamic_emit_prefix(desc, buf);
-	return buf;
+	return "";
 }
 
 void __dynamic_pr_debug(struct _ddebug *descriptor, const char *fmt, ...)
 {
 	va_list args;
 	struct va_format vaf;
-	char buf[PREFIX_SIZE] = "";
+	char buf[PREFIX_SIZE];
 
 	BUG_ON(!descriptor);
 	BUG_ON(!fmt);
@@ -899,7 +901,7 @@ void __dynamic_dev_dbg(struct _ddebug *descriptor,
 	if (!dev) {
 		printk(KERN_DEBUG "(NULL device *): %pV", &vaf);
 	} else {
-		char buf[PREFIX_SIZE] = "";
+		char buf[PREFIX_SIZE];
 
 		dev_printk_emit(LOGLEVEL_DEBUG, dev, "%s%s %s: %pV",
 				dynamic_emit_prefix(descriptor, buf),
@@ -928,7 +930,7 @@ void __dynamic_netdev_dbg(struct _ddebug *descriptor,
 	vaf.va = &args;
 
 	if (dev && dev->dev.parent) {
-		char buf[PREFIX_SIZE] = "";
+		char buf[PREFIX_SIZE];
 
 		dev_printk_emit(LOGLEVEL_DEBUG, dev->dev.parent,
 				"%s%s %s %s%s: %pV",
@@ -964,7 +966,7 @@ void __dynamic_ibdev_dbg(struct _ddebug *descriptor,
 	vaf.va = &args;
 
 	if (ibdev && ibdev->dev.parent) {
-		char buf[PREFIX_SIZE] = "";
+		char buf[PREFIX_SIZE];
 
 		dev_printk_emit(LOGLEVEL_DEBUG, ibdev->dev.parent,
 				"%s%s %s %s: %pV",

-- 
2.56.1


