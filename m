Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676313;
	b=v48JXKjIGgu1ALc4t1gz71FOyW4I6vCBY4X5kggm2RJo6F+Bc4G/lRz/Se1gJ+lYgq9B
	 GN25NT43oCOykhf1cFY1DVxQIS+5cVof9MSS1WRMHzK8gdajlyzlQOhejd+udyScXCkBj
	 DNS9itBYN1dmHslIbMfvYPvM4sCVi/AcRpmNQBDuj0iP+Tc8+ZGRSYzpDJPsgoGe31pE2
	 1nSQ2solHqWzcbMroBfu9qAqmgHmw+59/vW4ljBmZO+clvjjxfwuu1MxHwCZWmmbYmjZp
	 5FY0rFX/gPkA5+eP7jJST0UGrnEHp0358xn1TonJ92zHFvFh3ddx4jheKwVVVCKyRng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
	b=A9LCeYesLRGrTSDwPS45xpIwpkzuOTq+dyvzD0zgGJkw2KTWtXeo9eh615mc3pUQ9+uo
	 vUrT7z7CBfP7qzrjkeWfRnD/FJ1y8GPQr0k7zAGHGKrkTM83b2sZvAKSZjcUVM6faQt3O
	 jRqgWJ+yaqdi7OiI4zwryG3dfGNPjs5O68K/dM6NPHbT9tA2MfonEgEegnTQ2GlIddT3o
	 24q1JttZGrRm6rOYp5yQHrYdARoCrXDHPxZK0O+yq8MqZ05QQCT1yPlgwUoO6AlRS9Xov
	 tdvzVkuAdDzvrg0HepEeLNk6Ms46sfXzERdX0cd/TBUk9cNZo2T6Ok5x5I8TgYQ877A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjc7dd7g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4956606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4956606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjc7dd7g
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3166204a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:31:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676311; cv=none;
        d=google.com; s=arc-20260327;
        b=XDhwZ8XROJHfx/j8qD1Ws0eFyJVSEUIyNMalERt2kvsSIWY7IBwtuzKONflmD74i7Y
         5hzVOCLrrIhcUBUBELQ60V/gyqg0vpceeQTxI23b7LEO+g5aFtPj2mFQzRTtCFvFkOAs
         SuAExT8575XSChH8tEt3DB30LSp22KE0efWg9BO2dPv5lbLCAeqQG9eefikr/a7b32BH
         RJHTRInWMY9DHxUDypU3hpHXDZYrLZcWwgOqWgGzbEFqh6AgFtC25M8OGE0iopoGgddS
         EQyDrFdIrcnvJefLnxO/LwraY/mhtFhrnNerexf0hBXfPbyzs/K9em2q6N0K2rl3IcXx
         MrEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        fh=qbaVAT6JmLj20VNpG8dM6iv/sb0m/aIXPrbNGrm9lYA=;
        b=Gj8Yd6OnmzMHMopN1n0DcD7zzYefQEZXAcF3QlcPp1Ae60QzQjjKfukN6Ne7/9BFcq
         HVmIB2zlVO55rqjnN8sHlTo1Xb/bl9ixUfFmrMquYHCCxuFEBqNn2F+E+foIGYaMNnsx
         erWR0SXVcF374qIJB8F6xGSWnMeuMKXpSHynqQKE5IX2XK5Zmv63HI7bi/x3VJ4iQi+N
         4mC5U3xKr41tFPYhrqhBW0YxQALRAWvzKrVWbEpElqq+uggZbWOk8deTjBtdykFcaM5J
         7J/R0JsWF46E4XcHzQVXq0v+bq6IOH7T7OOeeT5/vyMnEDYWBbTHZA1BNTdVSkHwIpmp
         DcbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676311; x=1798281111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        b=xjc7dd7g1+JfC5HHO57b1l9IOYDXIKCLXJ9NfuuRiA8oFNfedWi5ATvfGHcUN4fvA1
         mRJipkCInVwBiJSoflz6qb6D12kR2+fwvUh4OmELvN+R9LeCbCPDJ9Xb6mIedsPCRwuu
         WhLWOBEJpp9AFPOjOPhLRQDvS5o/+xjkrmqgpRzj0+638hA10bkoGB4rUhyI007tvkxt
         OlnaRpAt5xbxt5tvQMUSgd4Get4iGUwnOiFbxGj2HMOfUDvQMFIgSx0XxNG8q4p46I2F
         9Fo4PVlr86nXoxjLude2IMPJIH7OvCxMk5R2xZsnXao5u684xuG1u9fhBf+rGnceTz/3
         kTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676311; x=1798281111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        b=wn2XrOMF+yJLsNFrgsYjyKg3b9GGD5usAwPduNhYEKU/PF/FjzRUZenK4W5mIlll6A
         NVh4AMnxClGbNwZIDjuZO108vNyZH0t4N4hdQn4rpgnVzZcd8/1Ui1cGUMRcJN4uzuXk
         jAbgw2RiMnqnNIVhPdmz/zc2lrNIXFnIc+N+kQ4aRoeO0NoY/byKDbqrMdGljyqlJ8sq
         h5JttVptPPF867bUWZpMCZEw7ens4Lt0R5EBrwBk+6+tWeL2L35JLRWpkJos9E1wx/PL
         hDrH0jhPsc6Sfvm1VJLorn3gq5twtw0Qu/msB3f2PJZQFvZWuMJtXFSa2mTYoqM8+W8N
         IXzA==
X-Forwarded-Encrypted: i=1; AL+hErFEuKHlGM9QStR8S9LHJZW7nmOvzoSA2Duo0YtGfEVxHUn4SpqUwKxTKSF8pO2vZvr8wssn+Bcst43mJ+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi9lhCpmYAmtGi/Oc9qo2dIPxJvjYLdKKPEWHL++6EDMZfcVh0
	Fyp6kbsxJHKMKp2Y1Awh6aGg5mdWRU+CC8t3nkmuw7AhdOQRZAIpv1rpzEqykwAbw9lMhIfCn+o
	BH2Y8xIvDIJgRx75GQ+v3UBV31ZbABaI=
X-Gm-Gg: AZFdTZfly1+Dwf9aLRqhmBi0JKMH4UIa+4zT7LUZNL3ZDkRke6g1M2pjxwCczJxyUiC
	anxsGakDVhQpppMhcYb6Q57SBMJd/46UiLsBDAi2FglGRkYxkug6rMcgQqwrg7bzTUHE2N0255o
	uOODu6fNKZxShoIJN2t8y/KefKO1eoNtynJBnaT10V/WZmBfh5S4STeVYMFmuV4TcQscpKKVHV2
	mbsRJCKfLEHa+tb0FMLy1Q+Uxj1nekdBPe8SoSvJwrXrBABGmzFxx3QyIW9WPTDZ0LjWnsKQs/8
	ML9gPcoL1rU7LyVIFHofQj1oASKAGAjPhxN4VEC+TLkFKkshMb6oqrbWpv7Ylq4o8PdQRlBOsIH
	xAjQOVLbEohsijOma4IdGafWnt+wz7qKe/+xGD0Mhh3CEd1FJbXBUPd1cOwWhS1jl9XeQd023uS
	0g7BRM1kHgbaEyg2s=
X-Received: by 2002:a05:6402:4143:b0:6b7:cb04:7370 with SMTP id
 4fb4d7f45d1cf-6ce6459088bmr502189a12.12.1797676311035; Sat, 19 Dec 2026
 02:31:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:31:40 +0100
X-Gm-Features: Aa3M54riyJa6ns9Q89oLmsO6GGxEc65RQPlZ1n25XIEpVGvnrsDfh5siJhzBf68
Message-ID: <CAOQ4uxjtjnynGb_VjTOYb+U+eFmCcz40Trg88mJ+t7BfBWJyuw@mail.gmail.com>
Subject: Re: [PATCH 3/5] ovl: don't check permission for readdir's own lookup
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:24=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On an idmapped mount, a directory listing can fail with -EACCES.  In a
> merged directory it can also leave out files.
>
> ovl_cache_update() looks up some of the entries to get their inode number=
.
> It does that with the mounter's credentials, but lookup_one() checks the
> search permission on the directory with the idmap of the reader's mount.
> That idmap says nothing about what the mounter can look up.  So the looku=
p
> can fail although nothing is wrong.  In a merged directory the entry is
> then hidden in the readdir cache, for everybody who has the directory ope=
n.
>
> Fix by using lookup_noperm().  The reader doesn't get the dentry, and if =
it
> isn't cached ovl_lookup() still checks the mounter on the layers.
>
> Fixes: adedb6a00a1e ("ovl: allow idmapping overlay mounts")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Thanks for the patch!

I staged it, but please followup with a regression test, suggesting
TEST_F(idmapped_overlay, readdir) in idmapped_mounts sefltest.

Thanks,
Amir.

>  fs/overlayfs/readdir.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index e15a3fcb256df..f7ad63c92582f 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -598,7 +598,7 @@ static int ovl_cache_update(const struct path *path, =
struct ovl_cache_entry *p,
>                 }
>         }
>         /* This checks also for xwhiteouts */
> -       this =3D lookup_one(mnt_idmap(path->mnt), &QSTR_LEN(p->name, p->l=
en), dir);
> +       this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
>                 /* Mark a stale entry */
>                 p->is_whiteout =3D true;
>
>
