Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003869;
	b=HYE4LEBB1zNUbwH+UbbccDC9aOrtY2ThhibrkvydLKMoygTclvPnSkBmqtpRQRzClcXe
	 zFZVyU+KPWOeVzjbEcEEWG7Zs8ccFjRlJh8p8OAQ7stL5ms40UwIV1WE5iuvG3qB+t39f
	 l0uXxaVYjZUPcQXtsIRhpSUNC1sLUj464V3Hk0wwDbhvPOo5PWTtXDKs5ZEdkQisRp+rQ
	 QjaaEFsDI1+k5pMIXn9V35E12NTeCjrSNkhJUaRbpE7KwOxn0GeGwri28FYtAnKaevy7n
	 08MzjnrQuhS3ElUcBlV1mtRlpxz6HmKAoWXUBD2V6RWm/cuq/WevkFDJ1TgwR2RV1pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
	b=DFrgN2PyXF4jCG+9jmAKjhoYhaRbo/0PH5J4uoRK7ro2oUS+wtHi6qH90A0BZ871WMwh
	 CZq13+8na/c8uM2KCTdehHlL7p8vuTN81/6oKo6ZdteWok8m6bSkCI56F3ZIrWrtJVmL7
	 tGHfnLwEEZTEusaRIVpuaiqFJKN6eY9Rr2Da2XAZBpirrJuArqbnmM/XRLy7kGaN8K1zc
	 ajFX8TLMaILxvtII0Xqjw8DHiH+vRp+L8pXa5o4tuQzjIHgxV5wZTVl4wtaDYtORYkGMP
	 7x/nQu0sCFJ9e2DAuoxsyN46s9Cs9P99aFaJyFH0lZ3pQvMxUmTrfI+DglRB278uzqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ADE606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ADE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so822090f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:44:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003867; cv=none;
        d=google.com; s=arc-20260327;
        b=K/GNYUEpUSoIYEGieYh9wAkaqDeuc3bBUYYmnY9gfweBX8o9quV21jcfyWsAWJdRrx
         HAsAPhZSHc6J6eBbCQ1AU8vpk2vRe+b8JkfvsWdUZ1aoAOdG4wMbcw/rSkJQfalcIANO
         geTWS++39BU5i1F8MrxZjo+o2lTpyWXGDJw6x3cH6z/UfOWnLM+Tad4wW0ufqGPM9Yy7
         JOjXbhjxn4KgyTFc+NWm7kBV+DXKkf9qW7L/4YqFE1o/74epuJEZL6bs/GJX24m8bvGr
         Qtb+74s7AJpXv3wzg8S9oiFB4TN9iDV74X+jMPfA4z7NDf35jhZ5j4l4kiFcKRH6r+V7
         oBBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        fh=/9upYpY+4fMKa1RjySDrLhxFY+CZ2RVqZ5t00LcKUAI=;
        b=lCIIu4PHyxUal1kgZBdmaCmZqXJo8JY96yZ4eg/cGcX9SMZ+9/AoD3MI96rnRIfXpU
         EDwXQUxanRNdKyLyGvuTlidaECHjomzk9GtXTUJxc9S3rfHF8RKiwFYaWkK8Cfs0BRYR
         o1DLWA77n5W05GZrUoihiccX1BM5bb90OnRFucNrKSyRkSKmex8RDHwBtrExWN3eZFM/
         vDdvB4I6e9I9uQwdhmiBl2uiYlBJKMF37a7a+Trv6ViEj5cp0H/GxqgJKQPQWEsn3T8u
         mEXRI00S5PPJZxhtd8Bsj83h1xz6QnoiZXPVZ2p2A/qEBMgTxdVdv3vTbN9L5/GajhCo
         GlRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003867; x=1797608667; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=VJVuGaXeNxgQLAZFk+hb2MJVzSnLzEHtKPqT/fBnnWqNYHdYgXB0jMUhT9joXH437A
         B3doZ8sF1fCdLdCjVGR3t2vK/nbdXMNI4kiucxY0qNtQPJFBNqvEs0PSH4QN1nDsmtDv
         EOKuRniOwQo1BKmu5lmt0soG/J+Z2euVQz5R5Z02akDPhhNpW2RajqB4jTXiT+exzuSb
         UHplZPavz4fokCohSaaxphrmkFQmlrsYFXmlABtWhVLaKyoh7cq6KPn5mbHiLOjoZcVK
         hUIBqt0yAlyKWY2Y27+LzphfzaBwA9qN1d4CJs5yNuvPcvVQfVERCICH+aU99X/gabLE
         C24w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003867; x=1797608667;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=J1I+3VC2ubi85XBJo5Dk+388qWiRwmp2ZcZTU5uRhsE4OQNDZY00/Ad+y1TvY1tjui
         FXLEMtvfaQve3fr0XA113WVKVmcbr8S8KPL1JWxm/szI+0WHmk6yhhviVYQdsi4XQpQb
         3aztWE/7G1cRxAZZn+8IBR4WNZJtmyrhVc8/ivTHDvrkD7BcQ6WYGja5+ae+RhcbfYV8
         xHzgmtrSfk61CDiJONt7I7jqnmh4qEA8zFq5gwPYfXr+BOLAvrXGVPmK4SCPrJAfsIBe
         Tgtkp6j6nrooG2K+aJdwCN1RS4lMWra4DPFB2Jd2BcxZY1vWX4ntJGe/gl1t8n7YDD2R
         uMFA==
X-Forwarded-Encrypted: i=1; AL+hErE5Qa3eBjoPejuE+hUNeoDIn2Jog71tY/nousHrp9BripUMm3pBCn/2lb2APqQmKUfOd9SU6hr8qOd20jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlO86iJ2peeNC3E5XMArmryr0amAW8dFLCRB2J/Vr7sqoeKkI4
	JsNBW2zKT4HpFN4RRL0q9+tdkvtYtrkHr4MPqVWAn8da/X4v3XLjBNs3pOK2O6yiFfOcNgFLknt
	wfarF0eAOnQF2zto0mGfjAy9fdEQdI/1bS77cJA5UrY0GuNX6giQ4ECo=
X-Gm-Gg: AZFdTZfawblr1R4GkF0e9KIDSHLHhuznY1tn0JrHD8M5RiT5hLgKNnc/4v//nWAgfmL
	8Fh1WHh1hmL0Hh2HgYZNCqjbSp+IdaRDK0Hi/QzZzP08NXqjk8SMxz9OFqvQD0pbm6AKH7gPD0S
	8WPFvgZCCA1X1NSnYG2F7OWixiPvWbEv2b73U7U9AwSc+CEk9FQnzMzcvdc2ljJcIb3UR0Gcckh
	YWSsUXqm2qoXukfHFCU+siKV0aXTPIcxQQOnJ8jJ9Tmt5tn/VsVG7zokEgY7IaJCQvwX/vErE5K
	GMZtEXji5chawabNz7hcmman4RtIlxPJXEnXR90u+X0TI/XTZ2MiXhpcXfjnh/nbw9gX0CDYQFL
	QvEufkUN+MibdwFTN8cEcVhYeUl7QgAVfkiRO8YqJ5rfTXeEbIAc/DSlaMxnqUt15tWo2K3nec0
	xgUHgPEzhwG3d+qBmudMIzmgHEIfReb8vGHGljk/A8web5Cfu2Sj88tLU=
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id
 ffacd0b85a97d-4e33f316b4emr4149068f8f.46.1797003867304; Fri, 11 Dec 2026
 07:44:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com>
In-Reply-To: <20261211154059.778777-1-neelx@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 16:44:15 +0100
X-Gm-Features: Aa3M54rblrsnODLdPFHQMT99RM7RGm3goW7HTtUvKhpZubcg7Wht3t2odEW_-Xc
Message-ID: <CAPjX3FcAxmh5SNHxijBKBxcPWOozqVJ+_FBMqbV4O_=MjfWOpg@mail.gmail.com>
Subject: Re: [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
To: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 16:41, Daniel Vacek <neelx@suse.com> wrote:
> When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
> fscrypt_get_devices() to get the filesystem's list of block devices,
> then iterates over them and calls blk_crypto_start_using_key() or
> blk_crypto_evict_key() on each one.
>
> Currently, the block device pointers are placed in a fixed stack array
> of 8.  This will be a limitation for btrfs implementation which may
> use more than 8 devices.
>
> Instead, let the filesystems iterate over their block devices and call
> the given functions themselves.

v2: addressed a build issue and documentation fixes suggested by Sashiko

> Signed-off-by: Daniel Vacek <neelx@suse.com>
> ---
> To: Eric Biggers <ebiggers@kernel.org>
> To: linux-fscrypt@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-f2fs-devel@lists.sourceforge.net
> ---
>  fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
>  fs/f2fs/super.c         | 30 ++++++++-----------
>  include/linux/fscrypt.h | 22 +++++++-------
>  3 files changed, 63 insertions(+), 54 deletions(-)
>
> diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> index 67df7cdbacaa..f953d859e3cf 100644
> --- a/fs/crypto/block.c
> +++ b/fs/crypto/block.c
> @@ -22,16 +22,6 @@
>
>  #include "fscrypt_private.h"
>
> -static unsigned int
> -fscrypt_get_devices(struct super_block *sb,
> -                   struct block_device *devs[FSCRYPT_MAX_DEVICES])
> -{
> -       if (sb->s_cop->get_devices)
> -               return sb->s_cop->get_devices(sb, devs);
> -       devs[0] = sb->s_bdev;
> -       return 1;
> -}
> -
>  static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
>  {
>         const struct super_block *sb = ci->ci_inode->i_sb;
> @@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
>         }
>  }
>
> +static int fscrypt_for_devices(struct super_block *sb,
> +                              fscrypt_device_key_func device_key_func,
> +                              const void *args)
> +{
> +       if (sb->s_cop->for_devices)
> +               return sb->s_cop->for_devices(sb, device_key_func, args);
> +       return device_key_func(sb->s_bdev, args);
> +}
> +
> +struct fscrypt_start_using_key_args {
> +       const struct blk_crypto_key *blk_key;
> +       struct fscrypt_mode *mode;
> +};
> +
> +static int fscrypt_start_using_key(struct block_device *dev,
> +                                  const void *args)
> +{
> +       const struct fscrypt_start_using_key_args *my = args;
> +       int err = blk_crypto_start_using_key(dev, my->blk_key);
> +
> +       if (err)
> +               return err;
> +
> +       fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
> +       return 0;
> +}
> +
> +static int fscrypt_evict_key(struct block_device *dev,
> +                            const void *blk_key)
> +{
> +       blk_crypto_evict_key(dev, blk_key);
> +       return 0;
> +}
> +
>  int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>                                      const u8 *key_bytes, size_t key_size,
>                                      bool is_hw_wrapped,
> @@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         enum blk_crypto_key_type key_type = is_hw_wrapped ?
>                 BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
>         struct blk_crypto_key *blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
> +       struct fscrypt_start_using_key_args args;
>         int err;
>
>         if (is_hw_wrapped && !inlinecrypt) {
> @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         }
>
>         /* Start using blk-crypto on all the filesystem's block devices. */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++) {
> -               err = blk_crypto_start_using_key(devs[i], blk_key);
> -               if (err)
> -                       break;
> -               fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> -       }
> +       args.blk_key    = blk_key;
> +       args.mode       = mode;
> +       err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
>         if (err) {
>                 if (err == -EOPNOTSUPP && is_hw_wrapped)
>                         fscrypt_err(
> @@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>                                       struct fscrypt_prepared_key *prep_key)
>  {
>         struct blk_crypto_key *blk_key = prep_key->blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
>
>         if (!blk_key)
>                 return;
> @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>          * Evict the key from all the filesystem's block devices.
>          * This *must* be done before the key is freed.
>          */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++)
> -               blk_crypto_evict_key(devs[i], blk_key);
> +       fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
>
>         kfree_sensitive(blk_key);
>  }
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 1071059f2cc2..c1a1ca83a7ca 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
>         return true;
>  }
>
> -static unsigned int
> -f2fs_get_devices(struct super_block *sb,
> -                struct block_device *devs[FSCRYPT_MAX_DEVICES])
> +static int
> +f2fs_for_devices(struct super_block *sb,
> +                fscrypt_device_key_func device_key_func,
> +                const void *args)
>  {
>         struct f2fs_sb_info *sbi = F2FS_SB(sb);
> -       int ndevs;
> -       int i;
> -
> -       static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
> +       int i, err;
>
> -       if (!f2fs_is_multi_device(sbi)) {
> -               devs[0] = sb->s_bdev;
> -               return 1;
> -       }
> -       ndevs = sbi->s_ndevs;
> -       if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
> -               ndevs = FSCRYPT_MAX_DEVICES;
> +       if (!f2fs_is_multi_device(sbi))
> +               return device_key_func(sb->s_bdev, args);
>
> -       for (i = 0; i < ndevs; i++)
> -               devs[i] = FDEV(i).bdev;
> -       return ndevs;
> +       for (i = 0; i < sbi->s_ndevs; i++)
> +               if ((err = device_key_func(FDEV(i).bdev, args)))
> +                       return err;
> +       return 0;
>  }
>
>  static const struct fscrypt_operations f2fs_cryptops = {
> @@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
>         .get_dummy_policy       = f2fs_get_dummy_policy,
>         .empty_dir              = f2fs_empty_dir,
>         .has_stable_inodes      = f2fs_has_stable_inodes,
> -       .get_devices            = f2fs_get_devices,
> +       .for_devices            = f2fs_for_devices,
>  };
>  #endif /* CONFIG_FS_ENCRYPTION */
>
> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a..004d924f8e5d 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h
> @@ -52,11 +52,11 @@ struct fscrypt_name {
>  /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
>  #define FSCRYPT_SET_CONTEXT_MAX_SIZE   40
>
> -/* Maximum supported number of block devices per filesystem */
> -#define FSCRYPT_MAX_DEVICES    8
> -
>  #ifdef CONFIG_FS_ENCRYPTION
>
> +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> +                                      const void *args);
> +
>  /* Crypto operations for filesystems */
>  struct fscrypt_operations {
>         /*
> @@ -181,20 +181,22 @@ struct fscrypt_operations {
>         bool (*has_stable_inodes)(struct super_block *sb);
>
>         /*
> -        * Retrieve the list of block devices to which the filesystem may write
> -        * encrypted file contents.
> -        *
> -        * This writes the block_device pointers to @devs and returns the count
> -        * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> +        * Walk the list of block devices to which the filesystem may write
> +        * encrypted file contents and call the given function on each such
> +        * a device.  The given device_key_func() may possibly sleep so any
> +        * for_devices() implementation should call it from preemptible context.
> +        * for_devices() should also return and pass with the first error
> +        * from the device_key_func().
>          *
>          * If the filesystem is block-based and can use multiple block devices
>          * (other than block devices that aren't used for encrypted file
>          * contents, such as external journal devices), then it must implement
>          * this function.  Otherwise it's not needed.
>          */
> -       unsigned int (*get_devices)(
> +       int (*for_devices)(
>                 struct super_block *sb,
> -               struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> +               fscrypt_device_key_func device_key_func,
> +               const void *args);
>  };
>
>  int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
> --
> 2.53.0
>
