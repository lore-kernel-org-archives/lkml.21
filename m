Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442243;
	b=RcrDMVsIM0bKft5fKf2aFhUg02DMZCosJN4PEb3SpJqYeK3BzGjd8EGFgLzBf7GKoNp8
	 yUIPYV6hoH+Pp01MRxqVRUq8rNAV0miWYcrRuPdJ2SyYHptYlVFj9m8Ux/b0mx3RB4ktK
	 yE6NKX/xPaQcqZXPFyB/D+XiGFL/DsSmLPZVjcVLgf4KoXM0bJCuDRYwFvyax9UmOJK2n
	 V+aN56Iw1LQzS35OMGaXYOSwxPABy1EFS940ksIj61IUT4JuAQfLaLZkwXsipvtf3xU9A
	 Pm3VmEoV4G9cnyVxORajxf1OYBcvkL31dGqDR4HvdQF2cOjjMZnsfH8cgnjANC6KsBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
	b=Lav1h50xnCCh4W8ZpuFjyDJlvDhRGWiwz8ePTtrzOz5S/+cbiC5e63ML3o2RuQ2M63dV
	 qLhMfp8TbLLYF9qkhAh8EMvmQOcIu2mRnLsKy2h0rKv4fI9zB9GbTZug8vRmws+ODih9/
	 NngxXXN3iqHZaf853wYXz/kuCDhzbQ+0UKFv4THurfMmPwZqhRBS6X9UZ7Z/IJXR19jpq
	 0NLE2TsGPrfGtcpS10lPzCTGkN4iFiibWaHYqrmEkQBtV00JXLdJjN2+gTkK436t4gllJ
	 d02mh8AdTWLZx1GTTvdYpDTSwBmyijdRzZ0wpg6rPvDSgREcqzx693C8VPrhDSh0uVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n67S3qR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEB5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n67S3qR3
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86869a01f0dso26064a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442241; cv=none;
        d=google.com; s=arc-20260327;
        b=AWALLEOXlRqY4MqH0HGxJ646SIJW/8j+VZVMoz/z/0tjvtK5qzt3VhzLBgp4mJfWaU
         eN+a+Y1A89UNFUJtc1M8xxeFvqlcE8POqlAuqb90MI5uA9K0TehcS3Ft4O16iMDN8Aln
         B/If/2ipDfD2GjT6TD8fSDFI57OA0Is6kIcLMnpUFz9B+xEk+8X6j62so8hVk34NL3Zg
         UFt74OMKgAYAD9DPO0spGQ32KzlbsKeh42XpE25lRDbWGnKijrRzBh6sNZVqdKy6FN0o
         yy3T1BBt8cT3LerrWENMcHao4iDcceIHe/P49lBIjczjNdA2vhbwOOFXACrURxUXKwA2
         /Hwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        fh=hC8lYXlQ8SPuUSlaWdyXqQaP1pEn7ApPCs9f2pfpudk=;
        b=eWXnbaQriCo1Nd5Mz7fKgmx0W2W37sYkVwopwJs0c/irsC3Zx0+Dg8LsMjpTYDVccA
         a92N6bmsEcjQ/FqwuAtYsHMD/3vPYMj+ExE2SZNoNm1aRCyRur64/pnB1Td6qc26lgVH
         6xvz1uzs4pNhH5TFnf7HzLXVL36VfYzLGIpQCg90+PHgtagFGiLSOhEKf2x9NGR64o50
         r+D+eJZuoKJpO8E69oDwri1l6RzJ0UYA8XRYolU+ic2uuYyuQaZiBm0vxDvVnYNA7Jw1
         2mXs9wpUCzfzZyyDs+pxn5DlRqlrpEFFEpp3V6xpmPAsIn3j6pX4rA0ULdtsYpvRzPqN
         2gSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442241; x=1799047041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        b=n67S3qR3EZfBAuwF68mFqBZrSglBylf88Wu4WI3X4DZjuCXNBt7LLNTD05565TAG3s
         4bIt3+3gI2eIyH31+gVoHO0ZhD0nHPrC1UL9Y1Lj0xjIouf9cS9cXCydZ38ZgBYqiC57
         M2jSjbOebRQyV+25fzN91MYQTIyZtAInZfWFDxhKt6KHf459fVcBVZYjDFEcMlX7//fy
         RRSiwJANwZdOpnJzrsCLCwBAGFjnBW4xUjqn827CzG7c/YEPu7SJpkfUFjzPlJx2R+/K
         bbaEA9OIeF+YXIbTAJjuhTOXLUewOqIvKhzipMPf0U2c2gJXm2PlumaUxQksKs9K4lKs
         rlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442241; x=1799047041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        b=0/q5PzVCUxtCx1HegnmVvJ7gWox6EG/+qnOwY46XXqAClbwuYjZcpjUwuWPFOxNOM5
         ymTHUrGjzP3V3ZThpmRnh7NG+g7wPPZ49dDfj4WFg7aSRqJCrVvFxJ8xZ6sV9hkkl1o/
         unjI+d/N1Eq0Rg+92wifW2+jsKX7Q3/yCjJTrciTygcVUitsFDmJbeBMJjIOTHbwV5yV
         g0UhEngAbyghmLS3PFlLAodTNUVy27O+s9TQFBPs2wMlUILNzRXEKVBwa/T/SSR4b+V8
         nxV2vd5/UFSnK7Z7v1aa3pfLlBijDfsP8hbrYYDip4zJx5PMG7NgCpI8oEwhzVhAnbP8
         Ehag==
X-Forwarded-Encrypted: i=1; AL+hErFUp6PQYridDkPvvYqqsx/J7E31xAL+MlXQBD+FpUeqwLtgog8ltrwo4mCL/kZKEPq6DfmDSbuvXCetu9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEswWZqEB34+kG1qiAtsebeIVTmIXkAY3lY7CyaQA7wTV3xmect
	n0Quc59CJmzwT80UrkvbuKKOiqOFlh+H+WrJHJLChAJ5AyvUvrlUaJT+smIK6l5JeVSuhuwIsPD
	AjlPNQtOVG1vBUiZz4jTrb9jeT/BfkH4=
X-Gm-Gg: AZFdTZdWQtq2eye/PkUPGEa+g43AxrhE8IT0as4Yc/tkRxYNvi09rNYtuujBV1QuSQl
	MddzarmKtL59Z25uV+7qt1Edg7kAi9dlv7ovweLShm/gdg8OoGhAPDqw2D/i5kDW5+s9HkZeryF
	Gf8fsRo1YywG/6ZyMxZFzme9FYH61kt+Mjm7jfPSgwTHF1g2Rhs4qGzgc4L+6nKD97SIXtaH1Gv
	cveMfCh/jRQQgdIC+Ub6oyEOFTifay8goE+cK9BW89JjwdJmZWI68A09z6wNwMffyVtkXXJ2+8I
	OrsVdy/Kf+amzSSe3YiMvKk2jTBNmrxIYJ2CE2uJ0M/ETxuu3oo7JkXpnLPLcL/Keo0kjxuISXg
	wQn3UA85W2ond8OmCWlQ/sUv7DNXUVCAIhZjk0C778xAzA/8s91x75JgiTaaNs6Wy/YIJwc0zww
	EKoTTaTY6P4cavFsfapPfV
X-Received: by 2002:a05:6830:441e:b0:866:70d1:b92b with SMTP id
 46e09a7af769-866840931c5mr16568004a34.26.1798442241172; Sun, 27 Dec 2026
 23:17:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
In-Reply-To: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 28 Dec 2026 15:17:08 +0800
X-Gm-Features: Aa3M54rlezkNRWvYyhBiZd4R-sZhXUVwJGs8SZgvnbpPRZ56tcaa1h_mdfuaPX0
Message-ID: <CAKGbVbuEqSL3jV4y2Xa3BKhPtQ7niwVtmYSJ3MjT8Ozr2E2dQA@mail.gmail.com>
Subject: Re: [PATCH] drm/lima: tear down the PP entity before the GP entity
To: =?UTF-8?Q?=C5=81ukasz_Michalski?= <lukasz.michalski@onet.pl>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Wed, Dec 23, 2026 at 8:36=E2=80=AFPM =C5=81ukasz Michalski
<lukasz.michalski@onet.pl> wrote:
>
> From: Lukasz Michalski <lukasz.michalski@onet.pl>
>
> When a client goes away with work still queued, its contexts are
> released with the GP entity first and the PP entity second.
>
> When the process is exiting, drm_sched_entity_destroy() gives the GP
> entity up to one second to drain and then kills it. That signals the
> finished fences of all GP jobs that are still queued, with an error but
> without running them. The PP entity is still alive at this point, so
> the PP jobs that depend on those fences become ready and get scheduled.
> They read tile lists that were never written, and each of them ends in
> an MMU page fault:
>
>   lima f9200000.gpu: ppmmu0 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: ppmmu1 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: pp0 task error 0 int_state=3D0 status=3D1
>
> It takes a second client that keeps the GPU busy, otherwise the queue
> usually drains in time. It first showed up on Android, when a client was
> killed while the launcher was drawing.
>
> Release the entities in the opposite order. The PP jobs are then
> cancelled while their GP jobs are still pending, and nothing is left
> that depends on a GP job when the GP entity is killed.
>
> With five clients killed while another one was rendering, the
> gpu_scheduler trace events show 50 PP jobs that ran although their GP
> job never did, matching the 50 page faults in the log. With this change
> both numbers are zero.
>
> The bug was found, analysed and fixed with the help of an AI assistant,
> which also wrote the reproducer and this changelog.
>
> Fixes: a1d2a6339961 ("drm/lima: driver for ARM Mali4xx GPUs")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Lukasz Michalski <lukasz.michalski@onet.pl>
> ---
> Tested on real hardware (Mali-450 MP2) on v6.18.39. Not tested
> on mainline, where the code involved is the same. The reproducer needs
> nothing but EGL and GLES2, I can send it if it is useful.
>
>  drivers/gpu/drm/lima/lima_ctx.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_=
ctx.c
> index 68ede7a..ac4bc86 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.c
> +++ b/drivers/gpu/drm/lima/lima_ctx.c
> @@ -45,7 +45,12 @@ static void lima_ctx_do_release(struct kref *ref)
>         struct lima_ctx *ctx =3D container_of(ref, struct lima_ctx, refcn=
t);
>         int i;
>
> -       for (i =3D 0; i < lima_pipe_num; i++)
> +       /*
> +        * Tear down PP before GP: killing the GP entity signals the fenc=
es
> +        * of jobs that never ran, and a PP job waiting for one of them w=
ould
> +        * then run without its tile lists.
> +        */
> +       for (i =3D lima_pipe_num - 1; i >=3D 0; i--)
>                 lima_sched_context_fini(ctx->dev->pipe + i, ctx->context =
+ i);
>         kfree(ctx);
>  }
>
> base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
> --
> 2.53.0
>
>
