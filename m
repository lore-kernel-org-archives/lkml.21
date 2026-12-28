Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469074;
	b=HsQsScFcl9eG8RKMfrpbiGDVnRm6Yec+mP7eiq2Ax5NMXShRuDUhP6GkUZG7nkPQU3Ac
	 ftWA0bB6G9onDI5Z3hL5EtMEtllJzUZzL3GN7cPoZNCiayWuA0ZY1FObmRSuWXBYTg92K
	 MFd7fgpw9vKppaUFVsqjmNlH1Nj2EF+sDrfzwHGP6U6kek74uGNdrEmPviMrqbKv80F6R
	 EWEMTrmyG/up13lvZzRedkZCvGtvfQq2T7qJ58GCiRWoD3uq5QPPB5m4+3ZtyVBePvoNj
	 ErJvMXHOX5yyfmikwAWhlRDAa0l11q7lEpr8GVpVP7E9+vS0uFq8ms4xAAeWUvNejcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=vNe2kusiZvpiQVfqe6qiHbPKyQB9gibzm2SxetVfvLg=;
	b=aPZ8atQLTkvUmYsjlphtprIb2KMcOyMbjKi1G94LtdYWhiOwaoFwf+WyUzCPlRRXcuXt
	 cXH1Y1zHnCBuudGT8vp78cdL/q6HOKgdWa9olrk5Er7o41m26Pze7+7fiGGGytQC7z3hx
	 BJ10cFg9h1saAJDqabz5sS+TwRataSpKyltx3bvd5Iy3wjQzdy7QFPlqvd57gLuRkU+QY
	 dJW/Y5IoAtaTWTTo8Jui7T79Q3WetnB+RfIkhjay+cExWJunCGZ0G9gcpU57fLuR4IWQ6
	 2l1LV3Vc4TfgaRXiEBLX3OvExnQqWuzJiRI9j3sFD8BO0EhoKPMc8hkEPpO6AjMXZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bx5Uwx2e;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9629F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9629F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bx5Uwx2e
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5671958eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469073; x=1799073873; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNe2kusiZvpiQVfqe6qiHbPKyQB9gibzm2SxetVfvLg=;
        b=bx5Uwx2ekuj3jFD3hxo4lKsa9y9vSEiVjTsvY8Grea33BC30lGJCJXedQo2xXdBaI2
         CwvzghAFdDxj6o7hlDY6anCZjg0LHmp2JY/fxf+nhcVcI8Nek/rnG36+8G5DLW53+dW9
         FwsAfr5KtVa836/sE43UMVL9OXVftwgNRxyscfNaLNu+6aYZ/5kCdkccd8tBCM1f1hdP
         hqUUbQ58TgUdDgV7XO3/SMQyNDcr4oVQ7NhxbngJB3ppGCc2iF6hkMaOFaRzBdfXFvkt
         G62FqHzu1b+yyTLXVvAd5gWF7C0oXjk3SRs7WEhu0kK6P5yZ/NV+HmuSK4doOhpbLhMV
         Zsyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469073; x=1799073873;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNe2kusiZvpiQVfqe6qiHbPKyQB9gibzm2SxetVfvLg=;
        b=a5a5O8gh/P/clFQiHfG7q7fLdNstSgshoB+qOezsQIvDeBRZS3b8PIKChkNJP8zxkJ
         B8zpKfv5gt1D09jQxH1zlorZ2/8ef6lquUt/uzINtZK9/E8hs3sOVqUKLuOwjotG5Oq0
         tfcNEtOE2pJ7+tfDVItwTnydzdtJmJxwoHzI+bGUJyKahySrcu0BExsmvw/R7/IIjR4t
         ISN6kWX4d9+80ar0e0Mky8BXZv3CVl0Rjl/4LVRqQC9Uq2CKSx4xOYhlNSS/zheN7hHF
         6Di9s7SPsceEbdCf+8lfoHm9DVVdoV2difzH/7IY6xR8Yy/TryVXslmZKWRhHbaJRVHh
         b+Gw==
X-Forwarded-Encrypted: i=1; AL+hErHmsm0VbfbOMPlbFXZMJpfJ2G9RgCjq7n8g91fFa5TGoCT3+u0LuUKiJ+vl1+j3DCSPUHK5/WNmzaaNI2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uETiX520M7OICfWZzpxOgyx7IfNEytvp0C7TzkU6hwA2ssSVRB0
	fxV6kZNiV1kmQ8wWdwpMqbiYBYqNzFh4tfW4Y4+xMpw68dVRsCf9werA
X-Gm-Gg: AZFdTZfeYNCamsVx767HWEDxRyOFNADnuD0HUsvaliHYwAbfIuMeNbXnEq5G9ACqmMG
	Hk+JYknsTo/rZ3ukSZ3lsgazEVyc5rIcGkMQaxe/1KxB4+mYo3E5Koghv+d6P5sH0fx0M5BV68T
	s1fIAiMugw1v8cwPojpW6OBfx+QsJ8rvpFMYo5IGmvGbl5OqTaHguOiNOjq61I1i6ZzlDVeC/jE
	Xz86ETMQz4iSpY9EqJH9j5AqjIeGyMIrk6VORy/Li/H4f7s/lpkdhirKlq4UtduLe8hC1uj+bZp
	BIfk9WP/WAIUqCsqxWtVnOUFXD9BO+9xyrNfnJpkdIB8oLv63+bHTPtq9jF/xQMuRLzvwNv2FuS
	FHRws2adM1mY/ie8vQ6Vj8Trie7bGHMxqirZ1WXhTWCv6+05sAOgtAIzSnuq01CaETvfFYm9Mfn
	4cMrVdTB0mjgs+FPyKpmPvSM7fLl81RBczkulDF2CWwhUHtOKl+HN50+SzY8sCGSODkwhctDFeX
	vGQryv8xgev5S+D9hGzg/fYCeRHsS5ixthPZAqbfMJjTgtB5nOyfSoetJjmnDh0TPnX8q3Dxoey
	fLsOgQ/O0Xt66mct1anlcNtufW4D6W0ciCbtd3pSs6/uZBzrMa/moBWUiuaRSk0=
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr27243604eec.2.1798469072327;
        Mon, 28 Dec 2026 06:44:32 -0800 (PST)
Received: from [127.0.0.1] ([144.90.87.240])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm51230633eec.23.2026.12.28.06.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:44:31 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] afs: zero sockaddr_rxrpc before looking up a peer
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Mon, 28 Dec 2026 16:44:31 +0200
Message-ID: <179846907141.975.320628451168647309@gmail.com>

syzbot bug: https://syzkaller.appspot.com/bug?extid=a48ba6309a042eb2d7ec

afs_merge_fs_addr4() and afs_merge_fs_addr6() leave part of struct
sockaddr_rxrpc uninitialised, and the rxrpc peer keepalive path reads one of
those bytes in udpv6_sendmsg().  The patch below zeroes the structure.

Reproduced on v7.4 with the syzbot C reproducer under KMSAN.

From 7db42090a1f7b82ddcc8cd48129bba55bd5225ce Mon Sep 17 00:00:00 2001
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
Date: Mon, 28 Dec 2026 15:47:44 +0200
Subject: [PATCH] afs: zero sockaddr_rxrpc before looking up a peer

afs_merge_fs_addr4() and afs_merge_fs_addr6() build a struct sockaddr_rxrpc on
the stack and fill in only the fields they use.  srx_service, sin6_flowinfo,
sin6_scope_id and the padding in the transport union are left uninitialised,
and rxrpc_kernel_lookup_peer() copies the whole structure into peer->srx.

The peer keepalive worker later transmits through udpv6_sendmsg(), which reads
sin6_scope_id to decide whether to set fl6->flowi6_oif, so undefined bytes
reach the routing lookup.  KMSAN reports a use of an uninitialised value in
udpv6_sendmsg().

Zero the structure so the peer address is fully defined.

Fixes: 72904d7b9bfb ("rxrpc, afs: Allow afs to pin rxrpc_peer objects")
Reported-by: syzbot+a48ba6309a042eb2d7ec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a48ba6309a042eb2d7ec
Signed-off-by: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
---
 fs/afs/addr_list.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/afs/addr_list.c b/fs/afs/addr_list.c
index 73195d7..4012bec 100644
--- a/fs/afs/addr_list.c
+++ b/fs/afs/addr_list.c
@@ -283,7 +283,7 @@ struct afs_vlserver_list *afs_dns_query(struct afs_cell *cell, time64_t *_expiry
 int afs_merge_fs_addr4(struct afs_net *net, struct afs_addr_list *alist,
 		       __be32 xdr, u16 port)
 {
-	struct sockaddr_rxrpc srx;
+	struct sockaddr_rxrpc srx = {};
 	struct rxrpc_peer *peer;
 	int i;
 
@@ -327,7 +327,7 @@ int afs_merge_fs_addr4(struct afs_net *net, struct afs_addr_list *alist,
 int afs_merge_fs_addr6(struct afs_net *net, struct afs_addr_list *alist,
 		       __be32 *xdr, u16 port)
 {
-	struct sockaddr_rxrpc srx;
+	struct sockaddr_rxrpc srx = {};
 	struct rxrpc_peer *peer;
 	int i;
 
-- 
2.34.1
