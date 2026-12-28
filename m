Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461741;
	b=hJ9tpTVaIS7tNDrSEEPvgu3909c8OhFsXKey+5mqkyDkVU1Xy+y13lxuc7DthMR9yyfb
	 /K+IgAsSvaxAegCkdibV4tEch5PZtZpkJWuWbuM1YV0NBbQH/8bPuOQK4A+e63hQvZfog
	 kR/249aPQbMyXh7i28S4iSPVV7QzLXgSSDliym7a74BXaHNFUlaKzxthJQjdiG1aJpVCG
	 ZPAA7XGCOyAyr+yhZUULn8UJj5r5I+NQerkP+DDoBASPvtHRold3r++cpDS8+eW8BjuzU
	 JPJM8L4IXE44IG5pohDGChDBqWs5yL72J8GMiet3pv03lKO2x5VJkjMB2R/e0a5HGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461741;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jvbnoZK7tFUBFILcfAWSBzny2sruZ4aFRNxN0cy1j7U=;
	b=DIy4c2dpiPQxC92L0b8OZ5SthVyRQObBcm/ibZ60TwYNGoxGuwn4V6HF1+cV8eC+ZSpz
	 Z87AEPzjO3co7Xi/YF+DZv1UaB7fHe6u3FuAZQFJ5Fq980VY1Iw+ohMXTVo/dBDH34dkP
	 rRracvohT999fraT5zyvGNVw5hREefV3KQZC9APfxx7NfipjgtS4l0dNyT5O1g7reZZW7
	 EU61bYsX+jmDyIWL47oZIpzxgmxQnC9K5n8q7aoD+g+0rboA+gQHTH1yQOElYviyot7++
	 E5PzDfxmGHLm5G24f85pd1ir8sxCN6/9J5Xx+zjqARs9ri4GdcJyf+BZjCkYWlSXu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C19F606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C19F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-451a49abd8aso2929197fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:42:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461740; x=1799066540;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvbnoZK7tFUBFILcfAWSBzny2sruZ4aFRNxN0cy1j7U=;
        b=il8q0wVfmtAUFQY/9itUF+8+cdZWuJ8MzBkAewudNGubSgxsWi4PeEjntc+s4NypIY
         RGYiWAmen2O5P3VmuyCjJni8Emmy12gy6DstfZD0wwALgvTKAT7UsdQIIQgxNgfdGiys
         8wC7Gy3E5PFEmLPLHww31IHe0lYQcvKDBNybCISuu1Q7KozYzcRKLi+htBnJZwCTH4ZY
         sdoUMCEhrbX9EgBZJzt3lwwxK1coAlS3kXGaflHaHzDJKaqNUmxovP40f92o6pxa/5rN
         Qtq/tFu59Vq3MyR0KrsMVHUeOTuST9gOKjnlEJUlWOBLj46LgvBl9o8Xs5c8MrEmTKVS
         uGwA==
X-Forwarded-Encrypted: i=1; AL+hErHgCsCPhA6RGvg9zP8voS8pjLz4Qaty4DqEWFlO7lc3Q6AY3MihqfQJajCJWfJGT1YFBHs2MNLeO+jrkXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjxvaKrNzXF9WqsN3Va7f+28lqZi/lhb3j0dtyWcfC4q9krlvt
	iAjde/sr7yjSHfrLJ5rtNI2cWcI0GGVJ9PhW2YOPbrWtdLBiHOtCBAX2lCRIv+6iFZU=
X-Gm-Gg: AZFdTZeNr/kEq4iMEUBKvif5S7OWS0HMOa1eCjuNrI+SCsVPXM/NFdQsObWAfoC/etV
	Vai3MB5ZHcUnF4f7z4DJpCxUrDUj+BKm26sgRcGTT9oFB7piq53WLd7MggKR17kl3tm1q3Ytzcb
	TEOtQQgLLOpnR1SFfbJMJq0ZLKHcCVx4bO2rSXrwM+bemzgk1Ox71ze3u+LxQdYsI/LYb5gkfLj
	59zvOD/L2rgIQJhsBDH7D44Io5e2rSdACRegYjZUDSJSeKfAtv7yRzuG8DwupODRhbo3oBBed90
	amCSCevuBXOADQe5l3h51NluFDiB9GWKf0u8s89OHJVw9xT2heUixlNOA+DjtFtr5ImaosyyjsO
	8W8p7xaUNQiGZdyD+KhKXZCVQkVziBc30C9RRF3SEoFI4hSDb+UfcOsEH/drpOqkifz3HrdzJ/E
	kZWXl0zHRABjfpTAiYGTZ10ZObcVmwhw1BxkpXpbJU2S/egQssU4zrgGbbI6zoVKl6ukuu3/EVt
	ebEoMMAxVTrmx33IoHgRtdAfe9zdvgsPKolJmJybcfRjD1nhY6HCjQGeBAgcpwbLusQEDuJ7whv
	YODT5HkFB7Rq4d5EyuPvUMmIJNE32RhEDAr6ORShNuJFYNNZvIxwFRmtbcQ6PeqcbKmr2lFVFKS
	+MyolxU9ZHAARyXV8UeXs3A+y+3k=
X-Received: by 2002:a05:6870:b3ea:b0:514:62c3:74b with SMTP id 586e51a60fabf-51a76637505mr16422319fac.21.1798461739735;
        Mon, 28 Dec 2026 04:42:19 -0800 (PST)
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com. [209.85.210.51])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm23126400fac.9.2026.12.28.04.42.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:42:19 -0800 (PST)
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c37069so3574970a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:42:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhxjFqNo+gFBgvaGHKvO0/jPMGfjR7qtChN0eM8+QBRAapT+qs+mGekRoxl65YEy2L76n3xZ4bCCVcTPs=@vger.kernel.org
X-Received: by 2002:a05:6830:4120:b0:866:bd9c:b73d with SMTP id
 46e09a7af769-866bd9cb9b6mr10434933a34.25.1798461739218; Mon, 28 Dec 2026
 04:42:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
In-Reply-To: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Mon, 28 Dec 2026 12:42:08 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
X-Gm-Features: Aa3M54oVcN7iPoVekdQfTjVW0KSEtI1Zgmsaq_8UWEAStxT9kMxVmlkBQ8UcYpk
Message-ID: <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Milan Broz <gmazyland@gmail.com>, Eric Biggers <ebiggers@kernel.org>, 
	Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:01=E2=80=AFAM Laveesh Bansal
<laveeshb@laveeshbansal.com> wrote:
>
> Reading from an eboiv or elephant device with no_read_workqueue triggers
> "sleeping function called from invalid context" and can panic with an
> asynchronous cipher. With the flag, reads are decrypted in atomic context=
.
> The IV generator cannot run there as it allocates with GFP_NOIO and waits

So maybe the optimisation for cbc(aes) belongs in the eboiv generator
code instead and the patch here just disables it for other ciphers?

> for its cipher.
>
> With cbc(aes) the IV is one AES block. Use the AES library to make it for
> reads and writes since the library does not sleep. With other ciphers
> decrypt reads in the workqueue.
>
> Fixes: 39d42fa96ba1 ("dm crypt: add flags to optionally bypass kcryptd wo=
rkqueues")
> Cc: stable@vger.kernel.org # 7.1+
> Reported-by: Yu Junzhe <junzheyu1@gmail.com>
> Closes: https://lore.kernel.org/r/20261201043001.269-1-junzheyu1@gmail.co=
m
> Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> ---
> Notes:
>
> I tested on arm64 and x86_64. Reads splatted without the patch and worked
> with it.
>
> I also ran 6 read workloads 3 times each with null_blk on x86_64. With th=
e
> flag set, 4k eboiv reads were about 13% faster and no workload got slower=
.
>
> I tagged stable for 7.1+ only. On older kernels, the patch would need
> to be reworked.
>
> I used an LLM to help me with the research, the initial code, tests and
> reviews. I did the final changes and reviews myself.
>
>  drivers/md/dm-crypt.c | 63 +++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 58 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..539b18555e7b2 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c
> @@ -180,6 +180,7 @@ struct crypt_config {
>                 struct iv_tcw_private tcw;
>                 struct iv_elephant_private elephant;
>         } iv_gen_private;
> +       struct aes_enckey *eboiv_key;
>         u64 iv_offset;
>         unsigned int iv_size;
>         unsigned int sector_size;
> @@ -321,6 +322,11 @@ static struct crypto_aead *any_tfm_aead(struct crypt=
_config *cc)
>         return cc->cipher_tfm.tfms_aead[0];
>  }
>
> +static unsigned int crypt_subkey_size(struct crypt_config *cc)
> +{
> +       return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_coun=
t);
> +}
> +
>  /*
>   * Different IV generation algorithms:
>   *
> @@ -720,6 +726,12 @@ static int crypt_iv_random_gen(struct crypt_config *=
cc, u8 *iv,
>         return 0;
>  }
>
> +static void crypt_iv_eboiv_dtr(struct crypt_config *cc)
> +{
> +       kfree_sensitive(cc->eboiv_key);
> +       cc->eboiv_key =3D NULL;
> +}
> +
>  static int crypt_iv_eboiv_ctr(struct crypt_config *cc, struct dm_target =
*ti,
>                             const char *opts)
>  {
> @@ -733,9 +745,35 @@ static int crypt_iv_eboiv_ctr(struct crypt_config *c=
c, struct dm_target *ti,
>                 return -EINVAL;
>         }
>
> +       /* Other ciphers go through the crypto API, which can sleep */
> +       if (strcmp(crypto_tfm_alg_name(crypto_skcipher_tfm(any_tfm(cc))),
> +                  "cbc(aes)")) {
> +               clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);

Maybe use pr_xxx() here to notify the system admin that the flag they
configured is being disabled, because of incompatible crypto

> +               return 0;
> +       }
> +
> +       cc->eboiv_key =3D kmalloc_obj(*cc->eboiv_key);
> +       if (!cc->eboiv_key)
> +               return -ENOMEM;
> +
>         return 0;
>  }
>
> +static int crypt_iv_eboiv_init(struct crypt_config *cc)
> +{
> +       if (!cc->eboiv_key)
> +               return 0;
> +
> +       return aes_prepareenckey(cc->eboiv_key, cc->key,
> +                                crypt_subkey_size(cc));
> +}
> +
> +static void crypt_iv_eboiv_wipe(struct crypt_config *cc)
> +{
> +       if (cc->eboiv_key)
> +               memzero_explicit(cc->eboiv_key, sizeof(*cc->eboiv_key));
> +}
> +
>  static int crypt_iv_eboiv_gen(struct crypt_config *cc, u8 *iv,
>                             struct dm_crypt_request *dmreq)
>  {
> @@ -747,6 +785,16 @@ static int crypt_iv_eboiv_gen(struct crypt_config *c=
c, u8 *iv,
>         int err;
>         u8 *buf;
>
> +       if (cc->eboiv_key) {
> +               __le64 block[2] =3D {
> +                       cpu_to_le64(dmreq->iv_sector * cc->sector_size),
> +               };
> +
> +               /* Same as CBC encryption of one zero block with this IV =
*/
> +               aes_encrypt(cc->eboiv_key, iv, (const u8 *)block);
> +               return 0;
> +       }
> +
>         reqsize =3D sizeof(*req) + crypto_skcipher_reqsize(tfm);
>         reqsize =3D ALIGN(reqsize, __alignof__(__le64));
>
> @@ -776,6 +824,7 @@ static void crypt_iv_elephant_dtr(struct crypt_config=
 *cc)
>
>         kfree_sensitive(elephant->key);
>         elephant->key =3D NULL;
> +       crypt_iv_eboiv_dtr(cc);
>  }
>
>  static int crypt_iv_elephant_ctr(struct crypt_config *cc, struct dm_targ=
et *ti,
> @@ -1015,6 +1064,11 @@ static int crypt_iv_elephant_init(struct crypt_con=
fig *cc)
>  {
>         struct iv_elephant_private *elephant =3D &cc->iv_gen_private.elep=
hant;
>         int key_offset =3D cc->key_size - cc->key_extra_size;
> +       int r;
> +
> +       r =3D crypt_iv_eboiv_init(cc);
> +       if (r)
> +               return r;
>
>         return aes_prepareenckey(elephant->key, &cc->key[key_offset], cc-=
>key_extra_size);
>  }
> @@ -1024,6 +1078,7 @@ static void crypt_iv_elephant_wipe(struct crypt_con=
fig *cc)
>         struct iv_elephant_private *elephant =3D &cc->iv_gen_private.elep=
hant;
>
>         memzero_explicit(elephant->key, sizeof(*elephant->key));
> +       crypt_iv_eboiv_wipe(cc);
>  }
>
>  static const struct crypt_iv_operations crypt_iv_plain_ops =3D {
> @@ -1076,6 +1131,9 @@ static const struct crypt_iv_operations crypt_iv_ra=
ndom_ops =3D {
>
>  static const struct crypt_iv_operations crypt_iv_eboiv_ops =3D {
>         .ctr       =3D crypt_iv_eboiv_ctr,
> +       .dtr       =3D crypt_iv_eboiv_dtr,
> +       .init      =3D crypt_iv_eboiv_init,
> +       .wipe      =3D crypt_iv_eboiv_wipe,
>         .generator =3D crypt_iv_eboiv_gen
>  };
>
> @@ -2366,11 +2424,6 @@ static int crypt_alloc_tfms(struct crypt_config *c=
c, char *ciphermode)
>                 return crypt_alloc_tfms_skcipher(cc, ciphermode);
>  }
>
> -static unsigned int crypt_subkey_size(struct crypt_config *cc)
> -{
> -       return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_coun=
t);
> -}
> -
>  static unsigned int crypt_authenckey_size(struct crypt_config *cc)
>  {
>         return crypt_subkey_size(cc) + RTA_SPACE(sizeof(struct crypto_aut=
henc_key_param));
>
> base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
> --
> 2.43.0
>

Ignat
