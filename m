Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916496;
	b=MR0TCzQSJksaqupeHUMEFCBtetwNZR4ty7dmVfgoZeKRFSVP8M3YdvzjGhZtMaK/UU49
	 Z8E1iogEHvDBVHT4eKUb9+8ThAKJnpq2HhJHYI3sNF9RgeMlecP3DH2Jj9tX0X2zAB/5i
	 4ohWFLUWW1VfY/y5jS2eTYh0m8xSSuOb/Kol1EfweO/dlXsz+XsMzG4RQGK2u7pbIm98d
	 ae/zpWxdOWtNSYim8FF9QLJhQyk+x4vgmdtkwpjTTzcoGcy9UBBqgDHER4quQOqoyUEhJ
	 oUt12tTZHabeGF1fBU8Bn82mea59V5NH4jjzDcUzpU7UJAnnl0lFcfspM6iv3pxdQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
	b=omK2thqxMgWd8a+/ZrEgO+Se1JITMbKqfuqZzSajbm0RQeKP8iG+CQrpkuF3PVRTggHK
	 0QHOqr0Hj65rzVWMm5iOnN21lWSEs3rkT/AHxCRmkEVME9ECt1b1Fdr/D+zYIaheQZTCF
	 iEv7Ngjcygzu6D1Gzi90VnG+yIZiOISGrB81ns7O2vXBZq/LE18vsRMtSpWhvS5hjYuNd
	 Vh5u3Zi09hFeFdnOFfMtGVmRrTv1g3bgeX77S/VmMBJ9UKZCvqrTHzBgc5und6HfI+l9r
	 JXeN8PqLAnHR3bij557s5HLz1+i6KPXo6EKq2msSNAAnVpK5yRb7/p59qyo+XveOMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kY/jo6I6";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917E1606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kY/jo6I6
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5361e313e63so128879601cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916494; x=1796521294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
        b=kY/jo6I6f9pw0FpR3A37VBUoa5xVH2Q7KW6GF7U3qJU2pB2h/aN65cB3NLi/VbQGSs
         PLAjxH4Pjoql22VlFHE/cWXUPuImNc30LRCI4aeKlCgDK8FHqj7/0kQNBsJhQLo0/o4U
         SnFT0bHOebSeaEWBX2yVMt1pvTAFmL+w2rL5mHYmv1rnUg+L6SHg8vvS04RmLucpUP9x
         EKaKmvm6LfZBaL+3Sr6bakYPtXSmrjHJ0nMc8DDXgkgjGajSzBw4FpW/tZEpryxn47ID
         OHon1EUcPiHMKA1FzAlc2oTbYPgdawprpMIkeSPkN6fgDS3BWviTF6yGCOgxSpbIlhkC
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916494; x=1796521294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
        b=K4HqQ1DINVtVAJoUHO0ZtFjIczOHOKDOxAmnmo5FwDosq3qbUuw11n/evcq+MJnUmn
         izSXNYhPxws2qjBGeDzKuoclWTOWUBwHsp9fdYugK4q80HyEtRgGK1u68xafKkhOzp/F
         VvI5VGW4mTfYNphtlvGAVgGQ7QA747DyjvBv8OJJ0cLHrKI8aSl184jh8gMnlV5i37U3
         zkBe71Wb2vVsZe2NPlLpoeuuooiuS6DLNW79Z3I+8FWILYfnEhFNwGcTJp94TJtXjvvc
         DXizDo/ZB4s/JEaJdEw0Ud5IcnekmYtRS5yLg6WNRJJq3LAmY0oLekZqsHZ05NdltasI
         4Idg==
X-Forwarded-Encrypted: i=1; AL+hErEeac2CFUZWvGh7pMvrknVYnnt6W+4vUISMDf+2I1EKZUTwCdnH5VMxdHRio9rEm/VeXADTvXwOHXccU80=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IINBZW5Gq0+8agcP1TJx4ho08zE2WHLskCsdN+1mQDhBfkTnS
	3Wz2f74X8LsIshetXRvDSIB0tXNBzA3mQOqYrn9vsi3XxKd7Qbox3WjxR+wWjBSsmsV37Q==
X-Gm-Gg: AZFdTZc149ZMhhMda5gXj8LcGR1VHzlTDdeQAbFAqGXzXzBtw+TDGMBfn8eXJ3G5rEo
	1a4EiJLOJoKH5Msm0SSDL7db/WabnxoJbjezVub2h3yFvDGTBDaGg+wCojhiHQevQiP4j9tYU9b
	g3JNqYCyYvzqPWlNMGsfURldvsP0bTsqi88Tl2A6RrgjPBsznd7RgN6Vqx9BAW5iMdpqpr7UOCZ
	uCo2obu36F7Wv1QLNohNrP8lH5E7INRPJJ7dv4ZlE5hdeIPIXHQJQn+rsb8zT1Jyrd8QYleCRx5
	P+9qG0Zy1bi8eD3HLQe21jPpc0HIxqDJaGB1Q+36k58Dsgv+K/MPEukjTsu8OZOXF93Es/DWjKd
	bbEtpi2uuogZFHsprEj9gtdJmshhSKruL6Ht22WI8hMHB5a0U4QZ7Iyi4SZmrY6wIt3bwUJpgLn
	P49hV/uTksDF3Po7TjarAce7G3rK2Wqj4CjJ69gxVbZ+UpUfYOmBNaG2eztiRFjg0hqQrgERoCi
	IKkyYrRrCGyQP8BkU3G5a9ZdDsugtkYtmM0Xe6afr0e4Zo2qO7ddGyR+UvuIiNFM3+NAF13ZPL3
	74LbC/yImVAEqrLLs8ZmE/0hkpBWM4ZzoyHOr7ogR7IzrL0OUCbaDcbnIQP8/YF32upX7hKMTTg
	/e0Y7
X-Received: by 2002:a05:620a:450e:b0:949:73f3:840 with SMTP id af79cd13be357-949ba965baamr5791244485a.27.1795916494602;
        Sat, 28 Nov 2026 17:41:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm255951876d6.23.2026.11.28.17.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cgroup: fix the css parameter names in the descendant iterator docs
Date: Sun, 29 Nov 2026 04:41:32 +0300
Message-ID: <20261129014132.57404-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

css_for_each_descendant_pre() and css_for_each_descendant_post() take
the css to walk as their second parameter, named css, but their
kernel-doc tags and prose call it root. Rename it to css throughout;
kernel-doc flags the tags as excess parameters otherwise.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/cgroup.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..f3c65991acac 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -235,9 +235,9 @@ void css_task_iter_end(struct css_task_iter *it);
 /**
  * css_for_each_descendant_pre - pre-order walk of a css's descendants
  * @pos: the css * to use as the loop cursor
- * @root: css whose descendants to walk
+ * @css: css whose descendants to walk
  *
- * Walk @root's descendants.  @root is included in the iteration and the
+ * Walk @css's descendants.  @css is included in the iteration and the
  * first node to be visited.  Must be called under rcu_read_lock().
  *
  * If a subsystem synchronizes ->css_online() and the start of iteration, a
@@ -298,7 +298,7 @@ void css_task_iter_end(struct css_task_iter *it);
  * @css: css whose descendants to walk
  *
  * Similar to css_for_each_descendant_pre() but performs post-order
- * traversal instead.  @root is included in the iteration and the last
+ * traversal instead.  @css is included in the iteration and the last
  * node to be visited.
  *
  * If a subsystem synchronizes ->css_online() and the start of iteration, a
-- 
2.43.0

