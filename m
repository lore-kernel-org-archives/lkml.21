Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362871;
	b=V2NGXlRRV8aBTyy02X1f8uTQaBT69EScTrlXBZt/0By8hKAfKmn0fm/mxiJ57ehiAjNR
	 N0pW4LmBgUZiTqexKtrwGp3I4kldvNtlCCaXRIni/0klJa8iokpOG/QtUHspw+SAspNQy
	 xVDE8ur72cYK5Gz7i3OaHm+VRwsuO5gWZLj7BHHutDWeUibqPvflGD0MSt0H6PBeyCCeq
	 UmqR4JvdnduDxmJvKMUcpXlpe1nOwcT0APgaIl9tBOqmRT0zGLVMCLWr6fdQcoBso5NhP
	 CFJ9WQRqTZ6dzJLPeV5KT/Loq/olGNH7YemC8QKKcVsbb+jvgOQ2wpZTM12WJTpOEQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362871;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=;
	b=3H5ckaf5S9FkmYbkuw5jjZzPGuqzvu8lAjJ3Cm6MLgrCbrIWiRCd8sB/M9K4bzWd7GSu
	 ozA0F2s5u1Vb/ShB5eP3y19HfQRyBA6+1yqL5X2t5bPbzkDTcWEsXEyp/0ugKPjdeA+x6
	 PTPXs+mG/c+r3lO0aKJxqdbB15bBm59KuBndVz3hENo+kTEwk/vZLdsEHpaENMA82fDcr
	 LNXRhyrvS0li7pBMOiAUQvYWJqSRt05HMLeH/VATJXwbSvIZiD36NllT8McxrEz6Q+kJX
	 giTJGn0g2cunl2mcaYq03B0opIFgCSY4I7EufZAD5dwPqo304DwbXmRrsPt6WotecbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=AMXtIS8f;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hZyM4j2+;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CF7606A6A4
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CF7606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=AMXtIS8f;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hZyM4j2+
DKIM2-Signature: i=1; m=1; t=1796362870; d=talkjune.com; mf=PGIxYXVqeDc2
	amdsdjQ1eDZsajJqbWszdWRmNno0ejdxNXdldGpuc2h4aGNwaHBneW55MnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:X5k5lbMaD/CyPPOhernJMOkDgDEZNI2G/YOvmW6rADSYIme4ygq0
	0yyYzVVFaVI+Cr0auVr/H6m9iI7D3nJfiknmmnO7WYUmfF8Ystd+/7uWmbaSGXJ22Vku7FWg
	EHn/he0F2RNCxx2d7DpOwAqRsV7QCLuyvi2sVaMT6Aqa30CZVxDZUuhR5C327VU8FZBlHB9D
	S1XuLaAjxuqs1AwkIeexDNqOyr2/7Ft8F41BCpkevSImsSMorNlLvTBVDrs81QHLcsqeyHhV
	/QK0DBMOPTScuhzITqfCMojHW5qj9JIQSYiOHjg8IYlxjFISNH7WScM3rbKN8b87kCOapq7X
	PA==;
Message-Instance: m=1; h=sha256:X9r4KMDMWJ7JwCMQoHTiXW0wPGHvPHJrkJxaqfHm
	LJ0=:HLNYuDt7wAjqJulcsKZj+TQMuSwPZFiEt4kUoPo7KYA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362870; x=1796967670; bh=
	Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=; b=AMXtIS8fegkjUojHjU+tjt+KOA0
	z1jpNdsYQgKIjJqzBHbTFtybDp4jUULiZN1adl9v/GDefvElx4Vog85Bnj2QnqnH48KDjqVBueJ
	STxaiDFz1S+5lRgday0jw/kC2UW2WDwL8wCQtkn7dS3NKlYsjFg+g8d/zWS/DDz7jEmlAZvPaGn
	tnJRBj+ue5kn1LocpNM5quq4sSMcHabwfBRiNRQ2fvhJGQsoWq+LpRN1vHHIjfecmIkKmvgy5ON
	J8xyUxPHfwwLV53tlCBp98yntKWor5qKw/JGdmMjhgML8t5SQVDH1+T4JgkQX5dllFhsujKQxZN
	kU+seBZgDXCT+tw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362870; x=1796967670; bh=
	Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=; b=hZyM4j2+YWRh5JcRuj7H4WOOafS
	GjCDWrypiWUmiqzvdaiY1qr4vWfSNIXpIDCkS/Nd8QM98+IhwvEKioMTqHF2FhEqI2fPQgr9CVO
	z9DmWQbqb2pazyp5CqDONwuTnhcQrnloqG4sxhWfCGODN2HAijBfieBCsU9f4+lr11DvyS8PynP
	PSrMo7zrEEN2KJe45KKYY8LLjoYfut4xWeAaCZaDO82p03GkW7osoWWIhPTEK5VunM8gvv3X+sn
	ugHRjYAr7Q8M1zUY09EZFSmNgUczy9aDo5ikR3zSlTygzJvX0xMfQz2Tq9bCxd+OXD9W/YWIPJD
	ScBI+7jeIjBMQBg==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <8LAzu2H5itsmXxkyZm8ZDDrp3SdfhTT6yFIZ@talkjune.com>
Date: Fri, 04 Dec 2026 05:41:07 +0000
Subject: [PATCH 2/3] hfs: check the b-tree node size range in
 hfs_btree_open()
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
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

hfs_btree_open() only checks that the node size in the b-tree header is
a power of two, so it also accepts nodes of 1 to 256 bytes, which can't
hold a node descriptor and the header node's records.  HFS b-tree nodes
are 512 bytes, and hfsplus already rejects node sizes outside 512 to
32768 bytes.  Apply the same range to HFS, with the constants moved to
hfs_common.h and shared by both, and log the size that is rejected.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/hfs/btree.c             | 5 ++++-
 include/linux/hfs_common.h | 6 ++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index f070384031..62c9094ab4 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -229,8 +229,11 @@ struct hfs_btree *hfs_btree_open(struct super_block *s=
b, u32 id, btree_keycmp ke
 	tree->depth =3D be16_to_cpu(head->depth);
=20
 	size =3D tree->node_size;
-	if (!is_power_of_2(size))
+	if (size < HFS_NODE_MINSZ || size > HFS_NODE_MXSZ ||
+	    !is_power_of_2(size)) {
+		pr_err("invalid node size %u\n", size);
 		goto fail_folio;
+	}
 	if (!tree->node_count)
 		goto fail_folio;
 	switch (id) {
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c56..3502552d75 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -532,13 +532,15 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_NODE_MINSZ				512
+#define HFS_NODE_MXSZ				32768
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20
 /* HFS+ BTree misc info */
 #define HFSPLUS_TREE_HEAD			HFS_TREE_HEAD
-#define HFSPLUS_NODE_MXSZ			32768
-#define HFSPLUS_NODE_MINSZ			512
+#define HFSPLUS_NODE_MXSZ			HFS_NODE_MXSZ
+#define HFSPLUS_NODE_MINSZ			HFS_NODE_MINSZ
 #define HFSPLUS_ATTR_TREE_NODE_SIZE		8192
 #define HFSPLUS_BTREE_HDR_NODE_RECS_COUNT	3
 /* Map (bitmap) record in Header node */
--=20
2.53.0


