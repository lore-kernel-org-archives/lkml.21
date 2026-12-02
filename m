Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203246;
	b=JcZYQpbRIz6WAMN+8o2Xor3+DWqZB3wsPKkY0h5FF/mhhWCU1GRgoJrejCTNZ0dgaKgG
	 tyPf531xv5MajX1jz5q1/1bvIaoPDteEq3PrBww5x3NVuxFsSMaWYt71dHs106b1cXSSY
	 +UYUN9sWEaiY5I7byvG1zQSU2Qal2vQhGVTRZH8UGsA0rmM6pRFCgPDaGEu0c5FztruNX
	 f0iw/T1YP2QArPr8kixUHWcNnp9SoGoa2ulg2bmB1Ix3q7JV/2/MmGpW9HlFJwCcMhReK
	 eG3OV1Hz64Vw/P+sUNDzgm7NW77mtwtZdKfrIlhPvXrM9l0+FthstKNe86owq++khBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203246;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k0EclVUpvlcCk+YGJoSWozlMcFh3jWSDH1zzY+VHQ5U=;
	b=0RRt8IjYNPzJDoMF5O4NOpmA0O432uQJVlw3oMeBNPuwT4ruy6A2ITtNRQgp41lAYkYB
	 JmQ6NwiJq8umxRAu0hILRBsv04/g7hBQxpspMZuTWMdDvt1QByQYG2xNR3EaIUGcLOk0Z
	 cRsk9itlyDDQli68x6Fbq4sArYhHrr3eag2AdWGSLOHBuz89FJ0YEYlOdrUfm+YryWTdK
	 4uX4ND7z0otW8ZLdOppcic7fGHkvq1FkKSdmm+Z5f59AS8mktdaow/QFV5QtZp/7Zu4+s
	 t/mjHdpr5Q6TaTbHyJ1l0L2R6vLjW6/S96iMb6dNmkWxyK6suh4woifIxO4q9bu3Osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6TUnrKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA3F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6TUnrKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE7B1F0089A;
	Wed,  2 Dec 2026 09:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203246;
	bh=k0EclVUpvlcCk+YGJoSWozlMcFh3jWSDH1zzY+VHQ5U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=F6TUnrKmo094Jct4VaFSVyms6+2TJXIbpViMaxNRRwyFw6zCuERcp2Bon1lIVcaZX
	 dYtkz3KGyDcQuUfmLp/zBbwtbns+o5Vx+JTiC06IeLOuMW1yOJtuPJYqcOvKoHP7SY
	 zLLpFIaDiny+tI0qYLE5uiP0OMvOKmGqLrhO7+IcSq6X/foj+wsf/HSXZANi2XjLfg
	 vp4QzQgfI0REJmUsrS+I+K8W4zx3WCvKlPQ3M5yF6mwHU8YUWBVq7V3iPE1fIbq9wx
	 rTeBG8b2M5VreoGACZUsRoEWf/X7OIXamRT0a0tUjboZeV2ZoWz5DmTpqZiZV8GfcL
	 E+vy7oCJE5DPw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 02 Dec 2026 10:20:24 +0100
Subject: [PATCH 2/2] MAINTAINERS: extend the namespaces entry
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
Message-Id: <20261202-work-maintainers-namespaces-v1-2-2844db1bc43b@kernel.org>
References: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
In-Reply-To: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1902; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iBU385juO/vC+SJECCROrnsyb32KuSOmW6vyaMRdgM0=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzP3rK6n7pzaz5WhkX216ll1XfU7t4dvWRaU8sCvZOq
 VmwLM46uaOUhUGMi0FWTJHFod0kXG45T8Vmo0wNmDmsTCBDGLg4BWAiRjcYGdZHvIw97Xpj/R+3
 2vM/Z82stf8U37vglbNm1axDpYcyZ6YyMvQWv9zm+CKwncfBpK+Jq7htxpcVe48wSftcNFz0p/x
 ZDD8A
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

We've covered all of the namespace infrastructure over the last couple
of years via namespace-<release>.* trees. I usually get all patches but
some I get forwarded by Andrew or someone else. Add all the missing
pieces. The include/linux/*_namespace.h glob also picks up the time and
cgroup namespace headers. Their implementations stay with their
respective subsystems.

While at it, add Alex as a reviewer. He's been working and reviewing in
this area for quite a bit and decided to help out. Make sure that
fsdevel is Cced on namespace patches as well. We by far have the most
overlap with this stuff.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 MAINTAINERS | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index ca6d3e9846a6..7ac6f8b878b7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19253,10 +19253,31 @@ F:	drivers/net/ethernet/myricom/myri10ge/
 NAMESPACES:
 M:	Christian Brauner <christian@brauner.io>
 R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
+R:	Alexander Mikhalitsyn <alexander@mihalicyn.com>
 L:	linux-kernel@vger.kernel.org
+L:	linux-fsdevel@vger.kernel.org
 S:	Maintained
-F:	kernel/pid_namespace.c
+F:	fs/*namespace.c
+F:	fs/nsfs.c
+F:	fs/proc/namespaces.c
+F:	include/linux/*_namespace.h
+F:	include/linux/ns/
+F:	include/linux/ns_common.h
+F:	include/linux/nsfs.h
+F:	include/linux/nsproxy.h
+F:	include/linux/nstree.h
+F:	include/linux/proc_ns.h
+F:	include/uapi/linux/nsfs.h
+F:	ipc/namespace.c
+F:	kernel/*_namespace.c
+F:	kernel/nscommon.c
+F:	kernel/nsproxy.c
+F:	kernel/nstree.c
+F:	kernel/ucount.c
+F:	kernel/utsname.c
 F:	rust/kernel/pid_namespace.rs
+F:	tools/testing/selftests/filesystems/nsfs/
+F:	tools/testing/selftests/namespaces/
 F:	tools/testing/selftests/pid_namespace/
 
 NAND FLASH SUBSYSTEM

-- 
2.53.0

