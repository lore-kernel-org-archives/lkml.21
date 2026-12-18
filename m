Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587862;
	b=Tl64R0LZ6Jl0LybNm6NEDVsV93i4RBceBP4ocVjB4G6LMFb9PGHDGEApeZrDDMbEg9FC
	 PFww+4EWPZ7r/gIOo6wMh/7tPG0C0LUJLnxBtETBsEb/+t0HZhkj59sMfutdB/y996IqQ
	 CeSvffdmu8TNwAi19jcmZvxItS23BtWOe3RiNL4KLPBMaJqFycIMbZrHw7en6em0SHZs6
	 uQBY3KauqtXEhDRFVMqQzmPjvLlDKWmC1LAwCVyiNX5876uh/YeR/RcHu3DE3QqfqbEx9
	 bYWzvaK1DAdB9oRow1wXNm2RgLFo0D1A/0nT3lAaVHufwjvHq+Mes/I7SlJd5ydP6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=od/4TNxcQuFmXUtH61L39MAHq0k8LtET1YiUmSnBzN8=;
	b=TmQ45sVbcwQN0i6C3m0EFudkvkJVt5kapJ6nW6Wbfr5kg4MomBAmMN04J4QTALAbUllc
	 7wsaVFd3/5GVUfBMuO3Fe8VWZN5xwBzC7w/1PbyueS3C6pF2/Te2DTTeJA5doFeqsDeJQ
	 ro92qpAT2eigmPQLwFyCLgrzH3Pc3pNGyYDJKvYwsOVk8RAOnblCnz5KfvKZZSPuiOSGq
	 3LmmzvET2AoKyyFUIhnYhRzlz7Gr8qIMoZOdAIxROwMF62M2IpbEnigMSBu86716UYvnK
	 n22jd9ipLLdYzrdCDxgM2wZ2STFN0XCIv+mb9YC/slLiSWg+aHvd3pUuK6PsLyu+z+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OOTiPZmL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4804B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4804B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OOTiPZmL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd999df950so12974235e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797587861; x=1798192661; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=od/4TNxcQuFmXUtH61L39MAHq0k8LtET1YiUmSnBzN8=;
        b=OOTiPZmLffVU6z1mxam5+k34PMxkiuw5iAZoWUO4ZkRsy1L14wqz4LkwIXh7UQayu2
         uc7Mc8zetY8A3CRnn9hLGOxhoRdGbIv4s83JtJHy86unjhWtv6jNAtIOxNZupO3lt1vB
         s8zM899VQkHb4d4raZtAs3fdM/YjH85uJS3RRVyGZ8+0wBY1MBzTXO4MIG5/CxHFNH38
         LTY+esFpaF4Yj1PYWMGaT0G3nNbWCmeA/cnNItNTuhbwJ+J7JWUKRo4bvAmYBgT+jueq
         yyhuViRhEOjN1YHkUlEKEVheJJNntrqdijtBo78vABeXfAEpKy3npeuANbN9PNfViO1O
         GFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587861; x=1798192661;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=od/4TNxcQuFmXUtH61L39MAHq0k8LtET1YiUmSnBzN8=;
        b=BtaIPQkEmwv7ObpgmOxXHGvkyL85aLhPeFx7vyH6DFYlvtT1m5Qy723XFGgNEQhJ6w
         GydYXld0ts/IYixJSkwXsnbnYpsgEx4tbESo1Yf49OGS85GnUY1QposHFoJy/pETqzV7
         9Pbyp0cS7tVDGh/bpX3GqVZ1hBa6GDBTe7abHR3S46nW/JTB+/jHwNdXMVBBu2QOd0Dp
         PzWrDT4ykaBQpFi10nzbyaNC3qCxOGGRIATaRYwASbbv8cVcWj2N7oV9zp1HIH+lJmTJ
         zlCvcXxgSC0ZqC4wFyBr0R+BU1QQMBdWUbx37UjWXR6xZzY10dygOJn+x3gWR60+WCHL
         gWdA==
X-Forwarded-Encrypted: i=1; AL+hErFj69AmrErWlOYNtdnSfIfop50hUHazYgZqNAtIQPW/r3FNsZfts38boj5IXJsxQb6XzWIJzVo4Jd/gHuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDCZSk4XubhQIZuvy07yE66m8SGcl7exhGzRNLTINgHTK/G2k0
	ZrUl1ujgKDOCSdrlSUacH2JMxtzAtDExKEwym945UvzcWpOkfuzFfMk+aL/mSFaqhZgC
X-Gm-Gg: AZFdTZc/Lm5Vw99oxnBPnvKOV2YP6f3ruk9REJoAsylOteBtuwVooMgusWPflN7j5X/
	u+PyyhelGrQH7XNvbqCBLBJovoIHKw+JiWqezC17+MF3JfpKY4j0aCI1y8REfjt8vUnaCLgBO7R
	/81X0psV4VP6h0tv91PjLnGzou1C4O0jvSlQx5L36eZnGvVOLlyEdSnEAZLfC/XKjLLzrhkIEMn
	/dOYV1oP94Mh/oSDhjOHHCPy3UZKJ/Q0IyIR2TF4b+wdNao2AYDPcbiNRbwocRePFMcqaBM5QA8
	N3zdw8oEnHMVpGW418/z5vDxgI1MSrwJojDJAkmjgStJ8Gh/ZcT/kuv3mteVYKE7z/40Wr3iDjx
	btfx8zHiV1ICSf74JNLeiV/tPxKUe/OOfCGi8BqY1Tt8/cRoCqC/gWxtUJrS6eImJfOd812q+35
	59OcOwlXZ9IBygqqqN5Qiux2Jt4+cP5dk0LW0Urht5II91qvTfwVT4jGCJ13Znn4db9LQ91AvtS
	GSpmVHSJJD0MPtqZ9jnaWSjC8P3A9Xxwm+VLyvAD4LQTaxhZD5PL8+ho3cVPzSblrFTktDEMnkM
	p7cAdwXwchxgZs3KsIRRSxgEITXJui0WV0PD5bvGIRm7D7s3F+x8VKqNZrbBvDYwFduilq0Fll2
	7VDzG5QAr
X-Received: by 2002:a05:600c:1d07:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd9e0dc30emr85246655e9.28.1797587860552;
        Fri, 18 Dec 2026 01:57:40 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm21599203f8f.44.2026.12.18.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:40 -0800 (PST)
Message-ID: <2eaeb2a0716b3b6ccfc6147501503c8105b3c6b2.camel@amutable.com>
Subject: Re: [PATCH] accel/ivpu: store the user id as a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Karol Wachowski
	 <karol.wachowski@linux.intel.com>, Andrzej Kacprowski
	 <andrzej.kacprowski@linux.intel.com>, Dawid Osuchowski
	 <dawid.osuchowski@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 10:57:38 +0100
In-Reply-To: <20261215-b4-ivpu-kuid-v1-1-5171ee0e741b@bacik.io>
References: <20261215-b4-ivpu-kuid-v1-1-5171ee0e741b@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> ivpu_user_limits_get() stores the raw value of a kuid_t in a uid_t,
> and
> takes 0 for root.=C2=A0 If somebody makes kuid_t bigger, that cuts it off=
,
> and
> other users could get the limits of root.
>=20
> Use kuid_t and its helpers instead.=C2=A0 No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0drivers/accel/ivpu/ivpu_drv.c | 16 ++++++++--------
> =C2=A0drivers/accel/ivpu/ivpu_drv.h |=C2=A0 2 +-
> =C2=A0drivers/accel/ivpu/ivpu_job.c |=C2=A0 2 +-
> =C2=A03 files changed, 10 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/accel/ivpu/ivpu_drv.c
> b/drivers/accel/ivpu/ivpu_drv.c
> index 247ed6b2ff62a..f1bab656841a0 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c
> @@ -109,7 +109,7 @@ static int ivpu_ip_gen_init(struct ivpu_device
> *vdev)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> -static struct ivpu_user_limits *ivpu_user_limits_alloc(struct
> ivpu_device *vdev, uid_t uid)
> +static struct ivpu_user_limits *ivpu_user_limits_alloc(struct
> ivpu_device *vdev, kuid_t uid)
> =C2=A0{
> =C2=A0	struct ivpu_user_limits *limits;
> =C2=A0
> @@ -123,7 +123,7 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0	limits->uid =3D uid;
> =C2=A0
> =C2=A0	/* Allow root user to allocate all contexts */
> -	if (uid =3D=3D 0) {
> +	if (uid_eq(uid, GLOBAL_ROOT_UID)) {
> =C2=A0		limits->max_ctx_count =3D
> ivpu_get_context_count(vdev);
> =C2=A0		limits->max_db_count =3D
> ivpu_get_doorbell_count(vdev);
> =C2=A0	} else {
> @@ -131,7 +131,7 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0		limits->max_db_count =3D ivpu_get_doorbell_count(vdev)
> / 2;
> =C2=A0	}
> =C2=A0
> -	hash_add(vdev->user_limits, &limits->hash_node, uid);
> +	hash_add(vdev->user_limits, &limits->hash_node,
> __kuid_val(uid));
> =C2=A0
> =C2=A0	return limits;
> =C2=A0}
> @@ -139,15 +139,15 @@ static struct ivpu_user_limits
> *ivpu_user_limits_alloc(struct ivpu_device *vdev,
> =C2=A0static struct ivpu_user_limits *ivpu_user_limits_get(struct
> ivpu_device *vdev)
> =C2=A0{
> =C2=A0	struct ivpu_user_limits *limits;
> -	uid_t uid =3D current_uid().val;
> +	kuid_t uid =3D current_uid();
> =C2=A0
> =C2=A0	guard(mutex)(&vdev->user_limits_lock);
> =C2=A0
> -	hash_for_each_possible(vdev->user_limits, limits, hash_node,
> uid) {
> -		if (limits->uid =3D=3D uid) {
> +	hash_for_each_possible(vdev->user_limits, limits, hash_node,
> __kuid_val(uid)) {
> +		if (uid_eq(limits->uid, uid)) {
> =C2=A0			if (kref_read(&limits->ref) >=3D limits-
> >max_ctx_count) {
> -				ivpu_dbg(vdev, IOCTL, "User %u
> exceeded max ctx count %u\n", uid,
> -					 limits->max_ctx_count);
> +				ivpu_dbg(vdev, IOCTL, "User %u
> exceeded max ctx count %u\n",
> +					 from_kuid(&init_user_ns,
> uid), limits->max_ctx_count);
> =C2=A0				return ERR_PTR(-EMFILE);
> =C2=A0			}
> =C2=A0
> diff --git a/drivers/accel/ivpu/ivpu_drv.h
> b/drivers/accel/ivpu/ivpu_drv.h
> index a713f3645bfd1..d3b7f5ee6d51b 100644
> --- a/drivers/accel/ivpu/ivpu_drv.h
> +++ b/drivers/accel/ivpu/ivpu_drv.h
> @@ -131,7 +131,7 @@ struct ivpu_user_limits {
> =C2=A0	struct kref ref;
> =C2=A0	u32 max_ctx_count;
> =C2=A0	u32 max_db_count;
> -	u32 uid;
> +	kuid_t uid;
> =C2=A0	atomic_t db_count;
> =C2=A0};
> =C2=A0
> diff --git a/drivers/accel/ivpu/ivpu_job.c
> b/drivers/accel/ivpu/ivpu_job.c
> index 3d1ba1aa7eeae..033ad13124571 100644
> --- a/drivers/accel/ivpu/ivpu_job.c
> +++ b/drivers/accel/ivpu/ivpu_job.c
> @@ -219,7 +219,7 @@ static int ivpu_register_db(struct ivpu_file_priv
> *file_priv, struct ivpu_cmdq *
> =C2=A0
> =C2=A0	if (atomic_inc_return(&limits->db_count) > limits-
> >max_db_count) {
> =C2=A0		ivpu_dbg(vdev, IOCTL, "Maximum number of %u
> doorbells for uid %u reached\n",
> -			 limits->max_db_count, limits->uid);
> +			 limits->max_db_count,
> from_kuid(&init_user_ns, limits->uid));
> =C2=A0		ret =3D -EBUSY;
> =C2=A0		goto err_dec_db_count;
> =C2=A0	}
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ivpu-kuid-e67f2cf6b1d7
