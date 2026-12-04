Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.208.135.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372735;
	b=X2VqtwjcX0FZhHC7Y8lugAqpg8b+gkJKFdeR76cBHwfRViZpjOAv72l1ArctCWyBgJNK
	 UgLjohb7D2BIk/s9VpAAE8v6T51YtkgVgnV/TIu2QKu4BuQrtpyiadkoAmjmG2dogNxnd
	 PcxzNUi1hG+uPweekOUHxAVxg0Rf+e7VanvuokBWwpBdZ3kmkQgoWYBIYBqOXvLaJSMQr
	 me6zlWDEmujz4tsJ11cqcjPefVRXPI5Mc4ciXf8FeGQ/6x+4vwOtK1j4UItBAsmBxNjzO
	 ABYs00jTEN3SPAOY71F728NZRlYwRMeHBWVv554Cvnlp74Sy3YngR7n2rAsJEtp8vyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372735;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Wc3UvWAQ8MXRoK67SSAXXpbkGdPQ51mEN6x3P5XN7LI=;
	b=zK6n6bEnGXveIu2O6ghI6trQYQYGiw/i6lgxWIScZXryND4p0EvMBB3/QkX9kJoqtTZS
	 xKAtqftf8CWmuwVGXrBCWDpUv6JDHPuanqpaOiVtLmhsEy/ebAd397BKwxvmQWBr2Oiae
	 qGJD2zehfx5f7WFslxjrdjLbwvcx0QBP1DLDEKR7NmFKxb1cIs8jjI/PR6KO0PZTJTYle
	 iydMj/9Wp5XLyBgTZ5+lGmQipH95R2KjqB0ILL2cn3RoZACZRVuE+WJmI2xvDjcTGSGYN
	 6aVJL0CIuABT3AczsI9dYD6CD1A/6ZZ8Bo3DlX7+3FImu9aJGaDR8giC02jGrLfvLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuaishou.com;
	spf=pass smtp.mailfrom=kuaishou.com;
	dkim=pass header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=jtMCu70q;
	arc=none smtp.remote-ip=203.208.135.72
Received: from bjy-spam.kuaishou.com (bjy-spam.kuaishou.com [203.208.135.72])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A952F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A952F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=jtMCu70q
Received: from xm-spam01.kuaishou.com (unknown [172.28.128.161])
	by bjy-spam.kuaishou.com (Postfix) with ESMTP id 6B5172C000AC6;
	Fri, 04 Dec 2026 16:25:33 +0800 (CST)
Received: from bjm7-pm-mail11.kuaishou.com (unknown [172.28.1.93])
	by xm-spam01.kuaishou.com (Postfix) with ESMTPS id 4jgl1J27x3z9v3Jv;
	Fri,  4 Dec 2026 16:25:24 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; d=kuaishou.com; s=dkim; c=relaxed/relaxed;
	t=1796372720; h=from:subject:to:date:message-id;
	bh=Wc3UvWAQ8MXRoK67SSAXXpbkGdPQ51mEN6x3P5XN7LI=;
	b=jtMCu70qM/QvgulvilG687+YzWRgVLtlHIFJtZRC7IDqJHkvpVPBORdTcSxvygjjcqYc5ahkQEJ
	9vHcKrhmlTEOrxYQaP2X5x+Jhz/WhkLINRJ1FizuP+/PdWY8u1ey1IEWiQ1GmgKSQgFC29Gp5ZT1x
	FyXlulABBO6wh+q65cM=
Received: from devbox (172.28.1.32) by bjm7-pm-mail11.kuaishou.com
 (172.28.1.93) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1118.20; Fri, 4 Dec
 2026 16:25:20 +0800
From: Yiming Zhu <zhuyiming@kuaishou.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
CC: Yiming Zhu <zhuyiming@kuaishou.com>, <ceph-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] libceph: check ac->ops in ceph_build_auth()
Date: Fri, 4 Dec 2026 16:23:42 +0800
Message-ID: <20261204082344.3384434-2-zhuyiming@kuaishou.com>
In-Reply-To: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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
Content-Type: text/plain
X-ClientProxiedBy: bjm7-pm-mail04.kuaishou.com (172.28.1.4) To
 bjm7-pm-mail11.kuaishou.com (172.28.1.93)

When authentication protocol initialization fails (for example, when the
monitor requires cephx while no secret is configured, or init_protocol()
returns an error) or before a protocol is selected, ac->ops remains
NULL.

If delayed_work() -> __validate_auth() -> ceph_build_auth() runs while
ac->ops is NULL (for instance, when mount teardown is delayed flushing
messenger workqueues after a failed msgr1 handshake, or via
ceph_monc_validate_auth()), ac->ops->should_authenticate(ac)
dereferences NULL at offset 0x8 in struct ceph_auth_client_ops:

  [5670766.374139] libceph: no secret set (for auth_x protocol)
  [5670766.380717] libceph: auth protocol 'cephx' init failed: -22
  [5670766.387514] ceph: No mds server is up or the cluster is laggy
  [5670776.877828] BUG: kernel NULL pointer dereference, address: 0000000000000008
  [5670776.901712] Oops: 0000 [#1] SMP NOPTI
  [5670776.930961] Workqueue: events delayed_work [libceph]
  [5670776.937181] RIP: 0010:ceph_build_auth+0x29/0x70 [libceph]
  [5670777.063682] Call Trace:
  [5670777.067223]  __validate_auth.part.14+0x27/0x40 [libceph]
  [5670777.074017]  delayed_work+0xd2/0x160 [libceph]
  [5670777.079842]  process_one_work+0x1cb/0x370

Guard ac->ops against NULL before calling should_authenticate() in
ceph_build_auth(), matching ceph_auth_is_authenticated() directly below
it. Returning 0 when no protocol handler is initialized preserves the
-EACCES error return in callers such as osd_handle_auth_bad_method()
and mds_handle_auth_bad_method().

Cc: stable@vger.kernel.org
Fixes: 464691bd52b4 ("libceph: ceph_build_auth() doesn't need ceph_auth_build_hello()")
Signed-off-by: Yiming Zhu <zhuyiming@kuaishou.com>
---
 net/ceph/auth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ceph/auth.c b/net/ceph/auth.c
index 17660bde896b..2d9ffa6c8aad 100644
--- a/net/ceph/auth.c
+++ b/net/ceph/auth.c
@@ -289,7 +289,7 @@ int ceph_build_auth(struct ceph_auth_client *ac,
 	int ret = 0;
 
 	mutex_lock(&ac->mutex);
-	if (ac->ops->should_authenticate(ac))
+	if (ac->ops && ac->ops->should_authenticate(ac))
 		ret = build_request(ac, true, msg_buf, msg_len);
 	mutex_unlock(&ac->mutex);
 	return ret;
-- 
2.56.1

