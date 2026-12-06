Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555244;
	b=jylS9CPYKfO9f4LlsR3Z72EfZJe5466GpjipfnHe4fdvjH402WZHNMVsuMI1HM3am+Im
	 gnaU5pjsRNcEyIYHWKXKreAEwmZSoz2yt7YkJtD4Q0w3Lekh0jjNF+IrS+npYqEyDImeS
	 2363aknCQsioB7PnyARrdB0GBbWaygQ4QGZWsLNYHEztg5x1BcFYN5v4xQR88H4s8me2p
	 8evkZrv0YUvOOGlM2SbGHkNlAc3j3cUP0XLwujKB/AgxKrCEw3VzBRpnuGbp9jLDVQG2v
	 zrCMXm+pB+xQ/48H+4PeVOX0ncZ5Du+zeyZKEgE3PtSoPZ+3hS5QHezUQc7jRo/AoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555244;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=7JvAKnBKdfd1gEbzO1HBJuhac9nfbJQVXxg1+VBEbyg=;
	b=RhSWtvomTGlHksbKdpT6r2yuaKnmUPdu3hb4fCXN/XYsYzw93AOHi7Xdku4yD6BGRb7x
	 docQrdc5X5rIdGLxYTipN+HYwzp+qKA0C1AxvuoMw0ziCnUUXRtuZ3YWqeLeWR0cwtdjZ
	 NtRMHYmBMisW/dJBmYsOHKdmxQiqDCTyehGc/ql50Its47nq0rl+FRmbas51wLieB6rRi
	 s11YRN95fZbFzaXNHonrOC8SHw73VXmDB4U8UQCFEGeHidbCFz7PAccV7A45LfGCs0y1W
	 N0WwHwcUVZVBWdt0eqrIJqfMco1mrImkNFGUeasaByNNgcbS1N896n+yb9JLLqO5siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UTfS6QIS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zYXx7tYW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6B2606A321;
	Sun,  6 Dec 2026 11:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6B2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UTfS6QIS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zYXx7tYW
Date: Sun, 06 Dec 2026 11:07:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796555235;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7JvAKnBKdfd1gEbzO1HBJuhac9nfbJQVXxg1+VBEbyg=;
	b=UTfS6QISEbyK5jN2vww/0PIrGaLsPATfL6G2bw1MCHK4lWsi7kPUY5dXVaiH8T0UgUL6Bi
	d1F41TVmHXpJ3fKKEtulywQkobyxGM48FtNbNpIs7HLLOfqggILzP++tMbkmAIG4mgA9m3
	ERlLupwhyYFo+c08Karw0bgJNIiKB+q+McVGhXJkOdPCDT2qAjH9Xxc04hECMRKvDCw1Nb
	QAjVKUe09/AALhF9Rb3Ptrm6ctUA5BAJGg81kwlzNl9fj+xZ8wyiKdB/RK9G2/Z/CjxnCG
	u2RvsX+Ki1jlj+D31UZkEOU5T54Ju7U2XSD7yIQg9Xnzh77L4P1kJYMV2iAEPw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796555235;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7JvAKnBKdfd1gEbzO1HBJuhac9nfbJQVXxg1+VBEbyg=;
	b=zYXx7tYW3K9Eiz2mY8mQfsjlJ1Bjtc7KFSMUrtIjqPjqggQEUhHTAVjpBb5yNyem2wtwnC
	dwfYscdU2ujWfXDw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/vdso] vdso: Drop the old inclusion machinery
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179655523309.2286038.4995390525601678357.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     0ef5df43c14cb696be5c22964a8e01ea7c6feaa9
Gitweb:        https://git.kernel.org/tip/0ef5df43c14cb696be5c22964a8e01ea7c6=
feaa9
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Fri, 04 Dec 2026 08:30:36 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:03:03 +01:00

vdso: Drop the old inclusion machinery

All users have been replaced by direct inclusions.

Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261204-vdso-generic-include-v1-9-8f4ed31bfbb=
d@linutronix.de
---
 lib/vdso/Makefile.include | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/vdso/Makefile.include b/lib/vdso/Makefile.include
index cedbf15..25aa53c 100644
--- a/lib/vdso/Makefile.include
+++ b/lib/vdso/Makefile.include
@@ -1,11 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
=20
-GENERIC_VDSO_MK_PATH :=3D $(abspath $(lastword $(MAKEFILE_LIST)))
-GENERIC_VDSO_DIR :=3D $(dir $(GENERIC_VDSO_MK_PATH))
-
-c-gettimeofday-$(CONFIG_GENERIC_GETTIMEOFDAY) :=3D $(addprefix $(GENERIC_VDS=
O_DIR), gettimeofday.c)
-c-getrandom-$(CONFIG_VDSO_GETRANDOM) :=3D $(addprefix $(GENERIC_VDSO_DIR), g=
etrandom.c)
-
 # This cmd checks that the vdso library does not contain dynamic relocations.
 # It has to be called after the linking of the vdso library and requires it
 # as a parameter.
