Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143457;
	b=XyBnsfVJ7s6IQX1yTSrlPs9j+lXcshtIMKWhchLYSIbk9qdlSq3ts+/8I8HccwYglwYx
	 YMBdQeyACSAbYbRkw4BOwzg2k6pU6YVOH7QBtgb3pHGFney+5yu/JaGrJWKbYPE0da6kQ
	 25hVv74qtYFllmWwpNCUQFRZsfrxDvewrlj4JRpdf1DwVnoKRQ7cQl11dULUQfP2jJ392
	 zDlQvrFGAx8dNYSTpfveJWYgwqTYm1ZVzGMeYydyIgdfEBNcTMcSjkHc5QFTCN5vB/BFo
	 iYv2G8YGq8DzYp0D0M5TwKV9va+PFE2T1n3DHe5JH2nXgHdU8OPWzm/aP66+KiGfHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
	b=S0qYY1pn7ax4AXYdAdeCn0RtIUbPJ7JUAHVVlfL8Tdk++guaO/WoMn5St5jGexYSUonB
	 aIaoOkdGRRi0NgjFuQSWKysTbT5BQbds9ryH4IQYrINJy6DA3C4SSbL/OQscJm5dPvovD
	 mcGPoGeMS3S25/EvMNoB9CbcxFAaSwOZ+jl5ri8aoNrtjxSvoOqRjLXxTDgG6tFHt/dRw
	 uoqNy5jneF/xWx0PWU4IJHYDbpAt175tXZ9Qj5RpKhSG00oExkZug/QuY4xcmbHIvKyiU
	 YQZHFzR61wR7Yvye/3y+wnZeKWuFlHwLPe+a+8bqi4N3lssnCiitLpTRXU+QSCxETjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iqieGOzE;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F09606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iqieGOzE
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b067cc4bdso76416585a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797143455; x=1797748255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
        b=iqieGOzETXpWIIyedxVNYMuJs40p90l0DR/H3EYLzH9yu0T8D3o0Cp0OSTwTl47Yqc
         viW/ZojpYmdb26Pn2wuvOenitfSS6TSfXIAsIwxTTbrzP9sG+PcBgPyXo5NnPfdmwov4
         8vy+UhvqrREe6LeV1pCN68K0700/6irf4O+4tmBqeztr5pIK8NcQ47NSgJQs4RkKbxpf
         zdf42c8WjKElJh6qCAXvQPgd3ihZL4nQ3x5GQXCT34q5MVrTXZ96hHLJ5JsBHeKiM6bM
         9RWaDNhV4FCq3H0AY5nJ3ZRGOsbs7jZl/mnv5blQ6lb4sVCAdIK0KJ6TsRUyR0YRi5pV
         W8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143455; x=1797748255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
        b=JdgXaGHya2bcvoiQTMbahX1/O1HhCyque2Dluqv4gPw2X8zG4Z5mB851y9/2v9z+6Y
         W0OdCEZr0VWss/tEEYhmEcBbd9PfSr50fUVh4mM1oXsXQZV1JO+D8Ej93hkO5tVfPmTU
         FymKJ/rsWKICsKtr/PuRLprPHQqqj6JgfS+qQlSXjVSP43PAgaRJYVA8lbAqBAB+ffmz
         Z2BhBf/j/2Q0fBg46+WcqaeXF4upWGSej59jszaRD1t1K/PrceOzq3uDz6HobggB0/cU
         1HvBSLzxgfqwv5uD5AMa5LxEPVgKY3CCTNX1BXI+8uZF6DG4EWOzqhBUK05cHs8Hy5gF
         Wb8A==
X-Forwarded-Encrypted: i=1; AL+hErHQfDXHN9IUpZf+K3/115E5YRyDw6Jy649+ps/XcrzQR8ve5V5qArHuX6JJfgDGkuqvi2ydddCXXfOJgS8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/051R4IoDQcGPNfbbi+Z3NNOk51d4B8Z5A1lAQ/+cTwg+uwVmh
	TMiwSyeuU7Ag09ch7V0XguW2wxlrSvJBYFz7O5wWJwgshDdD7Sp0MkFNV6b6Dhfv06I=
X-Gm-Gg: AZFdTZfqe+KQGXfp2XcMJ17WyfXkkyOoxmYgcsx4rT7C44mJk/A977/vORR4Hnj18sL
	aSh146HnZGCvaL2hMyvh3S+vy1zEQPia+oVz5IrKIuD5vGm7R1ZN0Aei/4V4S+B5S2ELW+91SA7
	jcEiU/nGg4ml/RkZI1dgeOleuqT/ALg0+B/i/UCKp4JALokeh1Vp1xW4ulm0/KDBhqzstotB8TR
	3c/nMJuRm4SNGDLjtEZIyYaWpy7Sv2wZJZ9jGpiLXIhWRuoK0WmUOVd0uNQxGWQikURESgPmIQ1
	x8l9orugMs+g/uxyGDs0XioUJo80QQ6E9RJBzG+l3sbvqbE5tMS0/HWCX/m/pmsRfHUeioTavjB
	lj4H1RaNLxabsbX9G2HL1/Z3LFntQkM9wO7tt7EkmvDKMx5rVaNEmnBPast+iP3hozbtIjtlcB9
	pXNXZJpDbmHMyTOQf4f9vI2/gecUUInycNMpDrmpbvjUFkwv1PrJztNAKegXqrYT5sLvdfUI1nw
	qKC6RrQUkzvwfna1XycW/qVAZyUjuBQyZORKaN6/B335IYTBj4oyreZL+bZKJRA9VJHzqSOc/Zs
	MC2PKUQoB5nO9//6+PW8/q0Fpma4NJYfjHLuB/h/F6lxIS2yPYWtqYGjJxuvz8uGKUwVFXunz2d
	mB7lcMdSXjflkfsLzyqDDub8=
X-Received: by 2002:a05:620a:25cd:b0:949:5e26:e92c with SMTP id af79cd13be357-94afdf4e24dmr625730085a.72.1797143455410;
        Sat, 12 Dec 2026 22:30:55 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323233sm83081485a.21.2026.12.12.22.30.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:30:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Date: Sun, 13 Dec 2026 01:30:53 -0500
Message-ID: <20261213063053.29611-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

posix_state_to_acl() returns NULL as the default ACL when a directory's
NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips the default ACL
in this case, leaving the old default ACL on the directory. Return an
empty default ACL instead, which nfsd_setattr() already treats as a
request to remove the default ACL. From reading the code, this also
affects CREATE with an ACL, although that case wasn't tested.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c0cbe70742f4 ("NFSD: add posix ACLs to struct nfsd_attrs")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: nfs4_setfacl
over NFSv4.2 left the old default ACL before the fix, not after.

A reproducer is available on request.

 fs/nfsd/nfs4acl.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/nfsd/nfs4acl.c b/fs/nfsd/nfs4acl.c
index 94f6ad381ebe..548ada12bd80 100644
--- a/fs/nfsd/nfs4acl.c
+++ b/fs/nfsd/nfs4acl.c
@@ -503,12 +503,15 @@ posix_state_to_acl(struct posix_acl_state *state, unsigned int flags)
 	int i;
 
 	/*
-	 * ACLs with no ACEs are treated differently in the inheritable
-	 * and effective cases: when there are no inheritable ACEs,
-	 * calls ->set_acl with a NULL ACL structure.
+	 * An empty default ACL removes a directory's existing default ACL.
+	 * A regular file has no default ACL to remove.
 	 */
-	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT))
-		return NULL;
+	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT)) {
+		if (!(flags & NFS4_ACL_DIR))
+			return NULL;
+		pacl = posix_acl_alloc(0, GFP_KERNEL);
+		return pacl ? pacl : ERR_PTR(-ENOMEM);
+	}
 
 	/*
 	 * When there are no effective ACEs, the following will end
-- 
2.53.0

