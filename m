Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064784;
	b=ZC0ukRfk8AkU112DMPthqenITvTT0+B2G4DjHxF+quKYtL3FMlXUGWh0lDQVic0Ke9Zf
	 Ocr+BxmzanhQz5Q7UjyPhLQ/f5zGtp/W9FC8PqKUvDt8arsRtaxK577SMi/Y5AAUF64uG
	 dXR46vPV4l4ZSikb6mIjRM9D/EtUm6EJMuldgvlRSeRqTC5dVupqdYkIWKyHIvIzCALfV
	 Q+O3HK/z6vU+gFv4DMev0Zcyj4pm8o//x7O8rf9B8xJQWV4jV+kkZaS6AAQ0PMVAhJqye
	 kJJEo4vNX83IgoY0eWNoAUUbsZyKJzE+wTfAKt30hrdmRD6dWNcTApw4H9Rh/mwnFhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064784;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UM82Nhec0xvu3lK0Ft7lA/rne2j/RHn9XovyyfybvVU=;
	b=lrBiu01UEYCruIB55a/DvJkUO0GKcH1JWngs6Cpq9gagBMZriFx0ZZsg2DFMW8ezlNcb
	 ZtkACx3e41FwJfHPZbK54iyF0tdmV611TwPWkbkETYdTegZStpC94DiS6QWmlb2bz887K
	 KnbKjnhqmOboe3fSWwILMgk/Q2AOdDJI/EhhzAg/z1FGKWfSjlsID4FTlzQ4iXolJNJCX
	 lZNIEO9p6NqAcs/cmesDNPqsBc0vYoL7ygHaqy4PlkwUkXJblFrT9JUnSA6Zi8vDfeuQQ
	 YldSfKluOYWEmXZpYuHKRWuaaGY+d67MAskiYy7xqwr7rTxn0lfNUayAPJRE0f6+mPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS6DWmii;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5CA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS6DWmii
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064784;
	b=0T7s2q0GhPN40noNjxguU2H+ZuIlTGjRJHqhkjbc6FmJRugFVF4a2T1t3T956mIwThzz
	 ckEnqHZ4Clv12HGtx5pNejxEK9tBaqzE5T2Bi4rwsDcH4ah7AvbNeR7I3BSUWkRHjkZvF
	 ugntt8GiqGH2xRBd3I0INS9foSOp1L1mgenNSoVGKnle5MCdQ6U0GiTFLZdLUBT4JjB3z
	 IBeZIQ8EF9bxtdCm42N/3hBsB1RVwy3t14S3F5OzwWWcYwJ5cj/yb8cJercFJ3UE9CZgH
	 1acGYDwGbMEsUXIl2E7Zb9uEYY3EHEGiey+hFPdbZ16k9xMB6sD7Leclfet83kw6R7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064784;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UM82Nhec0xvu3lK0Ft7lA/rne2j/RHn9XovyyfybvVU=;
	b=N0CvvVKsRbufm+hJuNdAPzWqlDHqb3azWo4Ch46lIzQ4vz6U5o6HtD8SMfbmFC2vBQ63
	 CF9rDZ/mJpKvMx4iYFKlUCTBBWqt4lkfEhBfjZbz/3UwuG/pZK+zt81A1qW5/KRxNRA2+
	 HLY0LoStBxfW2utAnVSw6sSmzVOE6sLxqxAOgmJ6r8MKk+kS/kqb44QleKPosWKguW4YR
	 JuWVIXSHxv6ueVDYvPfo7uCV7SwlLcqj52Q7haetFYQNdlICeqDNTDcQ0k0xG6YRrUgrB
	 WOtVvEGCbIsoYA6DcP9XKZaHDJkz1SYTM/dN5mtGQnZHdGGvY/BE5wlSO8D4pa3GkzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF7F41F000DB;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064784;
	bh=UM82Nhec0xvu3lK0Ft7lA/rne2j/RHn9XovyyfybvVU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bS6DWmiim/MVjmkUge7xeEXHUfR2r4sR5tHxNEkjDtaAvEtwLTdlaGJWIW8DVsoBT
	 TWNieeScwd2f2bDgiHSgnxOoKgwLIJ1xLvWm+WT3QroTOU7sJD+jKfRMEz6XqeENvV
	 itFSZk21VC0p+mk0SiOT6thwNoWFeOswKsFiPdPdwO9UHFC0m/n30RDKKuFH9XqbWR
	 L9RFj5JMjvQoJpcQBeoqjT5jf4v1zhMeAlE9Nw9OXuqwpwSHKSApW7e8TSIzLa/PID
	 ZJBHiWdYilEs04gK21f+9aCxOLuD4JrUTmsx4TmYiHQcCGBrtNPPh/1N9ivsClbQ1P
	 PWR6fEwa2dgoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A259571B6;
	Wed, 23 Dec 2026 22:26:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH 0/3] dyndbg: defensive RO-string cleanup and
 __dynamic_*_dbg() fast path
Date: Wed, 23 Dec 2026 15:26:11 -0700
Message-Id: <20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf52Qk2R4lWgROtVsKhQiEO8e9
 A7wKopklYJAFVkeLXqdCGQ7QjzWcxejCYHAPY+WeTApmRx74/w2Ou/sFH1ER7izbPr+0by09gG
 rVCjAWAAAAA==
X-Change-ID: 20261223-dd-rc0-47f647418c7c
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798064782; l=1395;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=7ha3qdJcNS/n2z9ReLSo5yqtbjF0EA7u155eAUVi3vg=;
 b=o7Tst9KE3LvpjFWQ0Co+Rl/b8JwAzHONhtoPrV4l7qFN9ogu9jQqTnb08soOPCa/Njf2Amk3O
 knA6/m+tZ+/ABLswHcWCicoQKNp7lh+7httoMM56UKAYYMLQAan2u3I
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

Three small follow-ups on top of akpm/mm-nonmm-unstable (following the
mod_ct fix and dynamic_debug_init() cleanup already queued there):

1. Pass a mutable stack buffer instead of the "+p" string literal to
   ddebug_exec_queries() in ddebug_dyndbg_param_cb().

2. Drop the unconditional 128-byte stack zero-initialization of the
   prefix buffer in __dynamic_*_dbg(); return "" from
   dynamic_emit_prefix() when no prefix flags are enabled and
   NUL-terminate buf[0] inside __dynamic_emit_prefix().

3. In __dynamic_pr_debug(), call vprintk_emit(0, LOGLEVEL_DEBUG, NULL,
   fmt, args) directly when no prefix flags are set, moving the prefix
   buffer and %pV printk() path into a static noinline
   __dynamic_pr_debug_prefix() helper so the 128-byte buffer stays off
   the fast-path stack frame.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Jim Cromie (3):
      dyndbg: avoid passing RO string literal to ddebug_exec_queries()
      dyndbg: avoid 128-byte stack zero-init on every __dynamic_*_dbg()
      dyndbg: bypass %pV and prefix buffer in __dynamic_pr_debug() fast path

 lib/dynamic_debug.c | 40 +++++++++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 13 deletions(-)
---
base-commit: 0c0ff7e1ce2158e0c6597c22f964b62483d2ca0c
change-id: 20261223-dd-rc0-47f647418c7c

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


