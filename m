Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096852;
	b=znC0La1JH37ThQRx3WZWCpkHRjSuXX4cAXO6eDWV4z2iX6a534GIpLAL2egAsQpVWDpo
	 2pJD8xkE1ZuSZ6q+6LqmbWGOkYzDfcJcfoKB51vbjMjG2NQooOK+OLUcjmjd6V+VuZCmr
	 EGAeehRiecXUZ9Ke+e/J1VGQqkdSYN33IOVFVtsN5cFpz8FktB0jcni2clCqR16/YIHOz
	 0RXAFXiJu5yUEvnKLKVn9YTq7/T/jT3iupve5Gx/pNQxODAn5IQBAJhkfOkgsMvp499Lc
	 acGJCNEqVYqLM0P9kbl6M9+YDZmIEHYw+oAGkxgVeHJ4zJEgpWITEjy6T14Gp5jMJ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096852;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=2Q1bAJYwQnDXxG9C3dyx1d5nKsGEgI2HMoU5vsuOr1c=;
	b=oIbToWkiKCrz+hzh99zYjMip1m16bPtQ22CfyTbGAz/fdqMuVPxqjDI1DtQdUjJ6S4RV
	 pMkaYYQzg0EjiCrxm1gdvKRGVL1QwSetYYQb3mQnMx2sFP6s4pi9RcQvUHoOseuGMzTDe
	 /jzQ9bQeF9ZwhDnNV8scBEVE6B1rP0zYtJvvnGALN3/pHBufJXZ0GoTE5uMwvNe/+viQf
	 fYEqiu0rJyA170RYinFU61WbcSGLGxDnFzYO6Czl13mesi9CLFgnhZcJCrnWU7l+2x8DE
	 +aYRsBt6jRa7K6volIRx27df/1BXFVflon0brI5PlBP0WK4sjHiIEngwouhCiArJUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6037D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6037D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab8b4887d4so7763409b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:47:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096851; x=1796701651;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Q1bAJYwQnDXxG9C3dyx1d5nKsGEgI2HMoU5vsuOr1c=;
        b=iOf+hooYtiMsxlt8s9aYN1+YsjAOh90Zzq/m2DJqiN4Pe4q9RC60eI8n24eEgeT7gl
         k9OIjWRIO5jxezvQV3VFybprQY387UGGY5KoKx7ALO/DkNi3swQfd1aNDVOliuhiXf7W
         vElub4WFTgJNCnmPaVVcDoPAQleNJ0Z1hLKVsbrFtotTl8KhiLvAU3S4MxRTzqMhAFEB
         5QkielGob2kV54FeMSPamw4SU/JLilMeNbn1uoWEe4hgvUEy2XAc+WJhXkugRHhVDjO4
         Cpp+88RiwVdHJrCRODfvHvrqQSw7an3f8GZf8NsxD5pv08zeoKZBQlm34fWyEO+8D8vS
         QPNA==
X-Forwarded-Encrypted: i=1; AL+hErFeU9W4ONbxniUTEXqLi88ZjJzxrhZ+u4MGm0MrQMbmPrhnyTsLfZUiRbxMUPhiwqcNjJRic8sduF5hdCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+saECbRB4RoESljSGxK+gDfKlAAcS1ww972aWm9b5dh+RobloY
	DmdIW2fBdkt6pqkth/CPHWgtj2wVamLPqbP7G3GG/xnBHpy6oNqpBiAHsJDqiwHKRNIedz+cAu3
	93i0mmMCSm08C3ykfcMjwDLATQY6fs33Dlv4x2KYoR/WHanvSZ5SbRbBo78c=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f28:b0:568:d1f:5824 with SMTP id
 5614622812f47-57a0c6b59b2mr37586615b6e.62.1796096851466; Mon, 30 Nov 2026
 19:47:31 -0800 (PST)
Date: Mon, 30 Nov 2026 19:47:31 -0800
In-Reply-To: <20261201034724.362378-1-daiky0325@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0e4353.8e3793c5.1bab8b.1357.GAE@google.com>
Subject: Re: [PATCH]  ext4: submit pending IO before restarting handle in
 data=journal writeback
From: syzbot <syzbot+2cc28770f99213896a7c@syzkaller.appspotmail.com>
To: daiky0325@gmail.com
Cc: daiky0325@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 3fdeb5ad9354455794a2d024207affaa2f4eb790

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> Signed-off-by: Daiki Harada <daiky0325@gmail.com>
> ---
>  fs/ext4/inode.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index ce99807c5f5b..7c0994896114 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -2680,8 +2680,8 @@ static int mpage_prepare_extent_to_map(struct mpage_da_data *mpd)
>  				goto out;
>  
>  			if (handle) {
> -				err = ext4_journal_ensure_credits(handle, bpp,
> -								  0);
> +				err = ext4_journal_ensure_credits_fn(handle, bpp, bpp,
> +							0, (ext4_io_submit(&mpd->io_submit), 0));
>  				if (err < 0)
>  					goto out;
>  			}
> -- 
> 2.56.1
>
