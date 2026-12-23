Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064785;
	b=UcrpTVkAykjhtoXs2pq3YrrDM4dN4eGxrWXNknkgJBgYL70hyIpk1tYsiWUApG+7urW9
	 wg7Gh1ftovzR5U3RK7cJqSFdcEsqeKAfFobqCz74eQkRS1yZYi+7zuBN3WGAG+Z/SV/fD
	 HcxPJv+ZsrQ+eDsf3j5vyv+TEEFfqVISD15Ej9rZbOuabHu3teC8O2cbevHLjeRykGlPl
	 /R6kT6WO4UfsuSZy4jfQCHYPuWIVw/ZA+xpfX/Fb2kiNX5a02paOPB5uzk7y7/ZQExOZI
	 xFgbgNTS7orKU4Gw7FN+lqJXn2HL+OUrAGRf4ge/QrR0HXUehxb1g/+lRI2HYYS7e8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NayZqyXAdRzsxLxL4iozMswMQ4DtNqnqEZNlcn6WnhM=;
	b=u92mW//vQixNYg6mg3i85sFeAV09nwLJYKNMJQqOke9jRQ0GwiaoWupyQwpjoon77h+6
	 eujIiouWK6UivqlwsqQV2gmxFq9JorzJIPs872sWpeN9ggCWrwcQ57O1XetumZCyEivex
	 tI6xuG6qG2x1bK1V1CGX4V0BA2tpxQmo7RS48u9uJSXpKKlNC/RWRCCA/TSePOz6jsKfw
	 L0bR0aAuW23oJSTmVSaQ1PVGZc/VoLvn1g2v8Gd2/F7GE41VvttyNe99+a8IpY7W5CpPw
	 b6OwytL8L58YYc+qq33fayK7lygc2/iJDkazEF5QB3E2UpeWh3eV+I4aRS+xQzAg5qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKo6a++y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C5606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKo6a++y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064784;
	b=HzY2z/u785FPKrbbzEBrff6Xnu5uCS+GuQJDWJFU/4elBURBHwKtg3dmEH8jaq+yG5UQ
	 hg3aQ0/geTQ+dIxqt4qvWcHyDO6xjHMfcCKnayKKh+oHoQHE0Eeb/6YC1HIyRm9KQ3GQp
	 7SwR4ewUVgbJ3xj1zIhjf1xU+Bw9nqc6LJR+DVvwOXTbPqPqrbSiRY6sBp0Tpm9ZQy72Y
	 p1LjO6518RZlby54+llanc6VlAnEFqltm5l0qmlljlegL35YBxNhL75hlciJXY1O/jy9M
	 hKDRsTT7R2BtDM+Q7gzJLw0pafZFRxfb0xSQ9fcfAJiUeb22mAdauEOoA0CtkilGu4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NayZqyXAdRzsxLxL4iozMswMQ4DtNqnqEZNlcn6WnhM=;
	b=tT8puIeSFmVxqgkp26PR5773HhFO5G6Lbwk0aXEGq83ky/d1AbrQ2U8IRRpQHrgymMnF
	 M6NPRsxXj/oOVgunzKYWBrEGVHob/31TLJiM7VQ6c+GiolTc/uUtcfEeW1WWEukPk0Xpl
	 QDHC6hSibCVwZ7s0TYg1y6BvTm770uRUAeOnlTibBe1NDf1cmaGV02oWLmgddTrlvniOq
	 nLwAtjJ/4l1ItSRzKnqSqj/4XVIioVLuhEa114pF/Bj931iHO3nJpbCdJKfQQAfl/jaih
	 uw8DPdOks9mqKdjUtPt7RSWgLF7vxU2RHV3OcDfwWpm2F3LFMrP+IiXAbBZwbsdO5xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3DC31F000DC;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064784;
	bh=NayZqyXAdRzsxLxL4iozMswMQ4DtNqnqEZNlcn6WnhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TKo6a++yS+xzGhSHvETzLg3ZtVMkSxl1K5jN2y4WIjaLm5IlbSv6UpNYe1Pcoakmd
	 Un9SKGV1IEw6ZSjycLjbdnxDj2DX/pdhnZI4jDnxd1eOFYD/xrJCy2zyDpp8csioM6
	 2Ujs3wyQ5vsds86PNxICROYC8PoyH22kKZXeif9v15j7jVV2n/nIVcGVB0JAUsgyZ2
	 vsGFmJnWnLPXoEEc8GSwzX3L1iM8oUMAwjeih4nUBDMYIOJKZxYMMM8FMKewUB01+j
	 +Fg2kRMSsOthQWyGrJWwcvjEHzYkxGlZ0KDibJPesEmS3YlxeW+LrWXXtlYtmnMivH
	 PeOz/jkpmjLNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CE09571C2;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:26:12 -0700
Subject: [PATCH 1/3] dyndbg: avoid passing RO string literal to
 ddebug_exec_queries()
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
Message-Id: <20261223-dd-rc0-v1-1-0d4179c6a38b@gmail.com>
References: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
In-Reply-To: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798064782; l=1415;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=MxW6+SXppd3a2ZGJg2CbXflUMiJ5myQQJMeeR4UVy8M=;
 b=Ug04QP0jHHZjjYQ+QEZuYW7bB/Y/goDIGtJkKVuNpkPFkaAzk3fKvGM2WLt9i0nqagWyMrMWl
 EvKHkLu9evrAjqSssXtkRZGL3qRCirHyI6NT9CjkP4DvxyyLofzjYGP
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

ddebug_dyndbg_param_cb() passes the RO string literal "+p" to
ddebug_exec_queries(), which takes a mutable char * and NUL-terminates
query delimiters and tokens in place.  While "+p" happens not to be
written today because it contains no ';'/'\n' or key=val tokens, passing
a string literal to a mutating parser API is fragile.

Pass a local mutable char dflt_flags[] = "+p" instead.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 49334d1aa4b3..d0c31a05b0b6 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -1272,8 +1272,9 @@ static int ddebug_add_module(struct _ddebug_info *di, const char *modname)
 
 /* helper for ddebug_dyndbg_(boot|module)_param_cb */
 static int ddebug_dyndbg_param_cb(char *param, char *val,
-				const char *modname, int on_err)
+				  const char *modname, int on_err)
 {
+	char dflt_flags[] = "+p";
 	char *sep;
 
 	sep = strchr(param, '.');
@@ -1286,7 +1287,7 @@ static int ddebug_dyndbg_param_cb(char *param, char *val,
 	if (strcmp(param, "dyndbg"))
 		return on_err; /* determined by caller */
 
-	ddebug_exec_queries((val ? val : "+p"), modname);
+	ddebug_exec_queries((val ? val : dflt_flags), modname);
 
 	return 0; /* query failure shouldn't stop module load */
 }

-- 
2.56.1


