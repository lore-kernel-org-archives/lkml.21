Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521548;
	b=Uh6x0cSvC9vfGHiiTNd6k1lABSqCHSKNh2FtpPbg4rqo3hMvOo20AiopkKaOpQGo//fC
	 LcA6y9EOoEXjy03Ox/1HKbJ1mxDEH/EsWBA5fH5ghSPMbn3BYq/SkS8DDMWI5YN1xxQPp
	 UULmSyDNzIejuPI8YRKc1t09/W/vz5O8t5w7RAuKhyd3f0sthKfQ+x/T3D5bfd54JhyIW
	 y5oN6lkMYRXAzkXPNjETmFqg1am2HHqr3Tl8c/QiVZcvnRjqcKGP4r/WXEfmmkD2HUm8K
	 +vZXDlwnnUZBCEj5c5eN6T+ujDf0E63wATrHhy+aDXhyXH+jcUmUQVQlO9By1LrMLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521548;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=oxY7hhsbxldjerzzBffLwS7Wju80MqR82SdjLbz+LfM=;
	b=KHSua9/yuCobUv+3IIaihiagDz0Cu1arAonIZdoLAAYUS3b3rxbzEuySWWxyR9Z9fgKm
	 55yaxKZpcDaD64NSSF5FqIIdgW/4gcB0traXw6c9eNT4VS2jh3rzmchq6X6JvbRPnDNJJ
	 Lh2UfblozVvFDNBm7tQ8N39STJ1da6HlFMVSZHBDPIIWmH7jLSJg1GWhtsQvV2Gsk/8t2
	 eXtos5I0Xd7lZ7QQGAPO3LVb3XLyEhCpsLoJKEdP+x9WJWy1Io9vS0XykTlR/Dwugl9mE
	 tKEc9QqwqTFjl1LE1PxqaQl8/LKHI+5HMtyONA9ug32P4JDi8DINHIACbe1sFTXhQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Ikt39ASM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oCNJfkIq;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F22606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F22606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Ikt39ASM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oCNJfkIq
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 67FFF130014D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:32:27 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:32:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797521546; x=1797525146; bh=ox
	Y7hhsbxldjerzzBffLwS7Wju80MqR82SdjLbz+LfM=; b=Ikt39ASMZOEP07nQXB
	sGomQrvlG8WrXkjhEKjRkCblFjQpW6jxybmniiBX29Lm4CAIcOur8Ihmy20JMhDk
	2jN48FsdTKYJLBcB4Rqjy9/V84xjDL9q3RjLAMz6T64PGntl+x/0zqlTVs13QVn/
	kRTvLSCHgecn4Aanj/rOOna9g0GjEwIDrMdrkUaBudSfDfOBI+VyOlUMqYcu0l/t
	CZCPvjL1SYPiRSKGPmoxhwUB19ne8LilkBedQqarTg8nArH9hIUoCHgVRWEQKn8N
	enfAypn18g22FvmsCQglNVyXzhPKMlRiyVUJQR8MiY2ChiM5VQ+YV0syz1TKKTuL
	GHBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797521546; x=1797525146; bh=oxY7hhsbxldjerzzBffLwS7Wju80
	MqR82SdjLbz+LfM=; b=oCNJfkIqoNGqheELi7x8ujTCvqzIuWNepYjDyfCUJ4AY
	6wLnMzp/FkGaXu3520rXC6uv1RnpiVJ8W7CRnpHMxNKFaYzMpgdzmi2gyQVslEGD
	zvR501rRCwiN6qOuMjnWZuJ4mFO19sPUMA/AVTPoYyVzSFCd90MchO+qYNhTKxEB
	BbDx6Q+o+YIVuVL6o1+UVB9Yv/LGzSzcOZegO86dWNdkG9qqRMufdh9URjk0jC8V
	+7WRY5gcx05Y76dfdMVyFwj55FyjqrXOhBR0yEYFeAG7jg7zsgtpMDrrOzIH4EX4
	zjrAXofgYDNYVCUjQSK8YfXQK7iocGBrhQzIasVc/g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521546; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nYwMJMGbQRAfWRRhiuiJrLuOo1owR6Z+EiRmWTOT2t+XrK8
	76CEIC9M6fqoiq8h4prsm7vph8HVo/bEUrRQqdCa0QeDbJ+D12q1T8GesdTngiH0
	KmnxToS+/+FqaPPq1GzaeCW7f6jcf7z8mV+/7JR8AQzZGvFYgP9dTKecFPyPBCad
	962//BlbLtRURMh0kFEm4noco8Ts7v+ia+uGBn93izO+6wnjWEcgC+xdZdTcJYeO
	8vPtDIHSetts7aMMIvAKZb6gArgby+IZU0Qw82dFO0o9FGfX/8nTXb+ACgaJdzL7
	ugRbf5XV4IudmgxKSHpERxZu2KVEN+GD8XjQ+gQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:oQnFBiG2pE4yfkBFZ1lgyGwMwEj1pQGd0PZ9EoFrZVA=:ccKIQwiWFkKR+B3BAlf3zFD0QcaO+YQhB522R6C4g3k=;
X-ME-Sender: <xms:igAka3Zb--Mgo1R14mWAnJ5KwQA5FxcidpVQuA8yAoAF6AlitULfVA>
    <xme:igAkaxPJiGbyjq8UvEATltkX-zi32isoZIg6EaeWVvSpfRyFqQJQLE20GF7gkYScJ
    JA5sQ3VoHf0AOSw_cRiUxNIUrgYWj9oqSSqOKesOowU4a7PwOUoCiKQ>
X-ME-Proxy-Cause: dmFkZTEtbmC8c0Bb5Q/HDb8yVMSCxTPJIK0agan8mg+vzFjjIOY9g4Hw1pa1BpC/OpNWJa
    /UZPqsdhUnD9A5X80cSr+1IEW27210J4f5LUnauqzcKJ61QsQWROUVqf6SF1fT8Kuw+fsl
    4Hy/O3XPHNoCt53B7HyEOFmqsJ9jGFaP60UELc0kyqGLwsArV72CAqOTY/D6H3mgh983Lb
    VfeW4GrbOdmG/nQIRAO0lXlh8s56m4IEsC0pfB1PWAEq4cmKX3DCPdYHw1hHuAsT0LU+5K
    2qFKH0MkBTtnqYFeNxTjJRPZ5SIfXfp++cnO5iFtTpNqPD1jaH/+9CquT/RIO5xkiaWFBm
    +MA2+uwWhOA7cM0aKSVTcVX82cjR7ZxKbBReuY0NV5peRQx93mD0EmixgjZNJU+2+e5kSW
    hUDi4IzN/dgqfGWaowNaRYR8psvb3n8HXK62buwDE9240NjgTPC7dW5j6+Vi1Gr9eJ8uTQ
    jEHsZY1CzuR+ff7eRuiA+Be0ds9fB8xW4j8/uofT6ozN/nIV9/PcFdEtoK/8ccojm9FsTF
    pVY1JYXdH4w7qYgtsq7bKAHywBxixCMcciKVICsZv5pnOkJVjRPjxReadNhXGaWV6X4xPJ
    uDh3O2AZOd4POyFfb/OI4j9sm/n6byqH2z8wRLoPJUgcTh1sjwRXUcBlxEog
X-ME-Proxy: <xmx:igAka4aAfaCY3C8oE2sykuxm1zBhf7496LTdKUwXGZZJiHJWXmVpOg>
    <xmx:igAka-U7oFWWuArQjU_GHWl1gU1O7lpWBYIlmzbKYxfOobfYvS8CYw>
    <xmx:igAkax-1LUZ7pLVftNG0RVnaqYpLhN7bPl_pOy94rWTGtVpKcvEK-w>
    <xmx:igAka3_8kcvPtRqUbQ3WzQaM9ldgBQWEbJ9AsYa7sXrHp0Po1W6Ylg>
    <xmx:igAka3WK3yAevFeD2-KtDyUVblfazKazNKvM9dEMClYru-7RYbmn5Wy8>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2CA0DB6006E; Thu, 17 Dec 2026 10:32:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AEE7DuefmQWR
Date: Thu, 17 Dec 2026 10:32:05 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Paul Moore" <paul@paul-moore.com>, "Eric Paris" <eparis@redhat.com>
Cc: "Bradley Morgan" <bradley.morgan@linux.dev>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, audit@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
Subject: [PATCH v2] audit: translate the ids in IPC_SET_PERM records
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The ids in audit records are those of the initial user namespace.  But
IPC_SET_PERM has the new owner of an IPC object just as the task passed it
to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
that's the wrong user.  For example, it logs ouid=5 if the owner is 100005
on the host.

Translate these ids like the others, but only when the record is written.
Somebody else can write the uid_map during the call.  If audit translated
them before ipc_update_perm() does, it could log 4294967295 even though the
call succeeds.  Afterwards, if the call succeeded, it always gets the same
ids, because a map can only be written once.

An id that isn't mapped is logged as 4294967295 now, but then the call
fails anyway.

Fixes: cca080d9b622 ("userns: Convert audit to work with user namespaces enabled")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
v1: https://lore.kernel.org/all/20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io/

v1->v2:
- Translated the ids when the record is written, so it can't race with the
  uid_map (Sashiko).
- Fixed the Fixes tag (Sashiko).

 kernel/auditsc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 552ba9f4fb0a5..c1a8266f69e80 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -1390,6 +1390,10 @@ static void show_special(struct audit_context *context, int *call_panic)
 				*call_panic = 1;
 		}
 		if (context->ipc.has_perm) {
+			struct user_namespace *ns = current_user_ns();
+			kuid_t uid = make_kuid(ns, context->ipc.perm_uid);
+			kgid_t gid = make_kgid(ns, context->ipc.perm_gid);
+
 			audit_log_end(ab);
 			ab = audit_log_start(context, GFP_KERNEL,
 					     AUDIT_IPC_SET_PERM);
@@ -1398,8 +1402,8 @@ static void show_special(struct audit_context *context, int *call_panic)
 			audit_log_format(ab,
 				"qbytes=%lx ouid=%u ogid=%u mode=%#ho",
 				context->ipc.qbytes,
-				context->ipc.perm_uid,
-				context->ipc.perm_gid,
+				from_kuid(&init_user_ns, uid),
+				from_kgid(&init_user_ns, gid),
 				context->ipc.perm_mode);
 		}
 		break;
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
