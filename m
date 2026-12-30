Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661504;
	b=bb1XJHL4FwONJdJStWwQl9iybKBf+MtiZAT9dgzYOKxrgr0OYAEi7+/AvhlBqt3i+Hp5
	 agNXPZeKOxV3m612/rIPmx1VA4rzVOcL/sASwbLQ+OtqiNljC+LS6Dbi74e4f3Tx8XaSi
	 BFssdUZW3JUlXFldBV5LsgReQ9LdBn9w2nWsTlZEwfdMX+whH00q0X24oaKl1/b+RzDaC
	 KCHe3wACk3dEa4T1zvdihfLZmQknxBZVx21ftFhFZk+3hYGgKjGQnjTjuLjJ6+oGafVck
	 y7CbfudjJYmWy0R7qxtJDD52QsK6NJeJOWjK6QZGAVdYwrXpAbCPYYBPiAOMEC/5BNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
	b=dhd1p9yfbcm+ztAHQS5c8iGM8X2qz6Qk48uRaWRVEjO6Ig71KGYxm6O0sVklPu5sACOe
	 aPUv09NqRImgKFfT8SbZyuK2yCPoULzYJS/Q6LZC45tOjwD5dx/5BHl4Ri9hGkFcyWsWu
	 O1rUjQL2WtsfIxMpCR3QhEDd8/I6rWtaf6F5r+Ep6CY+i23mUwEZ4Ia0M4VRQ6LTFXvSo
	 oSyDWtxEAqgiT/bcdK9ZZc5TP+7RDxqtJMbEMAhmgF8wXWSZPnKG/JhwjhbxD7NUlVWsa
	 avRKE7p1pBIAoa1EBHDHVAooxWEWwSFATFucNWFrFLxV52BoaK+rRqereZgzEw23+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tRe3Ly3s;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A743606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A743606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tRe3Ly3s
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68264140deeso2597769d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798661503; x=1799266303; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
        b=tRe3Ly3s4J66lb4J9CaN/+8VGNd+oDCADsYes96Q3zrNIwJNvQ5v8Gcsk9EcLLIls0
         gdb2ymOogCL7xcrwBUrUfBMpbYQ3trDEPWwjT+JyLFpwhr8ppCii4gehl/uR6VO2d9hV
         MnZqikeHsxk+6APmjpDFt5ev7NkZfOaEtnS7/xUeVQ+h/L4/+MmdYcxkxpK//RIRP1In
         fuxT5rEq2PQYztqN3lg0c4VHZE6IEnnHP3SBj+vmw04ukaiiwaPxYbcBcXolWYXTq+3l
         391LbO6VQH2U6rLb4dKyD5yNr5IQmM3wdjrc0G5GDKsrJpP03ioS2X225y+0w/r5iHmP
         Hafw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661503; x=1799266303;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
        b=nxJUyE+42oL4dkYOzTlxXSKuginkCKts1kyPApto1PVd1Y0wLwbaUeyII9+8sLbQ0K
         1GLIdNUeWfBCFHzM0iCJX5xXjk0BOWvyVqhAJmIauvlfL3myBUJoN9IcznsPOzb/Rzpf
         BjskWIegBLTpAfKCo7h1S3Y2ExZBL65qJO/yKMJ9wns0okdFx8whu52KWJIPzDJlGySK
         +hWHLdZT7m9gBLXlF6uEPnYKO/nJ4eGBIzIDCLQitvpmBCtUel1odoOT9XHfch1+0DCz
         mjBvp2u4IJzMMY5pqwAW1ZMaQwdR1anergDUwXR3traY91/n0iqVVKumQkswIhGvGWdP
         5Fgw==
X-Forwarded-Encrypted: i=1; AL+hErGP5FdJsfLYSbMhOnTF/W+d7TMTjSTxeezFTIOMkSI4u6dAdgtQ2GIBdb4qt7pRvR2GbKw11ol3F7GFINc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFkOO0aLTr7m1qXMWFwkGwLdbXMU/B1M9Kra/gasTRCvxzCa/e
	37timrBzOzt2lZthVlaNPzD7UrwhnOTIi2/q90aT0AowYqBpBOvUXyCcWuFl+X8YQ5U=
X-Gm-Gg: AZFdTZd3fQ5vnTY3DjB27H4Xwg+M6466VBpvZ77StRRGgxzyd7/jL+c0TR2nxhxEvTP
	rpZy+V2HLeKHc8F597CAtqFnghsXydNprhEyFWcb+y1pWsw4AWPFVNYgEPr66GS4ESJSl6oBIVc
	R2EnVEfGwczGxY2flPKEoXCi0xNhS4yy+Ye+dQSizgnxJ7jd2raUZb1FplCCw18GFOrZjEWhMVX
	DdhomDVpNaQPmx5GDS6bDTri8nlo3EUoh1JavmlENKvVFhZj6BBOGrI4gwv54qcRiY7kKnKaqDf
	T2xQG1a4Gbjpdafl3AtMcMwa/UpEgEYME4+uWJqGeKApVYMaLO0+zPETnRMYynKvYex2NOOvNaM
	DmXdyXqDG+8SllUGege+tCNHqB+jU2UNZvZkeCBWy+vN8fuU+1i569JawMyJGs41RLgz+8verDS
	H+/yirsSAZ/2D/Ghf30ly9QURNUf3pSfa7q76t5C2+BNMOllukGD2FICRXw3osdXjsY1/EX6oyL
	jaMyfYz20dMjRn9QSJRoEckqU03SPvHJ5hVfIo6vIhq6MaT+WnozrVr5QZw7A8kr+ZZNkNln3J/
	loCp2ugsnG0JrThlJVYj24e2VYaD6SRzdMkUIAkZegFL6KRTkKI9Yv1hQALVQgccBA5/47DLOfw
	Y+LA9i4FWcjKb+1nmyLzdqasOd1fYZN2s08zsp2gbygmZLv04+WG2xWdfd1L2nftGwjt8s9Zb/B
	Z4ydsJ/wIKFUcWPa3KoDUJVxXHqG3oXrYbUFoYut+3qepROwmjVazd1Juyvu42
X-Received: by 2002:a05:690e:a46:b0:682:7f89:45a2 with SMTP id 956f58d0204a3-6827f895517mr1706365d50.65.1798661503154;
        Wed, 30 Dec 2026 12:11:43 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4277:a497:a903:152? ([2600:1700:6476:1430:4277:a497:a903:152])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e00facc4sm15052610d50.22.2026.12.30.12.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:11:42 -0800 (PST)
Message-ID: <8db9b049522f0c27b1640d128187bd8173c124b4.camel@dubeyko.com>
Subject: Re: [PATCH v2] nilfs2: reject relocation descriptors of the DAT in
 garbage collection ioctl
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shuai Liu <847807867@qq.com>, linux-nilfs@vger.kernel.org
Cc: konishi.ryusuke@gmail.com, penberg@cs.helsinki.fi, 
	akpm@linux-foundation.org, 
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 12:11:41 -0800
In-Reply-To: <tencent_F48B714E0CB8D3484BB294C8C734FDE16A0A@qq.com>
References: <tencent_F48B714E0CB8D3484BB294C8C734FDE16A0A@qq.com>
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

On Wed, 2026-12-30 at 15:54 +0800, Shuai Liu wrote:
> NILFS_IOCTL_CLEAN_SEGMENTS takes block relocation descriptors
> (nilfs_vdesc) and creates GC inodes for the inodes they refer to in
> nilfs_ioctl_move_blocks().=C2=A0 The DAT is not supposed to appear in
> these
> descriptors: its blocks are relocated through nilfs_bdesc entries
> handled by nilfs_ioctl_mark_blocks_dirty(), and nilfs_cleanerd never
> puts the DAT in nilfs_vdesc entries.
>=20
> However, a descriptor with vd_ino =3D=3D NILFS_DAT_INO is accepted and
> creates a GC inode carrying the DAT inode number.=C2=A0 When the segment
> constructor then writes the data blocks of that GC inode, they are
> recorded in the segment summary as nilfs_binfo_v entries (16 bytes
> each, nilfs_sc_file_ops), but nilfs_segctor_update_payload_blocknr()
> dispatches on the inode number in the summary and processes the file
> with the DAT inode number using nilfs_sc_dat_ops (8 bytes per block).
> The summary is therefore parsed with wrong entry sizes: the file info
> entries that follow are read at shifted offsets, and the payload
> blocks that follow get assigned through the bmap of another inode.
> When such an assignment looks up a key the other b-tree does not
> contain, it fails with -ENOENT, which nilfs_btree_assign() escalates
> into a WARN_ON(), or which surfaces as a bogus "invalid pointer"
> corruption report in nilfs_direct_assign() followed by a read-only
> remount.
>=20
> The filesystem is not corrupted in this scenario, so the right fix is
> at the source of the mismatch: reject descriptors with the DAT inode
> number in nilfs_ioctl_move_blocks() before a GC inode is created.=C2=A0
> The
> ioctl then fails with -EINVAL and the filesystem stays read-write.
>=20
> Verified on QEMU/x86_64 with the syzbot reproducer: the WARNING in
> nilfs_btree_assign() and the "invalid pointer" / "broken bmap"
> reports
> no longer appear; the ioctl fails with -EINVAL and the filesystem
> remains writable.
>=20
> Fixes: 7942b919f732 ("nilfs2: ioctl operations")
> Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfe82ed06173461b15f1f
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Link:
> https://lore.kernel.org/r/bb26f069631097d144e728773069c3426e69c4ab.camel@=
dubeyko.com
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
> =C2=A0fs/nilfs2/ioctl.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/ioctl.c b/fs/nilfs2/ioctl.c
> index 2440d072d31c..361c32f92f12 100644
> --- a/fs/nilfs2/ioctl.c
> +++ b/fs/nilfs2/ioctl.c
> @@ -619,6 +619,10 @@ static int nilfs_ioctl_move_blocks(struct
> super_block *sb,
> =C2=A0	for (i =3D 0, vdesc =3D buf; i < nmembs; ) {
> =C2=A0		ino =3D vdesc->vd_ino;
> =C2=A0		cno =3D vdesc->vd_cno;
> +		if (unlikely(ino =3D=3D NILFS_DAT_INO)) {
> +			ret =3D -EINVAL;
> +			goto failed;
> +		}
> =C2=A0		inode =3D nilfs_iget_for_gc(sb, ino, cno);
> =C2=A0		if (IS_ERR(inode)) {
> =C2=A0			ret =3D PTR_ERR(inode);

I tested the patch in a KASAN/lockdep VM on top of 204d9a62039b:

  - syzbot reproducer, 120 seconds: no WARNING, no "broken bmap" and
    no "invalid pointer" reports. The ioctl fails with -EINVAL
    ("error -22 preparing GC: cannot read source blocks", 1343 times),
    and the file system stays read-write.
  - The same scenario as a timing sweep over 63 runs: only the
    -EINVAL messages, no warnings.
  - Garbage collection by nilfs_cleanerd on a filled volume works as
    before: the dirty segments went from 952 to 225, and the data
    is intact after a remount.

xfstests -g quick on nilfs2 fails 103 of 650 tests, and 102 without
the patch. The only difference is generic/465, which is flaky on my
setup and failed with other unrelated patches too. KASAN and lockdep
reported nothing.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
