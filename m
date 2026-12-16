Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434343;
	b=muZZqx4LTFfDuaGUyqUJNFpmeml294eWCIfF8zc2xlH6hmeJg4WU3Z8YGV9lcHnsPs3n
	 sXtS9tocDI3KJuqsP+HqdMtbL1zfM/GHDtrxybegDbS5UoUDMXC9IDe8Aj8hsIdvyezPy
	 0h4079RtV06thxXmAnFtgU8vuM445FqtSVRkArnm6GM8Wv41nsgJq/STlNH8YsD6nh3fC
	 MG+zROuPa3lq+p0oz+ex6R8Qs1At0NiF3AAKakRjGa+3I/BGCcBlbi393GiaaAaeSXUzx
	 CmxnisIg0hKwmNBi8AvIni6vSJndRA6B2zlf/mKftBfqxH++CkYdRXQNOn+uPsqNGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
	b=RQ42BAcRpwb7Bg8qvYmjbEY+PPCFupVdir+J8JCVTlm9vf8QvmC3KMRyvbBPEaX5iYDx
	 xqiF8B7i5S9TkcApWEKjl88OACCKUxCD2vWCQBC1uI3//vIWdYiRBia43qYJiZCsSxMfn
	 9WjvM+hVk0yTcatBhAQ6uX7l8gGj+G+xnJP63pQLqGzgWLWlzF73SYNcETcO8xnTCHQbd
	 yQ2qzZbEtCeBLAiQ4Aq3HnScZ284fZgVDXRDi4PpOFqqhjdcCuiaDiWoCTALoIxYuOZPC
	 tvsRQ7IW4vGo6oK/PAbkHXcqSk3yeTEgerZ9RYt6GrMdVK81hxCkfxaTYrjrd2Kf2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C8eITkJD;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671EC606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C8eITkJD
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7badcc59so186420185a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434342; x=1798039142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
        b=C8eITkJDj0nwthNJLNDhMvQJlIfAE0waWs2eVZiRWKhNYKORwduI24wz26dbVgiURE
         B4uJfPV3uLsZIJT3bv/DkD2NpqeDKcI2+8UZ8HhISSX2/elqhG8HUgH0KWNoypJiMdNr
         0j9iyumh1ZSfa5Z1Q1kSchBcRTNs8B/tFpcvP1Nhd/NKVecdBSHYorUr8GD1ozD8oq1q
         NdZvqPxCdOooZ6V+65Lz2aTIkhfVx6wfmULK1AOhHXSy/19VMKoQBhi8AgZHOtzdJqOj
         Ic1GH+PMqHN0xAjxJEX5AdZ/e7ycK/goaUW1SydhKra2zDTR4Wt+iTHnHfwmnfxJJCqQ
         U/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434342; x=1798039142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
        b=ISgoJ5+xlVPLvyf9atZbi4p5fH9+DZ36oS+WTt381WdxjbXuqi5FF4G6eBD2ns/fAg
         V0y7V18N5o5quIXjIM7xF1oCQjZz1shsRE0fiJPdrnfmlTD5n375m2Il0VTNeE8JDK7L
         B93VdC99Oit9uJxTIzDCf/ntxLwwXFtmnqULJi2x2O42Pm5LLVMHC/+LXyY8z9XvFB4f
         5LfhSWvAC+83Yu3f0xw3+HOcgK2IKOLHZeheW/MFf9saOABA+qRuseENtIJonK98SUOR
         5VjZomodgOeQeMOMa/PJNXnV1/c8YwdfD/NTL9qCFU0Bme/9t8SBklZa8R1uOnkXCuQr
         Aquw==
X-Forwarded-Encrypted: i=1; AL+hErEzf0k+wJ64PhxxK7tXO6zWj+ZbdymCjxzodAVAVcndeayr7WwJEzJ7L3CPLV0oeZxQu9vzqkkKeumryK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGGLw8YWcVxOQGcZZM4WuBBlzncqB1tEUQx6ZGIeb5Ja52Rf5
	4Cpttm2MyUPeLyw8+OHXHoZDsoRSIlxGafa+8ZfJS92SVvCv5dEbqYbIxx5lk1E2zLI5nOYn5/4
	l+vuFrwo=
X-Gm-Gg: AZFdTZfJY+xup1NQkO6s8CDQ3AOdzWOZBAojcHn70NUTbhW+OZrfcQvlILHiJQZjcUT
	HGyBg6VVq6uoYS62rzivhEoOKw+eZF+H1yy3ebcnTO2KZ6lc64F1MZs9mYuY2Ti/6ZCEjkY4OO8
	q0MtFrb/B/Rv3RV0SVNnphmE6BN4w0r5RavfvCUCldIOhfBA1RzZ8HTPN9KiM7QDldmW8s4cJa1
	vKbL8qvZ+bQJcTjbMHhV7uzlqK9xARG4TER+3hJivyfNkcf6wCDlsro5krerrQ1NbsmhL9chgcR
	KoiGBB5d7g+IovQc3cVRiSSipSzsRhI+V8ikK9lBARlYkKvYRszzLNxwysyHgNnuQyQOw/55nHj
	AeSkiEnIRbo4v70UN05iFO0t4ikSSoLD5OQLpVQiUl+gY7pUL59J8GtWDBZuYR0orpBpyCI0npE
	fDRJLhWwla4eyJW30Sb4KGn/CjsI/Kj5+qyqtijV6uuvw/LEoXD4y5FaSYQa1EkXplIjfPepZOA
	jyGJ6awchID9pJvcdfJE2y68L+5+WB+2zow9MFNTQIjMidL/9YQumqHjsujX+geIGwXCLCt4CAV
	jiKJw3moHOQDHXpePIfGDnd661bXF+x01o+CR/N7YEIs88G4iU45tr1uzeOeK6iJxaZ8Ful2aGt
	qvCocgJDuRUn3a4E02wWFWh8=
X-Received: by 2002:a05:620a:a802:b0:94d:1827:bf88 with SMTP id af79cd13be357-94d48d721d9mr417256285a.36.1797434342351;
        Wed, 16 Dec 2026 07:19:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm198548885a.18.2026.12.16.07.19.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Advance flush_time and purge the file cache on netlink flush
Date: Wed, 16 Dec 2026 10:19:01 -0500
Message-ID: <20261216151901.83988-1-bugs@stellman-greene.com>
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

nfsd_nl_cache_flush_doit() purges the export caches with cache_purge()
but doesn't advance their flush_time, which nfsd4_encode_fattr4_change()
reads for a V4ROOT export. An expkey flush also leaves the nfsd file
cache populated. Advance flush_time for each selected cache as
write_flush() does, and call nfsd_file_cache_purge() on an expkey flush.
This makes a netlink flush do what a write to the procfs flush file
does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 70b7e3526c53 ("nfsd: add NFSD_CMD_CACHE_FLUSH netlink command")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 (arm64 QEMU, KASAN): a mask 3 netlink
flush advanced both clocks and emptied the file cache only with the fix.

A reproducer is available on request.

 fs/nfsd/nfsctl.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8..e2077966152a 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2508,6 +2508,18 @@ int nfsd_nl_pool_mode_get_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static void nfsd_flush_cache(struct cache_detail *cd)
+{
+	time64_t now = seconds_since_boot();
+
+	if (cd->flush_time >= now)
+		cd->flush_time++;
+	else
+		cd->flush_time = now;
+	cd->nextcheck = now;
+	cache_purge(cd);
+}
+
 /**
  * nfsd_nl_cache_flush_doit - flush nfsd caches via netlink
  * @skb: reply buffer
@@ -2532,11 +2544,13 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 
 	if ((mask & NFSD_CACHE_TYPE_SVC_EXPORT) &&
 	    nn->svc_export_cache)
-		cache_purge(nn->svc_export_cache);
+		nfsd_flush_cache(nn->svc_export_cache);
 
 	if ((mask & NFSD_CACHE_TYPE_EXPKEY) &&
-	    nn->svc_expkey_cache)
-		cache_purge(nn->svc_expkey_cache);
+	    nn->svc_expkey_cache) {
+		nfsd_flush_cache(nn->svc_expkey_cache);
+		nfsd_file_cache_purge(net);
+	}
 
 	mutex_unlock(&nn->nfsd_mutex);
 
-- 
2.53.0

