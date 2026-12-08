Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721455;
	b=K8kx2eiprIdzBfmvM91Fs2CJOYyJ+m67o2RFUqZYWnRzA/awhVIX57sJjTfWlyrZXqj/
	 36d9yo2ndgCMCwmwnBDgROKdCugLQWb3DacJCS/d+MZcI0XIzFHmwxsWufvpKRDmgZUhM
	 vQ5z/9UNQC3KZouvxVloVyDxLV3rV6oPJ9MA18SNCtQFwbKTosnplbFPi45T74N9VPLS6
	 9WYXzhs9wOD7gmOszA+NqfsJUzkj3j4xJMDPuufNVGeG5CZC410UVpH8/GHgvw22CzqWs
	 CFgqJrA19C7Eus3xdHAeoeq8JOubNI/ll88iyuS1RMj1rv9awbwRJK6uEZQ1SB5xyJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
	b=mM8y87cwVzubSSy4yEek1y9PwbuQyA8dkPPhucDnmIb2LGukJK/uS12fANgBbBhg8deP
	 7SQUkAdqZFo3gnOaxnyC265si78dZjANWWVNjpotRt/dg/jV5HiOoLlN7WM0vOwUgL1Db
	 lsHdehq1HqbmXZBZq7nGsAc0bL9QLjaCUAFNBms53XUBhaNwRHZSsKB02ZGhRNylLyI0k
	 9scb1qe/RT4H3/7hLvRUAniXzhDlbdd21VsYIbwXwIocP7bUn9/rEcOuBj0dqxyR69rJx
	 pkZdyBpa5HEAlBNI+73ZmH3c3nkjtMkbuGxZLu/Synwq3sqQLm1V9khRwyVfLUHI+fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4587C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4587C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92106d5371dso8039966d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796721454; cv=none;
        d=google.com; s=arc-20260327;
        b=sohE47nDneEhC7tRNLoBgR4JzY5d1xR3WDzG0JctVkolw29Pi//29zismzsLJVhB59
         XPgmtNSt/m8366uIop0CXLeFUcdpwPp2i06nlCqHXFMwEoP8i6N3IhP+tNIX+TtV6R+b
         KXxqIq0D+NFhWyzb+m9NoVSVJ8vF8LeKEo0vvzp6IkftAxYmgPf/wEXgaVYurCywFdHA
         HgrHv7dN7HBwknHwYIfZoOoOdf0GTlWVU/+cE4QdsQs7IKKTcDJT0SOmXdxa+Fvfdmp9
         QA0hzFs6l3AZ6JKvkrHl+e6b1qz6v+CVsr5UT7JR7+oWGYRIfos2bxdhQlLVlvfHQ9Y4
         F+8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        fh=87P8UJ/5OIETAWdxRvL6DhA1Z3UmiP3srNdniFfpegE=;
        b=QKKLZZsncvDJtO0UiAIeIAGAVre4ZRTBDrXQkJocu5ks00Y3V3Ez52XCXAn0UrvNd2
         Vpwqge3F18qpTACscriHOZJxJcwWW6/XvUcAls0qxWdc5R08RBm3gY63I/+eNuc4rS0/
         y8TKjhl7UvglUKUlibvfFO2FmU0jE2z2KHJ3zd49+3VHCppVTwp8Jw4OTVVqtCtbhsTE
         qASKR97NKiGk9Idcq/bRXuGPHuJw9a9rgPV4e57EBljRqvjmUueFkM8hLidaN2bGNnpL
         Dhj0HlUCfRFW3WUvrWSIuTQASlo+cUMX9Ib4PgmlZBT0ixiVcdqDJvI/XqTXjXQiq7WT
         L9hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721454; x=1797326254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=w4OEe+R414kwxtBIj2YjpFfVPjACwbkINGZEANaBTBlewMFqVgFi7f6080DOilsEgu
         +jYR4mtjNiUpW/c3qzaqFQo7hEZMi3rM4bw+jnzstMg70VGZshn8kRh89caWGXkdaEDv
         Ugf71k3UwlQxZw4GrLqhEfoyUDKTbtdyRtKzXTUWFqRy1hgVl5aQkEu27ItkVOZuknI1
         pjITFkoQdKU1whPSvgmwqssANAxLqQeiDTUXiaV8YLw4c5QLc1F/izUs6WsItyQVoFWB
         KnktVTfTdwYkbPJ4vsimvpL9HcbSopfGGhIr46TsJCqV3yYhVaU3syenPbh36D0fuJ3L
         3sXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721454; x=1797326254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=erV7AuBRXiEnTcSx/UL0/K9BuRNkaPcOSE5dwymi1NoPQkqJlTM5qBPt7aZ3BTezIg
         dKrqkOUgW8fVrItqdPYTKAGShEKdYD2roMVSR1awphKG3FEoNMP1k6+U3oh7CHzNN/pc
         tO9D6kNQDwf1lEl6mEsFkIqqBHxAB74lyWfA1s3/SOeJ+KU9OKF9Xwm1B1nti4uaj+7U
         XUi+4OaG9qcy3baNrBeRdoCyLQHE/LVaVnWOWK1eGYcF878yuYkXuWHa0qvYAt89/+7r
         XHlr1ZZmG60sct1Kn2RSGRM1FSrJqS+diWGbDiNaZXT/RodH7y859rCwYYhVXD8SFFju
         enfA==
X-Forwarded-Encrypted: i=1; AL+hErEKWKyQQpUMSGHQ2eCS9t8tk12jydTN/MMj6yHPcJmyMqRgrx/e04KeA9IVUvTf+YqeYjY0OXmJ51a6AZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQKc6L4k1QIuLi6q14btdSPgP68W9embbvCSM9aovA1bwVpb3V
	nANTzR7ZaNfjqCn1molR4S6k10Xj2qhHjHvMRMfnYJKFH5oJnJucVds9bBhk5YA+X55N+y8X+SF
	i02mcMWXSrDiDe4J71PWtbbsPSkEo6WrbDqni
X-Gm-Gg: AZFdTZcUVs/gI3uSyDOwPs7MJjZL79fsK+nQ3Glj8MJQvB8p2ZGWE+n0txh+BND4I+j
	m/Fwq60GZLFUYrQ8OpIBtJcJ7oKW9iO/9I21QbvQESxDu5WmkvwW0wZXfnGLnfUbwdz1K6f/XUc
	N4PpSlHUJ+iikazp8s9BSbEUI93PnjfPmr6/xmHiavkn36C5pNhi6K13ef+rxWaBg0Bn96OO144
	r7yZfz6fNaIUwwCEGHwlbiVbzItTjUD7Elzh/2X0tyztMajvwa4dx9QbBFBy9WmEAji3Fu3x+jN
	3YTowfo1A1Q/WeVgCBMVaDa8J8qy78fB5erYV9oOHVjIwlyRppQQFS0HAzU1ZD7hULB8Ln9ITLq
	CcGem8c86Ky5GmKxV1K/rcptKF0M4HEgMlioe
X-Received: by 2002:a05:6214:4b0f:b0:923:b3b7:4b76 with SMTP id
 6a1803df08f44-923b48824aamr28991586d6.7.1796721454096; Tue, 08 Dec 2026
 01:17:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179664250136.7144.6299811304789215638@gmail.com> <axbYEr-KBWZPRSr8@SMW015318>
In-Reply-To: <axbYEr-KBWZPRSr8@SMW015318>
From: Wang Haoran <haoranwangsec@gmail.com>
Date: Tue, 8 Dec 2026 17:17:23 +0800
X-Gm-Features: Aa3M54qhTpDdtoZZQCVclkxQq32DtkJoRapby4ZejhLQR5RN3F0KUi0CQFJjWnY
Message-ID: <CANZ3JQSgvnAHjjn46Do_nJ-ssRakY5OHGStiO1Z_TeQFStE9JA@mail.gmail.com>
Subject: Re: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests
 in prep_slave_sg
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Keguang Zhang <keguang.zhang@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, that's cleaner. I'll move the fix to dmaengine.h for v4.

By the way, apologies for the noise: I sent two different mails labelled v3=
 by
mistake. Please ignore the one that still carries the issue_pending()
guard. The correct v3 is the single-patch version (only the driver-side
"if (!sg_len) return NULL" in ls1x_dma_prep_slave_sg()).

v4 will drop the driver change and instead reject sg_len =3D=3D 0 in
dmaengine_prep_config_sg(), the common funnel for dmaengine_prep_slave_sg()
and dmaengine_prep_config_sg_safe().

One related things that I=E2=80=99m not sure whether it also needs to be mo=
dified.

- dmaengine_prep_rio_sg() calls device_prep_slave_sg() directly and so
  bypasses dmaengine_prep_config_sg(). It's a niche RapidIO path. I can
  add the same check there too if you'd like it airtight, otherwise I'll
  leave it alone.

v4 follows shortly.

Frank Li <Frank.li@oss.nxp.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=97=A5=
=E5=91=A8=E4=BA=8C 00:00=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, Dec 07, 2026 at 07:21:41PM +0800, Wang Haoran wrote:
> > dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
> > unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
> > ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
> > never executes) yet still returns success, producing a descriptor with
> > an empty lli_list that is queued as a valid transfer.
> >
> > Reject sg_len =3D=3D 0 requests early. A zero-length transfer is meanin=
gless
> > anyway.
> >
> > This issue was found by static analysis.
> >
> > Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA dri=
ver")
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> > Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> > ---
>
> Can you direct fix it at dmaengine.h to avoid fix it at every dmaengine
> drivers?
>
> Frank
>
> > v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail=
.com
> >
> > Changes in v2:
> > - Split the two independent fixes into separate patches, as Frank Li
> >   requested. No code change.
> >
> > Changes in v3:
> > - Drop patch 2/2, the issue_pending() guard. Sashiko's review noted tha=
t
> >   rejecting zero-length requests here already makes the empty lli_list
> >   unreachable, and that the guard's early return would wedge the channe=
l
> >   by skipping ls1x_dma_start() without completing the descriptor.
> >
> >  drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loo=
ngson/loongson1-apb-dma.c
> > index 10a1920ff6c2..d24331292d49 100644
> > --- a/drivers/dma/loongson/loongson1-apb-dma.c
> > +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> > @@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, stru=
ct scatterlist *sgl,
> >       dev_dbg(dmaengine_chan_dev(dchan), "sg_len=3D%u flags=3D0x%lx dir=
=3D%s\n",
> >               sg_len, flags, dmaengine_get_direction_text(dir));
> >
> > +     if (!sg_len)
> > +             return NULL;
> > +
> >       desc =3D ls1x_dma_alloc_desc();
> >       if (!desc)
> >               return NULL;
