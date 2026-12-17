Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523990;
	b=H8COQl9OAwfvldlwplYsMS5vZ/0HKDXowvLSAlGCLLXIUMbwe8RWXOWs+jWeeYiFzJcX
	 NwfGBEpRepNKek+4vbaeYZ5cVSY6F84kK+9aUTrwFj/tii3ddY5uX49dzTNFNVwtk0fQE
	 +CC7vMWpQ0KAaAf5q+a66n41pfuHDmALnND5Up6HhaJYFr16pVJhU+KSh0WpLkz6izBgy
	 WceOLBQKabYnUdwi5u7mxBisnNzaqNKewKuU6gV4hsxxr35dyVQ/RFchZTPhwSrX/3p8d
	 NULViy8e3egyKgnqd+bybZhRC/LOBSQDj1iuNmHIzKBv1gLABAUVa8MrJskxAhFa9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523990;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=54V2H3G/NdxWNc5FsbE7koXDq21xufQDAli6J0NymtI=;
	b=f102/uPaxP7PtdVEtBDK9BR4yrIdbuwWPaMS9SQfFljazb+J8x0YD+ZS5+Hds9CL7y5b
	 MK/JBTBfuS81ZDM7fj8FuVUmwoFR65mn+31qUiRWgjOPSs2xSTZdRkRnJ+lqcvu2aiqgi
	 WqTYz1N0qTHHR/hXxyp+XVrbuCDenoGRen0UtpEfQrFn2CJuwIsB7Fg1ePUsoKInPiSrp
	 ULOjwYI//5UNNV9+3Q5YCZI/ZloFiLIhRAf4Vi8C3fG49emhGg4uvXC6Ji8My/tpKf0sU
	 SByHsRq40rxol6bOAXC0V+XvbLdJLKKaTfnyngVRxNConWD8F9oWnArYxeMOD+1VkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NrA+xRCU;
	arc=none smtp.remote-ip=91.218.175.246
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B98606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NrA+xRCU
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8EtWXCPMIeH+fpUTKWLP7xQz1tatwGsypXMBW4pi9xs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797523986; v=1; x=1798128786;
 b=NrA+xRCUx/ASreg87ePrE6rWNISM70knhK1ykBUcnLizc7zMUQtBYLGeUty6d9MEM8BSNO7l
 p5nN8UTi+ihVcSteq4Syufrvlekw9xvUOHX78fBmB2e18grdfvbZyIFZQ3Xg056NysaBbvO9ytR
 AY9Sy9pyVrxxlEYlv627mASY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c014b4ed5b84b3e;
	Thu, 17 Dec 2026 16:13:06 +0000
X-Mizu-Trace-ID: 9c014b4ed5b84b3e
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 16:13:07 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Josef Bacik <josef@bacik.io>, Paul Moore <paul@paul-moore.com>,
 Eric Paris <eparis@redhat.com>
CC: Alexander Mikhalitsyn <alex@amutable.com>, audit@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] audit: translate the ids in IPC_SET_PERM records
In-Reply-To: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
References: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
Message-ID: <4821B560-89DC-47CB-9187-18C80DB774A4@linux.dev>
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

On 17 December 2026 15:32:05 GMT, Josef Bacik <josef@bacik.io> wrote:
>The ids in audit records are those of the initial user namespace.  But
>IPC_SET_PERM has the new owner of an IPC object just as the task passed it
>to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
>that's the wrong user.  For example, it logs ouid=5 if the owner is 100005
>on the host.
>
>Translate these ids like the others, but only when the record is written.
>Somebody else can write the uid_map during the call.  If audit translated
>them before ipc_update_perm() does, it could log 4294967295 even though
>the
>call succeeds.  Afterwards, if the call succeeded, it always gets the same
>ids, because a map can only be written once.
>
>An id that isn't mapped is logged as 4294967295 now, but then the call
>fails anyway.
>
>Fixes: cca080d9b622 ("userns: Convert audit to work with user namespaces enabled")

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>Signed-off-by: Josef Bacik <josef@bacik.io>
>---
>v1: https://lore.kernel.org/all/20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io/
>
>v1->v2:
>- Translated the ids when the record is written, so it can't race with the
>  uid_map (Sashiko).
>- Fixed the Fixes tag (Sashiko).
>
> kernel/auditsc.c | 8 ++++++--
> 1 file changed, 6 insertions(+), 2 deletions(-)
>
>diff --git a/kernel/auditsc.c b/kernel/auditsc.c
>index 552ba9f4fb0a5..c1a8266f69e80 100644
>--- a/kernel/auditsc.c
>+++ b/kernel/auditsc.c
>@@ -1390,6 +1390,10 @@ static void show_special(struct audit_context *context, int *call_panic)
> 				*call_panic = 1;
> 		}
> 		if (context->ipc.has_perm) {
>+			struct user_namespace *ns = current_user_ns();
>+			kuid_t uid = make_kuid(ns, context->ipc.perm_uid);
>+			kgid_t gid = make_kgid(ns, context->ipc.perm_gid);
>+
> 			audit_log_end(ab);
> 			ab = audit_log_start(context, GFP_KERNEL,
> 					     AUDIT_IPC_SET_PERM);
>@@ -1398,8 +1402,8 @@ static void show_special(struct audit_context *context, int *call_panic)
> 			audit_log_format(ab,
> 				"qbytes=%lx ouid=%u ogid=%u mode=%#ho",
> 				context->ipc.qbytes,
>-				context->ipc.perm_uid,
>-				context->ipc.perm_gid,
>+				from_kuid(&init_user_ns, uid),
>+				from_kgid(&init_user_ns, gid),
> 				context->ipc.perm_mode);
> 		}
> 		break;
>---
>base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
>


--- Thanks!
