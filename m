Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459370;
	b=IZhOmSdeHIqrLiI8J7BYqmlB1D2ELbimjyaKZ8Q/OTaAaxZ0+HjpTxEC1VRI/hadCsZR
	 BVPiyylmxiIKe7MxpM52swQmnAAFZg2cLBHrlNBxhuWCrM/mxeaIFVRltgKrbHtdvzDf7
	 ubTVSo0BAVqDnx1yqqXBiBjDgUJROogHheikrJbYf+BAJpN5qWCl2sMbn1sIMnXVGMd3x
	 TVROe2Jhzq50M3Q8m9pQhFOrceAEH6EyCC7Ukkz7A3ob55ZEKmNVOehnUItARPkgYMdl9
	 mM+uUrSqKV2LW17W7S6IlYI/z0ozRCaDyTR19GBHHSBDBbqU9HtPu35Dqb3PGHL+FXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ktc8Wtfnz1Bct298IrIA/ezwjQMbXCKZGluRN45W5ho=;
	b=BtCF/SFQ+mSKiye7vE25IZmtDVpkcC3ynLCF1lKUB/PkX65FKLNW3WNzvLNBHdrKc9VN
	 o+Du9c5UDsZfnZjCUuSbXCERC3/hWcCpEKnB+HXfOXvzxniex8Od7e25zYgtfW2mge5+q
	 Gc/lv9PuU4FAwXLPdaQlZERCIFJhKL3FELCxchmtt5npHJ9eNVJrWWzgGSl9tbfgXOugu
	 g3aMqEMYKCTS1UyLI96Iwl5PWJh9mnn4wWyCVDEBixtWxgLjYNpX/etsMndAnDwUl2T+v
	 UL/jcYt4VUMTt4QcyzaLqFD2jUvwwHgxD+mBhZUMMKnY0DnSThxqiDeMhcWZnYv9jnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=woSH5wxq;
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF68606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=woSH5wxq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BQb/ftmNcm7a04Az3Z+Jgr81lwLwo1SMVLpgXKYCLCk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797459365; v=1; x=1798064165;
 b=woSH5wxqjoglWq71AGy8MSwOKVb+3k1ZgiOhhTDm6XdvVdikjAE1SKkxFFkXC5FN9LHeUIlu
 a8pF9aAxJIy/mdPJrLjOk4ZhTxUdhlp62Qm3rvOE74ODFMZ9P/vMEyj1arcVJqE+AJWei13GZI1
 9nw1EuFx6zZYQJU6ZCi7iJbY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5da09c49897d44f9;
	Wed, 16 Dec 2026 22:16:05 +0000
X-Mizu-Trace-ID: 5da09c49897d44f9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 22:16:00 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: josef@bacik.io
CC: alex@amutable.com, audit@vger.kernel.org, eparis@redhat.com,
 linux-kernel@vger.kernel.org, paul@paul-moore.com
Subject: Re: [PATCH] audit: translate the ids in IPC_SET_PERM records
In-Reply-To: <20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io>
Message-ID: <4C5A2597-30AD-46A0-8B58-3109D30E9394@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 16 December 2026 20:17:16 GMT, Josef Bacik <josef@bacik.io> wrote:
>The ids in audit records are those of the initial user namespace.  But
>IPC_SET_PERM has the new owner of an IPC object just as the task passed it
>to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
>that's the wrong user.  For example, it logs ouid=5 if the owner is 100005
>on the host.
>
>Translate these ids like the others.  An id that isn't mapped is logged as
>4294967295 now, but then the call fails anyway.
>
>Fixes: 1efdb69b0bb4 ("userns: Convert ipc to use kuid and kgid where appropriate")

please read sashiko

>Signed-off-by: Josef Bacik <josef@bacik.io>
>---
> kernel/audit.h   | 4 ++--
> kernel/auditsc.c | 8 ++++----
> 2 files changed, 6 insertions(+), 6 deletions(-)
>
>diff --git a/kernel/audit.h b/kernel/audit.h
>index 7640d2c0fba45..01a41e0c35903 100644
>--- a/kernel/audit.h
>+++ b/kernel/audit.h
>@@ -171,8 +171,8 @@ struct audit_context {
> 			umode_t			mode;
> 			struct lsm_prop		oprop;
> 			int			has_perm;
>-			uid_t			perm_uid;
>-			gid_t			perm_gid;
>+			kuid_t			perm_uid;
>+			kgid_t			perm_gid;
> 			umode_t			perm_mode;
> 			unsigned long		qbytes;
> 		} ipc;
>diff --git a/kernel/auditsc.c b/kernel/auditsc.c
>index 552ba9f4fb0a5..ceb886742fbd6 100644
>--- a/kernel/auditsc.c
>+++ b/kernel/auditsc.c
>@@ -1398,8 +1398,8 @@ static void show_special(struct audit_context *context, int *call_panic)
> 			audit_log_format(ab,
> 				"qbytes=%lx ouid=%u ogid=%u mode=%#ho",
> 				context->ipc.qbytes,
>-				context->ipc.perm_uid,
>-				context->ipc.perm_gid,
>+				from_kuid(&init_user_ns, context->ipc.perm_uid),
>+				from_kgid(&init_user_ns, context->ipc.perm_gid),
> 				context->ipc.perm_mode);
> 		}
> 		break;
>@@ -2592,8 +2592,8 @@ void __audit_ipc_set_perm(unsigned long qbytes, uid_t uid, gid_t gid, umode_t mo
> 	struct audit_context *context = audit_context();
> 
> 	context->ipc.qbytes = qbytes;
>-	context->ipc.perm_uid = uid;
>-	context->ipc.perm_gid = gid;
>+	context->ipc.perm_uid = make_kuid(current_user_ns(), uid);
>+	context->ipc.perm_gid = make_kgid(current_user_ns(), gid);
> 	context->ipc.perm_mode = mode;
> 	context->ipc.has_perm = 1;
> }
>---
>base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
>
>

--- Thanks!
