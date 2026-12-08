Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796712744;
	b=HhZlJWus14MI+29DQB3Fn69niCCG0213vYp9PovBcHRBJs8BId0NizaEcWx9Y9inoDBJ
	 zM1TkwbKwBv/785FH5ArB77H8prLNNe/Fcqk3LEDWGXx3HpbfPmcRxZ9OSuS//BpwJTM7
	 VrdROvMOIpjaV61UVGb89IriyAvzgEXA+J3IsWglPC/oeo79yYw40C3adBbyfPqvBjbj8
	 JiL7IfzPJHMD0zzpB9UVs7+5Q4CaPdNu+2qDq7BmJ7eLLU8MgrFDcuUWi5CoquKMenZaU
	 BQwv9AK4EyH8vnwqToe23XKlrgGaNcvtSLoWhapapviRwStOVVphpjz5Nkne+mr69/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
	b=hdx8fRRYGCYJmp7pgLCeogGPuCWzYDo0thMprJpmw0JFG1MNYJhpvLyqGoL447w6VjR+
	 q1GP22fgI97t0JP50DXDEPYXTlwt7oH672PTH2txrKi/P/VawjVFHCId8qBR2j8u5zQ7c
	 sfh+xp6qsGz1JS3l8igQPLUypOUoEgEdAhDI3pBjb0YJICzKsSn6KOY5Ef7F2XvoMujKM
	 K0I+hqVFHVvQqkh5FFDr4HP1NVQYRhjCBuxCh9yHU4sCV7be5ZGr4pdLb5eH1q3dbewxY
	 SCh89JXcU0Img61wWEPRB9z4NU25U960mQy037I5ioxTG89Ba8aIaGPZY5W4qnG3p6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZD+emV7O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D5C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZD+emV7O
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4c2da74c0so23507347b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796712742; cv=none;
        d=google.com; s=arc-20260327;
        b=Ph0jDKtA5IxaZkwmNiFR90h61oICpoW+vn653gjBgzduMegAX33LS9Sz2P+jz/2YkM
         QN45qzeQO2mJpi4UtBHCqK7yLWTCCrAyWJVNRgzr/8qp5ltkhbHmo/AzskFQcauh/yl0
         Af2di2N06Z+gww3mqMe2U3D031ow2TIaPgpjlWbrtCDmCPvfGMawm36YXNY3a9B3iCiy
         Yk6UrCp4q5JY8AH/lYumVsledk+idkPGc5IPT2scbqFMJNo9XS6cFFfSYnDJwR+haVQ6
         VSYaIhOjrIyGGPxmP0hmI96LYe7HGTT1HWGxUw37VVuaL9intS+TbKLxcaZsvpBfuXiu
         khAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
        fh=gpdI66TZMC8MaRzGOVreTsljdVtG/nWUV3cosl3EYlU=;
        b=LpPqmWe9KFxAVzhAU8dEL7pcQDuNUJlrr0xktjdkOF/wgpap9vL6naJNE0fo7vqPvO
         pSBF/G/tsXoP+RG1WLQkQiP32P8qzSQWu5q5YSbgNRzWhaNj6EsW/hfOvcXUMmFa2Mrf
         URWo2zk86AHL39Wze84BjaSgL/8enQwWPGjP17kkeG4ExrVscqSrJs0LLEYkxElGr2R+
         4SqwkjThYZYdXpsyViQJCpq0zXKe22WGwhcaQHXf4sKK3R0NQAmi4aW+2B0eagUlWalU
         hBRttxfHyqh4u+lEaFAfqxW5dR7H71LErgICJvPQFMT46lMd/iYSO6jHKrfZaaurzvZt
         JB0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796712742; x=1797317542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
        b=ZD+emV7OWz665Tr6cMbVUJtILp4PEliWiOI0aC37U/vWfy+/SWlUwXmA41ms8KOO3B
         uDbtUYm2y1kp9c4Zo1gThcIx8ikawni40tN4XSRXdrd0wGNyPg9NhVmE+iYT/H+SXGvq
         Vi5r0KmGfJgV1dbI5ZnT0HFpEjC37UcOlbOw3VHw+7s/kW8/tYKq0MRx2kANG/o5dgQY
         o+Dt+5oxeukmp6Lvp9TjlVNgVSG4SpPVhR3ma2qao8ec7Kn4HxxXHer0G0gzfA4+vygl
         9q+3WvFhEMntVUS7Hvc2d3/Q4S6alf4cmFV8VkOGfGX2cw4dPj8pcYyb7geIr8NO/AOm
         8c2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712742; x=1797317542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
        b=xV8WI1Ye9xpmdohqenTYd5NqWmlHsMvWsU2aMzU29X79o6vXAtS5mLeGt6VKq97pFs
         9n3AbGRbdv4dJ1uSttVDE7UTi9IXlPvxc64MMeXSM0L2+AFXJb2InQ7Kctsh4+NfYHuI
         fRHAfgFxcv+N5ktehtbA0o9EvbkL5wzSgKYPcGP6ULeee7mFxsBoDzR6mpgZp4NoJ/Sp
         2+FJWGmBsCq+6UzCP2ti74lOOD8ddfYlGLhKwFUDuew6b9qNbC4xEvJrkYubHPDSiLLO
         jPM4htFDydz6361egMftDKlk+Q5gSZcf3p0HiLGLllsswnpICQo/t0q/4vAlVuE/giHF
         Vgfw==
X-Forwarded-Encrypted: i=1; AL+hErG4EyJNqFeZ9UPh/AXXillsVWbajRWxf3vvMzF/vMOPm7oiyz8CL+mbOw5BS/3g1DhjmKEQ1fb0es7k5Ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0bpn/0GV4qQTiJw38hYC8C66eOQkLrknYzx3jycPYDNCoNm+f
	iPLnyHtoAw5ZV9IlEYm0HWohDdVDpdQngZpFNCf0kwiiRxrOPbxpd4EPb8e2M27Jxuif86Yd2QT
	cP/Bn7FCYSaJrRyXeP2cCfVBnAHjKAamLWkMj
X-Gm-Gg: AZFdTZdp1on9c/S3y2xra7aR5bvNpEZzoqFCgmySG6FxM3rOi+PYZwHiieOJmKOXE3c
	ORrsfv5/PMTVkhAlKpU4uYMNJTvAh1aplxklyGxrnNd1dlMM8zlF2yhkYId/nj7mGI9x3/MCpI0
	mmGhZNVopCEdyrc2Rpl9mddhNVWVf/rZc50iBVy18EjTOflN/8m0J+BpQ4J/pkGNkQY5m0UPuSv
	Cg2HR2Lnpqke8gK0/jqekKQojUiI2DprvoXeUlLemgbeCfl0iuhG8GIOQ/NVkjvL3gQ0jPTA53C
	15iev94h/wbyM260bOE5v8zGUX6OnT4ncDMWwiGPXw8cpmNLUZS/dZq5hMQYOxTibk/yQOcnxgD
	UFQZt2ExCiG4zpyDJobQf+SfOKUhJvN7YrN7HcA==
X-Received: by 2002:a05:690e:4846:b0:67c:a46:f448 with SMTP id
 956f58d0204a3-67f6ec8929bmr2425991d50.72.1796712742477; Mon, 07 Dec 2026
 22:52:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
From: Seongjae Jeong <jsjlee1020@gmail.com>
Date: Tue, 8 Dec 2026 15:52:12 +0900
X-Gm-Features: Aa3M54oHSOiTBhGBXcWgb5H5rcZfT-gUFD7VC0Z9gP3reU1r8p0y9KkBWByqKU4
Message-ID: <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
Subject: Re: [PATCH] f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()
To: jaegeuk@kernel.org, chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Gentle ping on this patch.

Thanks,
Seongjae

2026=EB=85=84 10=EC=9B=94 12=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 6:52, =
Seongjae Jeong <jsjlee1020@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> add_bio_entry() adds an IPU bio to bio_list and takes an additional
> reference. However, the drop_bio path in f2fs_inplace_write_data()
> only calls bio_endio() and clears *(fio->bio), without removing
> the bio_entry from bio_list or releasing the additional reference.
>
> This leaves a completed bio on the bio_list, allowing a later
> submission path to submit it again.
>
> Add a helper to detach the bio_entry from bio_list and release the
> caller's reference regardless of whether the entry is found.
> Call this helper in the drop_bio path and call bio_endio() only if
> the helper successfully removes the entry. If another path has already
> removed the entry for submission, leave completion to that path.
>
> Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")
> Signed-off-by: Seongjae Jeong <jsjlee1020@gmail.com>
> ---
>  fs/f2fs/data.c    | 41 +++++++++++++++++++++++++++++++++++++++++
>  fs/f2fs/f2fs.h    |  1 +
>  fs/f2fs/segment.c |  6 ++++--
>  3 files changed, 46 insertions(+), 2 deletions(-)
>
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 6d4ba5e77906..ca8fce5ad778 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -989,6 +989,47 @@ static int add_ipu_page(struct f2fs_io_info *fio, st=
ruct bio **bio,
>         return ret;
>  }
>
> +bool f2fs_detach_bio_entry(struct f2fs_sb_info *sbi, struct bio *bio)
> +{
> +       enum temp_type temp;
> +       bool found =3D false;
> +
> +       for (temp =3D HOT; temp < NR_TEMP_TYPE && !found; temp++) {
> +               struct f2fs_bio_info *io =3D sbi->write_io[DATA] + temp;
> +               struct list_head *head =3D &io->bio_list;
> +               struct bio_entry *be;
> +
> +               if (list_empty(head))
> +                       continue;
> +
> +               f2fs_down_read(&io->bio_list_lock);
> +               list_for_each_entry(be, head, list) {
> +                       found =3D (bio =3D=3D be->bio);
> +                       if (found)
> +                               break;
> +               }
> +               f2fs_up_read(&io->bio_list_lock);
> +
> +               if (!found)
> +                       continue;
> +
> +               found =3D false;
> +
> +               f2fs_down_write(&io->bio_list_lock);
> +               list_for_each_entry(be, head, list) {
> +                       found =3D (bio =3D=3D be->bio);
> +                       if (found) {
> +                               del_bio_entry(be);
> +                               break;
> +                       }
> +               }
> +               f2fs_up_write(&io->bio_list_lock);
> +       }
> +
> +       bio_put(bio);
> +       return found;
> +}
> +
>  void f2fs_submit_merged_ipu_write(struct f2fs_sb_info *sbi,
>                                         struct bio **bio, struct folio *f=
olio)
>  {
> diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
> index 089a62c054ea..63da4c2a9553 100644
> --- a/fs/f2fs/f2fs.h
> +++ b/fs/f2fs/f2fs.h
> @@ -4357,6 +4357,7 @@ void f2fs_destroy_bioset(void);
>  bool f2fs_is_cp_guaranteed(const struct folio *folio);
>  int f2fs_init_bio_entry_cache(void);
>  void f2fs_destroy_bio_entry_cache(void);
> +bool f2fs_detach_bio_entry(struct f2fs_sb_info *sbi, struct bio *bio);
>  void f2fs_submit_read_bio(struct f2fs_sb_info *sbi, struct bio *bio,
>                           enum page_type type);
>  int f2fs_init_write_merge_io(struct f2fs_sb_info *sbi);
> diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
> index 794e0d99fc7c..6bd60746d140 100644
> --- a/fs/f2fs/segment.c
> +++ b/fs/f2fs/segment.c
> @@ -4300,8 +4300,10 @@ int f2fs_inplace_write_data(struct f2fs_io_info *f=
io)
>         if (fio->bio && *(fio->bio)) {
>                 struct bio *bio =3D *(fio->bio);
>
> -               bio->bi_status =3D BLK_STS_IOERR;
> -               bio_endio(bio);
> +               if (f2fs_detach_bio_entry(sbi, bio)) {
> +                       bio->bi_status =3D BLK_STS_IOERR;
> +                       bio_endio(bio);
> +               }
>                 *(fio->bio) =3D NULL;
>         }
>         return err;
> --
> 2.53.0
>
