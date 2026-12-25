Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210064;
	b=RaDiAj7BFmZNTr/WJxaELz9rBuSpcLm7597lMCjuHZDOBvXM6Vjo659AtJOwbxpenYie
	 ebtsN0Ii4rH9gj+6eGXHy92QEgpueqsziHAQGqJfuVry2P7tWxE4X+Mx7rbuKw+uVI9RW
	 zMflGcDYKLeM85QDGhOKaUB6f52L7OiJifAYDxe5MS64gFADBCNRsTnxFY/ck8PhShBNm
	 pXfNhUJ+vZGmR40XvckbvxKxqQBc0fvTHhbxe0gXjcM/Mwdudz7hp2KVdLgCv0Xbudgrq
	 s1QahwpcE+evZ7+RQKbRcZIwLR6HIejQQg6NDwUYNv9/7pxfKuiCnMZNWA16ryc87mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
	b=TQTk/pvkyPWTp8VjtwCnS2mAVZxeyj2WQdtdWZOToPzyHM25NUl8g9tA3TMfcehzms+V
	 hx7zKBYlYzeYwcWq6si9x8DlLIeCmZFa2ws41r/NAhMwp4uv4V7JI1D0wm3BNqgBI2wm1
	 SF7OI/MMYeUey3dHmCO/z0+uC9z+YBV0+oVygOSI2WJwXCIJgjiOl9/01YEvvVcw3BzlY
	 wWFM8N7vzqmlBcYH8qpdZvrAbIkChREVBGbxZhFuepItOgR0q8q/FlgGOhyCVHnsbHM8v
	 Oq6KBaUbIxHK2v7HLJwb7dLi4/Wnb7t5wvWmZPU4ldeWyR0/F9xeCtCA9BptITUkehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACE5606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b91030a189so30060457b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210063; x=1798814863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=PJDhfRXdW33Gem6yFEgouttMGkrQHYqVE0I8z+H9ClcQssmUybGSN+F0O8De0YpFcf
         s8kzOru+vW18a99A1h1wUyBDJLcNhiG0FF0KCMm0Af5wQmPFpkeckHuYC4iCGaUzY3YJ
         l18kt2RVFUlxVtA2LlwsaepcO1BQbki3kNkF0t9mvtLoxpMqU4LbHZxNl21StlSviyuc
         imQNUkg0v713U7vIflnMXApAbu1wjW/DjUP+K7H8PTF3F4p5IsszMGiod05VrL+AOww4
         lgPTivdusfgVsFK8dFHxoTwTGsvq/QXVX7MrFKSx8Kr+I17YPwMI/x422YB34xTWZ8fz
         3Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210063; x=1798814863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=D+bMEs85k8eNwmaxeQoarbVilIm4fRloHN2+akpaX6bzqRkVN92iovu1xI4i5kxySJ
         hIRbeaTzC/xZb2b237rEzFppIR2AIEQrgxw3ss9TKW6Ixro7ijgLX4qhIdS+a1m3YnGK
         pG/9ebnstGpRFwRS4W+3u50EOfdg99i9A4Lgwm2B7qT6KTsiii0xt9SyTl8CJT0Zkszh
         T+mZ3yO9/vcprzNX3TxKiULFW+yuXlcQGo6UKYe5PKsyl/Aet3atZUKTNsWrwvw9q/Sb
         M3n9r0Ab1DLIyEJfh4GLQI7h8TNRwSIapT/0XF4WcGzh6OK0ad4AVA1JJIYn2q7qjT5K
         ZQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErGmHEZJiNWMUPXdwdvJCPOf02kcLoDpVeLGsWQgE0/mPTC86QRiOZiXIBQu1bEOsuK45DnGo4Q+sFQawRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEMy2lFoS/998Z8+1u/psVyjx/bgeE9/C1q/qIAaxxpikh5dhK
	M9vTbgLfGcPfK1T6S9dNEuYdsoVqUSmTuZCkZFXzGBYp50ZXi3V3Ko67
X-Gm-Gg: AZFdTZety+zuSHu6NxqQ6V0IeOPkB3iH22EQyvQE1/x3JQgz5JdUcRP0dDu/8cm77FP
	M/uwNs0SUaGH0srLGL3Su8ML6uiH1NGwwpGszaDR7syt3SQ43Uz2OU6uwhg7MvDnXIYvROfILnE
	KsSo0cqNgavHQ80RqNl2T5oBU5rWdVogztw62Ps/TMJbSVds4MEI4nykpMTeACWu0kNDto9NADg
	fhzYQw0FyjvGacPk7z+uKb3B6D9gcqI4PBqjr0E+7Izt+ZqkbAJDrdDKOgVCMqQvVgnSuPBb0j3
	/3WbYVYi/G1tH9M8q6OnAoVQQqexXpYhbYLEHV8HlBIdTj975Bp9eFxn+ZdXeRsGn4dMsprkZ2R
	R60yHXrj7ZYQaq49s/CLELPtUVcoG0y57l1jOaKnuKvsVqM5HhuxjRiWxyzM0eKA5B2yVWd97Yh
	vDe0qPIE8Qc0pCEJaVqKOuH7OC6Usu8GcVWtom0HwJ5m5I9j/AlAeRN4jVUAFDU9wuw+wMpA8p7
	O45ep0VnQCRYOV09RxmvufsTPWXugZAiRlAe0sxW2rJW/v6GmeRo1e/a7KgwhiGWzdTKXSALHt6
	9dTwPshMIA9YO8xsRudPxE37GQ/D4FNQWUYX8MhjiijZ2iiebTq0O4JO
X-Received: by 2002:a05:690c:e3ec:b0:8b3:8c44:26df with SMTP id 00721157ae682-8b9192629demr47583887b3.34.1798210063164;
        Fri, 25 Dec 2026 06:47:43 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm91024367b3.25.2026.12.25.06.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:47:41 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if capsnap alloc fails
Date: Fri, 25 Dec 2026 23:47:06 +0900
Message-Id: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps. For each inode, it
takes a reference with igrab(), drops realm->inodes_with_caps_lock, and
calls ceph_queue_cap_snap().

Before commit 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of
ceph_queue_cap_snap()"), the capsnap was allocated inside
ceph_queue_cap_snap(). An allocation failure affected only that inode, and
the loop went on to the next one. The commit moved the allocation into the
loop of queue_realm_cap_snaps() and made the function return on failure.
However, returning from inside the loop causes two problems.

First, the inode reference is leaked. The reference taken by igrab() is
kept in lastinode and dropped only on the next iteration or after the loop.
The early return skips both, so the inode stays pinned and can never be
evicted.

Second, a single allocation failure now affects every remaining inode in
the realm instead of one. ceph_queue_cap_snap() is not called for them, so
data written after the snapshot can show up in the snapshot.

Fix it by retaking the spinlock and continuing the loop instead of
returning. The reference is then dropped on the next iteration or after the
loop as usual, and only the inode with allocation failure is skipped, as
before the commit.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
Changes in v2:
- Change the subject.
- v1 adds iput(lastinode) before return, but it only resolves the first
  problem, so remove it. Retake the lock and continue the loop instead of
  returning, in order to resolve both problems. (Xiubo Li)
- Link to v1: https://lore.kernel.org/all/20261222062729.1905662-1-jdoh.kernel@gmail.com/

 fs/ceph/snap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..bc7dd20fd738 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,7 +749,8 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
-				return;
+				spin_lock(&realm->inodes_with_caps_lock);
+				continue;
 			}
 		}
 		capsnap->cap_flush.is_capsnap = true;
-- 
2.34.1

