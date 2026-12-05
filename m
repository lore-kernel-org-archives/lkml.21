Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513948;
	b=kNAKqrw8mHESuVx2tfGbrLEc8yJomIhJbbUEFUseA81utPQPIW4DEMoaRud/b3XV23oA
	 2xVgOtQdUI3bbhhk7EGoottD6zjVt/yrdXpx+O0pANr/miMFE0jznCWxRfM4/IvPrAUMi
	 xb0l0nqbIRo5SfGu0OmO0kymvlQqcTy0In8mODIS6HjkLMnF2sZ1EFhDnbQhoBe3OieDQ
	 UvRgtD1eW8b2JqUp7GcprC0Mux+xClgXne1ylJXRquxehG5hT2Qo1G07dWvpBO8s0WQIL
	 3PiXPZe3TZfKsQITxhu7Jne6Ye3hUzONyV4cVZViOgdAkrteXUhORY8E7ECT4A7R7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513948;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=;
	b=C6PBhbn4qzgDhMvm3r1YRv8gcgaXMqzfBT2fPynzXznGMpQoyNcU3JE6pvszdyI3YLu9
	 ElOJ6WlrlxsQrkqmYMwR9VYXBse/hgfwYwCi1F7vlPYD5Qy6kRjKZewIhYHlcKEorOy9J
	 WRLsJiQIu0/XSoZYUvt2cCwCKlxX/bNuly3Cb5EOTQkjcFJSyv16J6LOKa18FUK0Xexe1
	 LQh8SbJptZ8UJL7eUq+3XcTEI6uWiDe0cGkihYhnvkvLcX081uV8YjefVUsLdBJuYEkK1
	 K3h25KmaEpXJoCTKI/UiBdNFgORAZdQdLpoT4haGeoS/v4j52AvGTWgzouh2pVo999A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=EUBVxm4X;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=d5BCb4rr;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F009E606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F009E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=EUBVxm4X;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=d5BCb4rr
DKIM2-Signature: i=1; m=1; t=1796513948; d=talkjune.com; mf=PGIxYXVqeWIz
	YjcyYWx1aWtscms0NXVjNHpmNHc2dWdteTJoZzM2cnhxdnY2YXd2Mm55a2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:UJCfdV2NRvRtbthoeH8KegsStufLI2q90JxnzeDyJawUHd/PHi7O
	8zD9P5xgGW+BtlJdrIgi0tj4pocOhFdr01r85DRhT3VstWXDjEmbffQ2HuGDmS2WxaQDh2od
	a+g3bcw+2hk6Q6/TmGhIlZ4JQi90I45Go78OXpHJz7dK5c+kAdFgJTcmZsdTzK01qLxrupbC
	LD+N9GRqOXayzPLnzvefaNDGFfrfcwcJYdtVZwwl4o0JhFfmrOZdZ3l1HOtJBVc3/5nrT2g7
	Y7ep0ELcRBeK8Ogjqt0IE4fwW8UCgxB40o8ocOtxXW9MqhNwpT4/uVvnGTinRd3WHJSd4w1S
	wg==;
Message-Instance: m=1; h=sha256:qQHaKuB4bK4S5KnYkHIZb7p3kOfJCUXiKmAfSLV3
	TZI=:atE2jZNQgVxLVE6AuXnNeGoC6QxIoZAj4RhOQlpTltg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513948; x=1797118748; bh=
	5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=; b=EUBVxm4X+8p7BI/FpTkF8SixVH+
	9Yl2jz9h5Du9X7iFi7koNFCQXmYnJm9QGGQnf0bC7kYSWZCJ0xOx8cBq9Vnizwxha5gn4NHj90y
	YQYIB/pP7ZCyC0fB0f3aVreOfDs5K8O1OyV73zM4hJ13xCO7JE7M5KCx2j689z9GFtciCG7+orS
	cg47Xv+pxLqxVJ/Jy0NlhNUmTCUNEmUHYUs0lAjaF7+g7sGBzuh16iq9zciEF3HNC8GnvFkdPAY
	KBuNx8gyHF7NsuaLWlqlzNJA453Sdu8n7WAanpNnjhO/X9JWY/YN/AbS0PaDvm3NpZ6moDFkgGF
	X5/NlhAizaMERRQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513948; x=1797118748; bh=
	5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=; b=d5BCb4rrJeNFRK8+JkMljSQh55w
	2SrON9a7FPRRM5o9IEgrtAVgXHZfM2e5mGAL8WytaORORLzbMfCc1BfMWCrbP2KPkp8l6TxoXaO
	AO6+XM0RYnMPWUnQMDeJUPSkGkDXHr8X9SAaH1HwaT8C/KnvMw7Hd9bbgO0T7GRwYvnTWE0RHPu
	SnQBNiGkw00QLHS+er4GJxOqeyrpbqM4DMRVrmzf/PlzGqM7heJy4EWDeTbYu0J9dDrl1GQIAat
	ygF+Qplquv5i1h+/0NCQVVx9erzOXdEX+ti4+NxEDkyJTDdr4jnDaFZh7jHZCfoXU1BIOK/CuhB
	pChuI/tM2Ed5zzw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <y6zS88WkBiidnZ9hBm08Dq4X92EEpKzTsUx8@talkjune.com>
Date: Sat, 05 Dec 2026 23:39:05 +0000
Subject: [PATCH v2 3/3] coda: hold vc_mutex while completing a Venus reply
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
References: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

coda_psdev_write() unlinks the request from vc_processing under
vc_mutex, drops the mutex, and only then copies the reply from Venus
into req->uc_data, sets CODA_REQ_WRITE and wakes the waiter.

The waiter in coda_waitfor_upcall() runs under vc_mutex whenever it is
not asleep. If a signal is handled after coda_psdev_write() has
unlinked the request from vc_processing and dropped vc_mutex, but
before CODA_REQ_WRITE is set, the waiter sees neither CODA_REQ_WRITE
nor CODA_REQ_ABORT and calls list_del() a second time on the already
unlinked entry. That triggers an oops on the poisoned list pointers,
or -- when CONFIG_DEBUG_LIST or CONFIG_LIST_HARDENED is enabled with
CONFIG_BUG_ON_DATA_CORRUPTION=3Dn -- skips the second list_del() and
lets coda_upcall() free req and its caller free req->uc_data while
coda_psdev_write() is still copying into req->uc_data and updating
req->uc_outSize, req->uc_flags and req->uc_sleep. A failed fget() for
CODA_OPEN_BY_FD also returns without waking the waiter at all.

Keep vc_mutex held from the lookup until copy_from_user(), any
CODA_OPEN_BY_FD fget(), setting CODA_REQ_WRITE or CODA_REQ_ABORT, and
waking the waiter have completed. Holding vc_mutex across
copy_from_user() has the same lockdep relationship with mmap_lock that
coda_psdev_read() already has with copy_to_user(); the locks belong to
separate mm address spaces as long as Venus does not recurse onto
/coda. Set CODA_REQ_WRITE after the CODA_OPEN_BY_FD file lookup and
wake the waiter when that lookup fails too; it then sees a NULL host
file and coda_open() returns -EIO as before.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Corrected the changelog to describe the signal-interrupt trigger
  between unlink and CODA_REQ_WRITE (oops on second list_del() or UAF
  with list debugging and BUG_ON_DATA_CORRUPTION=3Dn), dropped the
  inaccurate timeout/post-CODA_REQ_WRITE wording, and noted the
  vc_mutex/mmap_lock lockdep relationship with copy_from_user().
- No code changes.

 fs/coda/psdev.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/fs/coda/psdev.c b/fs/coda/psdev.c
index 3c3148588..6af14a87c 100644
--- a/fs/coda/psdev.c
+++ b/fs/coda/psdev.c
@@ -143,7 +143,12 @@ static ssize_t coda_psdev_write(struct file *file, con=
st char __user *buf,
 		goto out;
 	}
        =20
-	/* Look for the message on the processing queue. */
+	/*
+	 * Look for the message on the processing queue. Hold vc_mutex until
+	 * the reply is in place and the request is marked done: the waiter
+	 * in coda_waitfor_upcall() unlinks and frees an interrupted request
+	 * under vc_mutex.
+	 */
 	mutex_lock(&vcp->vc_mutex);
 	list_for_each(lh, &vcp->vc_processing) {
 		tmp =3D list_entry(lh, struct upc_req , uc_chain);
@@ -153,9 +158,9 @@ static ssize_t coda_psdev_write(struct file *file, cons=
t char __user *buf,
 			break;
 		}
 	}
-	mutex_unlock(&vcp->vc_mutex);
=20
 	if (!req) {
+		mutex_unlock(&vcp->vc_mutex);
 		pr_warn("%s: msg (%d, %d) not found\n",
 			__func__, hdr.opcode, hdr.unique);
 		retval =3D -ESRCH;
@@ -173,12 +178,11 @@ static ssize_t coda_psdev_write(struct file *file, co=
nst char __user *buf,
 		req->uc_flags |=3D CODA_REQ_ABORT;
 		wake_up(&req->uc_sleep);
 		retval =3D -EFAULT;
-		goto out;
+		goto out_unlock;
 	}
=20
 	/* adjust outsize. is this useful ?? */
 	req->uc_outSize =3D nbytes;
-	req->uc_flags |=3D CODA_REQ_WRITE;
 	count =3D nbytes;
=20
 	/* Convert filedescriptor into a file handle */
@@ -187,12 +191,17 @@ static ssize_t coda_psdev_write(struct file *file, co=
nst char __user *buf,
 			(struct coda_open_by_fd_out *)req->uc_data;
 		if (!outp->oh.result) {
 			outp->fh =3D fget(outp->fd);
-			if (!outp->fh)
-				return -EBADF;
+			if (!outp->fh) {
+				count =3D 0;
+				retval =3D -EBADF;
+			}
 		}
 	}
=20
+	req->uc_flags |=3D CODA_REQ_WRITE;
         wake_up(&req->uc_sleep);
+out_unlock:
+	mutex_unlock(&vcp->vc_mutex);
 out:
         return(count ? count : retval); =20
 }
--=20
2.53.0


