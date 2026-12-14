Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291327;
	b=MHSC9zQFHSz+gWD9+5VROd6UyTX2nUXc2YVMX7YyRWSmbyRkArnnIqyOrc3U9W7I+xoU
	 q1a26D7zMUJBegddZx8yY3lf39P2OjAr/hw1su3FgRzdxyQz8SIHSF5y5oi0rzbt5MhGf
	 yzgo+w2DI5h+75eFQYcw/oyfGSOgGo1Klg7wNRHtPFcc7ni1m+y0J850BgzFra3t75eH8
	 GJpaIrYJOza1Drh3jHRcTy5W6a0V1lQqkyDEfKU3Z0zsmF4FB0kUjQuBoHIKRgMsx51zM
	 meY4bdFHLDToiHxQ+KA0fcazS/izP8zXS1bM6mPUmmTXxa/qgyMJD/m9VnVWoaqiszA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291327;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DMiihEyzAz95+O87w0rm/k3J/tD27JspXzgfmTHhmIM=;
	b=wk/NPg7G8fwdN/2g9pEUOMXzEbUtKgjkiRHAzfWyd35/0kJutpGa5qMVy7bl3WLyBIej
	 3B2II4dU8Kri3x8QLpP/emSSOh9CLFZLZZDIm06u7EjsWUHwSdK9d08RLxi8DkmkkpLxG
	 MSA4+E+cqXRgivtMsOm3UYUdnYUFQ6zKQ1PaET1796L7nEegKIU4g+t49RjgV4dPCW1Xj
	 K9GYB2me9KkSl/Ccqys+xP6NCXFFnkteA9WBr+Fze8pQ+XMK9PwzUeZ8MLc9BlHBiCU4O
	 RX+A9IObKBZOp7Ix+zuCA3qDgu8Ia0hBNilg1g25L6/juYnwxr7zSBN/i6VWzAOtRTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YfsRpiq/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F90F606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfsRpiq/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291326;
	b=Ukm2kFVjnivxIoPTqWx5RXU0vzefxhVMrpm42+Z0uu0hCFpWivag4Hwf1kadYJ40kzy3
	 lodiyVF7NHQpwPpbS/s5RC6idHXnNxALhDbVNWdqIR7iX8WxYdDyuhSegVEUwpfCrc2Qz
	 AFA1J5qMvGHju8Aihuk6UaTRIxA/4ins0KDR2BDdSiPfgHmz3UNwpcssw2EXauRn+guE2
	 miAsuLGrmdfVI01q2Vvyy1pQr2OcxKlLlw5t+1xJJQkUeNTxm4qukcpVesndMPtm3uELr
	 WzQp7ecqHFWGcxKSUjoXicdOP8Mg/kbvGEr0rpFLYPCTc4xJuxD74Df0Cab4GuxRA1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291326;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DMiihEyzAz95+O87w0rm/k3J/tD27JspXzgfmTHhmIM=;
	b=Xp641eo6ixiJm+XUVCD+HCCgr/QwIkIVJ8b73mdp1c/X8GeaLtQinSeH3ePES7tmoRWK
	 Vn/lXaWpx59JcIeE1K4/A+tipjomezQ+KyHvycshBpjYiveZG44R3pp/Fh1/7eHvy1pXd
	 JotidnH2vUfwPfMrYljO/faoTsFgyMzzsrAUi8ctVhWOMZMq+L17OY0K93olQed/ycbe3
	 IdTgY6lP0uuvFGKLiULsWQm6brtHJg+ug+7gINK9Dby9JSL1PerI6+0cGNdeowNmkMyke
	 Qn/YOKbOowjlVJ7GQCVNSQnKrhxtacveqjqis9zvoFPXfBzJw0o3M3F2+WPKhtsEigQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 212C51F00936;
	Mon, 14 Dec 2026 23:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291326;
	bh=DMiihEyzAz95+O87w0rm/k3J/tD27JspXzgfmTHhmIM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YfsRpiq/dkDNMgyEGr/FiMYw8y/kuYFnVKzLBEdTobSH6uSyrECzIykZpKCpae7i2
	 bSBSfmK+ck5ckZ7UwKiK+7qVkXznC8A5pYzPE6rKdQHtNbrsW/4VP8MNBvU7vHuGnJ
	 irlx3uxwbdvufnY/zsgSauKX2RQGqgcpmGXUaiGGG9xvL/aC7jTjWxCMrI+UvYEKzv
	 GN5xOJ1yeDtGGNPG7UGqSFzC2TTS3Hl4818j0osOsZKxuK7tfIFfiGHs3zAfKHoWDE
	 Sm6Q1qa/dDooJMP1Au5j3xRKclAM+JCmyF505Ar21E05VsVIYx1DYXLqUMnCxeFdu1
	 LQlwamIxWMyug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7333653DC1;
	Mon, 14 Dec 2026 23:35:24 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 14 Dec 2026 17:35:25 -0600
Subject: [PATCH] udf: Use the parent's generation in connectable file
 handles
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-kbug-l3197-v1-1-abe41dea0759@illinois.edu>
X-B4-Tracking: v=1; b=H4sIADx9IGsC/yXMSw5AMBRA0a3IG2vSj/htRQy0Hh6CtCoSsXfF8
 AzuvcChJXRQRhdYPMjRugSIOAIzNEuPjNpgkFymQoqETdr3bFaiyJjkRc6NVoqnGkKwWezo/GZ
 V/dt5PaLZ3wPc9wNqhNFgbgAAAA==
X-Change-ID: 20261214-kbug-l3197-20980cb3306b
To: Jan Kara <jack@suse.cz>
Cc: Al Viro <viro@zeniv.linux.org.uk>, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291324; l=1565;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=goWWqXZ1o2KXgRGRf9iaCCfR7G/A6lCRtSfFItgQc8k=;
 b=WNDIhhg60bCzuvwCmX2XruXHrsFRqKc7SZwspuq4ezgu6W9r3BE5FqvMwGlQu4kR92H5JEMLA
 VMVJ3IA10imB+X6GhjyE+cgZqC02lxKpMFk5vXFNX5LT4kgqFt/xy2p
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

udf_encode_fh() stores the child inode's i_generation in
parent_generation. udf_fh_to_parent() checks that field against the
parent inode's i_generation, which is the per-inode i_unique, so the
check fails with -ESTALE whenever the two differ and the parent of a
connectable handle cannot be resolved. Store the parent's generation.

Found by a static analysis tool.

Fixes: b0b0382bb490 ("->encode_fh() API change")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/udf/namei.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/udf/namei.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/udf/namei.c b/fs/udf/namei.c
index 42d000fe9d6b..c6c0f1c55daf 100644
--- a/fs/udf/namei.c
+++ b/fs/udf/namei.c
@@ -999,7 +999,7 @@ static int udf_encode_fh(struct inode *inode, __u32 *fh, int *lenp,
 		location = UDF_I(parent)->i_location;
 		fid->udf.parent_block = location.logicalBlockNum;
 		fid->udf.parent_partref = location.partitionReferenceNum;
-		fid->udf.parent_generation = inode->i_generation;
+		fid->udf.parent_generation = parent->i_generation;
 		*lenp = 5;
 		type = FILEID_UDF_WITH_PARENT;
 	}

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261214-kbug-l3197-20980cb3306b

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


