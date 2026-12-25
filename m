Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171130;
	b=Z3HGq4sw5LaPT7jCVUkOElLzZyPmBcl9SbeJIjqBSAviXGJim7fncGQefhq+7HXU2MHk
	 JZ9/OmSMXM1/frJzpcvddJZceK3QvrLgMwoKb51cJAucBEoB82gb4L+M+5oD3XCJH8Tx0
	 CUynM4k/SooNGxpk7CgQJ2uRAWqYqOvYferT++rX85heibm9C2bLbPHuFVrhItR6DTR8f
	 W1nUziPUc8sX6Kiv7dPCSo2qfQY7iID+X9aB+84rQQXc/G/xQ1xSl4RTAflBLJV0hwb8r
	 fl0M6ngBOCeNcFcDzyBOJg/31i69ejdB28rKnQ3FpOXxQwxxXP+SIlQ9uhfrQyZNCcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
	b=3ImwBEtf4tjCkr1D8uw5hkj62Q1IoRi01pJ123AsS3VAC24It3tnGU1j5foA5SwNqRpr
	 WgQ+9iKKzBOVz9dftY76KpAWStAjSYfda6+/Ha24qolftjbg62Py8yMApIYV4yFBu+wsA
	 /sBD/2WbD9M0vnalYCwOAo1SrRR/cx6Fa+Lc6mbFKFE+DbIRJdJFY0uT8dFHOBSWcStvP
	 6TBHSrqKxme5SjahjLXWwjKxODoRmVBqofHhwWCaPO4kihwiRYx3XUiaaBoqe50pvWEqp
	 7MIkmsCk2CwGEU1l+IzApvUbPM8lXF2WN+yxlEpNranXqPJQ0+ZknEvT7X1Cw9fHBRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oReKvb3N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7134606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7134606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oReKvb3N
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6821b81b5fcso1964647d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171129; cv=none;
        d=google.com; s=arc-20260327;
        b=eYhScvM6DqyvoT+Wb9NWiVV2LcDsUYh29BZNakpPnIB3oQiUC3ETruqfoFPp1mKgQM
         88xrwpO2PJLD80wCyuvSGx5M+KabW39FW2223XcGumL+vo/2mCqo5MW0XjAukkcU7D4H
         FzWLceVy5dQyiGG+vjhrFBUj64l/uvpBLnfRssgs9rdxm5UJv35yiJg1sU8d3Saw58+T
         rH3A2TQYcAFosrCQIA1rQfiAN5a56nMIe0JAzuwh4xL07c3pOdOobzI5AVVHpQPzR5aW
         rh20ARmvBwxuoG5MIEG8iYXOZ6c7kbg/4ypmbyTbvq8pv80Tl2Ah3RZJXMB12zdWHJqJ
         5nmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        fh=Af4fWbGmiKl+TeGYWWlYH6bmwd05s7DT4QriSgn9vLg=;
        b=nXBzH1O7HXI9lWgUyoyeTZIRy26xbZSLoLlbaPYi/wNfeYAWSd0VmR8vIztgPj/elG
         p1sFVNUpjweLZjrnndamNikjguWji3QDS4JxbZxw6vHFUvD9TbusUABPzQ9sC0w/si5R
         nnSmDmD8SPIWN7GOukv2s+Z3MqZXZbxF8iK0ae8Kg++hSfbBrmslcQwl2Ngc7fEeF0uE
         JfhMhBO0w1IpwXRtCgik2TjgZE0gN2JG1MtklTQ2VflGJEV/+n1wipaPaI6iXZvqXvUH
         KjHSN6maC5YT+5Swec65MbAV4QCJ+HOl2JlDQaDzAUdkqfxCDUtVED+VcsmA78FcFq7S
         Aukw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171129; x=1798775929; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        b=oReKvb3NsWCfrtcUxiVf6Hlr1yppazBvFCbb6ggHlEzUqDQ4pO3qEFG3SC3oi2zzWf
         jyw2pt0C4OCbPmh6iRcX9Yt1z8cYxfsVMZmKa5e4nykgbiNCLcmTYQAabaeB+k4h5qIe
         8652B2IzantAAYQ8JxAyMQoXAxWHdyc/U6zscVrmKMKeb2gxsQxDFQhWf/69jHJIgA2X
         Ej9qJmdA71qEm2ee0c01wQTzwypApRuVAQkI2DXxC/3apJhwTbbL5DWbpKu3HoLDqi96
         T4OyFTF/RU0Q91fYELUawJ6QLrX+kJkNp2pdIbCDKxkiX3tZHlJmq+6RFnKL7gIwAabt
         resg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171129; x=1798775929;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        b=A32eaTKSMFUCPnLxLFPiKonKT6RhI7BKwEVMo+f5ZUCCi3Ips2zkQiORWpFNQMbMJ/
         HYlXtnlcTRWYB7CKxJRl71rqdYAmiDZc2YElJzrDlOhk8XWzpia7DvqxZm39krBMIsAB
         uhVlPDjYCyfr+Yww9D1Gf4ZkMUPJAlOxqWgSzfl5fDfDjwvDTQ2P/YudqUg9Dnm/Gsvq
         7g7aG721cknsAFS/H/qzisGl2vBRgqst40aB6z147gBw9okUDJZUaWCVfV7VF4nSbjQ5
         O5m3h3r+ELf7azhIco7G+OwWV6+vvanT36ik7nmye8iCus2ADIU0FhAysa7YuyZ5CmBf
         rBaw==
X-Forwarded-Encrypted: i=1; AL+hErHncp1SFHzIUkTwhN9EbIZ3FIReuf+jZGlLwdKz/9g0P6OlwczZpISHW5b+7sQ0SiNREoHOcTs9EXWOb2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWTuL3asVRdjWBGRS5LReSnTKhTuFOjAV8rggYf50G/+dH2piO
	Rk/dFOBCp+OClOY2EotRN5lHfwHd1ENN7DPYCY4DOrX85BzTjETNdGgzqOXQmBOM/G2dn0mhf03
	VPtVOu9SR+6Cgw+kqgvOhgk3kLnVFJ/0=
X-Gm-Gg: AZFdTZfaITWcKFrgQTxIzftnZxdKZdNCxfXA+iHqCeTTY3kLw8fHiafqYmVuc/iVo6a
	YAJPmWa5cWYlUfTsGsztguktwNNe3IRK5glKsY+w/DwA1nbPnKYurUrszlbZRt9PRF/1i5JqeTM
	alzKBzObAL+kHpDI4afrau6E2ah3txfbZOchLDrtKI2r8ktBJnRpc+tHWw+4jQBgklibMzofpF2
	orJLEN4z5Sz3yAmDvPhpTPUfzlembvJ9HuEY+SjGbhAFpRtbSNlGpkXGnOG+th1B7IZDrM3DVLq
	vo3cvbaBWPuqCfiMcBLNXKHxOxaJPyGwVhGmYOT+rHFPzDCYiNDVo11UTV7V1U28zoN2WSSiMbf
	y/1fudaiHM4HN8qSuZlcmWPaxCzt/h8olvQZsN9J1w7cZATnk9MWoQE1X
X-Received: by 2002:a05:690e:4593:10b0:681:d2d7:2f5 with SMTP id
 956f58d0204a3-6820884f755mr2854962d50.3.1798171128616; Thu, 24 Dec 2026
 19:58:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221011645.62913-1-davemadmaxxx@gmail.com> <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
In-Reply-To: <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Fri, 25 Dec 2026 00:59:57 -0300
X-Gm-Features: Aa3M54qnL1x4jwICphRJjVbGOtoGuQ46j95cMEZhRIlFq1pD1X1nA0DrIvTSuCw
Message-ID: <CADy8qZgVmkuhY31N4p8FRZJ6Y9nmOGQtvqhY4Fjn8UCdKYXs3A@mail.gmail.com>
Subject: Re: [PATCH v2] libceph: allocate osd_primary_affinity before updating osdmap
To: xiubo.li@clyso.com
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Xiubo,

Apologies for the mix-up -- I sent the wrong patch file from another
branch when regenerating v2.

Thanks for catching that and for applying v1.

Best regards,
David


On Fri, 25 Dec 2026 04:46:00 +0100, Xiubo Li <xiubo.li@clyso.com> wrote:
> Hi David,
>
> On 12/21/26 2:16 AM, David Maximiliano Hermitte wrote:
> > In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
> > kvmalloc() for the resized affinity array fails, the function returns
> > -ENOMEM after having already freed and replaced map->osd_state,
> > map->osd_weight, and map->osd_addr with arrays of size max, without
> > updating map->max_osd.
> >
> > When called from osdmap_apply_incremental(), this leaves the live
> > ceph_osdmap in an inconsistent state where those arrays do not match
> > map->max_osd (and are smaller than map->max_osd if max < map->max_osd).
> >
> > Allocate the new affinity array up front alongside state, weight, and
> > addr before mutating or freeing any fields of map.
> >
> > Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> > Tested-by: Xiubo Li <xiubo.li@clyso.com>
> > ---
> > Changes in v2:
> > - Add Fixes tag suggested by Xiubo Li.
> > - Add Reviewed-by and Tested-by tags from Xiubo Li.
> >
> > fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
> > 1 file changed, 27 insertions(+), 4 deletions(-)
> >
> > diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> > index b8d68209f..8ef270fa3 100644
> > --- a/fs/hfs/brec.c
> > +++ b/fs/hfs/brec.c
>
> It seems you post a wron patch here. Since this has been well tested and
> reviwed in V1 and no changed needed. So we will apply the V1 instead.
>
> Thanks
> - Xiubo
>
> > @@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
> > }
> >
> > if (new_node) {
> > + struct hfs_bnode *parent;
> > +
> > /* get index key */
> > res = hfs_bnode_read_key(new_node, fd->search_key,
> > HFS_BNODE_FIRST_REC_OFF,
> > @@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
> > return res;
> > }
> >
> > - hfs_bnode_put(fd->bnode);
> > if (!new_node->parent) {
> > hfs_btree_inc_height(tree);
> > new_node->parent = tree->root;
> > }
> > - fd->bnode = hfs_bnode_find(tree, new_node->parent);
> > + parent = hfs_bnode_find(tree, new_node->parent);
> > + if (IS_ERR(parent)) {
> > + hfs_bnode_put(new_node);
> > + return PTR_ERR(parent);
> > + }
> > + hfs_bnode_put(fd->bnode);
> > + fd->bnode = parent;
> >
> > /* create index data entry */
> > cnid = cpu_to_be32(new_node->this);
> > entry = &cnid;
> > entry_len = sizeof(cnid);
> >
> > - __hfs_brec_find(fd->bnode, fd);
> > + res = __hfs_brec_find(fd->bnode, fd);
> > + if (res && res != -ENOENT) {
> > + hfs_bnode_put(new_node);
> > + return res;
> > + }
> >
> > hfs_bnode_put(new_node);
> > new_node = NULL;
> > @@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
> > new_node->parent = tree->root;
> > }
> > fd->bnode = hfs_bnode_find(tree, new_node->parent);
> > + if (IS_ERR(fd->bnode)) {
> > + res = PTR_ERR(fd->bnode);
> > + hfs_bnode_put(new_node);
> > + fd->bnode = node;
> > + return res;
> > + }
> > cnid = cpu_to_be32(new_node->this);
> >
> > - __hfs_brec_find(fd->bnode, fd);
> > + res = __hfs_brec_find(fd->bnode, fd);
> > + if (res && res != -ENOENT) {
> > + hfs_bnode_put(fd->bnode);
> > + hfs_bnode_put(new_node);
> > + fd->bnode = node;
> > + return res;
> > + }
> > hfs_brec_insert(fd, &cnid, sizeof(cnid));
> > hfs_bnode_put(fd->bnode);
> > hfs_bnode_put(new_node);
