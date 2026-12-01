Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091110;
	b=dHoUedzpLo5YtkC3+yK51ysGt0sNZe0YLqjVyAAEhwhUafUvUNrF3shCm258YJFgZ8nL
	 VFSP7CPq595gFRoWjnWZvAGTqMMBdlHDm0004hqvaU0HT7cEDfnB1hfFvlSuYSE4JOclJ
	 UGpsy/nMzWigw9u8sPaGto6AmTj3ZNVkD2+cOe0Ulr1x9UFQQo+oYKeRo3lTS4w7nYpIf
	 J3fvVRrH0UntSEqHT7xf/1ndiixOeJA77UVHJF/JTyD1yBdVndg+A2NsSqxVqFTtWzECI
	 rmwPmCaVclVn09a+IMFQgpBGVKFAYDGg7pXFnBZ9n4NCuli0svKoN5LMM84bC2ZOyvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
	b=PFdbrIVdfUKvcxg5bOUg6WnY6b1ypHXQYqnzf5OUgdCo40PB0Fkxk9egsMMjMl1z2gZL
	 CD2eRmo2K0LY+Cth6ZLnsiRzzeBmdIpxsDhSC4qnqHbVXBCnbCOCMDllqo3/nCJ3KMLgv
	 myuN6daZEcHuOaG3B0L6FeeHkk5zyiwL6cb5JT2JvLLBTl6lKFXf7b5D8SLlLXeUXBBqG
	 pF0/SwLFurHmwroOsiK1LNejrnDHBnv/hoqoojjwqdf4/VkdDtCQFlMRWgXX1/qj8B6ZJ
	 RtnzXADjMjDhlzvDks4ocPKztVRd6DLBr4MqW2VdVgrsDJx6F3x0kLO1veonL7cubOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdFkI8xg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A6C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A6C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdFkI8xg
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so308039a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:11:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796091109; cv=none;
        d=google.com; s=arc-20260327;
        b=SHbM3kxIV3KYFyFb6Y3ob6PaXcOyEPW998N9BRBaqbKq9zKfOKxwt2Lb4WKNmEjBnY
         hZ1RV9gWUS99I6yFX84mXgiOOG0Kor7VAeWvSjRVxxtl5+zEJJ6D5jr1mgjeLKYT6sGA
         AUJNCEtA53FQoN+I2lQneAeHuwi3oScRGDBb+wje8YnrkHJs/1H9rO1zSB/Yh17R44Kb
         YmNuPCQAyKuXB80Z5Mu0FcQqEZ3TCZYTPIv7qiIj3Aj2f5/DgTfVtnDYN3L5AOOdgend
         62wC71QoWMpGKDiIaYkyEtzhNTPeS1bCYKebPYbkoX9indFzAVl+Hl/htsPRpkLtZucT
         CZmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        fh=Czj7Wdb1kzjL6zfMEWGi4IV/ADa7kmVg7eKZNXEBhkM=;
        b=rAz3TShZ0R6bANQZoCR3NvqPxTxHt5+kwHpNKeSmSok4WhRHK8pXTDcH1taBeooLI6
         3MUPJAIDjcOq+8o49Fk7U/NfTzJ4l90NlFhHSC7RrFARZrC3kro49gn0CRnFiVtAll1k
         q3TWrSQV2756IsAuX+Si5Tar+MYRLmf3Kaw8Ohnvd6txZVZfAmBPGZ3vx44YuE43mL5w
         G6C38bAQdGP+pojUSIxpRwK31sIpySIa7iSPl+7uUmiDLShp/JtRzqRcUFXhZuB4LGdV
         Q8WKanqRbQVS4KpzqPi48zC6QGZRHOBUjp7pk+K/n+pVwxjnl/4XlL/jX6BPSvIOrauH
         rZng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091109; x=1796695909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=gdFkI8xgMI0UORa2fbznX22qs/DgZQs7fXbCq+9KoC3DrqJss0Z5SMRMfHmnGJ8az3
         dNBBUz01wo67LiSTzXyoHYWusxJBraafNiR2Bam0RUPUuLx5Bd9yhzyqny9f7LL/74h3
         JRO8onD+hdNdb5QTAeD9+Mt4/ysLcoc6oQ7AMVtYAH9nAaF3Oc1dVd/EEDUbkjIxoaFF
         fACX0Iv/u/qJun2uVY+eklCvcdxhhQF8qsAEgVTFku5jiehTh3hB/9Xjm9bvCw7r06Qs
         O73dp7G7c28BHA92E+uhczI9MBxp+TbenNHZiC6JV8AXnU3jX/+4XYr/1cEBiHMWpgcB
         xzKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091109; x=1796695909;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=c2gGAgn0wJn7K5fp1FMEfsw5uMbnho3SJD9UOZK7u46NhfiBB7A+pnfjNXatZGB2wE
         4gWDQa5uqp+ncsq1OkCFUuLZmyWpKnGzO8pgn78Gnpn/Urj/7t2/a/jOIPeAN75vgBz4
         kpWOUO4UJqr7iE/fkvvbUUUlDB1wETEqh9dbJX3R3F8PA57cjPX3F7Iihzgc4gctSp/D
         rdi+R7vELPiJRKmjkCyxsZCVSCj+8wX0xGoWtRgy447na5vSXj1FYdWlMufMZ4KtOdZz
         7kSWC3hZVg5GizNIqJlY3BAd5Z3z35hUCo1FAi9fs1sMqGIxd7xLvIvRUkhWreHrkJ5W
         GITw==
X-Forwarded-Encrypted: i=1; AL+hErEP7emLHrw+d1HkNfiShILgw6cDuga9hUdfJo1sM28WnkBbeZy7D+sJS+SHQE8F12LF0dkOayH54Q+NmrY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kKShL5bAt/27yTU8rHcOmgHW19bDb1vXEySfX91hEZ7RzNPBW
	k7bSKKkHEUUU+2P4cfcncBnrlHd9AWFKTU7jLFu20eONl5XDs4K4uEjAYcSjvb1I3r2rmt72zVL
	YZ7Hx4aQknNdUXk3+q7BT7uPQ2xYe/vk=
X-Gm-Gg: AZFdTZeYZ/oi4g1VhN5i+qNZDr6jSqV5kf+hZ60+0/QA1cYTjdX53gtbw/n5da6YWZc
	9xwUwSOtwHcNBHokZwUUPV9Z40TSGsvCQwtTO+xe83lHtVjWOTA1xVEWzIp3FS+2ZIlXarD5Ebq
	HMTw4wilbIQrZVHPP2WaI+DWHKLI0ZdKSuz5JXhA5jMRsh503PYTUOUP/ZC31NNE7x12GG9KYuH
	8jNUIa+8ZLTsg8nCJSomM1PzZM/PLTaNctj+Enb2Yr8o5p7ozthnTO/z6xseKv7Gd8I5doXRsf8
	MTJcYBEopvH3WHJH3dacK6WfF0TiXMhS6nS9mkYuWSCIELMMOqkr61iLbhD9VjlZtuXVqsx3Fy5
	wlDHm3zpFTaE2ng+4XcN0dnPuCAuOxi+ChVTCUxQemrXO8mds24I11KUhLw==
X-Received: by 2002:a17:90b:3e48:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b40a611fbfmr27037191a91.40.1796091109008; Mon, 30 Nov 2026
 18:11:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
In-Reply-To: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Tue, 1 Dec 2026 10:11:30 +0800
X-Gm-Features: Aa3M54rqA5DKpEoDHm-t78vXiO-Vt5FwBaykW_KVXZMUZom4aZUfB40jLX978fk
Message-ID: <CAA+D8AMAuBQjbyLWxroEP39AEN0uiDyn63AoE+Njm6P5QNd2Ew@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:41=E2=80=AFAM Manuel Ebner <manuelebnerli@mailbox.=
org> wrote:
>
> Add 'struct' to kernel-doc, fixing:
>   $ ./scripts/kernel-doc --none sound/soc/fsl/fsl_aud2htx.h
>   Warning: sound/soc/fsl/fsl_aud2htx.h:58 cannot understand function prot=
otype: 'struct fsl_aud2htx'
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Whengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.h b/sound/soc/fsl/fsl_aud2htx.h
> index cf292e3ccc..51e48ae603 100644
> --- a/sound/soc/fsl/fsl_aud2htx.h
> +++ b/sound/soc/fsl/fsl_aud2htx.h
> @@ -48,7 +48,7 @@
>  #define AUD2HTX_MAXBURST         0x10
>
>  /**
> - * fsl_aud2htx: AUD2HTX private data
> + * struct fsl_aud2htx: AUD2HTX private data
>   *
>   * @pdev: platform device pointer
>   * @regmap: regmap handler
> --
> 2.56.0
>
