Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796160208;
	b=JcsMpRb9BWGvvA3vayI8ai+j09O7/0SaVIl/IHrrYvWA1KdAAq3/tVYNRmuTcXgoSUQ5
	 xOAJGwccJ+yN5zj6I6YG6m8TUNlNiRL9fYi92cwVK7Sw1SSn9BlGxblJlyvEP8mt1UtEA
	 ph3EKYfFagZw1VzHc+ldqzuxaC7LWby80QdOn+AAg7aqnBBlz7P9hkRvRC233Xra/U2SI
	 kGGXKiIkFjnM5aVP39rDd95gDGyge5vvaRgjX5dBHbXEDid+ldlu3NcOgutT1lEwT+m0v
	 /stLZ3DL4EeT6+qkBICDnMgqgLz3wppSxKGajQOsLiXFmzVOSpaKJRzTwC8143f+YVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=TnWGuOzB+MrP41XHyBTAZYyqHDZ92IfQ4sPJGMz3NOjZ45GTgBtrfVKDMwHAobFey9dZ
	 A142WwCOIEUx5vIjCreuiULMDf2ceP0qkfhhFfINU8hBqQ642iKG+mL/qbHVUlVbI+ITr
	 eil9/+we0ACBryiDn35qEAcKgwaXQUHzB69UphQUMQZUwXG1reB9OqqusiuVIf0W23v4g
	 jH+Qcha9lS/AOD86J3hduKcw394yKhsd797Oq8so9U9zavfW0p0KEsbUadyyEwjb1cFVL
	 L/0pn/Bkx3aQgGSpcsbjy4wMezSbXaHAry9CDabDOaeTlrT/nZUXa5erMbx+4RBlQNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=fail smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221F7606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221F7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1882833366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=mZWturRN60+3CcJ8t2LqcAi1XMg+9ZzsIVx0nd/JMeRVSkTezt/QREUtwEoCchM9JA
         5goNN6z8DIS9KcKYkfO2m7KtGTHo97HuJ7hcRd9tBi+kpB/b4+QJt4736sbqtgTB6q28
         5IvLww0pE/ClqzzXcyiLRvL7VVpCtMOopPyoQKEgepqNNN4TlhJh1sZBVn4qM1oLSEzM
         1bL9iNR7h9qs8m374TfMKzs7mOq50h01jB3LjxF1JOWg+MXPTPvroxRnTF8JUsDhLzBo
         913/LLnJXyjgXC/PvtrxTwg5AeEnBX9r6ALkSNUv0bvluipIKhwKZG7F+GAm7MdpPf3T
         yPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=BjsjaGOgSP6LtLubxReuq9QKlhhBPdoA0I9SLumT+Mo=;
        b=SI2YvVA/k78CpZt8KzeOe1D2W6JxvArRzJJzi/MD8tFtFOlhZFK9uW6J/L3ASI4Pv4
         rNkWzJDnH9l3U9wz8cq2HzXjFsrEWt8Ax0sUiDGUQWHrsdpLDP/s1Xc4Q14CSOqwdKO2
         bm8hGjAkRgMsz33JWr5n+bYBCJjEVIcETEPDQgWBmmSuIj5c2H1hmYSzTX46dPQxymaZ
         lr0EMpD0H6yiD0uMRgASAn51KtQgiXZysFq+rHSmPj4Ah5lsMHMQKnkK+0ugqBlhSWG7
         X1cUU8WxRDPSExSTaP4ehC6NMPfkUflW0HGa+btAAzLkjWf5iEw95T1FevMoC6/Dig14
         dkcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=g3UYwfrL9eo2m7ARrHwL07DE6rWRviOD6jxiTDtIQn8Sef8AJwBw+4VAQY44JNt+qn
         Sk7mOdMf/6QFk+6l2Pdyllq4PJBhEx7NasBj63oS/WEPKrP3ocx9qm97qV76viGRMJ7y
         sOL+ljjD67HlQZ1wk09kDhlueSrNZDMcCppcvvrPg5QoWiD5vFz/EtI/TDrPUhmbiJUg
         IC7WfcB2BVdRAozYFbjKorXWJmTLsbfVXS1IJ9qlHzlXFvKiNTTLKA1J3LVr+mNF2ie0
         JQ22MUMDRpxrVcb04ZxmxdO6+73kSqAYGBmycN0CA3ACKFZG7bWLAkPO/uHqmPLmhiBK
         EdAA==
X-Forwarded-Encrypted: i=1; AL+hErEXCYj3ewxElr6aqYZYkF4Hm+nJlwGUP+THIweANCcJAOs1Gj+cqz2Mem2nTz/rosY6dLalUstXrlSVQ/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r3U6YE7+cqTWQSbSQrWJAfeDqNQUKOwtNaEb0DWtOasCp800H
	oTgsNfNu1Pjtxx74uiSbhPBVuW3PM9v/V6mcmFpWpqfumcwhyIbuZE80jnGKAgqZU5Q+o7kGu+i
	/ax+nTG9LZFzOg86rcMoiZ/xSOV2yDbY=
X-Gm-Gg: AZFdTZfpBXZivsHr5cJejs5ht30B2DdPYtKAESbXZqVC2LxaKRkCAFBb2ZdiDPBvezl
	c9y+t/nU810F9QO0Darp2ak+YiWgGLxXN1h7v3ozxlJPgJT12VhPanfnwlmKycM524MHuhMNlZQ
	FXNOYkbYGCdAeivI1p+SwVz6CR17GiqPKQfwEsrCa0cQG84Cu0NyZn099l9IpeoF+YuWVRvrTZr
	48IpGD9WnVSLJrFW4rvpVfsdkCRypCGe5Mx11BbFkROJdv2C8yMi2GMdQL3/0Fj4dPFoRLYA5BH
	7qFVbeCU4vLjCF+f2Jw33AFSxDcje9l3Koany9mmE4ZqZpb8YFPz0DrrHSXvessp78g6Oayzuc4
	TKE/zjuDNgERjl+nZTDTyNnQQjFLX74Kse2mlVStb4gh/bwTVOn1JlLALexbCop+egpiwdYb6Ae
	d1Cx402P9/c8uVk9k=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
