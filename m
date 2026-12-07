Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614053;
	b=nQYNjoAT5+QVlxOMmA7LGSS1L/8Om6jZAjYSPtTirSvLEZ/t6S1asB/Lsx9CUuILP9TU
	 ED3KgqroVeoqvrnsDLC0+7hlfngmrrPciGNZj5TFS762F7E+sNy0Bm8o8Y39RnzaR9WJS
	 5oX4VLkhplRsfhS8Wzr5j2MsdKaSGs60ROJjyyuUFdkI09sPptYfi4R1O9eBDRNTuPrfR
	 9BThABOHo/7e8TraB+/gYI9AVwUn94dR3rSwnBNgaSrkfq89eKFlPQEiZvDVpZRTk2w8o
	 6kSYHbKserC7CHmBfPT3bOF4HCLtupZsDaNlEKT7r+0zkz4C7eA9BsVplE9pWsTbWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
	b=UIYLetNJsSUexIIzMLjZRr9c4SfbIoovepfIkRwUP7Kb5ztOVW+MacqlWeUK0MW2pfOp
	 gDDz/OdvIrlxJtZPHLFAfgydeKLNi0Kpq+BpxPpTw63G9f1fNcBCBbmYuHfkoDTdB+5Do
	 E6EMiWKkoUacggJvl0med5NLUxfw4AFODU15AqPnmwSJvIbyaznFXqKEmcKUYV6GRWmEn
	 vh1kgnpIlg7CKvwRvcGIkldJH2zDxxXVX+l/GaSq7yhVFujh6ZocdIYzuJpByOm0vvTjM
	 OVWJ68a93K/4hSukoH8BRHTAysUem6bZ1TIWuOQaJEv0FnV7svQ7M6wvG8ZJ7rEouOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e5GIHWfX;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DBF606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e5GIHWfX
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2243922c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796614052; x=1797218852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
        b=e5GIHWfXWvI3GDSoAp2cDRPmlodzXoskp4CXwNx+CaCTOV3UM8H54Fkfo7HZb44r35
         e6mRTdw13XMuQwrdsY4KKiNPLzj/OE4VF1H+Yr5mauuB+z5AWHa9gUOeakMBdoffilNl
         9rY59T7QNAOz167UrWYQPdD+NoPydA28lgX3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614052; x=1797218852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
        b=bsZDM9bo/YfA6wYcPhXWqyaW6Mr386LLTx5g+N5VxjGsaffxiacCcGjR3RPv6katNe
         +QC9rCLxWHNjMasin6hAjb0Qq8cwklkEZoJaPoiV0pQrWF9RRfV2x2msFQSGf924tVDQ
         Kixl9j7UTlw2TAJ5HeLq0nrGE+H/b8lY5afMnc15kebqX1bmABWU0v1u/ZDLIgYab60r
         nHd/n3DISc35U3bcRUWKeWjbehfu6R94sakEAGCrsIo5yJft+X9TfKQ5wyfM0Ozkd3BF
         IenXdwUEPypgul/JIFY2B1iIvxf+Ll1UufJuB9xT20FsCatn/eIR9Xbl5cjOb9Z8AOCo
         3PzQ==
X-Forwarded-Encrypted: i=1; AL+hErFChyMtjXHoEkQisZHefbjXvEb5BKQorxrKcCe5juxKxSqcBMTN8vQos6TDK67q/KIQ31Clkftd8Ni9Et0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R/PqO9V32Bu/Lu4gcDVUUJpkgHj2LpFm+6yDfP+YlBRJPcS/O
	6X/ubUoZEGLOETUEx61XgB4slP935UDBfqrUYyzTG5ZsGleY4g4jmRvlgg+qWh5RuX0=
X-Gm-Gg: AZFdTZc0vc8A5G+KPDAp3Ngab0qz+8yT4NVFZJFkKhpNd7LUJYEKWssB0SPoj6LzrVo
	LmtyjOnQl5avvCFrlaMAO86XRGUJl++PB8KMjr3oKa1dUod4IRELbjLMPOXLbDT7Re95FXXldx1
	x9F6E2jBmMQOxmBTetBoWIIr+7eV8Ix0ewLM+mcvKmj5350CiT4auA4czIe/rFp2wXligMx+Fk8
	x+P/t48DWkRz3aABWjo9uvWV94I1qxu6E0zr+h3ar6QAFkIS0qz8T13Lpl9u1MYueHR1q6iP9mn
	2klW2l/KqG+9XT+5wCY+PQBNOZYhN6n/2FS+2CLTuN7etlQtYFpujFhSYx5xkQY6sVDcHFFNO7E
	SeW8bNd2t0A2hbCPQjNo94JsLrIaQR1BSDWxmGxH3BdRIjH/dUIxoJRJRgRHkXnr+5MEsu1WSv8
	u2bzI1WfYOD9RTT/p+6sefD2dVqr0UrgMFaM64fwwjjij6xKs8qdDJHbpB/4ZdUi/pjjo18qsbK
	UNmYnO4c3ONM2wIJsIYusNKNRZfXDh3zzC3kAZ5hbgaIdalgchOCkEqk4WDMUQUhAsuGQdffkd5
	pX6L0olMDxGa0umAE97xi+loDp5axVWy5AGcI55p+2u8brCrKTgF8O1W7ZaCtocCdft4rS5NCF7
	QMIh2h/vW8A3ftJy6s2cZIWyjdziwfXFBKo//HlkaaDtNarmRrQTRWmyNEF4kU5hW
X-Received: by 2002:a05:701a:8443:20b0:1b5:d569:a038 with SMTP id a92af1059eb24-1b5d70ff612mr9300818c88.17.1796614051949;
        Sun, 06 Dec 2026 19:27:31 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm30203170c88.7.2026.12.06.19.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:27:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: don't copy a value a zero-length attrmulti get did not return
Date: Mon,  7 Dec 2026 08:57:27 +0530
Message-Id: <20261207032727.1944074-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

An ATTR_OP_GET in XFS_IOC_ATTRMULTI_BY_HANDLE passes the caller's
am_length to xfs_attr_get() as args.valuelen.  Since commit
e513e25c380a ("xfs: remove ATTR_KERNOVAL") a zero valuelen asks only
for the length: xfs_attr_get() returns 0 with args.valuelen set and
args.value left NULL, and xfs_attrmulti_attr_get() then copies
args.valuelen bytes from NULL:

  BUG: KASAN: null-ptr-deref in _copy_to_user+0xad/0xd0
  Read of size 100 at addr 0000000000000000 by task poc/9470
   _copy_to_user (lib/usercopy.c:24)
   xfs_attrmulti_attr_get (fs/xfs/xfs_handle.c:517)
   xfs_ioc_attrmulti_one (fs/xfs/xfs_handle.c:582)
   xfs_attrmulti_by_handle (fs/xfs/xfs_handle.c:641)

Without KASAN the op fails with EFAULT; with hardened usercopy the
copy hits the BUG() in usercopy_abort().

Skip the copy when there is no value, so that a zero am_length returns
the length of the value, as a zero size does for getxattr(2).

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: e513e25c380a ("xfs: remove ATTR_KERNOVAL")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Reproducer: a plain filesystem, one file with a 100-byte user xattr,
one ATTR_OP_GET with am_length 0 (CAP_SYS_ADMIN).  Tested with KASAN on
d70570cf8003 (fs/xfs identical to mainline 9437ee8b6cf6): 7 of 7 calls
hit this before, none of 13 after; a non-zero am_length behaves as
before.  Reproducer available on request.

 fs/xfs/xfs_handle.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_handle.c b/fs/xfs/xfs_handle.c
index 4924e676ae91..4680066a6acb 100644
--- a/fs/xfs/xfs_handle.c
+++ b/fs/xfs/xfs_handle.c
@@ -514,7 +514,11 @@ xfs_attrmulti_attr_get(
 		goto out_kfree;
 
 	*len = args.valuelen;
-	if (copy_to_user(ubuf, args.value, args.valuelen))
+	/*
+	 * A zero length asks only for the length of the value: xfs_attr_get()
+	 * returns it in args.valuelen and leaves args.value NULL.
+	 */
+	if (args.value && copy_to_user(ubuf, args.value, args.valuelen))
 		error = -EFAULT;
 
 out_kfree:
-- 
2.34.1

