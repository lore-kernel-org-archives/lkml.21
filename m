Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797812267;
	b=kgVLnhNuY4MuhBXNPlUt+y2OTvMR7WVsxo37mcyiIxqXEijDU7akaBTQX3E2EAJmsxnQ
	 jnfJM/9/JKBmxCAtG0pJHLd6PLz7djBYOjwpuGIDWGcbKp1PtuKcALqBSFrGh2YWVsdi3
	 9Qls1/pZreOEFtE+03fwC5oJU185WCDBi9n3r6lFwvKWI8GY8iheD9XKBveCuUYahchKK
	 Kw9uNr3GpvKsN1QtdfjZUpallbiXClozi/1VFkT84eV7K2vPuOcAop4ygDrXqcG5dR7m5
	 F5oZ0KLjpuDHBJOaJ/jA2p6AteEU6BL001lbExmYkgfR4aMStNz0glIQubaqo8y1pmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
	b=oaYnLfRmXpipRZvMzykWaCZh0NeaZRAW1vr4b43mfYbot/1gPck8wXGDuX9gxwQb5kdS
	 yZycsNZ4t6UnWDbCc3k8NTJUqBIv8JUuYi/Y9TpbR/2dygSfKxF+doaGYFNDRnW1xylfz
	 PiVnQOCF5qPlB/kM4Ebw0wjvRBCwJsTOBDlg8T4jJp1rx1ip8YdcFLRWQthhM+v4DiwRu
	 EcxASrpB9S9uaj/2y8v+sXias7rBXItHTMqcgnIiUZ1dyxgnKBXYn+RIqX6bqV8agDfrc
	 oXabG/pm2TnNukhgNiO9BZh1LsFKjoIk1wjfbW17DOX3PKwszbkcrLSDb5KbyY6jQRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B24A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B24A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560211b9935so37301031cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797812266; cv=none;
        d=google.com; s=arc-20260327;
        b=ZkFIcqYpikNxzDZmDU1EfgJkfjb+3EFhMWDhhSdlWebE5Kk8kThie8G2WFfWq8Nzyu
         Kzedj+NNnVxnz49at13Tln/owbAWGtZCYgf6LtyQJz3ZBjr1FxusPxuVNGDs5Q1NZbkn
         03CpOFVMJBuXggI8o4qwKFs31VTcYKV/PQXzVn0F2if0y3/9TyTD4Hjfudkej01zDIlD
         OkIOUnPBCZl3SMrb8brv/AT/dGLhfhh4t9ZX8INjpdvj7H6HpoX4kZ2QOXJRtkLaKk4b
         uj7jok0j1cTtySxTzwver+cMTqLpRwcg903SjspCHWAVfW5ha4XGnaVDgIU6pz4eW4Dc
         LwMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        fh=40zPBg8W05SeqgCFevwlN832M7Uy9mAIcrINsyJJyXE=;
        b=KOe4QBQD3RSp9XDAmbStGmB1HWFTSJi5mYBGbOtGjYkh6Np5Q6azBZFiPRFI2KaoOV
         Qqa/9yBH4DB1+0Y2XBV3BSZhnF1RCoc2d1ocJFGUtmS6lJVfDp7sjJ2KaV/XZcNM+GO0
         zS4f5ary0gp8XT3Dpz1O7oec5RAABJfDzZx9hphx8F8CoJ9bzRibkZiAzempphE75ZG6
         6XQwqw9QHDhg67VOcqy0oTwNigEtODJ4cCk4o54ScIZ4DN8AbcO8utEzqyrCccMBaWJq
         rKMokDi2KPaR4EHaC+1bJ2fm55tGMsYQ24hD28RvazxD//O6/kAWMdocvcl0EZcdR5J6
         yUzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812266; x=1798417066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=UpNZhjtTsSsBLXqnUUamK6XITn+WpwCwqPdGhCLoObTGBztrl2WTNBmOA436I1Hpop
         zXUU8ft+z47RroJtS6E8qRc+oMevLhWsBdR1aTnZBIWl5Os/TbDOGMn3wJjR5f1oppyQ
         XINzszZhQWIQ6JDaSu1Ow4F9ZK/zgYAiT0S+mgCnDlqkZ9OnYtjnCb5Jj8eFDQVwJKw8
         GYGjBfYCIKA0BmSMfSr9SQpBX7bTREWS3Fpo3k4Yoa93IpFNCzVBLumwPJPWuSI0SKjV
         nndDjgHJj0SWs5uGmxqFY9T8meYJXXcpxoinCkEVmnqqfPhSSWiH3Vn1HnTDNIpuDXPZ
         87oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812266; x=1798417066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=rS87cZcHMrt1OlnyGomDrm2AdIKbDm74Hh2wi0rhbgoKjYn6EqrWxr1/o4dq1StcTS
         fk9jXUOyL2MQe26rbKktrOGagmgh1jKAhf3cZ7Z3ZCm2Lh/ynuxTf9wPRkIiGH2wkMg8
         fY+WzbH9+8Rjm2R0jFe301b/ZrOVVCXEjrA7voNYsjSv3ThKC91nKHxZYLkDvdSrjc8M
         OuKw3yr4ikyJQ9tyLvZ9CwWUH/tos6H6PMOpDhyLW9ETgvdmo7kvjiP3DT4Lve/FqobX
         dhMjEHZyDewCCa+G6+wJDmodbSRg+YoYqFeJsq5cJci0Kc5n/83JK8yBzKmmbeudoI9B
         2fpw==
X-Forwarded-Encrypted: i=1; AL+hErEsBGaRFpk61jICmt1U1QbqfZXyH5NgLwTnv2Kdw4iyv9wNYd/gl+LUp4UKloqHQOCLyLUZ79I0k9l6kqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbtrNoMa0dMRVEg2A31/hBmbpCEaF0dhSK5eKVEyHvdrafjFVy
	3TMPiaWzyeWkfom/nzFXwwcn4AmOZMEjAHGgVXjItZazECTv5i8JZnSVq3PatrA9pKt484UB2Si
	h5rc4hff64NvlgJWT+XbMdvzSgNBF1sg=
X-Gm-Gg: AZFdTZezwneoZHQ5IZEWLB4qJi/P5UvqUlPZgVT4ezC+2/gVK23MYkVgM/k8UrAoV1E
	b8Y2Mx1oUAndZJVDWHQYjj9vc/U7vNaC8fYG9xfj6mFEFFlNK0SROk5k585CiQy1W6CxNccyfOr
	6LIIZGS0hvuo0ZOnXxkXGrsL1WC71w9r2gW3FBkgSNjdXNfaHp+kHT78EQ94Xswq5yS8yM1Cp+y
	9+pqFL70q9vhrTZtBRSghVLFpnVsmv0kkVE+ZFbkWgVsD14s2UG2aV2ZVWCGiQSA6jvMceFCHBo
	7Vls/UB+CzJ0+hlihPdRQMO6jPzjBuzY6f8e0m7R/1M5gnagyFynY7KY3QvjhMDm09XPhNGRb2u
	XHVuSRwsIwQLJv1mLYixSyPhauiouI36YQa7ygHJTvUczt5DRqmMZrqYP+saTYhGXn1MCxIzYp+
	r1enutnzMEWNOAg4GLO/O2dv5RDfFGKRRtHQLoUpy7j45zyDicLBrpKSyK
X-Received: by 2002:ac8:5a48:0:b0:560:360d:203 with SMTP id
 d75a77b69052e-5606a51150cmr99635461cf.13.1797812266087; Sun, 20 Dec 2026
 16:17:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213211121.1036527-1-austin.linux@gmail.com> <20261219123920.03e7d343@kernel.org>
In-Reply-To: <20261219123920.03e7d343@kernel.org>
From: Austin Schuh <austin.linux@gmail.com>
Date: Sun, 20 Dec 2026 16:17:35 -0800
X-Gm-Features: Aa3M54rfYGDWyX6VRjPsf4a-jEABu1MSJU_pN8JFP_gtQMdvUKkCDPFqjj0oQaw
Message-ID: <CABsbf=Gb7D+13jYRTP3y323t=QNJ-AW8Cb58-awVoU9CvjU3fw@mail.gmail.com>
Subject: Re: [PATCH net 0/9] sctp: fix abandoned messages, late fragments and
 partial delivery
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Long <lucien.xin@gmail.com>, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:39=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Sun, 13 Dec 2026 13:11:12 -0800 Austin Schuh wrote:
> > This series fixes six problems in the SCTP data path, found while worki=
ng
> > on our userspace SCTP message bridge application, which uses PR-SCTP,
> > and adds selftests that reproduce each of them on an unmodified kernel.
>
> I'm going to assume without looking that at least one of the sashiko
> complaints is valid here since this is a v1

A couple were, for sure.  It took some time to process the results.
Everything should be addressed in v2 which I just sent out.  (I had
done a couple of rounds of local sashiko first and again before
sending v2 out, so it was close)
