Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760523;
	b=i3j+FjgW5cDZESL3bN/IYf9OSO5lEy6hlWHSi83YWU8jLVcNS58bzNPFJs6+HC68Irry
	 mFjMl9Eq/SJM++Bzb0L1DnxacvtBGzI8bTDuHQGIFaHQinbi0c0PR9M1aW0bHv6dmnh50
	 Uw4m05xqe8T4rQCpAhtrGQHjA+hSi1v7kR/2tI0ZAnUCRYLhyh/YjRkUUYEdzuMxhOeNO
	 jr+cVd4qX6Yh37hx68ry/ogRwRlw3LyGs4/RfjkDD0RA5BaqZ+Sn7gRYbjzKwcqyp6wkG
	 1r9vudkALLXqrUx8wFmnZ6BxiB2kkw43FIAkVwQlrjrF6XpchANjxU43MGlV3eRRX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+uDaJ2+IZOP8sbZ6Xn9s7P+O5d3WDegQZ2Fv+ODPHRM=;
	b=vl3kVpUtgJNXqGo+h9sSvUttEffXtwQGMl2NYq3na2OD8/AKBranIsyOm3el7cWe4+uC
	 tDWI7VHbmLYlQLKEd9WyfHCwce1tVbYE8CAnCUW/wcW5B8qHjA8a6UwzAiKjWOnv0s5B4
	 u3+NhjUc25ckmONhOMvx/lAB0Bf+T/DpZ6dsffVtG+SDqOzBGcTsOn4sIfor4If7OH7cH
	 9qLEw+leudq8xcMAICOyskG1NUTUjgtc8HH25F6YQfe9Q6X+CqPiBCeVCSQqx6OQq9ouW
	 c6aa5zSeT3Z4B2M295lHjgCsEu9MVflHU44AyB7sTkzeryo+LTKZvmo0RRHGaJc/Sfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FoeeQ/DJ";
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F21606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FoeeQ/DJ
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67bee1f693bso205529d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796760522; x=1797365322; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+uDaJ2+IZOP8sbZ6Xn9s7P+O5d3WDegQZ2Fv+ODPHRM=;
        b=FoeeQ/DJ2z0ut1rHCVTEplbTUlTCB1Rj2IGwrDzubkGe+5sGrEl7+KSqO3EB2xPUIT
         QkXeD1wNCPWNHpmJZtSjm+UvgdR+bq6pfGk5dGtuLgu4sfDoGPn3LOw+dosUllHJkkqx
         NsR4xSeYkwdYoVxUaiMjEnqibaC4r8MHO9igvXvM0Nb+Xzon4Y5QiIwwycvrMB/P2GCI
         39Ck7CgolXd3dxfCQM7Ybej6SIB4nxtzxIKubXz5m9RPME2xtolPOLiYLSiDu+xC31cl
         pQuoJvYQ0ws1aqMG32XtI997Xh97hqgNiQ9sKP2V8J45ZpT7D58wdg6nyt/G6DaUDe3e
         nSjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760522; x=1797365322;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+uDaJ2+IZOP8sbZ6Xn9s7P+O5d3WDegQZ2Fv+ODPHRM=;
        b=OB3vqz+2mWfsNXBd2EVFJjxCbeOT7eYeZwswdJulCXAnmg3BhvCK9cRaoyCbVo/Xeb
         5cTK9C5nszuOUI83yTWiBQ6VyN83ZUjbdOISzxOettxQ/8ey45i6ar87ffk4zNNyGT+s
         AWPAZdPHokzuw8Rufa+rCLCKKl0ioastGKv419KqcSRizFzy8pW8Kvh4dAulHSg6y0Pe
         T+SOaywWY+SHdOL6x1Zj6fPoj8yYgXhY8Mxf0Fk3pvttaQOJlqBnDCRZzb4nlV93MKFQ
         B1DpfTwjKLReh4ySVDY6X0qXgMZD1Z0/c0nGCrxtCBSKsuWK0ZjgrNlGyEAx/ITi1WAt
         ik8g==
X-Forwarded-Encrypted: i=1; AL+hErFZ9R6dgFvLwgVEQ98twFCgDnstUpknEy+xO0ZPbDBkJO3xOl3RJT7KOjCfSBBnJuk5JEQuACuHlV45D5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Aei8J9ElffO4mEe7dVIATZRqGvy7yZHJBCIdZ1D7mn9JYfBZ
	WFlJeW8zp8RDy0jahiATvlzU7hhrJKpk6PFiMekLCLvu6LImxgBavcwXl/ZCz0/jYT0=
X-Gm-Gg: AZFdTZe/H5i541jlRoNHL/U8W4KNgEV4Tou8I2yP7BsJe3cZZkuOokQXvER1EIFNWFY
	ToZmVU77r+evVUYlOg+rQ8lCKMdiQuCQwnfinpQ38/jFazRBxcSOyG1huMIDyCxfeCw5dx81AFZ
	jT/yeUi9gLXeU6iRjTrKy2030ZnxSSGwtKIyrbcfY9PuRpvMGuwEeB9nALotmz/aZsx8tYX9TDg
	/13NCM4ORX1l4QwphrvBKit4RS1IYKEHYyDJCQqtYqER1d95MSeIzTAdyvjuISeojGJSoZpcjwu
	tzGAnw6yo5MiewlnH8YvZo1YZGwGnJN4eFxl96xqJUVLWx+85qtzbnZf2EPQaGh1NyyYm0cE9lI
	VlTFrGbwXXX6dCW2Yy4sU+PQWvsAvQonkCH0xtq4dgPsHeZZqxizqD5lT8PFU8r47so4uDB5Lyf
	KEVGmFfohHST64U3qac3j6FSAiDU7noB/z/UGBEkjEcHm2H0tbFIW3AuPrY20YkWfZYtaSdZkph
	BsLvyKsgqTllBS+qNVQvslqaJfv5583cEU70Bih5muf1/hlpkZbIVt3AlGj8xMC0/xX5Fy1SQIB
	uvM4BDgWDIS3QJqjiY/whc+CQqsG8PQYdQS8K1pS2F1/datdE9sH0v4DwRAo1KEG6cqv2CSlHAo
	lM6Ytv7cwwmgVSNws+XFWgbbPXD8XOh0LHHqRkyZ3RS9EM3zD3oZ4bK94AsSlEm2y6ujrHw5E/+
	At6Sw0Ya14B0np+t56/G7m
X-Received: by 2002:a05:690e:4401:b0:67d:ac2c:4005 with SMTP id 956f58d0204a3-6802db07459mr58880d50.23.1796760521747;
        Tue, 08 Dec 2026 12:08:41 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf3b59sm286273d50.14.2026.12.08.12.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:08:40 -0800 (PST)
Message-ID: <1d63ec72330ca8a4b18769c4350fac5fffde87d7.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfsplus: validate attribute key name length on every
 read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li	
 <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew
 Morton	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 12:08:39 -0800
In-Reply-To: <179672376861.1719019.11774890849217871285@skku.edu>
References: <179653694340.214440.16243261264542319861@skku.edu>
	 <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
	 <179672376861.1719019.11774890849217871285@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 18:56 +0900, Kyuwon Cho wrote:
> On Mon, 2026-12-07 at 15:36 -0800, Viacheslav Dubeyko wrote:
> > As far as I can see, v3 breaks the first insert into an empty B-
> > tree on
> > a healthy volume, and some of the new error paths get the node
> > reference counts wrong.
>=20
> Confirmed on a fresh mkfs.hfsplus volume: with v3 the first setxattr
> returns -EIO although the attribute is written, and the same happens
> after all attributes are removed.=C2=A0 v4 addresses each point below.
>=20
> > The pr_fmt in include/linux/hfs_common.h already adds "hfsplus: ",
> > so
> > the new messages print "hfsplus: hfsplus: ...", for example:
> >=20
> > =C2=A0 hfsplus: hfsplus: invalid record length in node 1 record 1
> >=20
> > Please drop the "hfsplus: " prefix from the new messages here and
> > in
> > hfsplus_attr_key_valid().
>=20
> Done for all four messages, including the existing "Invalid key
> length"
> one in hfs_bnode_read_key().
>=20
> > Only a node with a parent needs its parent's key updated, and a
> > non-
> > root
> > node cannot be empty before an insert, so something like this
> > should
> > work:
> >=20
> > 	if (!rec && new_node !=3D node && node->parent) {
>=20
> v4 uses this condition.=C2=A0 With it, the first setxattr on a fresh
> volume
> and the one after removing all attributes succeed, and fsck.hfsplus
> reports the volume OK.
>=20
> > Also, if hfs_bnode_read_key() or hfs_brec_update_parent() fails
> > here
> > after a split, the early return leaks new_node.
>=20
> v4 returns through a label that puts new_node, which is NULL when
> there
> was no split.
>=20
> > This makes hfs_brec_remove() return errors from
> > hfs_brec_update_parent() that were ignored before. Should we do
> > something about it?
>=20
> I think hfs_brec_remove() should keep ignoring them.=C2=A0 When
> hfs_brec_update_parent() runs there, the record is already removed,
> and
> callers such as hfsplus_delete_cat() would skip their own bookkeeping
> for a record that is gone.=C2=A0 hfs_brec_update_parent() still stops
> before
> it writes a zeroed key, and the bad record is logged.=C2=A0 v4 restores
> the
> old return in hfs_brec_remove().
>=20
> > Since the goal of v3 is to fail cleanly on a corrupted volume,
> > these
> > paths need a common exit that puts the nodes it holds and leaves
> > fd->bnode valid for the caller.
>=20
> v4 adds that exit.=C2=A0 On error, hfs_brec_update_parent() puts the
> parent
> it looked up, new_node and the node hfs_brec_insert() left in fd-
> >bnode,
> then sets fd->bnode to node, so hfs_find_exit() drops the last
> reference.=C2=A0 The older returns after the parent lookup and the index-
> node
> split use the same exit: they leaked the parent, and from the second
> level up they left fd->bnode on a node that had already been put.
>=20
> To exercise these paths, I made hfs_bnode_read_key() fail with a
> kretprobe while adding attributes to a multi-level attributes tree.
> With v3, the unmount then reports nodes that "still have 1 user(s)";
> with v4 it reports none, and KASAN stays quiet.
>=20
> > Please also run xfstests on HFS+ before the next version. The xattr
> > tests would likely have caught the empty-tree failure.
>=20
> I ran the quick group on HFS+ (HFS for-next with Ozgun's v5 series),
> with and without the patch.=C2=A0 The same tests fail on both:
>=20
> =C2=A0 generic/091 generic/128 generic/131 generic/260 generic/263
> =C2=A0 generic/288 generic/338 generic/394 generic/441 generic/484
> =C2=A0 generic/554 generic/740 generic/760
>=20
>=20

It's interesting that we have difference in failures list.

I ran xfstests on HFS+ myself, on the current hfs-7.4-testing (the same
tree as hfs/for-next). The kernel had KASAN and lockdep enabled.
TEST_DEV and SCRATCH_DEV were freshly formatted 8G virtio disks.

I can confirm these failures from your list:

  generic/091 - fsx: READ BAD DATA (mmap and direct I/O mix)
  generic/263 - fsx: non-zero data past EOF on mapped read
  generic/760 - fsx: READ BAD DATA, same pattern as generic/091
  generic/740 - mkfs.hfsplus overwrites other file systems without
                a force option (a userspace mkfs problem, not a
                kernel one)

These are known issues of the HFS+ driver.

I cannot reproduce these failures; they pass on my side:

  generic/128 generic/131 generic/338 generic/394 generic/441
  generic/484 generic/554

and these are not run on my side, because my test devices don't
support FITRIM:

  generic/260 generic/288

The failures I can't reproduce are probably caused by differences in
the test environment, not by the kernel.

Could you share for them:

- the xfstests version (git commit);
- your local.config and the type of TEST_DEV/SCRATCH_DEV (loop,
  virtio, real disk);
- whether the fsgqa and 123456-fsgqa users exist on the test system
  (generic/128 and other tests need them)?

Also, generic/563 (in the quick group) fails on my side but isn't in
your list: cgroup writeback doesn't charge the writes ("write has
value of 0"). Is it marked as "not run" for you?

Thanks,
Slava.
