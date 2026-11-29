Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795982410;
	b=eMSZ+hmfIayg0k8tLoqYfnNLj7r933SeEbQzhquYpWRS8p6jC2ojM79PaK1BtHDNBQ6h
	 7nc89/YVIGlV6Ypm4bJSXlZZ0/2hpv5yivIn5+P9KT4bj4QNmHMl1XffrV4LDcW1lZEzF
	 mRSQq8OiICpHq49ymc5YQywim40gGJvQ4VnmdFxRUcAwORdHjYU4RWfniRtkCgPu4AGto
	 cAfP1aI7yGEyFTydXb/pwiBdKdkC7sOdOeQx4y6We1bmHhgGslFuXdK3Ktmj3oyslLOfK
	 +RaR1PfQ6eEYSVbVwx7oBNUVdpMwHD6e4XWe5ELrwceCHE4rqQ1A7ZMuM8lsAnys+nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
	b=s/kBFn814jBuUaymnMg8rhrwarEpXtMZN6fD88u0089nC0XmWuiGG/hdd0LMk92GyCob
	 xpBNYo7/j5nll9Kgn8EwpiCR6SgIMhOuearzV8YJi4jxmQB5HP5EztsvGZMovp3U06U1E
	 NKe3S2yETrnwLEwKNPAgxCdUu6MvUVfXeKEU4FG7zWIFHUORTQrRwM7STriELTk10XUHZ
	 09wMf4LpqPp+cVo454mabncADOg3Tnjc9Jh0LYvxrGsNIFlQ7d3gIHgyV4Fa7ctHuDk80
	 MhrmMCyDronV6826dTJ2hdZ4cnY9Rc9W4AdY/QmiJF0YF2Qj6+J7gVgqZi0Lqsgxh9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE2TN2dX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F9606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE2TN2dX
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so12286555a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982409; cv=none;
        d=google.com; s=arc-20260327;
        b=FOXDxjlPPe/ZayQWCttFTeGwbGbdKMTSgRB4GAc2vZ7D8+EFLnUCp8Y/ECMPgiVwWK
         yBzGMCtgl9Ctfo+3Bg0JLqu4AIfr36S31S0aA20yDvCPvRT6RSskVs4LR0edAfXS3/BY
         YFk6+ZAr0Il666cqwjNSe9VeWDQMAdh3STtPHuqd4Qp4RUdabGPlpFAV5xoyF6tZnNFP
         p3wUidu4Gr28JXbOMkdpw0VpLhp51DfPJl/8F9m+eh7yxBehzE01GAyCgC1Cgqh+ldsv
         zmZzJK4ciRY34EPu2hZAXBf+T0c01EsVHtulZ+Vjv8RxjQ0fiumMcY1CQ/EoWPej4YHy
         poZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        fh=TjIPk8qkShhLrM7c32KlH4lBGqwKkEvqvxwQ/fcIDo4=;
        b=ceQL9wY2Ttrb05US2WxtpBEse++MuwC8ooWYp+QFo7WM6i4Lpds1GhariEYtWi3yi9
         GWZVl3ZW8MlIRpPv7gPDIE1tvO8z4d+T8lMhK1DJ4xycAMtcjQ1Ksy9Enikde0nllpFD
         vcnhmzRCiok8P7fWcHEb6X3LR81no3BwT9oFadMBEw2nJXpAiMR4w4xlqb2kaE9YTfhm
         uJg91SPYioKxVYzkUMuJP8NdR6OTqeURrj3YUEsrx/1k6drE5gd481wy3tkrt43tjhTg
         VHqAL1q1NJwqx/8cU2AQeqvbg56gJ+jJpFW69aofvis/ekElx12ZpoRqcSer0v1EBgXV
         J8zA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982409; x=1796587209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        b=xE2TN2dX1wvY8j3mibRcE28xn+fN6XMwLV2UsGQo/3y3TV39qd637wT3sMADVI3ZIN
         Q9raruYAHWOpCRDLREtTCvsklC8AocbtlpQlQDaHb510tcd3+A6oHFnNSMn2AHa5VJmO
         Dl9ZlCY9ArmM3fCBPa39CIBdQXZjUgAS1Z6+29ZywAjKahya6yzNVBN64jOrkh4Autsn
         bEZa6ln1+TdVZtLYbNZCei3X/9CboOc0O7h4EEGHl5ebCVMQ7hab4/cYbx519v2FRd2H
         CEdIND81dIGTbz9mKG0uDclVn/l5yM1y1D0zZnjsfS0PF3HKCo9Wjmqp1972S9RH6awh
         XjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982409; x=1796587209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        b=DF3CH+xb2qNf05lSh1cKdkDA+Mw4oyXfOIUzJtxUgJmNT1fWp3g1PnB6EMemFRKGsU
         W/2IrzXeLmYJSSbEueoPa0DfQZHDnorAIwIMZ7sVFJOvyNGFuaRqec/Z3Xjcz2AE/5BF
         I86hwA2zTS1KiRWmmrzPqVQftJSp3mCAt58QzbfPG2Xd4fsxOhYzHTm4svzVEJmqNeir
         IUPjp7vZoJ0lI5nVbqrQmjjKsLlT45CFES+lJ/iXiJ2X9/HfHAhL+e+Pq4E5qFIyp/ei
         l5qp/yEw920HRnenw3W+j/GuvMrHmBqIpzh1tVTAxQ0P1RqYtVhdUQoHyzHOy6rZ7zKZ
         PZ/g==
X-Forwarded-Encrypted: i=1; AL+hErHLHOPht2PoQCJFOH6ad0bVjK9ioWNkXwzwndqbcEqkp72mJTLgepoh63JA2qm1bvwK0LvQuoOA6MHYuCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ySfSseImkqDMu5ju3vRAXOgLEgEcZAb1z5q9R3/gPTQSblDkt
	CyF8CW+7d3AsLyhLDuQRWbYnIwWc30q56jyrypZZagTccqwPUvWBk1kazPHZ6SOFTp6oBxE4r7B
	t6HxMm3E9kVoIKAZvjDP8zHS3JOCn3BA=
X-Gm-Gg: AZFdTZfonftPZE5LdyxMg4QRsjwZ1sX8OeI/F7Q0+f635CSS+SO67ZB9fyyz6PKlwfM
	oWUvYtGb3INXyYRs7ZY+jIJ3EPKJi7CaU7Yt+wTq7ZCRkTx5PmsoIUZdjagnDTvQ9Daf6Q6wfLb
	+ttiU3PfkPuQwIlyCZIuzygKEDGkpYJwC68IYVnSyqzLq1tT7smu3XUxo8o+eLhhz1qhr6LYKRh
	vIj5vPhTShcFqTSrCcCXvPrG9mbhiZXk/wRK3gWf1IOaZ3OhUWiNFqbrlN5WCcGxuoPZWkhX4kO
	FTCqMqjixGqzUPpP94Z08S2JhpbmFEpot4IhBh+4PWf6SJJX1pRynKfcPuWvnvqGz3qButtb4c2
	53aI8nrvrVMJCo6tUYuhBQqVd23605YGe5+PChSzMjFhss2l1Rn5huk2Pgwbv1/94JFXUtaRdmu
	4irQQfRswPVMbNugy8LGZ0q1wYjj6eSXbP4z+CBu02JkHFPJBj
X-Received: by 2002:aa7:c710:0:b0:6b8:e848:d004 with SMTP id
 4fb4d7f45d1cf-6ba37e8dec5mr16696906a12.29.1795982408458; Sun, 29 Nov 2026
 12:00:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnMt5bHeL-yk4hHmUYDC0yq6V5mxj8smkCPyGqjV-YnUBQ-xA@mail.gmail.com>
 <b7ddf341-a25b-487e-9d20-1092b6ea8d7a@fygo.io>
In-Reply-To: <b7ddf341-a25b-487e-9d20-1092b6ea8d7a@fygo.io>
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Sun, 29 Nov 2026 23:00:28 +0300
X-Gm-Features: Aa3M54qw5431is0gzFC38nfhLPGpp6pcb89EUPlDDbsvUYvp0Pg2ZEbi7iKMmvI
Message-ID: <CAMnMt5YyTEPpSwWBSE_hvD5oq=o7hOuCc19Msk3F6UMHATd5+Q@mail.gmail.com>
Subject: Re: [PATCH v2] md/raid0: optimize stripe mapping with bitwise shifts
 for power-of-2 devices
To: yukuai@fygo.io
Cc: Song Liu <song@kernel.org>, Li Nan <magiclinan@didiglobal.com>, 
	Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From 450ebc4be1d31f25855c6771e67d27718ab6540f Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 8 Nov 2026 22:43:29 +0300
Subject: [PATCH v3] md/raid0: use shifts for power-of-2 stripe mapping

map_sector() does two 64-bit divisions (sector_div) for every bio:
the chunk offset on the member device, and the member disk index.
On low-latency NVMe, those divisions stall the submission path.

When a strip zone has a power-of-two device count and the chunk
size is a power of two, replace both divisions with a shift and a
mask. Store ilog2(nb_dev) in strip_zone->nb_dev_shift, or -1 when
nb_dev is not a power of two. Other layouts keep sector_div().

Also mark the bio split in raid0_make_request() unlikely(). The
usual path already splits bios in md_submit_bio().

Tested on an 8-disk Intel Optane Memory M10 RAID0 array:
  Random 4K read QD1 latency: 22.06 us -> 21.10 us (-4.4%)
  Random 4K read QD1 IOPS:    42.6k -> 44.6k (+4.7%)
  Random 4K read QD32x8 IOPS: 1.11M -> 1.72M (+54.5%)
Non-power-of-2 arrays use the same fallback path as before.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
Signed-off-by: Herman Semenoff <GermanAizek@aizekgroup.ru>
---
v3:
- Shorten the subject and rewrap the message at 72 columns.
- Keep diff lines short so a mailer cannot split hunk headers.

 drivers/md/raid0.c | 27 ++++++++++++++++++++-------
 drivers/md/raid0.h |  1 +
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 35e103f0c2c3..f0d650f8f44e 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -207,6 +207,8 @@
  }
  zone->nb_dev =3D cnt;
  zone->zone_end =3D smallest->sectors * cnt;
+ zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
+     ilog2(zone->nb_dev) : -1;

  curr_zone_end =3D zone->zone_end;

@@ -246,6 +248,8 @@
  }

  zone->nb_dev =3D c;
+ zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
+     ilog2(zone->nb_dev) : -1;
  sectors =3D (smallest->sectors - zone->dev_start) * c;
  pr_debug("md/raid0:%s: zone->nb_dev: %d, sectors: %llu\n",
  mdname(mddev),
@@ -330,6 +334,7 @@
  struct r0conf *conf =3D mddev->private;
  int raid_disks =3D conf->strip_zone[0].nb_dev;
  unsigned int chunk_sects =3D mddev->chunk_sectors;
+ unsigned int disk_idx;

  if (is_power_of_2(chunk_sects)) {
  int chunksect_bits =3D ffz(~chunk_sects);
@@ -338,20 +343,28 @@
  sector >>=3D chunksect_bits;
  /* chunk in zone */
  chunk =3D *sector_offset;
- /* quotient is the chunk in real device*/
- sector_div(chunk, zone->nb_dev << chunksect_bits);
- } else{
+ if (zone->nb_dev_shift >=3D 0) {
+ chunk >>=3D (zone->nb_dev_shift + chunksect_bits);
+ disk_idx =3D sector & (zone->nb_dev - 1);
+ } else {
+ /* quotient is the chunk in real device*/
+ sector_div(chunk, zone->nb_dev << chunksect_bits);
+ disk_idx =3D sector_div(sector, zone->nb_dev);
+ }
+ *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk;
+ } else {
  sect_in_chunk =3D sector_div(sector, chunk_sects);
  chunk =3D *sector_offset;
  sector_div(chunk, chunk_sects * zone->nb_dev);
+ disk_idx =3D sector_div(sector, zone->nb_dev);
+ *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
  }
  /*
  *  position the bio over the real device
  *  real sector =3D chunk in device + starting of zone
  * + the position in the chunk
  */
- *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
- return conf->devlist[(zone - conf->strip_zone)*raid_disks
-     + sector_div(sector, zone->nb_dev)];
+ return conf->devlist[(zone - conf->strip_zone) * raid_disks +
+     disk_idx];
 }

@@ -616,7 +629,7 @@
  ? (sector & (chunk_sects-1))
  : sector_div(sector, chunk_sects));

- if (sectors < bio_sectors(bio)) {
+ if (unlikely(sectors < bio_sectors(bio))) {
  bio =3D bio_submit_split_bioset(bio, sectors,
       &mddev->bio_set);
  if (!bio)
diff --git a/drivers/md/raid0.h b/drivers/md/raid0.h
index 8cc761ca7423..70b73511fb14 100644
--- a/drivers/md/raid0.h
+++ b/drivers/md/raid0.h
@@ -7,6 +7,7 @@
  sector_t dev_start; /* Zone offset in real dev (in sectors) */
  int nb_dev; /* # of devices attached to the zone */
  int disk_shift; /* start disk for the original layout */
+ int nb_dev_shift; /* log2(nb_dev) if power of 2, else -1 */
 };

 /* Linux 3.14 (20d0189b101) made an unintended change to
--=20
2.55.0

base-commit: af5f12805e5cefa4fe68d6127c7e1fb78cd5535c

=D0=B2=D1=81, 29 =D0=BD=D0=BE=D1=8F=D0=B1. 2026=E2=80=AF=D0=B3. =D0=B2 05:5=
5, yu kuai <yukuai@fygo.io>:
>
> Hi,
>
> =E5=9C=A8 2026/11/22 1:25, Herman Semenoff =E5=86=99=E9=81=93:
> >  From 450ebc4be1d31f25855c6771e67d27718ab6540f Mon Sep 17 00:00:00 2001
> > From: Herman Semenoff <GermanAizek@yandex.ru>
> > Date: Sun, 8 Nov 2026 22:43:29 +0300
> > Subject: [PATCH v2] md/raid0: optimize stripe mapping with bitwise
> > shifts for power-of-2 devices
> >
> > In drivers/md/raid0.c, map_sector() performs two 64-bit integer divisio=
ns
> > (sector_div) on every submitted bio:
> >    1. sector_div(chunk, zone->nb_dev << chunksect_bits) to compute the =
chunk
> >       offset within the member device.
> >    2. sector_div(sector, zone->nb_dev) to select the target member disk=
.
> >
> > For ultra-low latency solid-state storage devices, such as Intel Optane
> > (3D XPoint NVMe SSDs) capable of sub-10us latencies and multi-million I=
OPS,
> > these un-pipelined 64-bit division instructions create unnecessary CPU
> > pipeline stalls and latency overhead in the I/O submission hot path.
> >
> > When the number of member devices in a strip zone is a power of two
> > (e.g., 2, 4, 8, 16 disks, which is the predominant configuration for
> > NVMe arrays), both divisions can be replaced with bitwise shifts and
> > masks:
> >    - chunk >>=3D (zone->nb_dev_shift + chunksect_bits)
> >    - disk_idx =3D sector & (zone->nb_dev - 1)
> >    - *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk
> >
> > Store nb_dev_shift (ilog2(zone->nb_dev)) in struct strip_zone during zo=
ne
> > initialization when is_power_of_2(zone->nb_dev) is true, or -1 otherwis=
e.
> > If nb_dev_shift is non-negative and chunk_sects is a power of two, fast
> > bitwise math is used with zero divisions. Arrays with non-power-of-2 di=
sk
> > counts fall back to the existing sector_div() path without any behavior
> > or compatibility change.
> >
> > In addition, annotate the bio split check in raid0_make_request() with
> > unlikely(), as standard MD devices already enforce chunk_sectors limits
> > via bio_split_to_limits() in md_submit_bio().
> >
> > Tested on an 8-disk Intel Optane Memory M10 (MEMPEK1J016GAD) RAID0 arra=
y:
> >    - Random 4K read QD1 latency:  avg lat 22.06 us -> 21.10 us (-4.4%)
> >    - Random 4K read QD1 IOPS:     42.6k IOPS       -> 44.6k IOPS (+4.7%=
)
> >    - Random 4K read QD32x8 IOPS:  1.11M IOPS       -> 1.72M IOPS (+54.5=
%)
> >    - Non-power-of-2 disk arrays:  unaffected, identical fallback path
> >
> > Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
> > Signed-off-by: Herman Semenoff <GermanAizek@aizekgroup.ru>
> > ---
> >   drivers/md/raid0.c | 26 +++++++++++++++++++-------
> >   drivers/md/raid0.h |  1 +
> >   2 files changed, 20 insertions(+), 7 deletions(-)
>
> This patch is still unacceptable, the format problem is still the same as=
 v1.
>
> >
> > diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
> > index 35e103f0c2c3..aeb305077a5e 100644
> > --- a/drivers/md/raid0.c
> > +++ b/drivers/md/raid0.c
> > @@ -207,6 +207,8 @@ static int create_strip_zones(struct mddev *mddev,
> > struct r0conf **private_conf)
> >    }
> >    zone->nb_dev =3D cnt;
> >    zone->zone_end =3D smallest->sectors * cnt;
> > + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> > +     ilog2(zone->nb_dev) : -1;
> >
> >    curr_zone_end =3D zone->zone_end;
> >
> > @@ -246,6 +248,8 @@ static int create_strip_zones(struct mddev *mddev,
> > struct r0conf **private_conf)
> >    }
> >
> >    zone->nb_dev =3D c;
> > + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> > +     ilog2(zone->nb_dev) : -1;
> >    sectors =3D (smallest->sectors - zone->dev_start) * c;
> >    pr_debug("md/raid0:%s: zone->nb_dev: %d, sectors: %llu\n",
> >    mdname(mddev),
> > @@ -330,6 +334,7 @@ static struct md_rdev *map_sector(struct mddev
> > *mddev, struct strip_zone *zone,
> >    struct r0conf *conf =3D mddev->private;
> >    int raid_disks =3D conf->strip_zone[0].nb_dev;
> >    unsigned int chunk_sects =3D mddev->chunk_sectors;
> > + unsigned int disk_idx;
> >
> >    if (is_power_of_2(chunk_sects)) {
> >    int chunksect_bits =3D ffz(~chunk_sects);
> > @@ -338,21 +343,28 @@ static struct md_rdev *map_sector(struct mddev
> > *mddev, struct strip_zone *zone,
> >    sector >>=3D chunksect_bits;
> >    /* chunk in zone */
> >    chunk =3D *sector_offset;
> > - /* quotient is the chunk in real device*/
> > - sector_div(chunk, zone->nb_dev << chunksect_bits);
> > - } else{
> > + if (zone->nb_dev_shift >=3D 0) {
> > + chunk >>=3D (zone->nb_dev_shift + chunksect_bits);
> > + disk_idx =3D sector & (zone->nb_dev - 1);
> > + } else {
> > + /* quotient is the chunk in real device*/
> > + sector_div(chunk, zone->nb_dev << chunksect_bits);
> > + disk_idx =3D sector_div(sector, zone->nb_dev);
> > + }
> > + *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk;
> > + } else {
> >    sect_in_chunk =3D sector_div(sector, chunk_sects);
> >    chunk =3D *sector_offset;
> >    sector_div(chunk, chunk_sects * zone->nb_dev);
> > + disk_idx =3D sector_div(sector, zone->nb_dev);
> > + *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
> >    }
> >    /*
> >    *  position the bio over the real device
> >    *  real sector =3D chunk in device + starting of zone
> >    * + the position in the chunk
> >    */
> > - *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
> > - return conf->devlist[(zone - conf->strip_zone)*raid_disks
> > -     + sector_div(sector, zone->nb_dev)];
> > + return conf->devlist[(zone - conf->strip_zone) * raid_disks + disk_id=
x];
> >   }
> >
> >   static sector_t raid0_size(struct mddev *mddev, sector_t sectors, int
> > raid_disks)
> > @@ -616,7 +628,7 @@ static bool raid0_make_request(struct mddev
> > *mddev, struct bio *bio)
> >    ? (sector & (chunk_sects-1))
> >    : sector_div(sector, chunk_sects));
> >
> > - if (sectors < bio_sectors(bio)) {
> > + if (unlikely(sectors < bio_sectors(bio))) {
> >    bio =3D bio_submit_split_bioset(bio, sectors,
> >         &mddev->bio_set);
> >    if (!bio)
> > diff --git a/drivers/md/raid0.h b/drivers/md/raid0.h
> > index 8cc761ca7423..70b73511fb14 100644
> > --- a/drivers/md/raid0.h
> > +++ b/drivers/md/raid0.h
> > @@ -7,6 +7,7 @@ struct strip_zone {
> >    sector_t dev_start; /* Zone offset in real dev (in sectors) */
> >    int nb_dev; /* # of devices attached to the zone */
> >    int disk_shift; /* start disk for the original layout */
> > + int nb_dev_shift; /* log2(nb_dev) if power of 2, else -1 */
> >   };
> >
> >   /* Linux 3.14 (20d0189b101) made an unintended change to
>
> --
> Thanks,
> Kuai
