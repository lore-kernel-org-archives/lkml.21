Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163519;
	b=3OGk0tCRBF8B9mWn4NNJ/v6Usb5o1Z9WdzhOy2CajBnqHT0aOcI/QiUc310nmxERQmHj
	 XbXwQNkBQj6EIUkO52h+a/VqeOw9fL27gGw4cz75K0D4XCUUcXWH4ZyS4NXitJON4u48p
	 Pk5xdkTtohUeL6NEJFzBOv/SpYnmRI0CaD3lrU1QEn0dMat1g59CPjJwJsd8AjAqZggwg
	 4H7FSRUfB85mCfId57U7BV/bOhfJZHHXFIQYTvk9Xv3T4DXKFGoDxHl/eRK5Sb0UQ980P
	 gK9Ws+AJZYWIAELLxaxQLdUgFjWgDTC+Jt+8OVxWFXKVeJ85EcYqeREWltnhPNUfeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
	b=R2V12li+aW926YbN7FFEPvEhiUtNJgJ9XIrI5hQYpRpmjOD91rScFY19W+nEaqSnOkH0
	 KshjvT+OXT9k4KsjnCU9jGxnEOEnv0mOZSa2dKX80DyETLhsc51pIp1MTT5uTrD5J85kL
	 8aHenVASf47amgJsXyrGiB5Ty5dxwKBsNQQuRki4aEXXTa1zINrkkYbvhRU7vQIFyDKc6
	 ccyYgZ6dufBfAVubowLsiV64qScIqCka0P6BpDfNx8SZ3TUnt/FjwijuJ7QWoHrNScyaE
	 ZrdpytBvtlgv5vrdcyYbE1tsHmrtr7uKw6+D1PNu+6XqozMTd62yBcNZLDxU60pEnvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lY5PDmqZ;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33176606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33176606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lY5PDmqZ
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d26094beso106007297b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796163517; x=1796768317; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
        b=lY5PDmqZ8oLv/YuETtqiUzeNr689PINqebEUwYl6acZ5fUcIzvMXkz72+LJf+KHPnh
         VUNGgSJfWN/IZBDRDrJmWvCRvclAQ6WdofhRHfut5BFMN/+2BEaZ9mVQEyMo6qc7/nDL
         OAkkny/4LSUAWWi4k1K0lRxneM4zgIwYPyztybaFWB9JlNa2pFsMMnflTAQr7sHr9OfV
         QtW6QoQBocht5MNIaS0Ck6iclblzXiIrIfIRoNJadIb3nbqFTgsx2ZdJReXHFmjPJvFP
         DOcZcrgCXc1E2h0QStDzGfrj1szqFFWzgGkvFUiHBxJ6swAWUzlhWd7XaRv4CrUuktA9
         +kaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163517; x=1796768317;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4HDsPmfbU2ua7N/ROZ0BB/0YwxdFXUxLWLWth/xz0B8=;
        b=dP/1bJFlBrVfynZ/VnPDbY/TwsjO6khKRIQaw72rlyl5NTq5T7fvrl1cFsRtaqMUL/
         ESO7xLXs3imcV/jda+4QX5a7USVNNSPILNXV/N/0u2JpjFIzFIDuzp+1ZHHWfYq8YCnd
         Cz44j7+6iN/aCBUe2YL1Hz2usx6OekCvQGjl80TTR1uQ4Hs2ekMxLur8d5uLPELgfCAz
         ChGQcy01QhKRzXn6Z7Qt6h+xf9cjvHzGfDBOqKXuidaqkafbA+TWclbKEdRnMvsVUZBo
         CTEy5pZKkcl6JeCs/t2aL92Gc1YrkgnSPPI/sACmyQ/wKghalzthKzoWWGIePcQeA7j8
         uSFA==
X-Forwarded-Encrypted: i=1; AL+hErFaJd5CPQov0CcTrRmOd/VjkBdFsiopUltveNk4KnW3Lr0x3Qsa869ONpNe/Da1kBjuvM4ed97rQkNfP5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hkRzklKON3z93gLEnwyl8b7R7/RkNdHmctb0cLIKwJBDj34yI
	Jvhdq+QDka6KYSTTvEUuCJ3wgnnESGFwW+NSHhb00ZK6GQfAteWSVYqeezttyuZc5k8=
X-Gm-Gg: AZFdTZdpJwAxAg+YWyW54e3b5GmTOJQfayLwql0h5mqg9Td4DbLSNmVvyVnwOBMyDE9
	Hp66Ey6zhgFRXarE0YHAr/AXqsWMvR3gfpGh608m8OMNqdl7RJXVPxfiOlG/27s4URccq4hA+K9
	IX07zu6R1zqyUVzEzeBYCh7UKlZBynmwS74f8VfNNE7U0lZmx9BkXyaszt2530yjRP2HRL9huop
	XFpVW419fyWhgvDh4zEYaf0lp2X3H0ZpRcAm5fvYmbuoFMAJ7edRD/dcl+tMSmSXPUe8bDAau/B
	nPxeXqy+ymFmg2Jn0GumqWNE/1GY3YwWChkjpxVvfSwkM03qEK5qlin0cVSOMS0DS3vY03oCTET
	3jn3scdAPs4X2IsLot6GofuFoCchi1Lf1C/pX/zp4OK+EADWlY4+JZZSHpgFH7vwR6gsBQNsfxY
	/tN8Q/rRTMorfbBisw01aDKdCJg9Rdvt2IsLFAW7Ais7GJp0D+5caIOHiU+sgFrxvrIDZXtvN2B
	7dEzqK837em+c23CZNINnoJhuUXOagjvcREeGSCdzeXsVJIYXC6eEgFxuk+adDYSUM4wEUI5/bM
	ox0HPnEDTgoBnb7QQwsJ7D0AQPMt+7/wPmpq76RSM2BaIOwQKRwgJ6kU6gXLecyREXT1N0vjoOp
	pvonueko1xJsxekncWmmveMA/GIOJP/cn/5Jrhp1vZjEXlDV5Y72BsSZKLS1e4A7BQVkoSg==
X-Received: by 2002:a05:690c:c4e1:b0:8b3:b711:596b with SMTP id 00721157ae682-8b520517c8fmr174346697b3.57.1796163516974;
        Tue, 01 Dec 2026 14:18:36 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:f726:86c4:c7ef:c27])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202dd36dsm147511967b3.26.2026.12.01.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:18:36 -0800 (PST)
Message-ID: <98eeb224a2bedd951956437ecf83a8e183bb3a20.camel@dubeyko.com>
Subject: Re: [PATCH 2/3] hfs: return ERR_PTR() from hfs_iget()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Konstantin Adzer <info@massivetech.ru>, Alexander Viro
	 <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 14:18:35 -0800
In-Reply-To: <66c696d294765fa5692ba07a5dcc4e7a2b41887f.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
	 <66c696d294765fa5692ba07a5dcc4e7a2b41887f.1796132090.git.info@massivetech.ru>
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

On Tue, 2026-12-01 at 16:06 +0300, Konstantin Adzer wrote:
> hfs_iget() returns NULL both for a catalog record that is neither a
> file nor a directory and for a failed iget5_locked(). hfs_lookup()
> turns
> that into -EACCES and hfs_fill_super() into -EINVAL.
>=20
> Return ERR_PTR(-EIO) for the unexpected record type, the error
> hfs_read_inode() returns for a bad record, and ERR_PTR(-ENOMEM) for a
> failed iget5_locked(), and pass the error on in both callers, so that
> hfs_iget() can forward the error of iget5_locked() once that returns
> ERR_PTR().
>=20
> Signed-off-by: Konstantin Adzer <info@massivetech.ru>
> ---
> =C2=A0fs/hfs/dir.c=C2=A0=C2=A0 | 2 --
> =C2=A0fs/hfs/inode.c | 8 +++++---
> =C2=A0fs/hfs/super.c | 4 +++-
> =C2=A03 files changed, 8 insertions(+), 6 deletions(-)
>=20
> diff --git a/fs/hfs/dir.c b/fs/hfs/dir.c
> index f6b97da19788..b6b8945712a9 100644
> --- a/fs/hfs/dir.c
> +++ b/fs/hfs/dir.c
> @@ -35,8 +35,6 @@ static struct dentry *hfs_lookup(struct inode *dir,
> struct dentry *dentry,
> =C2=A0			inode =3D ERR_PTR(res);
> =C2=A0	} else {
> =C2=A0		inode =3D hfs_iget(dir->i_sb, &fd.search_key->cat,
> &rec);
> -		if (!inode)
> -			inode =3D ERR_PTR(-EACCES);
> =C2=A0	}
> =C2=A0	hfs_find_exit(&fd);
> =C2=A0	return d_splice_alias(inode, dentry);
> diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
> index 7e590e1308ea..b836b2f8d544 100644
> --- a/fs/hfs/inode.c
> +++ b/fs/hfs/inode.c
> @@ -433,7 +433,7 @@ static int hfs_read_inode(struct inode *inode,
> void *data)
> =C2=A0 *
> =C2=A0 * Given the MDB for a HFS filesystem, a 'key' and an 'entry' in
> =C2=A0 * the catalog B-tree and the 'type' of the desired file return the
> - * inode for that file/directory or NULL.=C2=A0 Note that 'type'
> indicates
> + * inode for that file/directory or an ERR_PTR().=C2=A0 Note that 'type'
> indicates
> =C2=A0 * whether we want the actual file or directory, or the
> corresponding
> =C2=A0 * metadata (AppleDouble header file or CAP metadata file).
> =C2=A0 */
> @@ -451,10 +451,12 @@ struct inode *hfs_iget(struct super_block *sb,
> struct hfs_cat_key *key, hfs_cat_
> =C2=A0		cnid =3D be32_to_cpu(rec->file.FlNum);
> =C2=A0		break;
> =C2=A0	default:
> -		return NULL;
> +		return ERR_PTR(-EIO);
> =C2=A0	}
> =C2=A0	inode =3D iget5_locked(sb, cnid, hfs_test_inode,
> hfs_read_inode, &data);
> -	if (inode && (inode_state_read_once(inode) & I_NEW))
> +	if (!inode)
> +		return ERR_PTR(-ENOMEM);
> +	if (inode_state_read_once(inode) & I_NEW)
> =C2=A0		unlock_new_inode(inode);
> =C2=A0	return inode;
> =C2=A0}
> diff --git a/fs/hfs/super.c b/fs/hfs/super.c
> index 7abc0e61a222..809da672fb0f 100644
> --- a/fs/hfs/super.c
> +++ b/fs/hfs/super.c
> @@ -378,8 +378,10 @@ static int hfs_fill_super(struct super_block
> *sb, struct fs_context *fc)
> =C2=A0	res =3D -EINVAL;
> =C2=A0	root_inode =3D hfs_iget(sb, &fd.search_key->cat, &rec);
> =C2=A0	hfs_find_exit(&fd);
> -	if (!root_inode)
> +	if (IS_ERR(root_inode)) {
> +		res =3D PTR_ERR(root_inode);
> =C2=A0		goto bail_no_root;
> +	}
> =C2=A0
> =C2=A0	if (is_bad_inode(root_inode)) {
> =C2=A0		iput(root_inode);

Thanks for the patch. However, this change is already in the HFS tree:

  e124d2564bdb ("hfs: return ERR_PTR() from hfs_iget()")

It is in the for-next branch of [2] and was posted here [1].

Thanks,
Slava.

[1]
https://lore.kernel.org/r/tencent_190DA969DF79232C4E2FA681510C3E365108@qq.c=
om
[2] git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git
