Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751851;
	b=bWAbesd/bcvs7OPHNJT5Y1Bsd+D5GHOvmuAk5CipiCuLq+tSSUOZdO6znCwKfwSAHMBc
	 xuz8qmcBeWffS6uE+Ut7NLlqcBvxHQsPAveEPg8TflAHKfZEgZ4cqOhkgSL5SIsV7dBS8
	 jnwZZGz7x9o+6VEKbl51nAdosQiETJl6PC16MmqFWWpb3SIp1e4IhZxgYSHH84dTaLoZW
	 srr7jb9tqyD4x30gPykUKWNBzuZcfhvZ5DnNGIZng82YW284+dzYmlVbIOdDs0lhCOpy2
	 fJpgAFhyRYqksdRhuPZMhObPW0f97ROVHNEDVwEvFc1ZMbeorsbBRw/uJPydTCVBZQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
	b=VWq8E6E3NTU/rb95dQbonz5QW0jlIzi6CE4Bt1qXl1VSV26iIm5+O+yGl8ZCoXN8U7IQ
	 /cRe1qKihRrKCnD7ueu5KAknZtNog7xD8Jr+W/sFY82XME7gHIBBl6dW8JBEPbrE356ln
	 vlGUs4e72J+E3VHrcI4aFHv/P/dOTtxi34g0/V/yJsKV9c9RivX2YCTA7UIDz8Vrykx4M
	 cS3x9HudBdJYznYO4TKes4MNkhinJCCGufuvTfnp4TcQsi3d2eEGwzckb0GLnuKLSldQj
	 wk5KKjXHlN1akwIvj3f4zZBRd3+asOGyJ9S1V5XVx46Ug7bmvdVZSD8mqu7giIoiUpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51563606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51563606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11587847b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:30:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751849; cv=none;
        d=google.com; s=arc-20260327;
        b=chRpD0zuODIomM6jrE2lnIviZVYlFJyQvmf854jvc4oUDPX9+NYf0YRT42o6dPE/Y+
         yUdDE0E401DyLpR5rKA03d1SYMhVoqpfILbB6AVR2B5cJHGjE/bykyx8RvI2oOP51uzN
         Uyp31QaJ9eTOtb/JAvVTB2Rg7/OfwektBqVZrIMPS/f9PPWJNZzg/Da33LkPYBWmbN3s
         frUexmJXYlYsoPEnQNWFJDNehh4OCA+mUvykLoUijVk6F+IbX3RHR0h++eYE/aJ7RT5B
         ihBb77IwsmMGNH7XKlqtR1wYyGfPvXI13Q+iWMfO5PoT1l75u82W2vBgjCgZTYToXq4H
         xXig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        fh=8JS324a/cAjWwL9uOTsCjaXdlWVd96TGmAZhgWIjfPU=;
        b=mrKj6co8sKiSI5aPGp8iT5cGRrKqqqxRVC3EL9Jfc8+rWvcYtnSD0aAPsj3kBuO9bh
         giSOQSRsRaIOu58qRqsH9Bx7XsI5rQioGCzZKn4hyQ5xXBPE7qUlP+TdFYYv9MYzOsl0
         zWKTiOqh+5F8sEswsBe2JlaHis7gKSlcU7R3Rp36pxOaXsrLdMzS5545/ktI8e6XlzN1
         IJZu5en31hp8SNItdODWQOzShpkqLHwT5fXklH+F3Xop0YxWG6U6HZxb40s7axEir+zD
         hUgpSVEm3PbdoulIqvcSJIvfRNPJV/2Dx0XSaRYrYMWbe6XvEu+G4Pb6D2pyC5+3RElE
         /zNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751849; x=1798356649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=pWKr1jiD2bxGq4KAMNjQeRRSWPPb9BJXelQZw4Gg2yIsudRO71NsR9gCnMrzXMlyCm
         9A4lCWTVBKaXkExYweB6WsH40WTB6HFC+lmBfm9nWDAKLxmVoCNEOupO2CzxUyEt33Bl
         CykYJzIW70J2KzIIyQjBHHmCyuC3oW0C5s/xMzwtToKJnjVLc1M0kljjqgcmI2zh7F0R
         HwnFIaB2dZffyJh2J6A8QtpYng6JHsZP93xvcRfLRQafabP4tgekjIeSRTTC6+J7ncIu
         dSuqK3RiFKtZOFsRXa3S/eUkQtmn1hUs+94zWt/YDpC3gXplxSP62tBsEqmqy40Hx3z4
         QHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751849; x=1798356649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=lVBrfnewgpmoQ1pntPeZ5jnYXYCzX1fBOkJDsbEPSEOQqdjsUYVKsQS9uo4IotlroT
         zPNST22QieTkFRdi7v5wd6CoDk1TyNb4ZgGsOznpGiiMJ8JVXqifgrINmwO0D7Gzr45d
         u8WvX75qhNHTHnAQeNQ+P1nW17idutIfPDTmttGF9B/XMZUbxhLhh5rfm5C/6Uz8Tn/b
         HERTeoSC66puHJTwoz398TC98Ck+hkSxyQF1kVbXuCtY0VekVG1ATMyQY3NVNXuovp2c
         VSVXpLmHZXZx5bzidjiH7OeYYI8M+GLJ47Uug8FJH+sKCd1utzpi0O+sn00CNH81t5cg
         Bxqw==
X-Forwarded-Encrypted: i=1; AL+hErE983KM1QhJBAcEOuTkisGEB9OOjBvjNyFE3k8XsmdtBzkfNOWrDWVS+PX7Sc38afgZEzEx96TlBxWTaec=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyhzBn4Un58AsfMHEj7x429LUYmnxxR8q5i/suuycRwOhky+BW
	DKHQCdrbBwEXtx7Da4GTP0MaVwCleG5nFcJiOLAl42cLKJ8pj2TvRZEF8HwxCnfm3Nb3Aj4JOU8
	i12juaqYnDAoFa0ygnUT6zGL/dHXQtAk=
X-Gm-Gg: AZFdTZdzr3iRACXQgLSlDOvQXzNQ+71qE3De8HChkJCDys7CK7qIS163lVOHS+AuEdA
	hGGRObws7YiHjEVUkFxbhDMl08Fh9+TxqnZsxa7BjagEuAF87QrtHkVVAuiHm8tplaF1nDMVsCY
	reOmAWZn9mifAA1cRvatVlcMvpKrEz8O9AhOL66qDAy0SQeO7U79rUR2mAya3Fa8FZS8W1MGiFt
	EDeVStjOdGAmebHObl46hJCIaN6Mh4eaK5I48YZMeSEhpXnEOqxcg0MATl2p5TPxPUj7uwXFDo8
	z6JhuZJntWEM5Agusk5tf+4tRrG2lMOltE+Wxk8UmVEo7rDu08WG4KdqXytqO0iae2+03MTbqu1
	5LScMukayjrSDfOt5dAlkBza0BzagbJPJjBwGjXqRqVDkMTXty0lZyruxUIc=
X-Received: by 2002:a05:690c:4f92:b0:8b1:6e9d:5e1 with SMTP id
 00721157ae682-8b8e2d8cbecmr11118897b3.0.1797751849462; Sat, 19 Dec 2026
 23:30:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
 <20261219102809.1340911-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219102809.1340911-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:30:36 +0800
X-Gm-Features: Aa3M54rDW6-LXUUgkM_ByT6i578GfrIlo-RdxVwywP3ZVXcu2WrQNFidoxC2Y8U
Message-ID: <CAAwbnpdhhv4yr74P6QoK1qFj4mabe8T3EPRof9Rp1N08GyUDNg@mail.gmail.com>
Subject: Re: [PATCH v2] fs: defer filesystem inode freeing after
 initialization failure
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:28=E2=80=AFPM Haocheng Yu <l1za0.sec@gmail.com> w=
rote:
>
> A filesystem alloc_inode callback can publish its inode on an RCU
> protected list before inode_init_always() succeeds. For example, tracefs
> adds the inode to tracefs_inodes, which remount traverses under RCU.
>
> If inode_init_always() fails, alloc_inode() calls the filesystem's
> destroy_inode callback to unlink the inode, but then invokes i_callback()
> synchronously. The free_inode callback can therefore free the object
> while an RCU reader still holds it.
>
> Use call_rcu() unconditionally at the tail of this failure path, just as
> destroy_inode() does. This also defers generic inode freeing, avoiding a
> special case on an already slow error path. Filesystems that handle
> freeing in destroy_inode without a free_inode callback still return early=
.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing fr=
eeing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> v2:
> - Use call_rcu() without testing ops->free_inode, as suggested by Al Viro=
.
>   Keep the failure cleanup consistent with the tail of destroy_inode().
>
>  fs/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/inode.c b/fs/inode.c
> --- a/fs/inode.c
> +++ b/fs/inode.c
> @@ -349,7 +349,7 @@
>                                 return NULL;
>                 }
>                 inode->free_inode =3D ops->free_inode;
> -               i_callback(&inode->i_rcu);
> +               call_rcu(&inode->i_rcu, i_callback);
>                 return NULL;
>         }
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
