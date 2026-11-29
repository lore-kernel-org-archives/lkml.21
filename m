Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917804;
	b=nBDzBC8SKykA9U6gPFESyDh1Su50BUgSolpN5Y6bWm4vtltkCADnN9OxeMXohnQ3UdA6
	 d0GXMmo0gqcpqUAcqP8gKsl9yNEZJKWtImD/KofJnhuH3HifrrnOvFHdQIPKCbX8GhPYW
	 yTFAbdXCSagOcp8Y9MXlkXcYT1mYRdUV8G2XWoFMi+g7wChT29j7gLcoh+UDR4f9WhR+L
	 yjPHRDu0cL0WGsQoQkuGTtvCl/XVFTKVLCUJ/apJaKU7zi8NDXf7JCdB0rEttLWkkqWJb
	 s0nF5t4PwJNecCr8T+i4wwLwHrXWOSy/7NMQ2A++PIngaaxxXBCAbO+4OJwvRpm6BBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917804;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SwVAac6y+QP973bGI6FEDaVh5P8D7Fmai1s3Tr5iE+Q=;
	b=cMhQrgLBv0Iu4y0QdEMwGOTxDbw8onUvy9dWlphXQiKij1SlRnNbQjD14VTjxFOdc3pJ
	 TcCQ5LbjCMg1IXztvMCaeizWz/qNgCif+l9EAn0Sgcq5LFXi3ksYbpDpSUfaNuY31XM0M
	 rdg/gsBo8noTf/7H2RV+kOiwrydo30oySzednoDhp7iZBBYBpUZaa2v9PYSxhrBuS+Ex9
	 +l4Zad13QsfO+5QmwMR1GcuSyEObjoTZ2rxryCB7qXtlxb/kRlnZva809axXVZiBd8mQH
	 GYCH2iqKrqPbsJ21nzSJJaE3gdyoshlk/tsRShZdu5ZctIwQAO1x6sJzSASdFJly4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he3wA55d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD93B606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he3wA55d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A8F1F00898
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795917804;
	bh=SwVAac6y+QP973bGI6FEDaVh5P8D7Fmai1s3Tr5iE+Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=he3wA55dqaXDrdQnRmKv9nZj36mMnHtmkSALOwy03pt0p+dT4XlPIDpRoyzeHZTb+
	 oDJz+rnLUSoIehzne2BP4F7+fwjH4FRZG+uMQxa29WLaHLXT2XlzVbMiSZGYVYgnW6
	 2HKcwPiljBnPnH2W9O9BkwbKiQL4OpjlCo8eaIoPJD+D7AaGjMewd3dvlgYlz25DtA
	 Npqxut8g3jFk7qYsXzPFG2gtDnpRXdswZtemomthzCy/y1/YcjVxxZsRGaF9DiLXHX
	 oPKK/yQFeK3wvjueNPgXZSZMXNVpQ4cUXwPWBL+JbGYjcIMiz5YbTKTG1xSVwPD3LI
	 g2Hpln5DTJ5kw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1490322366b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:03:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlkOYEF3OQDM4bmfG135a2bHkUO6KASF1vGLvv4kRCIpabeGrkYi37dc8fmxpy7cbXWeM7LjTYhkCQNdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QicVP0FyEKN8u+TGymOwX9vHv+n90I0EraMDRBubOUMRoVmae
	/M6i0Z44AexQC+MOg3BdMNBsUUqN5X4y8wSxph+UhKnNIlYLlP9lr9YtNZfHZ2OM+agKN6NQXXn
	OILmn3a4w/5TI/WqBmj17BpOTtB93hJw=
X-Received: by 2002:a17:907:60c8:b0:c51:de44:dcdf with SMTP id
 a640c23a62f3a-c51de44dddemr530362066b.43.1795917802936; Sat, 28 Nov 2026
 18:03:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128151818.1784793-1-icb@fastmail.org>
In-Reply-To: <20261128151818.1784793-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 11:03:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Fos0EggdBag1Mzz+sn=WBXNRUNT__fRUExfMrB4ivSQ@mail.gmail.com>
X-Gm-Features: Aa3M54ooa2A30ug_ADzFZE86H7XAeH9oLyesAlB6pBQ3frX004XfrppMrornmDA
Message-ID: <CAKYAXd_Fos0EggdBag1Mzz+sn=WBXNRUNT__fRUExfMrB4ivSQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: return the cause of a failed link
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -909,3 +909,43 @@ __le32 smb_map_generic_desired_access(__le32 daccess)
>
>         return daccess;
>  }
> +
> +/* Map a negative errno to a default NT status. */
> +__le32 smb_errno_to_ntstatus(int err)
Do you have a plan to convert the other request handlers to
smb_errno_to_ntstatus() ?

> +{
> +       switch (err) {
> +       case -EACCES:
> +       case -EPERM:
> +               return STATUS_ACCESS_DENIED;
> +       case -ENOENT:
> +               return STATUS_OBJECT_NAME_NOT_FOUND;
> +       case -ENOTDIR:
> +               return STATUS_OBJECT_PATH_NOT_FOUND;
> +       case -EEXIST:
> +               return STATUS_OBJECT_NAME_COLLISION;
> +       case -EISDIR:
> +               return STATUS_FILE_IS_A_DIRECTORY;
> +       case -ENOTEMPTY:
> +               return STATUS_DIRECTORY_NOT_EMPTY;
> +       case -ENAMETOOLONG:
> +               return STATUS_OBJECT_NAME_INVALID;
> +       case -EXDEV:
> +               return STATUS_NOT_SAME_DEVICE;
> +       case -EMLINK:
> +               return STATUS_TOO_MANY_LINKS;
> +       case -ENOSPC:
> +               return STATUS_DISK_FULL;
> +       case -EDQUOT:
> +               return STATUS_DISK_QUOTA_EXCEEDED;
> +       case -EROFS:
> +               return STATUS_MEDIA_WRITE_PROTECTED;
> +       case -EOPNOTSUPP:
Please handle -ENOTSUPP here as well.

> +               return STATUS_NOT_SUPPORTED;
> +       case -ENOMEM:
> +               return STATUS_INSUFFICIENT_RESOURCES;
> +       case -EINVAL:
> +               return STATUS_INVALID_PARAMETER;
> +       default:
> +               return STATUS_UNEXPECTED_IO_ERROR;
> +       }
> +}
> diff --git a/fs/smb/server/smb_common.h b/fs/smb/server/smb_common.h
> index d3d19f1a23ea..1d93bd00fcd1 100644
> --- a/fs/smb/server/smb_common.h
> +++ b/fs/smb/server/smb_common.h
> @@ -300,6 +300,7 @@ unsigned int ksmbd_server_side_copy_max_chunk_size(void);
>  unsigned int ksmbd_server_side_copy_max_total_size(void);
>  bool is_asterisk(char *p);
>  __le32 smb_map_generic_desired_access(__le32 daccess);
> +__le32 smb_errno_to_ntstatus(int err);
>
>  /*
>   * Get the body of the smb message excluding the 4 byte rfc1002 headers
> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 5b0722fe7788..2a48b875c327 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -705,6 +705,15 @@ int ksmbd_vfs_link(struct ksmbd_work *work, const char *oldname,
>                 goto out1;
>         }
>
> +       /*
> +        * Fail first if the source filesystem has no hard links.
> +        * vfs_link() would only see this on the target directory, and it
> +        * returns -EPERM for it.
> +        */
> +       err = -EOPNOTSUPP;
> +       if (!d_inode(oldpath.dentry->d_sb->s_root)->i_op->link)
> +               goto out2;
FUSE registers ->link even when the daemon lacks hard-link support. If
the daemon returns -ENOSYS for FUSE_LINK, fuse_link() returns -EPERM
and ksmbd reports STATUS_ACCESS_DENIED. This may also be a layering
violation.

> +
>         dentry = ksmbd_vfs_kern_path_create(work, newname,
>                                             LOOKUP_NO_SYMLINKS | LOOKUP_REVAL,
>                                             &newpath);
This lookup also uses LOOKUP_BENEATH. If it rejects a path with
-EXDEV, the new mapping returns STATUS_NOT_SAME_DEVICE. Please
translate -EXDEV to -EACCES in the IS_ERR(dentry) branch so this
case returns STATUS_ACCESS_DENIED.
Thanks.
