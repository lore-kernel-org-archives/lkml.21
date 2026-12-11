Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023541;
	b=gAdziLbsUsrFbRjBsQh2XJ3gaX8B7VCQVuzIfM7txdyulJOi0kDUlVlxNy5iBf7FbBKu
	 MkaWeAImBT1+7f1PPdoKrsWVZClvVlX3eQ9pjdU0Z+T+KXiJOVwQ6J20Bu9BFlADTMfqQ
	 rQz4i/epwS8w+2kQlIjJ2AvAKGxjuequjiBfj5uJk57L+cP71L55C3Simp2x5h6X6px7P
	 eakrE2G4OgYvPXaTZ2rxziK9omZQK8uR4OmMFm+l4ZDB+uhk0fvOuGo1ILqsy9Mz094jP
	 1ZwgdJ5Nr8IwF4NWHNQ6MbTO/iLCzUrYrkago0y+BHWBgHb+U3VvLVq5Z6gql5Tvf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023541;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:To:Cc:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=tmaw6wPnNnnswfhDE4n+dPWxPvynpacIGTJYVi/gHQo=;
	b=W5Dzx1Oqt1p93dBgdr8OTKVS97I3P9rgWoqpISm12Mh9ZjdrCMpi6ir4OoIYbq7BmlMm
	 OP2/rzHYFEi8PcuGnXh5RGeQXxlBbXxGkzg1ZYbjIaOGGcizC6CTKzNAe6v2jXv2kfPip
	 bL6zIIkMhUpQqMHjdPtm8ZJ7GH/zfxABpciVyJyGtKh3QMM4ZiPbG/OpsKlI0jj2gZ5qr
	 OaW0VB8EngW1N0OhVjf3nenVught8ehxybVIQFDp24o4albwL5jmeWYz98dg6QqkZehKR
	 9qecHWZ2WnwP3byOC9j2g/D3e2Yi2o1w0yh15AkcpkMnHD1kfhG1pLgMTuzK6Hc7TSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=D6sGdiGA;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vb4Daap8;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB973606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB973606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=D6sGdiGA;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vb4Daap8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797023532;
	bh=TaQL1c05aMMSQHIQ0wM0/DsirA/sdnBKF2jn+m26qXM=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=D6sGdiGA4gcLIUxUu/Z4f0y4Za502A6DnwtmsD4oWi5BZJgf0or9aQCSrz1JDVeqe
	 sddBjEp0tbRz1D1vn0VVnkuIX0/J78OMfZl58pfJ/IGyeMpynL3HfYfCc/XAccxBqG
	 v9sJhLhGOJ4cBGevIeATPfxw54qjz9OqknFe+ifyEPJbBAl1L5E55em3SBJsuJW5UI
	 l7bYsGkzfCdrUbTR51jb8OoiIKgVeJ7NuArqbiEv3zyEStKl9Sz0gygXzvzIHNuDe0
	 gUBrN+p4fJTFpU5X0zDxkprb+7HplJNZ+YzOZ9l1JnKcEyzs37aZsj6fFwpSWvdmJd
	 eI4s+ixzuZy1w==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id SxWXwD2CSQ+vyzpaR6DlCw
  for <linux-kernel@vger.kernel.org>;
  Fri, 11 Dec 2026 21:12:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797023532; bh=TaQL1c05aMMSQHIQ0wM0/DsirA/sdnBKF2jn+m26qXM=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vb4Daap8uRLUU8WLckWw8E+avjjvaXL5qbiWOxVI1+J6p/02LbRabx9LjfFDH4DXo
	 Qkj0KD7f9fmXaC+8mBqKmmP6u3Cok0PQLQz3eRp1RG9/JzlAn4ufQY++KJKg3PiXXU
	 lc7gNcYxQ0umDWxr5wBy/sSxH2HnXpMiQGO/z7ee7ga3v67ejgIERFC/sAVbrEMQWE
	 ndjoflAC71EfcD7ee1TsedNK46UPlS27RegQTSBbwr+oPIFl59UaRx+6hnQ07aAGnZ
	 a1pibK5/tOFWWA2oyAYQc6w4hAWgw+MZ3GNOB5xqM9IDBSILQTcdC9axikA3y0mgok
	 cVrVt4jRRY3KA==
X-Session-ID: 9tn6Up7AQ9O-DXX+4Eu1QA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: imnlaxMlFqJZ+HmwKquw+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 9tn6Up7AQ9O-DXX+4Eu1QA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 11 Dec 2026 21:12:11 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Fri, 11 Dec 2026 18:20:29 +0900
Subject: Re: [PATCH v5 2/2] hfsplus: validate attribute key name length on
 every read path
Message-ID: <179698082990.2511718.13293744946375468097@skku.edu>
In-Reply-To: <024dab0144592f221ece89ead7b0f64a665dcba3.camel@dubeyko.com>
References: <cover.1796890047.git.kyuwon.cho@skku.edu>
 <f84e8533416f239b734891febcbbe32dccef3268.1796890047.git.kyuwon.cho@skku.edu>
 <024dab0144592f221ece89ead7b0f64a665dcba3.camel@dubeyko.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 14:32 -0800, Viacheslav Dubeyko wrote:
> This makes hfs_bnode_read_key() a bit stricter for the catalog and
> extents trees too. A leaf key longer than tree->max_key_len + 2 was
> accepted before (only key_capacity was checked) and is rejected now. I
> think that is correct, and nothing in my tests triggered it. But the
> commit message says that "catalog and extents keys keep the existing
> checks", which is true for hfs_brec_keylen() and not quite for
> hfs_bnode_read_key(). Could you mention this in the commit message?

v6 does.  One detail: the length limit itself stays the same, because
every caller passes fd->key_capacity, and hfs_find_init() sets that to
max_key_len + 2.  What is new for catalog and extents keys is that
hfs_bnode_read_key() takes a record index, so the record has to lie
within the node, and that an invalid key is an error instead of a
zeroed key.  The v6 commit message says:

  This makes hfs_bnode_read_key() stricter for catalog and extents keys
  too: the record must lie within the node and its key must pass the
  checks of hfs_brec_keylen(), and a key that fails them is an error
  instead of a zeroed key. The largest key it accepts does not change,
  since every caller's key buffer holds exactly the largest key of the
  tree.

> > +	key_len = hfs_bnode_read_u16(node, off) + 2;
>
> It's hard to follow of this adding of hardcoded value. I would like to
> rework it everywhere in HFS/HFS+ code. Could we rework it?

> > +	if (node->type == HFS_NODE_INDEX &&
> > +	    !(tree->attributes & HFS_TREE_VARIDXKEYS))
> > +		return tree->max_key_len + 2;
>
> The goal of key_capacity was exactly to remove tree->max_key_len + 2.
> Could we rework it?

v6 adds two names to hfsplus_fs.h and uses them in the code this
series adds:

	/* Size of the key_len field; key_len does not count it */
	#define HFSPLUS_KEY_LEN_SIZE	sizeof_field(hfsplus_btree_key, key_len)

	/* Size of the largest key in @tree, including its key_len field */
	static inline u32 hfs_btree_key_capacity(const struct hfs_btree *tree)
	{
		return tree->max_key_len + HFSPLUS_KEY_LEN_SIZE;
	}

hfs_find_init() now sets fd->key_capacity with hfs_btree_key_capacity(),
so the buffer size and the limit in hfs_brec_keylen() come from one
place.  hfs_brec_keylen() has no hfs_find_data, so it uses the tree
helper rather than fd->key_capacity.

The other sites stay as they are in this series: hfs_brec_insert(),
hfs_brec_update_parent(), hfs_btree_inc_height(), hfs_bnode_dump(),
hfs_bnode_find() and hfsplus_ext_build_key() in HFS+, and the "+ 1" sites
for the one-byte key length in HFS.  Both patches go to stable, so I
would rather keep them to the fix.  Once this series is in, I can send
a cleanup series that converts the remaining HFS+ sites to these names
and adds the same pair to HFS.  Would that work for you?

> > +		res = hfs_bnode_read_key(node, fd->search_key, 1,
>
> Why do we provide 1 here? Let's introduce a named constant or any
> variable that will make this more clear.

The new record went in at record 0 (rec), so the old first key, which
the parent entry still holds, is now record 1.  v6 passes rec + 1 and
says why in the comment above it:

	/*
	 * update parent key if we inserted a key
	 * at the start of the node and it is not the new node;
	 * the parent still holds the old first key, which the
	 * insert has moved to the next record
	 */
	if (!rec && new_node != node && node->parent) {
		res = hfs_bnode_read_key(node, fd->search_key, rec + 1,
					 fd->key_capacity);

> > +		res = hfs_bnode_read_key(new_node, fd->search_key, 0,
>
> Ditto. Let's make this 0 more clear.

v6 adds HFS_BNODE_FIRST_REC (0) next to HFS_BNODE_FIRST_REC_OFF in
hfs_common.h and uses it for the three reads of a node's first key.

> This is older than your patch, but it matters more now. With this
> patch, __hfs_brec_find() returns -EINVAL when it meets an invalid
> attribute key in the parent. Its result is not checked here or in
> hfs_brec_update_parent() below. On -EINVAL, fd->record stays -1, so
> the following insert puts the new index record at record 0 of the
> parent, which breaks the key order. Could you check the result, the
> same way hfs_brec_update_parent() does at its beginning
> (res && res != -ENOENT), in both places?

Done in both places, in 1/2 rather than 2/2.  __hfs_brec_find() has
returned -EINVAL for an invalid record or an oversized key since commit
9250f925972d ("hfsplus: handle more on-disk corruptions without
oopsing"), so the unchecked result is an old bug in the same parent
lookup as the unchecked hfs_bnode_find().  1/2 now checks both steps
and has a second Fixes tag for 9250f925972d.  Since 1/2 changed, I
dropped your Reviewed-by and Tested-by from it.

To test it, I made __hfs_brec_find() fail with -EINVAL and
fd->record = -1 when hfs_brec_insert() calls it after a split, while
adding attributes to a multi-level attributes tree.  With v5,
fsck.hfsplus then reports "Keys out of order" in the attributes file
and getfattr finds none of the file's attributes.  With v6, the
setxattr calls that hit the error fail, the other attributes stay
readable, the unmount reports no node that "still has" users, and
KASAN stays quiet.  fsck still finds the attributes file damaged
("Invalid sibling link"): the new node is already linked when the
lookup fails, and the error path does not undo the split.

The other tests give the same results with v6 as with v5: the first
insert into an empty tree succeeds and fsck reports the volume OK, the
forced hfs_bnode_read_key() and hfs_bnode_find() failures leave no node
with users at unmount, the reproducer runs clean, and the xfstests
quick group fails only generic/091, 263, 563, 740 and 760, as on the
base kernel.

Thanks,
Kyuwon
