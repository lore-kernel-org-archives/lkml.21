Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434341;
	b=YY9SZry+qy0aZa9OvIOTse4DoNp6AJeUJb6HITcXwWWCc8O193DQxD2jjqYm3aQFEfBO
	 y1l2b6BVYw3BFyj15GfIwlm1J1uYBKCvwowYE88gNbyUftJtq0SKtNUfHwZihv2E+ssfZ
	 KCGpNrju4U9qIbVDbpusv1pKlEFo16jb+ALlGSNUKwDWK86z62rs7LTdIMDTYfJ87lHpN
	 rAy8tr/nX1cSkpfSfVExokQDHKyT9/NtLZRjOP+WbFVISWFmo/nPRExSjfix4ctCJLb+r
	 +hFnrDXPcNY5LLNycDCEVHGORuVjYGHmHO3vZn1AW+KOJKMtKEIxaPpjuVr1gcmzoFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
	b=tOruOM0f0XWUpAnTjMJbYdbOdCBQyW+6NWUmx4m+T4VgcMvs6RyYR0qmwArFobeKJ+tH
	 NtMaY5y8uMDkefc6qCcZBL02tR6L+YmtHRlH03Rz1aZRjdHj0vSOXsz+S/IKMem+f5xsX
	 VDK8UU8q8oCx37Sb1W1cDG7gJz+BcvPzDPDyNawJT1XOB1GOHvXGQu2Q8a79MmBvgP1bI
	 s1SkrXUNU1oKp+tkuDyMZX9KhAY6dtPO3kB84yhChPefnc/AwFEapNVixcAnEks1Bi17m
	 5JUHVHV+Jw4HRGnV+1xyuP6dhIDrQyqGIrR4mc21L6W21V/uTsW8fWEpYkdeDwhoQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MdoL8Rrp;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B89F606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B89F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MdoL8Rrp
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5365d725440so15203371cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434340; x=1798039140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
        b=MdoL8RrpByV6wkxFvNTD9h23khj3NASkTuNmb9k32AQug2xtipcp5CcOv7eutXPPYU
         GuWhx66jiKcncCPtDVQCe1HGP7jhGVrNdnSVP329z3B0kw+wOWFqk+X3K2y6Zdv/9Kfj
         b7rv/WU4yjdmnyfL0i6+CXjEeYxuFD/6b4ULViLNdqQXYy4EARFfA9kzacBJiuP+ATuj
         QXdQEcxch0mOb1iwMU93uVieBk9XXb9sq3sl+iY+VG33tzbKVPg4YoWcl/O3tSYBmrrW
         /GUnl/LaEqUcjML+q3UJtan0EksOsig7RhnSLO8jizNO+R2v4dnQebAA8pAW9w4hTzcQ
         N7ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434340; x=1798039140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
        b=IhrfExkMeirPS2tXGOV3TCPY4qBko5i1pQI9Mvl27KshZVfV/szC7rzQiqUt7EPehW
         rMP+3/MC6JQY0hJ209eCf0QjQgjcG+NXZ+mnUbHOSudN/5wzrqKKT80rud04qo/VV6FT
         DxfPVdXmRcUiWUoPrj2ceFvAdt5GvFWj3m1ydd5KSy0hsrpwbHbu3x6UIi5l6cj0IA04
         jQtK4jFh1Xh7fueBj1LoxYVm89XziGoJoLPBeWCH1KkLsPyDCJwlhyza/N/Vsv+1f51o
         4SVz8ypkLmByh1duwNc+HBxk7OIV7S6n7Tg0++bJWDexBt+yUr415pU4leJnyJmWKrUh
         LfMw==
X-Forwarded-Encrypted: i=1; AL+hErH5tCukwcM7KIAQIIV8XnZputecVywQpLX8n0hT36eIO5MbbgMzITliOaiv6rKhaRWYWGcWATFDP7tKr/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpr/ha+J0LIg9uQX37Kdo5sXxdBQdVAs57oZih1Mfc61N+sbvu
	dy8Ok3LsAqjYPO8J5+ANHIxh513FSOnphRPCy2QNC9cAcWiA3YpplAeVdElItpyzAEw=
X-Gm-Gg: AZFdTZdNZ9i4CuumRthnxDjSLopqwkgVtQElwDfT6Jt/r8JxCQY+opiA5EC9Ht68YSH
	S+/hjhf8Z/WSIEI+w/q1ASxNJhuqcxWnNcp5M7EHkE9lDoOQvfzTSqz3QnEOO/TxqfuWjqFcziz
	zgt6wBNTaK0+p5rej2OpAdOHTUSz2hF4KTA4nOD0zevlnti7gB44f+KL0tTUJwdGpaHNGPEhExz
	74ValNZR3EqOldBwSOzxCIBX202jsJB+Rzi9LOrasL42QGZS3Z7Vd8Kp5qSOBd1zY0QcmaQ6NZ7
	+KbSzN29Shk0L6Y4U/3vwJoxrYZaBXVJhiYRDsrnJe1hwTVg2RUYtAPq9d0PrRfA/2qsJCaux7F
	aT8dwPoJsv0yXdOX6Ra+OKE/znbthP33M2ztDDVxl3KUUbRo/uST7JMJW4Kt/1KMfHB+rd0KtDu
	kZInpSmy1rg9Aag8itJv3Zio1AuM36ZOq7b4kwGQFB7iHZm9Y38hruGZyG79Lv6UeVGCpfWuc2z
	w2H6AAnA4/eNXqt/wGl5lXhUr7Dl38p7owTDAN9vEkxMsgfxFJ1pa5/fYSykuUlrq7i3JaB6e4L
	dlxB4Irj8F7r+7FRrBwTLZ477PaqvIFL1mAa9B0FFPmIQAChBQnvR+q633yDDIxnbK1tJN5x8aL
	/3KjTDvTOBxeTUGbEWtAudQ==
X-Received: by 2002:a05:622a:34c:b0:560:4613:e730 with SMTP id d75a77b69052e-56046141d76mr16892161cf.17.1797434340098;
        Wed, 16 Dec 2026 07:19:00 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086eefsm21427221cf.9.2026.12.16.07.18.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:59 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Scott Mayhew <smayhew@redhat.com>
Subject: [PATCH] NFSD: Keep the server scope when changing the thread count
Date: Wed, 16 Dec 2026 10:18:58 -0500
Message-ID: <20261216151858.83967-1-bugs@stellman-greene.com>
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

nfsd_svc() copies the caller's UTS nodename into nn->nfsd_name on every
call. A write to /proc/fs/nfsd/threads from a different UTS namespace
than the one that started the server replaces its scope when it resizes
the server, and EXCHANGE_ID then returns the writer's host name as
server_scope and so_major_id. Copy the name only when a scope is passed
or no threads are running, so a thread-count change on a running server
keeps its scope.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 7627d7dc79a8 ("nfsd: set the server_scope during service startup")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: a resize from
another UTS namespace changed the scope to its host name before the fix.

A reproducer is available on request.

 fs/nfsd/nfssvc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index d945944c1514..156e1ac59729 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -843,8 +843,9 @@ nfsd_svc(int n, int *nthreads, struct net *net, const struct cred *cred, const c
 
 	dprintk("nfsd: creating service\n");
 
-	strscpy(nn->nfsd_name, scope ? scope : utsname()->nodename,
-		sizeof(nn->nfsd_name));
+	if (scope || !nn->nfsd_serv || !nn->nfsd_serv->sv_nrthreads)
+		strscpy(nn->nfsd_name, scope ? scope : utsname()->nodename,
+			sizeof(nn->nfsd_name));
 
 	error = nfsd_create_serv(net, false);
 	if (error)
-- 
2.53.0

