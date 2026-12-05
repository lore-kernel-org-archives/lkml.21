Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450168;
	b=0kMTeR7YLyZNKzsG++sZS1q21TKAv0gPZH/GbkAKtkS4fOY2I/gG/itNO4Cdtu5gDzM+
	 vlZwdRIsz0cP3NGRQTtW1189R3r64y44qiAxhy6rUkxwxPHTKE5NjhBd94tD1bFZxG7qa
	 brsTB00cV8TtK+ysUpB1s8FAQAoxfhHxhKFkd0IyhGOkSkXkzEX33DCip0onYHW/ShBUp
	 3oRalwXELU+7+e+mffm1/YSRdPq88dtRogq5COaeoWTYT6nQzOziDJQiw9xfaF6XdhWDm
	 d/lJEyfVRDJw/QTXqHASV9i4I/o1S7E4JaSS5+GUGjJVenIUJlAdMorTmiLOWSQGMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450168;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=;
	b=PCEjaF6HQKSEw7sK1eUEMJL17wKzx5I8vew6gZe1/oy1hB6TQkiA9Jy1ppx0EzPZzvoz
	 1x/vWtbDcZBld8TWvlVn8NDBBigxmiisvOXe0Vw+adO+N2aa8lyQafSUO+kMPeumUcT9L
	 0r1dVMyaMLCTibJucnWZSZOtgxz6Y4x7HJSNhRbhOHbC52ZBC3SnTT3MHQHnQGVUkP46B
	 cOCVbskpK7syLhodiTNwuO6pGCw+V/eM182miVHzcgrc3I84weaPFhOi5PMaZR6rmF9Hu
	 pZD9wUJYWb0QgzMlO7ZM4cuF2RDM4W8xV9+d4SnLTS4zB6m0p1iDi7u1Ft2SlauGeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bVcG+sOZ;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WSbmDast;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E21606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E21606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bVcG+sOZ;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WSbmDast
DKIM2-Signature: i=1; m=1; t=1796450167; d=talkjune.com; mf=PGIxYXVqeXR2
	emN2YjczYWpncXZ1Z3VqcTJseWd1YXZxbjR3YjRod3dxbTI2Z29tcm8zb2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:Zzgdp0De2DxmUjf/5WlUU9BK9qWdWtnEd+4faYX5xPsKlpnAeTTT
	J/2aH9XADOrjTjV80208jsMIG6E65kE/JSwfFgQkKA3anbXej+M72VXLYiAPXh1HQjcREPov
	NQgyXZMp6Vahh8pgrEoBcftm3rwoPFHVjF0xu155XAgyehVzns/rEyNThCoKykTBrfKrFjCZ
	9eYw7DalWZ0HMaPDOQyDiZcFicnGBN+iKwrinrYizrQjN0ZgvUaX+RvCLAHPXtG8ogPGVF0p
	5lNpm616+Ox/J3WjHW3WOgevEkr+nz+P4O7QVMKVKpMOas9rn7LMDGumm9tge5hqY4VioTYa
	jA==;
Message-Instance: m=1; h=sha256:SCFXLI42K0hlQoYJcLYR++BfkZj1Tmh1zGXEDn9w
	K5Q=:CLylOptvapvf4bLRtvWfgt4tgmu2zV+LiLX3GtNOjHk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450167; x=1797054967; bh=
	JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=; b=bVcG+sOZTiZkP60KILDA5GGqLxj
	9NDdzQ/DhAKGLh7wt2SJJfpTxUgvFvarUkO3cGWy2Bcd21JnonXN3gUfD50QqTpeYl7sbInKWsu
	pXDAxqdUGSS5YbI9kHst706RiCkOtsBzBsIZqk2vXbh8QP3VRP9KU6RbDdnsKuLjTHBUC7M6vUx
	fUuiXj1N/P7K3Pxbcfj4x/MZsu4ZWDAI7J+hydlXpR6VzXuJHatP8smeyKDs7zoACNEczo4ajfr
	qjVUZlwtwtvOQLzlR5/q8MBAZOk5f+kqt6LH/I6IPov5UIpLsEwTsCg81s2nzXthBawU4jdisGe
	RUPzqtIU60p47hQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450167; x=1797054967; bh=
	JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=; b=WSbmDastF7vV3HBUyYbUD94D6Dg
	x4FHKO/Y+pFz4vRkYpuYwoSgYVthCtCQnD6L/8nHhadCdukI8eDLKSKMPXMs5kAzIOw3YoowGxp
	NTvusETXAV0RAa4++azu652mRJZBgy740cpwUjr3pFvDwGaJC9WlFU3nrL+buWEo6EoF4cjUkfv
	LWiRisAEG/1wuuw7eKXbfovWD8bz0ay6X8r4+fwddOZDZHLGpNP2qVz5SU+fxoP+WARdmXvpCge
	RXzojfGoWrAmeCfjEvYACgsHYpxYGpTBwgeFcD1/45McziTSOtHdrMBNnFcxSK2wBAUF+2PkoxB
	T7Sc1k6mnu3F57w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <fKbA0ovVa7OEYjBH989LuXL6qNRoi1uLyuzm@talkjune.com>
Date: Sat, 05 Dec 2026 05:56:02 +0000
Subject: [PATCH 3/3] coda: hold vc_mutex while completing a Venus reply
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
In-Reply-To: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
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
not asleep. If it is woken by a signal (SIGKILL and SIGINT are never
blocked) after the request was unlinked but before CODA_REQ_WRITE is
set, it sees neither CODA_REQ_WRITE nor CODA_REQ_ABORT and calls
list_del() on the already unlinked entry, then coda_upcall() frees req
and its caller frees req->uc_data. coda_psdev_write() then copies the
reply into the freed buffer and writes req->uc_outSize, req->uc_flags
and req->uc_sleep. A waiter whose one-second timeout expires between
the CODA_REQ_WRITE update and wake_up() frees req the same way, and
wake_up() then runs on freed memory. A failed fget() for
CODA_OPEN_BY_FD also returns without waking the waiter at all.

Keep vc_mutex held from the lookup until CODA_REQ_WRITE or
CODA_REQ_ABORT is set and the waiter is woken, as coda_psdev_read()
already does for its copy_to_user(). Set CODA_REQ_WRITE after the
CODA_OPEN_BY_FD file lookup and wake the waiter when that lookup
fails too; it then sees a NULL host file and coda_open() returns -EIO
as before.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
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


