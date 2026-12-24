Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138243;
	b=s1GAvPWKX5gHyXgO9Nnpgvxo7l6sOT1dZEUVhyvpurYIGNFHCS+PCBcbn1AY22Ki26w2
	 ySrguPSgvFnIW/D52GzwKheJd412loLZD3f2tKUpQXWtrvfTSi1yDtrlLjIeWszuz9qzE
	 mE3G3aEguQhdjJC68MWySPHzugsE5G4fAPqVOiTADUvXH90dD9g100pcnE5EbuRklFbzg
	 aYB5LH/I9euIJI1XK21VaSF4nNbIZWPP/cNzVasTaupdxEZY2kWAN5sTMrjJRCeAdkuIq
	 acYg3B+T3fGnQmZlgA+dH2YpBJCWXtH1F9te1E94oQ5MJqXKTVbGdSpI+HtX6tCSHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
	b=gLBizxn+CRuFxA06kppR9pOvw75uRtz8ld3cgYUCvT1d30chGMn2F8NbwSedv9EcIu1R
	 enaBA/X+y3bU+7MnA2vnttE9c+tLuaFtQlnrN1m1QwtTK99Urr0qjFrrBbMFcvm1xjR68
	 SOTZAc/8IV183iiZlKS0SU7SCR+Ummu/xTCYnwjBZrq9cidlJHkgRkxPVSVzXrvU3jeXe
	 6pfQB6Cf3TNpnbmOMkQbUIHZz/GheY4dN6tBeGw+4aYKj/cXlzE+HJxBsMZ+iKYyLxgST
	 yqjdQ4P9bsJSc6jUbrWJ1oPuE6QFp47fnapnxg0uJg1FslKI/RQb8EAXWgtq4ks2hvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3838606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3838606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso30567317b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1798138242; x=1798743042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=YPhKC+9T+IHB6k0KzXf+ceyZe1SP42aisuYak3LnYN4hcF0JntOiDcMAZ6RO2+Icb6
         FEl94hKWjarkOn8bB9vd4r6vmh4gKyuBXsyd7J3RLgJoXf//DUkfeLJv1Lez0GcWOc07
         b3/76fhu2w7/JGweWZKjy+wIxWY70z4NTo4PnDr3+ANuZLSGv30hGTgxc2B3P0OkJFl4
         LhA17JQnYGvQRSm7WrDJRIoAHNB3bdwPtklHhArJfY/LxgVe2l1Acwp6/lmg0Tp72HZy
         ObKcY18Ez/3DTClqWSo3rO3JwvvvAQaGFpsNjvTRizwNj7vjg4wtaWn58rvZXx37nF8N
         yPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138242; x=1798743042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=JDdrfZOEJ4AmWHudxMKXmMNTjKR7wREClJWgw0VGe6XkyrGPv3bGl45aPs8KT6OhRn
         ARCpg8pkVd1lxS+3JEMEDYfBaX269lLelr4nba1FqYc27ASmoyp100pYT2y5jmiAC8sc
         4ys/o6IkK7NWboCAWRe2pQeuTMs4jpKHqL6/9rOR0w/bNVM2fp/lEn/3j0Rg5R3wGhXc
         AC76ptMPfdh6cSfj/lgwh80zLAIFZEyx+kqfeffEOlXd34NpDwsdCHctXaBb9nExz6LM
         6o+wRUx4V+bzgHRWoOeEoldxb43iFYaJ/jNWQuKvLslyqXu6iooOnIgkf+8O1adMC+iN
         r59Q==
X-Forwarded-Encrypted: i=1; AL+hErGD6T9qgJ+AjXJzKMATIV5D1lZVmUewmkyEbAVxhUCFj9R2fYkatlfFmCw4CBQKyxKaFF/vAVHOPTFYQrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMCpVbdv1O+FUZLQKgaV2IEKW/IQ81sBsw1Z2X65E6THkqoiot
	Uz31yQYOFynZWD6h1X6B/VrlQoc6GHO/WTMCkutLa1yNs1gVodZQPGmmK4pkXB9ukQ==
X-Gm-Gg: AZFdTZfxOV5mZHdTn62ZP9JBOuj8e0rJUrScAf6beW58MI7OTpJThy/d2BINhyMPATB
	K9SwudJYbU6o2hjMLqYdaefmdX7iind6+ITzV5w27shsW0USGVV80UxctFq3ZJbTa9IzyzRc7u/
	1Iduttp+nxRG7w5b9jSQJPWTE0AM7ZlZRwph7YtcE6PJwEeaS66D1spoTjDaokuQEK/3gtqegpK
	Ec56IfvmRNmAgZCR3DJXRsuC8+NmHAYl+enckIFgCrnOxBIWsjqBzVi0GvtsE8hhbDKam4+gURe
	LQrin3GqvPeXnXyO6JHAHq0w7aib6phzLHKZGtmdt1gdcsxfAUs6lK60oxsf7o7tqyRK3PM+a1U
	+1znJH34/hZDNOFUDw6djtzoFtq+wxd88IhQzbdWoyxBVIDnG2S/nsnBtmWfvzgyNMqHgYKGtG0
	WIJHYOnWZ9VWEvHcggIic2fWQ7FzBI2JeNW5mOvmEMnpBCzlknPxlwZNytwinvB8+tNLE6qt1KJ
	5Ev1rrX25/VZWW2c5CEqPxoNriTG45gdE5IHLJcUPOZ5mLSgrU+sNUCToMmcOJ2QVXyeyMznjE4
	BzlygxyGegxkmkJNPbm06Lp+l5UgHt2xb8WJqzR37p169JcXke0CcJMsWxGQq5Z+8C1OyfrNlg=
	=
X-Received: by 2002:a05:690c:c511:b0:8b9:c50:c72c with SMTP id 00721157ae682-8b91926e195mr43713317b3.24.1798138241878;
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm79534377b3.24.2026.12.24.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] hfs: avoid reusing occupied CNIDs after deletion
Date: Thu, 24 Dec 2026 13:50:11 -0500
Message-ID: <20261224185011.773981-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224184921.772709-1-hengyul@cs.unc.edu>
References: <20261224184921.772709-1-hengyul@cs.unc.edu>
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

Hi Slava,

v4 is larger than v3 (394 new lines, v3 had 215). Here are the reasons
for the main changes, and the new code that we have not discussed yet.

1. Your questions from the last mail
------------------------------------

"this structure looks like good addition for struct hfs_find_data"
  I agree. My plan was a local array in hfs_btree_max_cnid(). Now
  struct hfs_find_data has the array levels[], with one struct
  hfs_btree_level for every level of the tree. This is why
  hfs_btree_max_cnid() and hfs_correct_next_unused_CNID() take fd now.

"Do we need to have height here?"
  Yes. It is the height that the node of this level must have.
  hfs_btree_max_cnid() compares it with node->height after it has read
  the node. If they are different, it returns HFS_INVALID_CNID.

"we are dropping value of all nodes in the tree. I am still not
completely sure that it's not overkill. Do I have valid concerns?"
  Yes, you are right, only one path is affected. In my last mail I said
  that we need hfs_btree_drop_max_cnid() when a node was freed and read
  again, because its node->parent is 0 then. With levels[] in struct
  hfs_find_data, as you suggested, this is not needed anymore.
  hfs_brec_find() saves the nodes of the path in fd->levels[], and
  hfs_brec_update_max_cnid() takes the parents from there and not from
  node->parent. So I removed hfs_btree_drop_max_cnid().

  Now an update sets HFS_INVALID_CNID only in nodes of this path. The
  two main cases are:
  - The largest CNID of the leaf node became smaller. max_cnid of a
    parent may come from the removed record. Then max_cnid of this
    parent is set to HFS_INVALID_CNID, and it is computed again when it
    is needed.
  - max_cnid of the leaf node cannot be computed. Then max_cnid of the
    leaf node and of its parents is set to HFS_INVALID_CNID, because
    the old values may be wrong. hfs_brec_update_max_cnid() returns the
    error.

"it sounds like we need to have an error checking here"
  Yes. A record with a wrong length is an error now, it is not cut
  with min_t() anymore.

The other remarks are done as we discussed. One thing is different:
hfs_brec_index_max_cnid() does not read the child node. It saves the ID
of the child node in fd->levels[], and the loop of hfs_btree_max_cnid()
reads this node. So there is no cnode / found_node variable.

2. New code, please check it first
----------------------------------

a), b) and c) are needed because the parents are taken from
fd->levels[] now. d) and e) are about the error that
hfs_brec_update_max_cnid() returns now.

a) hfs_brec_find() saves the path. It returns -EIO if the depth of the
   tree is 0 or larger than 16, because the array has 16 entries.
   Apple's code has the same limit (kMaxTreeDepth).

b) New function hfs_brec_first_leaf_path(). If the key of a new record
   is smaller than the first key of the tree, hfs_brec_find() stops at
   an index node, but hfs_brec_insert() adds the record to the first
   leaf node. So the saved path is not complete, and this function
   saves the path to the first leaf node.

   The function runs for every b-tree, but only the catalog tree uses
   the saved path. I have seen this case only in the extents tree. If
   you prefer, we can remove this function and return -EFSCORRUPTED
   when this happens in the catalog tree. That is about 45 lines less.

c) If a parent cannot be read, hfs_brec_update_max_cnid() still updates
   the nodes above it, because their max_cnid may be out of date. It
   returns the error at the end.

d) If hfs_brec_update_max_cnid() fails, hfs_brec_insert() finishes the
   change of the tree first and returns this error at the end. If it
   returned at once, a new node could be missing in the index after a
   split. The new record stays in the tree, although the caller gets an
   error.

e) If hfs_brec_update_max_cnid() fails, hfs_brec_remove() ignores this
   error. In my last mail I said that it returns the error too. I
   changed this after I read your review of "hfs: propagate errors from
   B-tree parent updates" [1]. The problem is the same here: the record
   is already removed. If hfs_brec_remove() returned an error,
   hfs_cat_delete() would not decrement dir->i_size and would not
   remove the thread record.

   Ignoring the error is safe, because no node keeps a wrong max_cnid.
   A value that may be wrong is set to HFS_INVALID_CNID and computed
   again when it is needed.

This patch applies without conflicts on top of the two patches of David
Maximiliano Hermitte for fs/hfs/brec.c that you reviewed. I tested it
there too and found no problem.

[1] https://lore.kernel.org/r/07171709744d5cfd1bf68cf23815b3bbd73d14d3.camel@dubeyko.com

Thanks,
Hengyu
