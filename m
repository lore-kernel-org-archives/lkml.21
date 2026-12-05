Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796489723;
	b=ICT5fosGO9eQRklS48DgipRnCCyzlDdUeasNsN4qSKZgI3rURqxeqocrYbg8kjzWE/dx
	 LIBBy8f8guEnhUK7whKBqAx2h/NWmwDMY9jOM2rkg5hfW0TOvwHrnxydkQ7e1mHIdehBr
	 /DwpjuOog0/hxvjQ5+hjLMyb9MkRFFPUdEfJ9q5zVWMpwqV7l6WzXvj87u/ndhe/iHrL5
	 BqN899BGnILsCQGFijUWsg55GXIMUtDjVzksErmUdkIjVS5K+pWfBoRVslEkA9yK+FlGk
	 cBU9Aj3zyNUsgfC3+WxdfVy30Fz+IAj8zHlSo23wHAjTLXMaN1M7vD3cg3Z5ODCvOnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
	b=M6MqN3EaBzo/9J5SrrhhnID2iVxeY4jSb9C0qH7jGZ+vFeEhXO713wQmxt+0wtzOb3sX
	 2dZ1uW1hi3ghUeFGtJAtTNQRvPXM8524YuhyURFgKo7/Vt++4gsURgCgYGeDHs5qSAB3l
	 jkCPejcf8AAUVtXZmoAtw6rlLi7LbiwZOUid5UNxezpKajpei2/ICxxhUlhBmfD9OvKfB
	 CtGNULqnazX4Cpn+7odRy6hFX78oe9btUbpvSRrtNMmR5lLvE/V4wGrOKlgTp1v9Jd86E
	 gMFo1PI8wejyLc7WWaTlWKOx1VRL+pZOJ6cfGd5L2ihYwhhNgg+AhJkRJmmSZGFaHRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJysSvA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300A0606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJysSvA4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1241235f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:55:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796489721; cv=none;
        d=google.com; s=arc-20260327;
        b=J2iAirvIoSWWkxpwV5lBIXTdNM4KpelmG+9OiGQbo60E77WAaxWEAFdDURRy9Hid2O
         WxGMUlAWNEbHlutCQANDxc3Ot1xddIGd9Au14dP5pQjb0R0y3yq2hx7GIxMvNVqKl1yT
         1l/r9SRtz4bqb7nspC/0Bmciy5rO678b8LWt3zAAz7WC1vTumfWbA5nhDldjLeBxOeRg
         NM1O5VSmwb+x1HJ11zstpl+umEL/APU5H6ADJBbxPqY/Tp2ysU8h33DycuLOQktVZfbn
         NZNaKHf40F0s3faE5rYdHdz/2Z97+4IQSxDb/gfg1OwLf77t3ksM8dsjni/R4/RGJR5X
         +7qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        fh=Ta4uxOjXmBGsUxBJc0xUQVA/zwx7+VF6x3JefckieOY=;
        b=jKXERfXrkazrBySXKVtL5L2OkoqWeJcGzmWenaUVwcqTYo9+ZuqSOVii5khrqXpnL+
         JPCNZ2J5D3QcHqMDSHLuoTuAS+dGmydoRCfPU+GSFiksWZqR9dqUXoMiXAxt5GjoC3ei
         thh1T+BO20e8CtYIxDahzqwO7G1XMFydKmrCbf6Mx38GKb4AvOGEFUASEHRO+nqNLMHO
         EVZ2eocycmS6i8qQZwarAl3DB7Q8E+ACt/xAaSIIJlzc7HNmxHwTEq9f3r1kviNUedlY
         ZJ6JrbGLhgGj9U97e+w2abv5ESjCzYGZomIFFJqUuZukN3TbtpOj720P9vwestb7efbK
         YaQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489721; x=1797094521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        b=zJysSvA4NoITitMhhfBDcvb0P+5JJKtNcznwljljqYnWfnpMlzZq0Wt8/Q5SPG7GzC
         w3X7gCMC1m2ieKGgDgZ7antXy5ZbRP8E6JR7DJy+nyX5aaRJwwyrkrJnBAbjEDACr25G
         o+7hUti2TkvR0HMKtMl65TIcR2MgEovBWE/axTM0SwQIjM842/7AjoKpfobZVIFhBzrQ
         qBKw6TEiPSnTPcxThQQ9hcdYGGnSvNTJ7rtpvFsiMrNGkB9dFZBxpAoZbqS0c8h3hCK0
         Uzz+hUcZiuQ+G8WTcSDRCkOMQ3mBpdRT5pPmn7cZQQDiIcW3JRsaKpZaDNgexaNVJV7b
         KBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489721; x=1797094521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        b=UfnMmfMs3KsuS6/1Mr7tlQLhQdHAwQjYGuxdwdss4MSJte+Gb9xyDAB+EVDOQgOojl
         nbl7gywzvtmd23ok8REKF0zph9/akc9zr0K6BM9zbQ8irHscbdTGTnNb2pbuzwhs2oSW
         PFtOOx/Blxbjbzv3RAUpS1B43rgNxY4Zf7PMT76ivRI/ey9+TplypG+ATsSMSARy8IKR
         m3oPuO/zwnAP441qg115oQyZpq7eb5B+5OH4RlXNgrDwAzXtfQ11EW25g6HDFyyIjCrT
         F8vNhwDvOqufuMTQqSEX3xezhBMDtiswzKHk3zRxNQQ1qOJFgnyskGvfClMQzUclVeFf
         WmlA==
X-Forwarded-Encrypted: i=1; AL+hErFRIc2lcgy8ZQXCS9MnENLyCt1XMoLFhJGquzAfJQMahd2IStBVAYKOVtZKQoK2SjoDdxD1znR/uNLIhtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFokTpvZIn6+4lUQgmUXbb5AgipzgsTpxWpA45QkcA5+wxSzkUE
	cGkUrRJIDePDVliaSUua3U85LpECg8YJwDpzpjQhdO9qZ4S+ND7eBjg/Z+t1ifgaaEBc2cnPnwo
	7B41cHgt9nMFoRakk1KhNjBS3GTzH+4Q=
X-Gm-Gg: AZFdTZdglbVhAgYT02gbke+xBhNGEeXjWiMew5ixqJap7kpHcwQ1rgnWMaFDy7je3Ef
	DhGmEq9h+tDrqSrJj+7hUR33Uv03mcDEawSD1rUF1WQ5MC7PQle6A3kPt/eT4c+fOx3fjbtvE3h
	bsh7n832NM4pcau8/QnlIMq+TFioWOsS+Whvh9P2H1ljMrsJ9GVbhqm4mGIPlWPi11BL3SvwwUX
	Eof3Vb/v5loZeYGt32llUtVaFPyXdGzDa71RCXdwmLd7aejk5+75eztL2CBW8Ps24QyT4XcCpqY
	Gue/Y2RzW0Xn99eZg1ST3yzRkQ3+PCuNY+AovL0e+Pv/Vuxc+BxTBvvTa2EDSCpgyFijIP3Tk4b
	jtFuOxVGlaHanqTAJvhRrU/OklUD8/gumCeQj4Q==
X-Received: by 2002:a05:6000:40c7:b0:4d3:8d53:3309 with SMTP id
 ffacd0b85a97d-4d38d5333eamr7865515f8f.31.1796489721279; Sat, 05 Dec 2026
 08:55:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205032840.96219-1-evanfengff@gmail.com>
In-Reply-To: <20261205032840.96219-1-evanfengff@gmail.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 6 Dec 2026 01:55:03 +0900
X-Gm-Features: Aa3M54qJMLGlmhukVMlpCst-J5ZyHSCqfU1tbaQ5w8QVril47wZ6WL6nZ7rZSF8
Message-ID: <CAKFNMonUvNxL1x+ESDAk4j9J5hH7QQC3eni4gvbhP-E+yZvQTw@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: keep the current mount options on remount
To: Yifan Feng <evanfengff@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Eric Sandeen <sandeen@redhat.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:28=E2=80=AFPM Yifan Feng wrote:
>
> nilfs_init_fs_context() fills every new context with the default
> options, and nilfs_reconfigure() installs them as they are.  So a
> remount that does not repeat nobarrier, errors=3D, order=3Dstrict and
> discard resets them:
>
>   # mount -t nilfs2 -o nobarrier,discard /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,relatime,nobarrier,discard
>   # mount -o remount,noatime /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,noatime
>
> mount(8) hides this when it is given the mount point only, because it
> then passes the current options again.  Before the conversion to the
> mount API a remount changed only the options that it named.
>
> For a remount, start from the options in use.
>
> Fixes: 36defdd9d7c6 ("nilfs2: convert to use the new mount API")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> On the for-next branch of nilfs2.git. Tested in QEMU with mount(2), mount=
(8) and fspick()/fsconfig(); with nobarrier the flush requests were counted=
 before and after each remount.
> Found and written with the help of an AI coding assistant.
>
>  fs/nilfs2/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> index ddad1e4f55ce..a4e17d6ee8d7 100644
> --- a/fs/nilfs2/super.c
> +++ b/fs/nilfs2/super.c
> @@ -1286,12 +1286,18 @@ static const struct fs_context_operations nilfs_c=
ontext_ops =3D {
>  static int nilfs_init_fs_context(struct fs_context *fc)
>  {
>         struct nilfs_fs_context *ctx;
> +       struct the_nilfs *nilfs;
>
>         ctx =3D kzalloc_obj(*ctx);
>         if (!ctx)
>                 return -ENOMEM;
>
> -       ctx->ns_mount_opt =3D NILFS_MOUNT_ERRORS_RO | NILFS_MOUNT_BARRIER=
;
> +       if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +               nilfs =3D fc->root->d_sb->s_fs_info;
> +               ctx->ns_mount_opt =3D nilfs->ns_mount_opt;
> +       } else {
> +               ctx->ns_mount_opt =3D NILFS_MOUNT_ERRORS_RO | NILFS_MOUNT=
_BARRIER;
> +       }
>         fc->fs_private =3D ctx;
>         fc->ops =3D &nilfs_context_ops;
>
>
> base-commit: 499a46e4a0f0ff642d5fe2a53bb04a0de64cfe74
> --
> 2.39.3 (Apple Git-146)
>

Hi Yifan,

Thank you for catching this regression and sending the fix!  It was a
bit surprising to realize that this behavior had been broken since the
mount API conversion.

I also ran tests across several kernel versions to see what was
happening, and confirmed both the regression after the mount API
conversion and that this patch restores the original mount option
behavior on remount.

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Viacheslav, could you please apply this patch directly to your tree
with Cc: stable@vger.kernel.org added?

Thanks,
Ryusuke Konishi
