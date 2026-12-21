Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897418;
	b=1IsHfqOS2J+hiLNG06urWuGnV+yZocsUgDMY9vwasGOOl0pMe524WOLTxcQ1xlYi3zXt
	 vN+RUz8qATohOrHFOr3ZIaNlWdg0uVbUOKQGYEd9JSP4FQfb+gCh/AuhSDfp576kUzH23
	 lK2SEi49n6VnMEl8gSWKspCTzAbzcLdx22TS9Xg210OY8tbMKnEOAKce7lj5chuoB7yBR
	 0XqLhKparzcm365Aitf+LRzX2nXB8efTncwiIVl9y0WNFKoUMjcA5WpYLZuezCHfKISIF
	 JucG9hYgQXGl/BzfvmbM1XrExOQBEKB3DT0amXpcUiXuRYT/5sTZQFQNI4yZISgNp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
	b=mdihmgbTv1b5R1t4Bo5O9WoT5dzfnVINmBCK6SJ9Vl8iNbyM7IjoI8KJTViLRq53uc6W
	 B2QbUziGy+V0r5CyYdAYss3mL1QmJsi4Qbq9EU3Fmm7Li6c2PdX/Q0BcIdgKAy6Js0/xS
	 RIOlIBboXIvsLcbI94RQuo6CxVDL1Ix+0vHaSEO74O6kyjuYRdpjK0AJWqW7mBc9vetLz
	 dEXvepfxt3B4NrNOHg4y4/94768uhrYg+uQdQ5Nl/1/nboYyXwT8LcrVx+8/TAk6xrO2q
	 GR1MiVqp3uByJmdkuHQqPOiZnAYvNz67O2ESuhsOIq7qZT3lR6yfzVuuAfXaER24+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4qP70kD;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8397F606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8397F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4qP70kD
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-580417d2c44so120236b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897417; x=1798502217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
        b=i4qP70kDRpWyE3tLfFyRf9eyEWAPiADcuxJrU5pe0/bR2Zt6ML9etn1ycTw6YzxCpm
         Bp9ExYqtACf87q7vJEBbeqx8/2Pa9YMBsi2kVKy5xIr2lXC4dFJZv11oGd2mQ0/I5iYh
         IL6miQ/9hhEUznnM9ptv9hsKPC9NX4P/ZPaYvmBWD5qlRiSzfD+H+T99UDicJzBd66+J
         mOKKUyDdRBwpywjFirRn3VrhihzHCRqQUOmGQR/9LjbUc2TvgsnlL2/ECDygPoV0t0Zs
         dcEvsi7xrYR8P25w03qZZqOMBSr+vwUy3qa/Y5NomrGt9V0NVVDPraZNsELz/6xkJxVz
         x8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897417; x=1798502217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxpaZvmLR7GvuOSSxi0Hey9kanb426omwgVfjsCvp74=;
        b=i1qk+uoND2kOz1vGewxXCzjuuB7wbRaeK9TbjjxoLzEcbKPwAfqE+Te8hTobQ+qnnj
         ++Nu8BnKVeF4dfDmfLkPjM6kpBdj9PAWfv5ebtpLs04iK8mi0nv1w3hx4Z9htFJYq06p
         8iG9nwuQtOdYZRhfHI14E9DTUZlhUBbsjJYl/Cvq1Pm7bplcr5JYhgnyt72DtCTHzWX7
         OeGFOoCeRpGZwgJSF7oGtIjxqQIWD6uFxtmwdeOr6CEDQ11n3ljGw8G4GdeLUnF1zQni
         WVWoEVYaJtm3bO3xuatL3/5/YewSRZvXEJkOSjXcg3fKoSTL+nfD283AwK31V9XBJw04
         biMQ==
X-Forwarded-Encrypted: i=1; AL+hErGNF95lju8N6POTghoy8PzVttQpgee0Fm4oCDKFkuWDZUSssYdOoCp6Qsmsfg5IBFGoidShAuruRAh4RF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdz3gXzAVEIBLXazT0Q0S+KbIVLZUvbUFznZg8AjSMFasK6GOt
	KGouSoxKOU66MomsjAEcaZBA4+jYt3bg9ZBPWpFs0zz5Sb2f6uegeK7L
X-Gm-Gg: AZFdTZdkMHefo24CtalRhh3/Ui5UF9S9HiaSLJ7ECsFhsPqJxlqZpL0ks7RgZvyT4bC
	Vbu7zCbFlJ2L0ZrvR4WzB2tL83dM/+UVevy7+YLv84OaCngVTeWFaMxbDu0hdnjFwp1gKFvzb5E
	UZBN0JJgpnbFpv+lpBHTgpycMPwPiqW5q2RXs/J337tbkSORRhZdapwYof9Swy8Zcr+Zk6zkfja
	xu5+Oz7eNISdAcohGQGCcFD8ksnOIVPF5kHG5vpelYFKZQME+iCIGeEl32zUYo5kg/7f3rjZ0wY
	pSA9gaTnZ8AVBawMKy+q/3WgmeRu95AWQPcPaQjbsH1jiX31RyrnqrbinyYh7K1fr5S5kg+0EE4
	hwHM00Wrm/Vwj2KZOAwupIHrBND67BgiWjEH2yqyhx2KtLWkjvPsdV82reRAZZnOfU9xiRUWIlg
	7mCTXz1i4Re/fNUCDvMpgV46sv0rJF2Ns2oE7nnRGVT4HfkK6VlHfodQy5EgUbkINQVjV686FQl
	7+SsYvkr1TO+s525NSDuogC2V7b7rVeSke4dVZ9s48LVEn4CflacQZfagjevpIZq5UKtcMzwECe
	1xGBFeCLPtcvLPPHDZ6nEMRw2J8Cj1Ixo1ef7ZwoduT3i2Y0zesbI/63FOvOwpzgzlO3xzuRUH+
	tbNyEP84dg+VF48O8tgB7qxz5RwiFRVjO9K0TB58=
X-Received: by 2002:a05:6808:1a0a:b0:4d5:295c:a82f with SMTP id 5614622812f47-589a3976294mr288243b6e.60.1797897417569;
        Mon, 21 Dec 2026 15:56:57 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm5898489b6e.0.2026.12.21.15.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:57 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Boris Burkov <boris@bur.io>
Cc: Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] btrfs: tests: fix return value of merge_tests() when no ref head is found
Date: Mon, 21 Dec 2026 23:56:54 +0000
Message-ID: <20261221235654.1021226-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In the first three blocks of merge_tests() (add then drop, double add,
double drop), the check after btrfs_select_ref_head() prints an error
and jumps to out when the call fails or finds no delayed ref head, but
does not set ret. At that point ret still holds 0 from the preceding
btrfs_add_delayed_{tree,data}_ref() call, so merge_tests() returns 0
and the sanity tests report success although the test has just printed
a failure.

The later blocks of merge_tests() set ret = -EINVAL in the same branch,
and the other tests in this file return -EINVAL there. Do the same in
the three blocks that miss it.

This was found with an experimental script that looks for error
branches that jump to the exit label while the return variable still
holds the 0 of an earlier successful call. We wrote it for a research
project that turns review feedback on earlier kernel patches into
search rules. The hit was then checked by an AI code review agent, and
I confirmed it by reading the code.

I tested in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c with
CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y and a test module that puts a kprobe
on btrfs_select_ref_head() while btrfs.ko is being loaded and makes one
call from merge_tests() return NULL. I did that for each of the 12
calls of the first test round in turn (6 call sites, run for metadata
and for data refs). Without this patch, in 6 of the 12 loads the test
prints "failed to find delayed ref head" (delayed-refs-tests.c lines
408, 458 and 521) and the module loads anyway. With this patch all 12
loads fail with -EINVAL.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 2b34879d97e2 ("btrfs: selftests: add delayed ref self test cases")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/btrfs/tests/delayed-refs-tests.c | 3 +++
 1 file changed, 3 insertions(+)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/fs/btrfs/tests/delayed-refs-tests.c b/fs/btrfs/tests/delayed-refs-tests.c
index ccab45d849bb..c3b9b8a8e40e 100644
--- a/fs/btrfs/tests/delayed-refs-tests.c
+++ b/fs/btrfs/tests/delayed-refs-tests.c
@@ -406,6 +406,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 
@@ -456,6 +457,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 
@@ -519,6 +521,7 @@ static int merge_tests(struct btrfs_trans_handle *trans,
 				 PTR_ERR(head));
 		else
 			test_err("failed to find delayed ref head");
+		ret = -EINVAL;
 		goto out;
 	}
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

