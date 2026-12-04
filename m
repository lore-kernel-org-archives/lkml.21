Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421738;
	b=UnB3Oj6nIuJ/U5O8CVyWoN63pwvVNHCSCUgSP9H7FJFGxe+Ke/g/a09885mA3JaMZzit
	 shE1Qg0rHHF2NTicF7UHxMEZ7zJ5qcFM26Ry7FcVVFzloYUuf8M+ov2y36R4pwn0Jmrx/
	 7+aY9EPbkknCfm+j81TkgqC3T5zlhOSnz0oIicQcBEDe0A8WBk8Utxe5yR4LjLBRpawj6
	 fF/zIP2j6tXQxOMPT6f/CjlxH4/m7GzcdEFQRyIfyqRadCYxMDBgJRk50mtc5Zf99tusT
	 zK84rs0yV0H//qOlsRM71dO+rWf5zC5XGxHWaiyXWvvqxGwtw2J/zEeEi8P3/j1B4QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
	b=WoC8DChsGHJwcBUbFtprDym1VJPTioMmv/nVllBZmrZ3b6jGtZwg5ZwuEWUjFk0JnKR4
	 1ekfvXK7voXJHe1PwWp+C28+JicHlyyBK5zX6lHYMdT2d/4y8d2m5wRH3uPfpxDNw90QN
	 sCUlJS3LxOcbTP1q9J98fVJ7D22dK+bXTexJpwQU3lDSzOZAA+XpyMhS/YvMymXfrzkNK
	 C95vzOP6wCsDQbqRqvtUUvA8bGr11gjxBoHEKDLSVPKRBtj+FxOvHxFXyeVmONRCGaKnW
	 zmQEoTeqaSCofD3azx+BSrK6P3SIPPuAUTPA7aUcytbQHuxHC/Y7I8hFtinE5raq6Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B0606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso814292a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421736; cv=none;
        d=google.com; s=arc-20260327;
        b=priQ1c9Ga0e9XYUlRuBF7iRHDUymqgA2dapnqNq5HonQOzjCEJ07XzVWnjV16AYk8R
         XaWKDKZqT4m5AacXIIqredx4DiKwwbfv6YNmlcJWYaoN/4ByIhOyGJ/IHgb9qL/dfrTS
         gPi1R9YnGrL/ckNGBnwYAubrxML7btNa5s3FJHNpxIObQ6gAQxSQCKQf23jhDWwGLnTS
         3aGuWUx7Z6zh778S25lGYMha+8q3QSc9Zdv3aKNyfkFkHrze8ku87PiKAy+dtl7dftNe
         eMxnRDA2jvu8DijXNvEmsAIw+aMupBFlO4j4g2KtQ27cHkCK8Qwp1mL/CJZi1oeHxcdz
         IKew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        fh=mjY0WOBWFJ2Vqk29UYvm8gSJcDXscLtJ7PGHD4GB9L0=;
        b=lqjFErNboDP2Wn3/HAdLwVp2UoRLUufCKmT/hYY8i3jGbiqstd8I8xvDnfRFQTDwY0
         TeMgLvQf/s0/5yyNjIAYuFMBqgJfiBFoOTCDzHcVPS5lJByTUNrxLNOa82cBS/xxd1eU
         Gsq0Fqa7Br9vghTuOtg7QqKY78JPB2d3LZ0BwPxhb6dl9SA7LXlkoKczh6cl0zZUI8EQ
         qjqDCRUFhlBVxROERRMcvocIzsSvLWEpPBbrdOQDXjhSsJ9JoguofDcPkuADx5kucRhr
         jrmSjq2SEmgk5rysQwxDwmhqjwKgre78sLUoPOPAMYJEsPxjCc2XzTDiINFVkw65fXz3
         Qs7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796421736; x=1797026536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=CEPkfQn2I2loK03IaKjjEQNUp08zRBMjwEHaDxoyJP2TVulQ89nmdwJtzHTQCLjBmy
         2v/t36j35W7eP9H4grGZEgzEsC2CL7pT8FUvDMe+rL9VfpE8CepVsCQwDHPww6RecqZj
         swiGtV7JJOy0SB/hDxi2dazxZ2opQypRvra1/aJQCPzXJrANPm0lGvLBBQrKi6c9MKqK
         SfMkLvWfcTO08sdl7XYVdOxbCfLhz+k6cTIz3Df3etHJwkWy02j45rQ0586b1FIQTgHh
         3MKyDpI0GO8SZUyFLu37vcl7YBPVcjlT0cMnjR+H5L414GFWtV4QBu6dPcCrxB+TM1Vh
         I2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421736; x=1797026536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=RxrD978u7NhU0mMWRd1wEgeQYVFuQdduEN4SR2bMX7kzGWcYhrIFT+sNYkBbCFDbcW
         CBLzu2lAs2+PvK1KFUwPvitNCr2bOSIbnL8aievg7jiYcp3B+JDgRI+0fRyEBhoP0yWZ
         RDx9PRgzLRPSer0GiYtZqkyAgClem61zrEaR//DowRQZCYXv334FTKMGJT4S5RMKOaig
         wP1U95Ze3zdHw+5U370On+tnf8DggD6M32cRLy02O6ZXGY69w9TkanxVeoDq75mwUEEh
         zOr7g+KFUqpunx+BX3BByRtlyToHdeDr8kL+xKWw1Jsn2/Vn+hPju5P3pIYvEND5toBq
         G4aw==
X-Forwarded-Encrypted: i=1; AL+hErFzizXWwbucrQeCJljHhnntYm6c/SEhfiecZ9O0bZ9ykKQp5WnwQkqnYI94/Fu9zN3X7doRjIDr7BO2gEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA6f/7gRQMR1AeSEttfq7Wn91IRWpjZgCELs12k2eMSlXH8k8R
	Tb9s6L5Edgfxy3J1fGrWe7FntQq8PRG6WQMpyrGtk43i4bzk1FKHgdYoHtMBfIUcUJhnzIXC6eG
	jkfQvNf+E+joWSrWRTkKxEMCrP/BgS8PHznL79Rn0
X-Gm-Gg: AZFdTZefPoRIrrOZkPGxEb3TDkSDfpRMJ6ankcqd7WrZJB3LQXJP4paGl+1o8MpcjDq
	15CLWKr4aSQSZBPEJrb4yKxWJz0tPQTwfq8l8s9C8Y768l5pz6Q+XzYGtmp7KurxFYMhMoB3FeK
	q9lESgdyZiGC9kNO4H3VYRDOtxJu+Kod6YOfE221f48k9GJSC13IexF81Nf2uT/AX4PBuHhivTn
	rg0sdJL5KNKC9cDQL/361lDH6a9W1iDaU7l/nmad8lTdwFhoyrGANRKa0bR1T30iIR9mXmxbRkC
	mXCwDqzzBs64pB/a90RtxzhbN22tVxwhxn3w/pALlFr4BXsV1EU6LhNeZqK9QVWFiC2bT0wVbd8
	h2/dIuFLwA2wRKG9Myh+HufNaunatoGYNfTJopmrN+ZZ+f7FBdrWS1JKkUIdn7w0SkV4C0vDxTW
	YXSr/fUPYZ4olAdQ==
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id
 98e67ed59e1d1-3b5e06628dcmr3150368a91.24.1796421736081; Fri, 04 Dec 2026
 14:02:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230215.673652-1-xmei5@asu.edu> <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
In-Reply-To: <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 4 Dec 2026 15:02:05 -0700
X-Gm-Features: Aa3M54rEK-ccX4V0ecTUdnoBqYzxcF5JrQifRVrfYhDQTrIhzVqMwmbuTxWxj_U
Message-ID: <CAPpSM+QxxVeSp3jAb=uHZNdp-2-Ddb3Es=4n1=VZn_jAWfRhoA@mail.gmail.com>
Subject: Re: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, Moritz Fischer <mdf@kernel.org>, 
	linux-fpga@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yang Zi <2959243019@qq.com>, co+9f3b5ea84e1e6799@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:48=E2=80=AFPM Xu Yilun <yilun.xu@linux.intel.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 04:02:15PM -0700, Xiang Mei wrote:
> > From: Yang Zi <2959243019@qq.com>
> >
> > The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
> > sub_features list head is not initialized there; INIT_LIST_HEAD() is on=
ly
> > called later inside parse_feature_fiu().  If parsing ends without ever
> > reaching parse_feature_fiu() (for example, when every feature header in
> > the list is an unsupported type), binfo->sub_features is still all-zero
>
> Have you hit the issue on any real device, or do you know which device
> has the all-unsupported feature header?
>
Thanks for your review!

I don't have DFL hardware, so no real device. I reproduced it in QEMU
with a stock -device ivshmem-plain bound to dfl-pci via
/sys/bus/pci/drivers/dfl-pci/new_id.

The all-unsupported header was a bad example - it's not the case I hit.
The real issue is that build_info_free() runs on both exits of
dfl_fpga_feature_devs_enumerate(), but the only INIT_LIST_HEAD() for
binfo->sub_features is inside parse_feature_fiu(). Any return from
parse_feature_list() before that point leaves build_info_free() walking
a {NULL, NULL} head.

What I hit is just a DFL region too small to contain a feature:
parse_feature_list() returns -EINVAL, then build_info_free() at
dfl.c:1608 dereferences NULL.

  RIP: 0010:build_info_free (drivers/fpga/dfl.c:950)
  RBX: 0000000000000000   <- binfo->sub_features.next
   dfl_fpga_feature_devs_enumerate (drivers/fpga/dfl.c:1608)
   cci_pci_probe (drivers/fpga/dfl-pci.c:337)
   new_id_store / vfs_write / do_syscall_64

I left Yang Zi's wording as he wrote it. I'll send a v3 with the
confirmed case instead if you prefer.

Xiang

> > instead of a valid empty list head.
> >
> > build_info_free() then runs list_for_each_entry_safe() over that list,
> > which reads head->next =3D=3D NULL and dereferences a NULL pointer.
> >
> > KASAN report:
> >
> >     BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:95=
0 [inline]
> >     BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59b=
a/0x60d0 drivers/fpga/dfl.c:1611
> >     Read of size 8 at addr 0000000000000000 by task syz.0.2/1096
> >
> > Initialize binfo->sub_features right after allocating binfo so that
> > build_info_free() and the other sub_features consumers always see a val=
id
> > list head.
> >
> > Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature de=
vice data")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yang Zi <2959243019@qq.com>
> > Reported-by: co+9f3b5ea84e1e6799@bugs.sh
> > Tested-by: Xiang Mei <xmei5@asu.edu>
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> > v2 (resent by Xiang Mei on Yang Zi's behalf):
> >  - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
> >  - Add Fixes: and Cc: stable.
> >  I hit the same bug independently and reproduced it in QEMU (ivshmem-pl=
ain
> >  bound to dfl-pci via new_id); this patch fixes it.
> > v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A6=
20D08@qq.com/
> >
> >  drivers/fpga/dfl.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
> > index 6f5fa7b2fc54..700540ffd31e 100644
> > --- a/drivers/fpga/dfl.c
> > +++ b/drivers/fpga/dfl.c
> > @@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_e=
num_info *info)
> >               goto unregister_region_exit;
> >       }
> >
> > +     INIT_LIST_HEAD(&binfo->sub_features);
> > +
> >       binfo->type =3D DFL_ID_MAX;
> >       binfo->dev =3D info->dev;
> >       binfo->cdev =3D cdev;
> > --
> > 2.43.0
> >
> >
