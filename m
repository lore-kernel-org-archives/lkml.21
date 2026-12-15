Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322040;
	b=lkASh56Z7wsIsCPdmGYU9nMxXgduos9dNe2JeEKG0+6nEItYCK//5cccSlcJI+lG9UZu
	 pbgqdhJ2jQfCpgfHxr9yqsX98EBz1hlsvKdHm3xkBGO2WItuLyhq9uRmOgJ1cFKpnm7kl
	 O8KNuruQpR5Gm8GAdmgwrh86QVfuCcC8bnuFl/djQXv31b8MpKdQq0XyCTW2uTXvIehgo
	 iTasK01QvqEMMbNk9OaEQ8b24DlEInuiv9gSby7tgxZH5fouztpzEqvpT8+5VR9MEswDA
	 Htgms+sjmnXbQIG8weTV3aP+xByT1VSPHWaJnTy3znNIuA9mBE3QvP8zbnuf1TmmFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322040;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=E3OV5ldVOmujJX2Kv8hf9fOXqwm+Lx3z7uNha815xwQ=;
	b=pPuzgXtsWyNNMp5ZgtJDI0W8t4fxhYSiW6zf9GEoQcqsYpj8LEtECE1Vf6tdYNRxVO1W
	 BUHALfbPFu9D+rUrTyrzw1GUUjkTZrr5hzNRRQudyDPGKGAtG3RhxVzs7AYdgiIbsDHXz
	 K84aVp0uqWoKZns5ZRnZK/Iejgdl/Zi9INlzHbY/nJqEqR4pqmwUaFB3KyDz/bpBUy9En
	 W+R1G0/u9XXXWZWUFO+VnY4m0XEYU2PR2CkAxRCBeUZeEYjCKQO91vng0z6IXy5u2020U
	 81EqDPfDCDyfKnJ5SPIhrV+994gS+pKRuOGfmQspbnj0/d/gytSnt+HKn3qsYvSFKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2p1WdfOg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gPodHocs;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E00E606A322;
	Tue, 15 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E00E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2p1WdfOg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gPodHocs
Date: Tue, 15 Dec 2026 08:07:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E3OV5ldVOmujJX2Kv8hf9fOXqwm+Lx3z7uNha815xwQ=;
	b=2p1WdfOgKJ4ztJA89bE22+5eGlcpf3jeDFuvLLfnfpNcyY+p+oxo2FNqoNePI3tNISXplI
	iYARgRy6posfUcD5QiTQn6sY8u5ZKa78hVSy4NNdx99ID7fHExci6WVn0qLHotzYaz2Ijm
	bNQXAMxzCRyCzoesZFBozB6y4yxOhWAUum0w40WRLLm/XSqiWApPQ6/Li1te2QQhaWz3tt
	0VMG6wupkhWR2Ev3QRTDl7aa2Q6CGh2HXHhwQnxPazc5SIt9/fte+w+snYBNFr6q5BGGqI
	8/9RGlkm8/TFnFSv6ezvYPLC/ciLdh3DbGPomWN72300sywJLa+/8HADRkiz3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E3OV5ldVOmujJX2Kv8hf9fOXqwm+Lx3z7uNha815xwQ=;
	b=gPodHocsqnOkt+rnWWha5Mov/HyyUZeg7u30ZA7sEGHB7596lals3n179Ip+/zXFw0bNEP
	GsZW/XMlf3y5+JCA==
From: "tip-bot2 for Priya Bala Govindasamy" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] rust: sync: Make `GlobalLockedBy::as_ref`
 unavailable if T is not Sync
Cc: Dylan Zueck <dzueck@uci.edu>, Priya Bala Govindasamy <pgovind2@uci.edu>,
 Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <b3cd79f567b83712155bec1a32a0e1fe174e9b1a.1791594262.git.pgovind2@uci.edu>
References:
 <b3cd79f567b83712155bec1a32a0e1fe174e9b1a.1791594262.git.pgovind2@uci.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732203683.3375513.16212491962879513795.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     1e050a2339f610f3dba0533119cf2207d0a868f2
Gitweb:        https://git.kernel.org/tip/1e050a2339f610f3dba0533119cf2207d0a=
868f2
Author:        Priya Bala Govindasamy <pgovind2@uci.edu>
AuthorDate:    Fri, 16 Oct 2026 17:18:56=20
Committer:     Boqun Feng <boqun@kernel.org>
CommitterDate: Tue, 08 Dec 2026 13:49:31 -08:00

rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync

The `GlobalLockedBy::as_ref` method allows `&T` to be obtained from
mutliple threads even if `T` is not Sync.

This happens because `GlobalLockedBy<T, B>` is Sync if
`LockedBy<T, B::item>` is Sync. `LockedBy<T, B>` is Sync if `T` is Send.
Since there is no requirement that `T` also implements Sync, it is
possible for multiple threads to simultaneously obtain references to a
`GlobalLockedBy<T, B>` and then acquire `&T` through
`GlobalLockedBy::as_ref`. This can lead to undefined behavior if `T` does
not implement Sync.

Note that a reference to `GlobalGuard<B>` is required as an argument to
`GlobalLockedBy::as_ref`. Therefore, this issue requires that
`GlobalGuard<B>` is `Sync` which happens if `B::item` is `Sync`
(for example, ()).

Fix this by adding a trait bound to `GlobalLockedBy::as_ref` requiring
`T: Sync`.

Fixes: 8eea62ff94f4 ("rust: sync: add global lock support")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Assisted-by: LLM
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/b3cd79f567b83712155bec1a32a0e1fe174e9b1a.17915=
94262.git.pgovind2@uci.edu
---
 rust/kernel/sync/lock/global.rs | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/sync/lock/global.rs b/rust/kernel/sync/lock/global.rs
index ebb1052..76602d9 100644
--- a/rust/kernel/sync/lock/global.rs
+++ b/rust/kernel/sync/lock/global.rs
@@ -161,7 +161,10 @@ impl<T: ?Sized, B: GlobalLockBackend> GlobalLockedBy<T, =
B> {
     /// Access the value immutably.
     ///
     /// The caller must prove shared access to the lock.
-    pub fn as_ref<'a>(&'a self, _guard: &'a GlobalGuard<B>) -> &'a T {
+    pub fn as_ref<'a>(&'a self, _guard: &'a GlobalGuard<B>) -> &'a T
+    where
+        T: Sync,
+    {
         // SAFETY: The lock is globally unique, so there can only be one gua=
rd.
         unsafe { &*self.value.get() }
     }
