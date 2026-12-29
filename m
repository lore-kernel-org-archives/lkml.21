Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513408;
	b=C+YO0/JMP14JwmBCOVxgEk9qr0Vz39vxEuV2KI2vok3iQsyn8m7hUSJFKdoTioQRg+3Y
	 xaMhCJ0glJ9sXjrqyvYVItLSkT2YedoyXGnw4puaoZ4Ro/oX+565AETr7Fsf2X5ib5X7C
	 USX+bx3Nx4UNAKtbZFffcrr1VuChfLcEn6z8RDKVuSgPXDo2QAuQfhaPDrFiAsQbyNaii
	 V8aHtTbdqvGkiQJ/fRH0150AQrQxu6wCQsbcR/DsotOXKxX7jsAgGvSkUaM+XdK9CSMfU
	 mAglS1paWrzAcWYE/PJpW3L44nsnt3aJqZRQkx170AYYpIdvGtJZnNNXANu9QHIdcAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
	b=OTb+ypAxcrAJm+H9T69g/q3WuiRDH6fRpSi6u83yRGEDTmnfhwy6Zkrg7+awxJTTVw68
	 jo2oP2p6txDKFV8K81RsJH2dtLbad1yR8y18O5RJ2p4MjntJxTpzJ0AIf7s3rLyhYvCQ6
	 BENXW6aIuhTtX3/DzcR2qbWlwEoANS1HJyL8PV71k9yKdMGYn1vw5Zz9n3j72Ox6QTXxD
	 5xmoWVPOKliUsiO6B/p/rY2NS14PMk6Vkj5lQGd22P7/xIF2yZwsapiodQP8fK64d6qon
	 ktIBa2hiY8rvQ/j+5IcfW3YwnInD1GmBRho6aHu6GaxTXIV3vJBxBS2iiH3NNSlrbLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpCvrBU1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D96606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpCvrBU1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce28383aso3532347f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513407; cv=none;
        d=google.com; s=arc-20260327;
        b=lbW8jS9mgi27xlnrXqK6zUE5s19ehB0fHaLinnl/Xqygf8nASmBsil3VTf0qmBT1cY
         qV83iRt4k4eqDs/6C1gtLY08j+BfrDm4eYBeKawFeLkGlsuc3QzDIPwZS3gihlQI5g0n
         ckcDzJa6z+3Go/gnIrutra0qTkVRMQmSqhyYRdLiqp1hffPe4aslHNjHCwr4uXwV0zAW
         TYGSAzw4ozSvBVGeqttFPuLzDJu9hthjRJYJhTuC0yNorIVuDBgMkBSiegmvzMvN2YEx
         pgueEQYl0hH311FIbutCCrsc7wjQLIwRVdETzgJDnD2TDdWE6KV7Ls7JOErcoWJtW0sQ
         vuzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        fh=3FNcQ0uWz2C0Zox3EHxza6lP0F69+DeEhjpYpAKnjhc=;
        b=LOt3dBbXmM7tlyGJ+0OdZpirxYuTMbqFpzKo4mM1yNhD0HVL4q2Jo5UY7Y/Is0u5rs
         /CttJhFfpVe3/oFEO8/yjmZb69/OxKcYUdqguBw8npcjE3jbCn72yAFwHmqBR9YQVDoY
         pHQDjuBCHcgYXqQRPPa7X9nFyr0QUqz8oG0DS41/XYjN7ZdfQDKQsheZxJR5ih+pe5jn
         vAkiy3BXM2qM8135X8ddZOrGPF8x3MfgpMn2JGZOJ6L2dY7wPNM2PSzuI1EEo5AOBlWR
         DSexA6MlyFJAQQPpvf9mL4dDcBfbHAUYm/3WBjfYWmiyQtnsbF5wrGlP2yZ/RcYenrtX
         4cIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513407; x=1799118207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        b=NpCvrBU1Vhzr0ZuYppLLR2woA/vaDRjgzAAE0JNgzDgiFewDxrfDoNP2V7yJ73ma5w
         e6GEYG+ldAPXgdiWh01xPge9hKr+NY5NMDGHM6zhizbyK+T+ZWvwJDs8WOdvHPss03fB
         qrrIqbXMvjVtKpGJizaUSrtOL/cXVCf6P1jtLIZZiuvl5MNU/d4eq1F8ktHoU9c+lz9J
         29ASltcOLcdw5PbOWdtuQnKhIm91S3QPBl09MvYDZ3t+61VO9TbI9WUyOyvI6B742X7u
         cx39Sq/MB/g2DqUT8nzGpBi/5lreqpgDIabjP6SR4D6n1tK/DZgpYsiVbAgNEd74jtkS
         Ko3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513407; x=1799118207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        b=f7e9Zlk5EKm+0ujrUX1ogoWLBm8ekK4cVUf1z2TJStIlp8ymj5TOgrqAV8n/1HldVK
         WXiEBlEyKqJ7JNxGJ9w5IapYeieZYDdDzmroInFa+5rFTpyX7zVNS6bq7KQRDMfVC5/F
         IZrp3DX+NEIcmfAdWHbUafVJjXq2kpXg4fKa8V0QfuwDlaLKYBl8/UKhlwhiMbjqGkvX
         LF1wP//Ckv5J7RFD959HE10Kc38M1sgFvgd/nYPwWhR9s54+yvNRAdefMY5+eXmzl//y
         uBa9p5/OTJLYJ7AMK+fEd7OHhTEdhy8MrO706QYZCSRnxJ9yQ241qPr8ZdHGqk3sfEGo
         TrJA==
X-Forwarded-Encrypted: i=1; AL+hErHX76mDNOesY+QBzKw5GMCH6Dq1/IQ28lM2dKYlfnNz+92nW7FlFwnJp56I5/GHznlxR3K0fuaV+QfQrJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrDdN0QHRAjtjTKZPFXtN3NJQSyMDhzAx6F+rC/KlwTVaaE/+Q
	aEfYoFIPRaYp4S2jB5UgWKxx/xPmmjNtWqDNT/EIinkvfiIm5izVavrSw8FjP9qW9uaxJV4/+14
	CI2YjsywcQLDu1vV5bA9Im1o4k/6jErs=
X-Gm-Gg: AZFdTZeIFbvPp2a+bTc/vvhEnoahtWsE0bkJZYk3ASFZhS41R5ctw8wGcgrPu/1yXI/
	VJqnX8qnnGotRANOiYbb7XJOwnUaf/wUcBRp08wXMchSK/bx0Lmm22NHS9y71k/u2IQhFSyJxEK
	a+wAB7UYCGjkVngkV5HtB5B+z/OB/rMH02NC4tsI2sAypdKCEkPETCIrCwj/G8EzTmFhvWsnP4J
	GAqypC37jQX5/+KnfA3ltOPg+rwIFVP3UuKt8PAm2rWe8eFgS2L+kA68nejwzZ+ThNdfaSoIugG
	KRhOE1lC37+hDZ+uoP/nb/51PtIDmbcdQ/axYw0dIEV5N44jJgxbUUvM1l0tx8OcQSUGwcVmzZY
	xHglbKjGhtuYTSlc+TilW0nn518xSSfCSHI4XPnGVuKp3XVDsQayIrWhKnd8=
X-Received: by 2002:adf:e014:0:20b0:4f1:70a6:59d9 with SMTP id
 ffacd0b85a97d-4f170a65b8cmr2472562f8f.16.1798513406369; Mon, 28 Dec 2026
 19:03:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b2d0354.814921c8.554b7.0003.GAE@google.com> <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
In-Reply-To: <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 29 Dec 2026 12:03:08 +0900
X-Gm-Features: Aa3M54oDr7yEg-pWkC44QdKi5uzCwQx96kdaui2hnwQYeCSnANZEN_WbL7PNHBI
Message-ID: <CAKFNMo=XYphjKF1KFCJQ4W3vY8o-c4zYKkTyeJ5gdtO0y3vrzA@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: do not WARN when a block to be written is missing
 in the b-tree
To: Shuai Liu <847807867@qq.com>
Cc: linux-nilfs@vger.kernel.org, slava@dubeyko.com, penberg@cs.helsinki.fi, 
	akpm@linux-foundation.org, 
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:57=E2=80=AFAM Shuai Liu wrote:
>
> nilfs_btree_assign() looks up the parent index entry for each dirty
> buffer that the segment constructor is about to write, using the key
> read from the buffer itself (key 0 of the node header, or the data
> block key).  On a filesystem whose b-tree is inconsistent -- e.g. after
> garbage collection was fed malformed virtual block descriptors through
> the NILFS_IOCTL_CLEAN_SEGMENTS ioctl -- this lookup can fail with
> -ENOENT because the block to be written is no longer referenced by any
> parent index entry.
>
> In that case the code only raised WARN_ON(ret =3D=3D -ENOENT) and went on=
,
> returning the raw -ENOENT to the segment constructor.  This both
> triggers a warning (and a panic under panic_on_warn) on recoverable
> metadata corruption and skips the "broken bmap" error reporting that
> other broken-bmap paths perform, so the filesystem is not switched to
> read-only.
>
> Handle the -ENOENT lookup miss the same way nilfs_btree_propagate()
> already does: report the inconsistency with nilfs_crit() and return
> -EINVAL, which nilfs_bmap_assign() converts into a "broken bmap" error
> and -EIO, aborting the segment construction cleanly.
>
>   WARNING: fs/nilfs2/btree.c:2362 at nilfs_btree_assign+0x2a5/0x370, CPU#=
0: repro/9279
>   ...
>    nilfs_bmap_assign+0x3d/0x90
>    nilfs_segctor_do_construct+0x8c1/0x2510
>    nilfs_clean_segments+0x1fb/0x3f0
>    nilfs_ioctl_clean_segments.constprop.0+0x53e/0x700
>
> Verified on QEMU/x86_64 with the syzbot reproducer: the warning no
> longer fires and the construction fails with "NILFS error ... broken
> bmap (inode number=3D15)" followed by a read-only remount, matching the
> handling of the nilfs_direct_assign() path.
>
> Fixes: 1f5abe7e7dbc ("nilfs2: replace BUG_ON and BUG calls triggerable fr=
om ioctl")
> Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfe82ed06173461b15f1f
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---

Hi Shuai,

Thank you for the report and the patch.

At this point, I am not convinced that simply replacing WARN_ON() with
nilfs_crit() and returning -EINVAL is the right fix.  Returning -EINVAL
from nilfs_btree_assign() causes the bmap layer to treat the filesystem
as corrupted, which not only switches it to read-only but can also set a
persistent error flag in the superblock.  Therefore, we should only
return -EINVAL to the bmap layer when the filesystem is genuinely
corrupted, and we need to determine whether that is really the case here.

Also, while the patch mentions matching nilfs_direct_assign(), the
handling in nilfs_direct_assign() itself may not be right and might
actually need to be fixed as well.

We need to isolate the root cause first -- specifically, whether this is
caused by invalid parameters passed through the ioctl, and why a lookup
error that should have been caught during the propagate phase is instead
happening later in nilfs_btree_assign().

If you have time to dig deeper into this, that would be very helpful.
On our side, we are going to defer the detailed review during the
year-end merge window (echoing Linus's call in his 7.4-rc7 mail as
well), and we will pick it back up after that.

Thanks again for your contribution and patience.

Best regards,
Ryusuke Konishi


>  fs/nilfs2/btree.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/btree.c b/fs/nilfs2/btree.c
> index 552ae7199592..1f0620ef4613 100644
> --- a/fs/nilfs2/btree.c
> +++ b/fs/nilfs2/btree.c
> @@ -2359,7 +2359,13 @@ static int nilfs_btree_assign(struct nilfs_bmap *b=
tree,
>
>         ret =3D nilfs_btree_do_lookup(btree, path, key, NULL, level + 1, =
0);
>         if (ret < 0) {
> -               WARN_ON(ret =3D=3D -ENOENT);
> +               if (unlikely(ret =3D=3D -ENOENT)) {
> +                       nilfs_crit(btree->b_inode->i_sb,
> +                                  "writing node/leaf block does not appe=
ar in b-tree (ino=3D%llu) at key=3D%llu, level=3D%d",
> +                                  btree->b_inode->i_ino,
> +                                  (unsigned long long)key, level);
> +                       ret =3D -EINVAL;
> +               }
>                 goto out;
>         }
>
> --
> 2.43.0
>
