Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541095;
	b=JXwaNhgouNSq+4HKMyLdsnFJiiTdaN/7oJYlhKYzuCeLVQ3lE8Z79qMnDwdDXv632tQ5
	 XBcQ++pdaLbtMockVXsdL7EOvt8VHXE+ycUkiSlliRbK1p5X53+Ke7xhE3JEO/rnD3vcS
	 08KgyHi664Wn84Ov0i+DmOXdCv82BMEAwxN64BTSMqg0/nVlYli1gHQAzeJg6duW+EKF3
	 4OSX31eVHGJTL2JFamOT9cwvlicOORAgkpyQfv3aOyPa2tDLIIMx+PRQsYHwcvTUHZENn
	 2XBosZ+VSHIiIfBOkPb8+0NMDutctKNRxGS/7VQJ3kYLq2KvMVVmweygN3VKs4KVqCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zQ5GGpYgC6wfUblQAOJ40GWMrlXLqjxBqBMrekQkYTQ=;
	b=h/gfHAVbtVzg6/Rq0k3Mx0LrI3vhLsywESp3rx9wA3UbbHpgJGVBvbGm3dmRPjw8Kr33
	 YaZq59nmqb2QXbWkZRtHompRrP9VPRyH4olOZwqze02DvXqfdIXwheVzoxpYvcA2ZAm2s
	 wY95lufKZUn46EN+KgzCj8g5YQYpjK04xzuUQCr33Z4e00BtUHBw8TJLUkoIw6YipzrOx
	 LP6/gTjFXZAbRc4Pajq07XKuRQKyNlsuJ5kJIdmdDadvMiZ02++lixI7oYHwLfS2Yawc9
	 LsQasw9SUC/d1FaAATaWlrc4d7u7hB6uJ9dzqY45a8CDK5dXlb+F3usT5rn4ZrTNNpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmnTgtbB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A35A606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A35A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmnTgtbB
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680c5f45206so659261d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541094; cv=none;
        d=google.com; s=arc-20260327;
        b=ShrI8jr1EtJJyULnwc+z9rsBfFG0Od4FS7MRKqhfgki96cRG3zYQW5xb4UqzbMpyGX
         sxIW2Ci1bEom8cTmQNR3xbSihBms2W2YuLKlPFk2w2ok8DxdUVklUj1G2fZyxX4gfGkn
         Ro13dysdR8B7Y62Onkoo+QQ4WJz9AnhM9T1wDuPnDXOteKV0hqYHnt2CxzRFaSrQyWvs
         tHy0gePb97Zkrm06w431pr+vjxHNHWmLJeopNVz7QkGnHr3HRRNjW+UOBWoG5OJdBtEW
         l37GcE0VE1BPNu3H4qyk9DPuVxyD4/nFzgIKMXFYSXNZR7X0+Lx5ydnBKch6T8OagtbR
         jj4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zQ5GGpYgC6wfUblQAOJ40GWMrlXLqjxBqBMrekQkYTQ=;
        fh=mdfdOYHzQbEWsp/BXFk6qgEQnp93nPwxzVtC5ovOVyY=;
        b=KmlWpd4+3CcKP6wOl27dD4Wfy8Qai9g7F1chhJyohbhO2hBH1AlRS/MBuIxW4IRokg
         0sLv/OckGBj0WAIvXIAiyqUfXDLz8aJOJFy0wVT4sY2fxbdehO4Qo/uqCb7zZk0KylyL
         Z6SrH9jA4OsCw2HUuGoEQ9DzJKPfKq2C+Ja5HfTGS3xOfGV3iIFOEMI4D3i+2W0fsxbm
         E/cO2q49vRZ+/vGKiFdvYv4RAWJujjdZ5d6TK38KXI9wAzz9hiEYi5EMdqodeDxzssGO
         iDTjjWcFLMmuYW5JXgw2XL2Fge48n1sYsTsHMrwL5UZ8hJ82QrcZZbeYH0EkdfrIZxSx
         sBKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541094; x=1798145894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zQ5GGpYgC6wfUblQAOJ40GWMrlXLqjxBqBMrekQkYTQ=;
        b=pmnTgtbBg2S3dAxy+t1kJW18Ue7cZb8qo4UszzY3Hv/R8yrFS1KM41Ghy+q1ij9xCb
         RmIGy9e4NERE5zTvhnpRIe2OcRBJSpeaS11wjectky5MEHSAYo4Q8FpLQhsyy2WEeeyI
         ibHT7kslshpz1MouOw3F9nq5ngAnaElw7BWwZG/hgtfQU4ejPMIHMjqGf6agOqVN9ywU
         YrmXbnYK3Qtbdd13keDnNeIxcU4ObrBj8BzG0eOuu078bR7YV31rxk50NBQGCYVyklIc
         /31EIzEcEmj0+loFiWXOe9mX4rpERh1jVQiYi64U4hZxF68H1IEmnyk/oy/9yYsfQlo/
         3qsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541094; x=1798145894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQ5GGpYgC6wfUblQAOJ40GWMrlXLqjxBqBMrekQkYTQ=;
        b=HgLK3GGOPPaKZDTu1ORAIJgtudQd7tYi7Om3pbeou/mtJlmMJtxsv5sxwHlXcvadxI
         Juue8u5uAaVnXzso73UFWDMwh9kezowBDCKR7i2FRP+/8CpxGUFp+ZafrLXtlq3mtYkc
         DchAk9IdbyJBPr8+EHLcHzd2YCfJBbuCEohv4oQHcnL2e5W70RWULzxRVJ6FBdBoVZ0q
         TJGcBneeR2HyqZl8Zl3WMsqY2zF2Op3jHphdQKrSofVgKnsWko98KFPwG36EHL2tTkGa
         cfzX8pgJRvf5PMOOh8E+5fcqSGOdgxbyj/s5CfZQSvsFMrgqbn4VEvXi0v6GL7aoJits
         +tRQ==
X-Forwarded-Encrypted: i=1; AL+hErF2rFm/pZPOFv612ypqJVvuPbpdRbtK5uJbHFi6ml+/3K80SQUXtuGR+qbluGpqVVmTJZ7Mrruj9sLnQAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDHrd2V2W4x2LWAwX6RhA0UK/yU3uD6wAzUaTOaZ58gwDgM6f6
	GKgGyPK6XKOeJDF7fe99OzHdF/Sk/hso7AQAt1e86NAGG3RDYzdT7k/q6CtXjWg0kvaulQZz+/w
	ru1gcAjELFJwqGCWX4pHyzxl0BfWfTzU=
X-Gm-Gg: AZFdTZcH/61k8s817oSUY6ga7JQetutWvV/beTk66UEcgOwttLjZbv5I5LiFW86pmQh
	Tz20NB3jIGxab03IApKX6EEC2HTkk1+gF5K+URs0W5t0hzRlshaMwJveXjNlRc/EiH3giDnWkOU
	Qq4c2MMbDzqjmzx6FnE8HPzNKVVpjC4rgh2ZS+goro494bteHQIVPZV4EJCjbhT6d4iSINXup2C
	+2fa+yhI7eSn0e2bSV0eL+YAzHFd17720HVaep8W8iyuokYxz7xB7OVIzBb0i7g9ZOD4esUAJl2
	xYtYTwQDZ5paz+3C/rBHL9LKxYG7pnVSAuJxksTxE/VAa+w8jW5dHUyUdxus2pK/9jLafh0vhTe
	vQj1V/dxmskt0jh87hdbnpOTczXBoSrgF3suWK1dagRje8e1+r5candRJpFBPWYcBZzaXBjwc06
	dKuXdPkei0XdJduJGhubwP+aYtsjhikvyA51nXfifK6TtqJ2mRnORheP+oH99oJMHTqT8Nj8mIH
	2Z6YpDp
X-Received: by 2002:a05:690e:1587:20b0:67c:6b98:75e with SMTP id
 956f58d0204a3-680bd60e797mr1046929d50.93.1797541094018; Thu, 17 Dec 2026
 12:58:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217183222.7997-1-ajay.k.v@intel.com>
In-Reply-To: <20261217183222.7997-1-ajay.k.v@intel.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 15:58:01 -0500
X-Gm-Features: Aa3M54rGq3nlSS594twlttRKcDmv8KLkbm-4Q___1FgBYeb-cELmK8nprgAhpuY
Message-ID: <CABBYNZKfSYD37Ue1rBQrpDXkr+8D4ztPFVboK5+7+whjdanysg@mail.gmail.com>
Subject: Re: [PATCH v2] Bluetooth: btintel_pcie: Retry dbgc buffer allocation
 at minimum size
To: Ajay KV <ajay.k.v@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com, 
	kiran.k@intel.com, linux-kernel@vger.kernel.org, marcel@holtmann.org, 
	stable@vger.kernel.org, chethan.tumkur.narayan@intel.com, 
	lakshmipathi.k@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ajay,

On Thu, Dec 17, 2026 at 1:32=E2=80=AFPM Ajay KV <ajay.k.v@intel.com> wrote:
>
> A failed dbgc buffer allocation fails the probe. Retry once with
> a single fragment of the minimum buffer size from the buffer
> allocation TLV, or 32 KiB without YoYo.
>
> Also report the allocated fragment count and size back and use
> them for the firmware fragment table and the dump path instead
> of the request.
>
> The tlv parser compared the minimum, which is one whole buffer,
> with a single requested fragment. Compare it with the total
> request instead.

Should we add a Fixes tag here, or should retrying with a single
fragment not be considered for backports/stable trees?

> Signed-off-by: Ajay KV <ajay.k.v@intel.com>
> ---
>  drivers/bluetooth/btintel_pcie.c       | 125 ++++++++++++++++++-------
>  drivers/bluetooth/btintel_pcie_debug.c |   8 +-
>  2 files changed, 97 insertions(+), 36 deletions(-)
>
> diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel=
_pcie.c
> index aaec2dc650c8..4ef0079fbf83 100644
> --- a/drivers/bluetooth/btintel_pcie.c
> +++ b/drivers/bluetooth/btintel_pcie.c
> @@ -291,6 +291,10 @@ static inline bool btintel_pcie_dbg_to_wifi(struct b=
tintel_pcie_data *data)
>   * @frag: pointer to fragment buffer array
>   * @buf_index: buffer index (for error messages)
>   * @buf_count: number of buffers to allocate
> + * @per_buf_size: requested size of one fragment, in bytes
> + * @min_buf_size: size of the single fragment to fall back to, in bytes
> + * @out_count: receives the number of fragments that were allocated
> + * @out_buf_size: receives the fragment size that was allocated
>   */
>  static int btintel_pcie_alloc_dbgc_buf(struct btintel_pcie_data *data,
>                                        struct data_buf **buf,
> @@ -299,8 +303,12 @@ static int btintel_pcie_alloc_dbgc_buf(struct btinte=
l_pcie_data *data,
>                                        struct btintel_pcie_dbgc_ctxt_buf =
*frag,
>                                        u32 buf_index,
>                                        u32 buf_count,
> -                                      u32 per_buf_size)
> +                                      u32 per_buf_size,
> +                                      u32 min_buf_size,
> +                                      u32 *out_count,
> +                                      u32 *out_buf_size)
>  {
> +       u32 try_count, try_size;
>         struct data_buf *b;
>         int i;
>
> @@ -311,33 +319,67 @@ static int btintel_pcie_alloc_dbgc_buf(struct btint=
el_pcie_data *data,
>                 return -ENOMEM;
>         }
>
> +       try_count =3D buf_count;
> +       try_size =3D per_buf_size;
>         *v_addr =3D dmam_alloc_coherent(&data->pdev->dev,
> -                                     buf_count * per_buf_size,
> -                                       p_addr,
> -                                       GFP_KERNEL | __GFP_NOWARN);
> +                                     try_count * try_size,
> +                                     p_addr,
> +                                     GFP_KERNEL | __GFP_NOWARN);
> +
> +       /* The requested buffers are one allocation, so a failed one leav=
es
> +        * nothing behind to release. As on Windows, fall back once to a =
single
> +        * fragment of the minimum size when it is smaller than the total
> +        * request, keeping a smaller trace buffer rather than none.
> +        */
> +       if (!*v_addr && min_buf_size && min_buf_size < try_count * try_si=
ze) {
> +               BT_WARN("dbgc buf %u: %u x %u failed, retrying with 1 x %=
u",
> +                       buf_index + 1, buf_count, per_buf_size, min_buf_s=
ize);
> +
> +               try_count =3D 1;
> +               try_size =3D min_buf_size;
> +               *v_addr =3D dmam_alloc_coherent(&data->pdev->dev, try_siz=
e,
> +                                             p_addr,
> +                                             GFP_KERNEL | __GFP_NOWARN);
> +               if (!*v_addr) {
> +                       BT_ERR("Failed to allocate dbgc buf: %u DMA (trie=
d %u x %u, then 1 x %u)",
> +                              buf_index + 1, buf_count, per_buf_size,
> +                              min_buf_size);
> +                       return -ENOMEM;
> +               }
> +       }
> +
>         if (!*v_addr) {
> -               BT_ERR("Failed to allocate dbgc buf: %u DMA", buf_index +=
 1);
> +               BT_ERR("Failed to allocate dbgc buf: %u DMA (tried %u x %=
u)",
> +                      buf_index + 1, buf_count, per_buf_size);
>                 return -ENOMEM;
>         }
>
> -       for (i =3D 0; i < buf_count; i++) {
> +       for (i =3D 0; i < try_count; i++) {
>                 b =3D &(*buf)[i];
> -               b->data_p_addr =3D *p_addr + i * per_buf_size;
> -               b->data =3D *v_addr + i * per_buf_size;
> +               b->data_p_addr =3D *p_addr + i * try_size;
> +               b->data =3D *v_addr + i * try_size;
>                 frag[i].buf_addr_lsb =3D lower_32_bits(b->data_p_addr);
>                 frag[i].buf_addr_msb =3D upper_32_bits(b->data_p_addr);
> -               frag[i].buf_size =3D per_buf_size;
> +               frag[i].buf_size =3D try_size;
>         }
>
> +       /* The caller caches these for the firmware and the dump path, wh=
ich
> +        * walks that many fragments of that size; stale request values w=
ould
> +        * read past the buffer.
> +        */
> +       *out_count =3D try_count;
> +       *out_buf_size =3D try_size;
> +
>         BT_INFO("dbgc buf %u allocated: frag_num=3D%u per_buf_size=3D%u t=
otal_size=3D%u",
> -               buf_index + 1, buf_count, per_buf_size, buf_count * per_b=
uf_size);
> +               buf_index + 1, try_count, try_size, try_count * try_size)=
;
>
>         return 0;
>  }
>
>  /* Returns false if YoYo is enabled and @alloc_id is not configured */
>  static bool btintel_pcie_get_mdbgc_cfg(struct btintel_pcie_data *data,
> -                                      u32 alloc_id, u32 *count, u32 *siz=
e)
> +                                      u32 alloc_id, u32 *count, u32 *siz=
e,
> +                                      u32 *min_size)
>  {
>         const struct btintel_pcie_buf_alloc *ba;
>
> @@ -345,6 +387,8 @@ static bool btintel_pcie_get_mdbgc_cfg(struct btintel=
_pcie_data *data,
>         if (ba) {
>                 *count =3D ba->max_num_frags;
>                 *size =3D ba->req_buf_size / ba->max_num_frags;
> +               /* The fallback is one fragment of this size, not a split=
 */
> +               *min_size =3D ba->min_buf_size;
>                 return true;
>         }
>
> @@ -353,6 +397,7 @@ static bool btintel_pcie_get_mdbgc_cfg(struct btintel=
_pcie_data *data,
>
>         *count =3D BTINTEL_PCIE_DBGC_BUFFER_COUNT;
>         *size =3D BTINTEL_PCIE_DBGC_BUFFER_SIZE;
> +       *min_size =3D BTINTEL_PCIE_MIN_BUF_SIZE;
>         return true;
>  }
>
> @@ -365,7 +410,7 @@ static int btintel_pcie_setup_mdbgc(struct btintel_pc=
ie_data *data)
>         struct btintel_pcie_mdbgc_ctxt db_frag;
>         u32 frag_size =3D sizeof(db_frag);
>         void *frag_v_addr;
> -       u32 buf_count, buf_size;
> +       u32 buf_count, buf_size, min_buf_size;
>         int err;
>
>         /* Allocate fragment context structure */
> @@ -387,11 +432,8 @@ static int btintel_pcie_setup_mdbgc(struct btintel_p=
cie_data *data)
>
>         /* Allocate DBGC buffer 1 */
>         if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC1,
> -                                      &buf_count, &buf_size)) {
> +                                      &buf_count, &buf_size, &min_buf_si=
ze)) {
>                 db_frag.buf1_index =3D BTINTEL_PCIE_MDBGC_ALLOCATIONID_1;
> -               data->mdbgc.buf1_count =3D buf_count;
> -               data->mdbgc.buf1_size =3D buf_size;
> -               db_frag.buf1_count =3D buf_count;
>
>                 err =3D btintel_pcie_alloc_dbgc_buf(data,
>                                                   &data->mdbgc.buf1,
> @@ -400,18 +442,20 @@ static int btintel_pcie_setup_mdbgc(struct btintel_=
pcie_data *data)
>                                                   db_frag.buf1,
>                                                   0,
>                                                   buf_count,
> -                                                 buf_size);
> +                                                 buf_size,
> +                                                 min_buf_size,
> +                                                 &data->mdbgc.buf1_count=
,
> +                                                 &data->mdbgc.buf1_size)=
;
>                 if (err)
>                         return err;
> +
> +               db_frag.buf1_count =3D data->mdbgc.buf1_count;
>         }
>
>         /* Allocate DBGC buffer 2 */
>         if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC2,
> -                                      &buf_count, &buf_size)) {
> +                                      &buf_count, &buf_size, &min_buf_si=
ze)) {
>                 db_frag.buf2_index =3D BTINTEL_PCIE_MDBGC_ALLOCATIONID_2;
> -               data->mdbgc.buf2_count =3D buf_count;
> -               data->mdbgc.buf2_size =3D buf_size;
> -               db_frag.buf2_count =3D buf_count;
>
>                 err =3D btintel_pcie_alloc_dbgc_buf(data,
>                                                   &data->mdbgc.buf2,
> @@ -420,18 +464,20 @@ static int btintel_pcie_setup_mdbgc(struct btintel_=
pcie_data *data)
>                                                   db_frag.buf2,
>                                                   1,
>                                                   buf_count,
> -                                                 buf_size);
> +                                                 buf_size,
> +                                                 min_buf_size,
> +                                                 &data->mdbgc.buf2_count=
,
> +                                                 &data->mdbgc.buf2_size)=
;
>                 if (err)
>                         return err;
> +
> +               db_frag.buf2_count =3D data->mdbgc.buf2_count;
>         }
>
>         /* Allocate DBGC buffer 3 */
>         if (btintel_pcie_get_mdbgc_cfg(data, BTINTEL_PCIE_ALLOC_ID_DBGC3,
> -                                      &buf_count, &buf_size)) {
> +                                      &buf_count, &buf_size, &min_buf_si=
ze)) {
>                 db_frag.buf3_index =3D BTINTEL_PCIE_MDBGC_ALLOCATIONID_3;
> -               data->mdbgc.buf3_count =3D buf_count;
> -               data->mdbgc.buf3_size =3D buf_size;
> -               db_frag.buf3_count =3D buf_count;
>
>                 err =3D btintel_pcie_alloc_dbgc_buf(data,
>                                                   &data->mdbgc.buf3,
> @@ -440,9 +486,14 @@ static int btintel_pcie_setup_mdbgc(struct btintel_p=
cie_data *data)
>                                                   db_frag.buf3,
>                                                   2,
>                                                   buf_count,
> -                                                 buf_size);
> +                                                 buf_size,
> +                                                 min_buf_size,
> +                                                 &data->mdbgc.buf3_count=
,
> +                                                 &data->mdbgc.buf3_size)=
;
>                 if (err)
>                         return err;
> +
> +               db_frag.buf3_count =3D data->mdbgc.buf3_count;
>         }
>
>         /* Copy fragment to DMA coherent memory */
> @@ -463,7 +514,7 @@ static int btintel_pcie_setup_dbgc(struct btintel_pci=
e_data *data)
>         struct btintel_pcie_dbgc_ctxt db_frag;
>         u32 frag_size =3D sizeof(db_frag);
>         const struct btintel_pcie_buf_alloc *ba;
> -       u32 buf_count, buf_size;
> +       u32 buf_count, buf_size, min_buf_size, alloc_count;
>         int err;
>
>         ba =3D btintel_pcie_yoyo_get_buf_alloc(&data->yoyo,
> @@ -471,13 +522,12 @@ static int btintel_pcie_setup_dbgc(struct btintel_p=
cie_data *data)
>         buf_count =3D ba ? ba->max_num_frags : BTINTEL_PCIE_DBGC_BUFFER_C=
OUNT;
>         buf_size =3D ba ? ba->req_buf_size / ba->max_num_frags :
>                 BTINTEL_PCIE_DBGC_BUFFER_SIZE;
> +       /* The fallback is one fragment of this size, not a split */
> +       min_buf_size =3D ba ? ba->min_buf_size : BTINTEL_PCIE_MIN_BUF_SIZ=
E;
>
>         BT_INFO("dbgc setup: frag_num=3D%u per_buf_size=3D%u total_size=
=3D%u",
>                 buf_count, buf_size, buf_count * buf_size);
>
> -       data->dbgc.count =3D buf_count;
> -       data->dbgc.buf_size =3D buf_size;
> -
>         /* Allocate fragment context structure */
>         data->dbgc.frag_v_addr =3D dmam_alloc_coherent(&data->pdev->dev,
>                                                      frag_size,
> @@ -494,9 +544,6 @@ static int btintel_pcie_setup_dbgc(struct btintel_pci=
e_data *data)
>         memset(&db_frag, 0, sizeof(db_frag));
>         db_frag.magic_num =3D BTINTEL_PCIE_MAGIC_NUM;
>         db_frag.ver =3D BTINTEL_PCIE_DBGC_FRAG_VERSION;
> -       db_frag.total_size =3D sizeof(db_frag.num_buf) +
> -                            buf_count * sizeof(db_frag.bufs[0]);
> -       db_frag.num_buf =3D buf_count;
>
>         /* Allocate DBGC buffers */
>         err =3D btintel_pcie_alloc_dbgc_buf(data,
> @@ -506,10 +553,18 @@ static int btintel_pcie_setup_dbgc(struct btintel_p=
cie_data *data)
>                                           db_frag.bufs,
>                                           0,
>                                           buf_count,
> -                                         buf_size);
> +                                         buf_size,
> +                                         min_buf_size,
> +                                         &alloc_count,
> +                                         &data->dbgc.buf_size);
>         if (err)
>                 return err;
>
> +       data->dbgc.count =3D alloc_count;
> +       db_frag.total_size =3D sizeof(db_frag.num_buf) +
> +                            alloc_count * sizeof(db_frag.bufs[0]);
> +       db_frag.num_buf =3D alloc_count;
> +
>         /* Copy fragment to DMA coherent memory */
>         memcpy(data->dbgc.frag_v_addr, &db_frag, sizeof(db_frag));
>         return 0;
> diff --git a/drivers/bluetooth/btintel_pcie_debug.c b/drivers/bluetooth/b=
tintel_pcie_debug.c
> index 47ceb422b7ed..07f7a33328b8 100644
> --- a/drivers/bluetooth/btintel_pcie_debug.c
> +++ b/drivers/bluetooth/btintel_pcie_debug.c
> @@ -395,12 +395,18 @@ static int btintel_pcie_yoyo_parse_buf_alloc(struct=
 btintel_pcie_yoyo_ctx *ctx,
>                 return -EINVAL;
>         }
>
> +       /* req_buf_size is the total split over max_num_frags fragments, =
each
> +        * at least 32 KiB. min_buf_size is the size of the single fragme=
nt the
> +        * allocation falls back to, so it is never split and must itself=
 fit
> +        * within the request.
> +        */
>         if (!max_num_frags || max_num_frags > BTINTEL_PCIE_MAX_BUF_FRAGS =
||
>             min_buf_size < BTINTEL_PCIE_MIN_BUF_SIZE ||
>             min_buf_size > BTINTEL_PCIE_MAX_BUF_SIZE ||
>             req_buf_size > BTINTEL_PCIE_MAX_BUF_SIZE ||
>             req_buf_size % max_num_frags ||
> -           req_buf_size / max_num_frags < min_buf_size) {
> +           req_buf_size / max_num_frags < BTINTEL_PCIE_MIN_BUF_SIZE ||
> +           req_buf_size < min_buf_size) {
>                 BT_WARN("YoYo: buf allocation id=3D%u req size=3D%u max f=
rags=3D%u min size=3D%u",
>                         alloc_id, req_buf_size, max_num_frags, min_buf_si=
ze);
>                 return -EINVAL;
> --
> 2.53.0
>


--=20
Luiz Augusto von Dentz
