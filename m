Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297963;
	b=q/Q93sIjjetHj0m0Hj4y360/D3e5y4kNOqTGrHM6pVJZIuDqr0MjchUz82HDsy8GboWw
	 wgN2nCCnv2IEXZgMgLwp7Yx2EAcA9GY1rRhTB04lV84uzmgP0YkRJQ1gMVG55dI90b1Cd
	 4dB6YHftcglIX5v7EypOEFqDrjE2dz1SPALRBs2klsxD2xmw341ml9VSZ8LfGNYTEB014
	 IqjxRPD1mMfznuDGgaglJp78yM/SJ3HB9eiF3k0qhx4hZrHttb8mjGC/0vMku/pRlvzr/
	 Kc58Wh9cwjhPR9kTjO4C4cMGjAHME264MpYAYUjKwOywFFA3PqnujWxEpXVyoRyr/1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
	b=2FmGeW/1WNFL3SV4Sv8f0HezTgkDvJQd/tg9SHTvDR3Gko8d3yYz+t6t12gFkdDrFyt2
	 QSj7M+350BCSlM9DmInJ1popUD4qBoYCRtOJJ6Ws12/WNeRmmkWl/TeC+PiQ7bmT+AUdI
	 1jvl04/5dV2Zlg/5DrPkhqhbkWHw0sSSijDlEP9nuJ9PL81K5AygXA4dM0lYkWa2SoZ4e
	 i9CQQHG6nKb2BzW5IR/VfAtt4xd8LU/KwuwQFGyjNTcbFCeMgtZ5R0EWUDpizmlFl9KXX
	 w+MLVIRauY8S1HwYLNywY4f3aepQoeoUCk7NwXkZwniN2RIsfyFMWNGSzO2ieoG3pzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIOY3JFN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E72606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIOY3JFN
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7796b2600so105297b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:26:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297961; cv=none;
        d=google.com; s=arc-20260327;
        b=fW1en1zU1saxOVIObFFhr727nlMaOe159+SvL7D4TWeCgg3uwV240BgS98p5MPlB2n
         8IfUENDW3TM1CLxGmm7/t9oFASa9EyUBmP17Cik/q8IyC8gphu/06t0kc5VNlpUO5gG9
         MqeNRXdkxqUamFNSBxdhi9J0JbbkPOY0Hjk6XBzOmQO/3uvqTsHK/mfbE0JjG/rqb7+J
         OQ+CDOrDeQ6pGBl0XlioPHqxJHcMba/KKcxyKps9WQ/zhA6wwvjt9HON+Xo86kJUrQEj
         vBf22dNivcJrrpHJB+od5BxDQyPkZv2WYBEaK2uFney+hI/29zkJSLz+HC9H0V+iO7WI
         G5SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        fh=QYLICJy0miPfKD6V+V1t5L6UYITqp1m/OdV9SXKEo9E=;
        b=LKxBvSTw0ve88ubHDZ1rfsDGqFFC3SUXtj9f7qOZQ6T6o/5f1iBEgz9dgGl94wbMBP
         PZMyPlcWlVy4yDpwatkH2lUSRVQHXHhVMe1dq83FBEkA1lzsH4/AKVVUdcFDw/ZuTra1
         lnuOSGScuJ/oHs9veefEUg36uV8YI+Yaf2I+znI+R/Y8cTAQdWZHWEZe/3HpOgY9vg2u
         dz/igCmqt+o194diWgMN7BpDaz1vGPcnCM/0JOQ8zAcQGxyua67/JZwtqK2ca3HENcsk
         Ool46dLa4dXSxd8HM3uJtN+AaFXTFKV3Ooc+QDrFO5urL+WTFISuVnAtsytpnWCOrmWZ
         u2cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297961; x=1797902761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        b=OIOY3JFNCHZVKYi8p0FqEPGFlsiJk9tfriYQkaJWR5XGRx+fSG/xQYg2yguul80f+e
         556WZ9fzGBdE433Lm2bCVaOruBdWkG8gsgCYL5+QcwKPolCohBsi0kBeVueLye1XsxQz
         +gYEHxNiveibUseanInzbORvCOOdnw2BBaquC/xo+H1wMQKSj1OLVRUwiEzVDHa6cmfi
         CloDk+ouMptnrjifEXWRqeRXRMQh4r9/Q/gKqoPNr8WH/U/22k30rLEGxkDdpb6aNYQe
         0E2bq8UDKlqBUaS6FeoQ6DItO3991FMkY5E8FG8D5a6J+W7Z/ifk2FecB/8DCVlNZd5s
         cvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297961; x=1797902761;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWsd/KEU4B7FaEb8fBKhBoe/25MhZ2wctpw3wIeqxz4=;
        b=d52hWjrdFuRuYqYnD3yZmhPww18uzKMq3JlSLsGYPaiozvyL9WcJiQFJllNnxsrL/n
         S0jUfDN6cz1IR/pfeynS+TG+DtVHhlRno9CZX7PSSavYI5g8BaEyZo7s60pvrW7MoTtk
         i8ph8wvZXyUj++H+RmvFJcI4HuYOf9YSQ/Q2YBSdKSMTmnR91vZcJ0kVtgyjzKQN9sui
         NUoU6/Zf37AD3geOPfhyLciN0Mvm6syxyuOyT8MSiQ0sDkQ2Pl5vhGoIDqXU3vzQUwxP
         lBDuTDk4NfzRheDyUZzqa4D4IP991L/qhlNdGsXWuXEIGUgQ91kpvCRi/PcLdTPTkbJm
         b9VA==
X-Forwarded-Encrypted: i=1; AL+hErFZDX3mNxolJUQTvJXuLxjYOIhpShc7sc39BGNJWljuHh3oip5uqJaPq1b9Ok9YUMArhoazFbO+YF9097I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEgtsPFZPuY+rj0+RHAKD2lLxYZ3NTcA9YdGlRlQgfc0WLyIEl
	VfVBiE8XJxoEvBq5j0+HJb6Cu1IjZThrMFKGd/hW9FU3OL/UU4ExFuF0IXgozGeHrFYAI36+Z8N
	FRd1OUv9WiGQjNw95hFMzGt50aUwx/O0=
X-Gm-Gg: AZFdTZdwUjoNFmcDEOMKGfJ2hN3dDIUd+CL+H9nF3GbQJYiXLsuMRG2Bhc3E6qD7Loj
	P4ep2vIf2NlCanenhM1GGQC/5tguM3iKPdk0qPbfoj5d/hdFq0orITlSRamDxrgg4+DIacIUbqs
	HlYbFRnAgVzHUctrhQzFRWekrksnutKCpNH8wQ5d43qpYTrWeDAjrIP5ap8W56UIQygzQqidve0
	nHleWdYKLRdAsELY3qkRVGV0uCPT/2FI5Zb9+xDR0UhTcQN6jQkPICLI/fiQcL6nLCwYJf89/gZ
	/2OlbxtuehWR2O/agxrl+MfmnYClDbI/41wd/xViJxlgnh+bQhs3r0tP/2WZQfF7yRyMwgvUDeo
	ElexcwvrZasxkcoGrsWUH1cxfYaFjWSnj6RetBuE=
X-Received: by 2002:a05:690c:e210:20b0:8b3:87a:1e5c with SMTP id
 00721157ae682-8b765a737d7mr73526937b3.4.1797297960833; Mon, 14 Dec 2026
 17:26:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214223409.44282-1-evanfengff@gmail.com>
In-Reply-To: <20261214223409.44282-1-evanfengff@gmail.com>
From: CharSyam <charsyam@gmail.com>
Date: Tue, 15 Dec 2026 10:25:49 +0900
X-Gm-Features: Aa3M54pnBu_Lol3LzoBsInDfdFJn89JDCvUn5xFel1Yyn5Vbkn34QRQQGFlDuYw
Message-ID: <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
To: Yifan Feng <evanfengff@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yifan,

I tested the remount-options patch on b327e561ac1e and found a
lost-update case. The patch copies all mounted options when a
reconfiguration context is created, then copies the entire set back in
ntfs_reconfigure(). The VFS only acquires s_umount when applying the
context, so another remount can update the volume in between.

I reproduced this on x86_64 QEMU/KVM with a 256 MiB mkntfs volume. I
created a context with fspick(), remounted with uid=3D1000, then set
gid=3D1001 in the saved context and applied it with fsconfig(). Relevant
lines from the guest console log:

    =3D=3D=3D STALE CONTEXT TEST START =3D=3D=3D
    INITIAL:
    /dev/vda /mnt ntfs
rw,relatime,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3Dcontinue,mf=
t_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams_interface=
=3Dnone
0 0
    FSPICK_CONTEXT_CREATED
    AFTER_UID:
    /dev/vda /mnt ntfs
rw,relatime,uid=3D1000,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3D=
continue,mft_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams=
_interface=3Dnone
0 0
    STALE_CONTEXT_APPLIED
    AFTER_GID:
    /dev/vda /mnt ntfs
rw,relatime,gid=3D1001,umask=3D00,iocharset=3Dutf8,case_sensitive,errors=3D=
continue,mft_zone_multiplier=3D1,native_symlink=3Draw,symlink=3Dwsl,streams=
_interface=3Dnone
0 0
    BUG: uid=3D1000 lost after stale context applied
    =3D=3D=3D STALE CONTEXT TEST END =3D=3D=3D

With a fresh mount for each case, the same test also lost these
previously applied options:

    LOST fmask: fmask=3D077
    LOST dmask: dmask=3D022
    LOST errors: errors=3Dremount-ro
    LOST windows_names: windows_names
    LOST show_sys_files: show_sys_files
    LOST nohidden: nohidden
    LOST sys_immutable: sys_immutable
    LOST hide_dot_files: hide_dot_files
    LOST discard: discard
    LOST disable_sparse: disable_sparse
    LOST native_symlink: native_symlink=3Drel
    LOST symlink: symlink=3Dnative

The "BUG:" line is emitted by the test script, not by the kernel.
KASAN_GENERIC, UBSAN_BOUNDS, and lockdep were enabled; none reported a
problem. This is an option-state error rather than a memory-safety error.

Could the patch reject a context whose option snapshot has become
stale? A generation counter captured with a consistent snapshot and
checked before applying the options would prevent this loss. Applying
only explicitly supplied options would fix the fspick() example, but
mount(8) can also resubmit previously printed options that may be stale.

Thanks
Daemyung

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 7:34, =
Yifan Feng <evanfengff@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> A remount parses its options into a new struct ntfs_volume, which
> ntfs_reconfigure() never reads.  So a remount accepts every option and
> applies none of them:
>
>   # mount -t ntfs /dev/vda /mnt
>   # mount -o remount,uid=3D1000,windows_names /dev/vda /mnt
>   # grep -c 'uid=3D1000.*windows_names' /proc/mounts
>   0
>   # touch /mnt/PRN
>   # ls /mnt
>   PRN
>
> Start the context of a remount from the options of the mounted volume
> and copy the parsed options to the volume at the end of
> ntfs_reconfigure().  uid, gid and the masks then apply to the inodes
> that are read after the remount.
>
> The character set and the case sensitivity cannot change while the
> volume is mounted.  Accept them with the value in use, which mount(8)
> passes on every remount, and refuse another value, as
> streams_interface and mft_zone_multiplier do.
>
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> On ntfs-next (b327e561ac1e). Tested in QEMU (arm64) on a volume made by
> mkntfs. Before: of 62 option cases, 40 were accepted by a remount and
> not applied. After: the options are applied, shown in /proc/mounts and
> take effect (owner and mode of a file without stored Linux metadata,
> system files in listings, the windows_names check, discards on
> truncate, allocation of holes, setfacl after remount,acl); 6 cases are
> refused on purpose (iocharset, nocase, streams_interface). A remount
> without options and "mount -o remount,ro <dir>", which passes all
> printed options, keep every option. A refused remount changes nothing.
> Remounts in a loop while three processes use the volume, and all of
> the above on a kernel with KASAN and lockdep: no report.
> Inodes that are in memory, the root directory among them, keep their
> owner and mode until they are read again; ntfs3 behaves the same way.
> Found and written with the help of an AI coding assistant.
>
>  fs/ntfs/super.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
>
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c70..dd0bb7fcc3ef 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>                 break;
>         case Opt_nls:
>         case Opt_charset:
> +               if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +                       if (!strcmp(param->string,
> +                                   NTFS_SB(fc->root->d_sb)->nls_map->cha=
rset))
> +                               break;
> +                       ntfs_warning(fc->root->d_sb,
> +                                    "Cannot change iocharset on remount.=
");
> +                       return -EINVAL;
> +               }
>                 if (vol->nls_map)
>                         unload_nls(vol->nls_map);
>                 vol->nls_map =3D load_nls(param->string);
> @@ -295,6 +303,30 @@ static int ntfs_parse_param(struct fs_context *fc, s=
truct fs_parameter *param)
>         return 0;
>  }
>
> +static const unsigned int ntfs_option_flags[] =3D {
> +       NV_ShowSystemFiles, NV_CaseSensitive, NV_SysImmutable,
> +       NV_ShowHiddenFiles, NV_HideDotFiles, NV_CheckWindowsNames, NV_Dis=
card,
> +       NV_DisableSparse, NV_NativeSymlinkRel, NV_SymlinkNative,
> +       NV_StreamsWindows,
> +};
> +
> +static void ntfs_copy_options(struct ntfs_volume *to,
> +                             const struct ntfs_volume *from)
> +{
> +       int i;
> +
> +       to->uid =3D from->uid;
> +       to->gid =3D from->gid;
> +       to->fmask =3D from->fmask;
> +       to->dmask =3D from->dmask;
> +       to->on_errors =3D from->on_errors;
> +       to->mft_zone_multiplier =3D from->mft_zone_multiplier;
> +       to->preallocated_size =3D from->preallocated_size;
> +       for (i =3D 0; i < ARRAY_SIZE(ntfs_option_flags); i++)
> +               assign_bit(ntfs_option_flags[i], &to->flags,
> +                          test_bit(ntfs_option_flags[i], &from->flags));
> +}
> +
>  static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
>
>  static int ntfs_reconfigure(struct fs_context *fc)
> @@ -305,6 +337,11 @@ static int ntfs_reconfigure(struct fs_context *fc)
>
>         ntfs_debug("Entering with remount");
>
> +       if (NVolCaseSensitive(fc->s_fs_info) !=3D NVolCaseSensitive(vol))=
 {
> +               ntfs_warning(sb, "Cannot change case sensitivity on remou=
nt.");
> +               return -EINVAL;
> +       }
> +
>         err =3D sync_filesystem(sb);
>         if (err) {
>                 ntfs_warning(sb, "Failed to sync the filesystem.");
> @@ -415,6 +452,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
>                 }
>         }
>
> +       ntfs_copy_options(vol, fc->s_fs_info);
> +       if (fc->sb_flags & SB_POSIXACL)
> +               sb->s_flags |=3D SB_POSIXACL;
> +       if (NVolDisableSparse(vol))
> +               vol->preallocated_size =3D 0;
> +       if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
> +               ntfs_warning(sb,
> +                       "Discard requested but device does not support di=
scard.  Discard disabled.");
> +               NVolClearDiscard(vol);
> +       }
> +
>         ntfs_debug("Done.");
>         return 0;
>  }
> @@ -3008,6 +3056,8 @@ static int ntfs_init_fs_context(struct fs_context *=
fc)
>
>         NVolSetShowHiddenFiles(vol);
>         NVolSetCaseSensitive(vol);
> +       if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE)
> +               ntfs_copy_options(vol, NTFS_SB(fc->root->d_sb));
>         init_rwsem(&vol->mftbmp_lock);
>         init_rwsem(&vol->lcnbmp_lock);
>         mutex_init(&vol->volume_label_lock);
>
> base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
> --
> 2.39.3 (Apple Git-146)
>
