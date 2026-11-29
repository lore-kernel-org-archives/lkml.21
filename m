Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966661;
	b=u71/xYN0b8xTW1Q/Uc59xblWCDcTo+I1LeLbqcC2iN/7Y0izLb8Y4lE7XtS6NkcUgeeT
	 R8RDbOB0lgRgCkFcgsfojkpfyorkTpHzX3Eg37rVwWJ2RdsxLexH+eWAgoNNnKjmpm8dw
	 Y55Fnd6VJC7VSl4buWHk4l2B82rgwOF2/+l4GKjx/2/vd5oaI4k37zJy1BrJ2oS9S2Nqy
	 i6VVdyqSgglKbHHp1Ff5k7AzmLJQWlMqrCbNVjvNGk3ubhq5hIjRV22pHMm4lq17PXgbS
	 DkjWFwmU0v07LaAeNJB0FF7+v54z4hzFoUisWRHVQqF4FbzGDwJWYDNe+iHH2wTv2hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
	b=jam6+NzJ2s37b2crwoF/eV5nHKs9/f6uyRkPYO4oF3H4JY4p4+8DkEbtKvY9ZVf13NWl
	 a4XnvhUcu5lBsUXVfmJ2JiCZoFcvhWOXOzNSRKXRXGnn86qrRm9zthruNUDVN+EuQjeMf
	 KJlJZja68MQ3SfdidE+xrq9s4T7WfTFmDbs8Z/KlD3aN+3T9sbwZvGAV2i79jBYUzeTkv
	 ULO+RWwSNFGPIarS5CgIHPPSMh99oF5gOf98pwFN+alo4XWbAL7UlaopoiW2jkxUS27GQ
	 4tbZiGrxXi0BTo6v4XLOzX8ksx3fJP/lKzAzRBgP4NZvUoTzPj23+L8BKWnInlykyqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZIXzu71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F807606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F807606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZIXzu71
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5363c8de563so95543601cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:37:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966660; cv=none;
        d=google.com; s=arc-20260327;
        b=X7XMgSgbPddHHms1URHPpUPt1gmw/5W0X4CGK81R30esk0RjsHzFkuCUh6ZNpkQZmw
         c+jm4V8/aeb+Vz91XmzIRBU8JTijGlm6pwd9yp7w2396aGab2tDOeE1zkonl0uhXLDPa
         crhGFJZXyE2OVjQ2b/LXKjFzOw63Sa1XFbTRD2Rb4BQ9l84sbZ59Vwv5yPw22deQyLUa
         ac5pVl1dLpr8DxVt9PG3EWrqxwXhbN78vhIzMvNcN4lO9oewdtsowVuPoS9FhPRFpnTo
         HmBJ+zGsOZ3pFdX/EAza2VeoqNCz+PdVTb+ZkcKSusTz1SLb7EHdDCH1SMLieFnRSZCg
         zNlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        fh=06TimtS/lAX7xpZxTq0dQ3CfIEPYG8dizoKGZ2JCM3k=;
        b=d2/vicp14SIpnziKgNd5KC+sxu33t9gkPe11EWtzXaINvVWshk4IKMN0UfrGZf8p5d
         THu4DSZgGuaWUOA2RZCvPqesbpw6eTPaU+gTXrJIoKgHXhS05FLUDPug/vA/UtPOVAfq
         V0/iKCCOcYu8BO+zlbvChVdFoyqxlw3S9eg9X0OLpcG7NVuVGWSIAz+tX6JeBzMXggk/
         i2smGuHQ406bRBDk3ZawBmVbzxxlfxQ80JHkoADtzvcgzPscUr5Dg5Co5TOo9tDmgIwZ
         Pukuc5njBhHfDPFetzSipJjJhLmxC896yDlpzhNANNcloCSw4OnV3n1FueG4ujwbyr44
         sZzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966660; x=1796571460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=UZIXzu71EvRm4VHI1UqyrtmoTS1zB6+keKKjBlPsOHsSi8TGF4J38u13K/otcqHmAZ
         aNbFa3YOsd4YYQPpB8vDX+NXDGJiMpWDn7/3NSXjHJFc6PPoK5B39uw7QZhEGxQG9SY6
         hFbZGcdy0uLpORdh4KpSv0wHinUflFnvFe4D5Zuv6iw/JYrmoIn8IOcM8vC+CvOmRwE/
         wUAVzL5csZ81B3MchH/7xqq4ixyyZAjg4ZJxNcedt6qMqCMS2RLUBnWlHcAFwEwxP8BV
         QZ9fRyAqjVPwZP3LzdxBZWrnXMvQKfULOUmNp1VWMGq6H1XP56FEZl7qIVtzBXSxUCW4
         7zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966660; x=1796571460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=oOckyIJ4aOSeZFabcj8vBT6vO6LrqItEWUcieZ8C9uPCG1v/Iyn1gvzmD8t2W1hrQu
         xDHbtYBJtZhrgU2wiKvblXPruec/1C3yWCNIverP9DHsk8QGJKgYQcrajo5he8/Y2w+V
         YV4syHE8IwnfInBSFiFMRW4lF2bUPgn6gyB1s7RoCORdwv2NRG1dXfZUTAINm0f8ghAw
         bmRq2bQMWPoqJTRcBqCvz4sNZ0NI3WaAATsffEaoZQ/jFTGccACw96foPINNpsIHEoPJ
         6hFnjB/TV4lVIb6I6X6wccpR1yKlCgSvzABnF358lRwUykUVawrlrEASux/smOSkbs0k
         4kYA==
X-Forwarded-Encrypted: i=1; AL+hErGf0dzkwh4T0Z2zfu2pdi9dUIUrzLg1rXkAhealkoJXnpOVwNgjg59OskOPL0Kk6hViMGTCvrm09Q4yTWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IY55HVaibBdnrpO7z6+nvEt7ImrBf1jUT1x+JqC0yPDdKIXxp
	QfXK/qwlm2zslerSHGaN/0n7VERkvd/q5kWpunO9U/X6SU6zN38k2zOekii9BZylIxotGBlbZLs
	PVXuf5BBgtNnBOpM4Hdhf82S7XG/DhMU=
X-Gm-Gg: AZFdTZehLoCWiH1hLJas3koVJm1N/HhwzESvCZPUIcmRoaohu+z3IOYJAabMXLmdHZN
	ESRomDfSRhg930dkitMeB5v3gkOaFgkV5fgnFUv+ggkDZ5sZPdy5nhMPqoyJkW0ZMQqsuam2Z5S
	GGhGjtVpCSW5hiaHyIkcBM7g3q9qJima5YY7BCuUqEmK2nNixTabOgnZ98WFx/080zOiwDVfncX
	DB7sQReCMxrh8OGetSrAsITrX13QkZQa4k1CYxA81Rh0ukC1hh5+9jPOkIyk0QxEIUDn7H+FiJK
	SFrN3e22Vqc1JATV9a/6n3HPdQwJKu5PVz206U583/kUGOQmaypE7W1J3PjoZsRCk07LjAYt8TR
	TTX4yxDoQWaIJm6tlG2yY5oRhwcWD6L4F6g8=
X-Received: by 2002:ac8:5fd1:0:b0:535:70b4:3f7c with SMTP id
 d75a77b69052e-55d76ac5d1emr558112211cf.66.1795966658971; Sun, 29 Nov 2026
 07:37:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 10:37:38 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: nenkov2004@gmail.com
In-Reply-To: <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com>
 <20261120111757.4705-2-nenkov2004@gmail.com> <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
Date: Sun, 29 Nov 2026 10:37:38 -0500
X-Gm-Features: Aa3M54pE_ewnQ1mMwB4ZHTHUhiSCabxjsWtA2-6NgJwB6onmkfAoM9Q4AKPFT58
Message-ID: <CAO7_G+xnh4AGdYNM-a7dyYh6LmRtBoSGvgo_pKiZ76cDbP2ddA@mail.gmail.com>
Subject: [PATCH v3] dm raid: Clear MD_RECOVERY_WAIT on reshape setup failure
To: yukuai@fygo.io, linux-raid@vger.kernel.org, song@kernel.org
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	magiclinan@didiglobal.com, xiao@kernel.org, neil@brown.name, agk@redhat.com, 
	snitzer@kernel.org, mpatocka@redhat.com, bmarzins@redhat.com, 
	syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Hristos Nenkov <nenkov2004@gmail.com>

rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
from running before the table reload. If setup, check_reshape() or
start_reshape() fails, raid_preresume() logs the error and continues
without a reshape. There is no reshape-related table reload to wait for.

Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
reshape setup succeeds.

Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fygo.i=
o
Reviewed-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Changes in v3:
- Add the Fixes and Reviewed-by trailers from Yu Kuai's review.
- Resend only the dm-raid patch. Yu Kuai has applied the RAID10 patch.

 drivers/md/dm-raid.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index ac019a0f5..e132951f3 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)

 	r =3D rs_setup_reshape(rs);
 	if (r)
-		return r;
+		goto clear_recovery_wait;

 	/*
 	 * Check any reshape constraints enforced by the personalility
@@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
 	r =3D pers->check_reshape(mddev);
 	if (r) {
 		rs->ti->error =3D "pers->check_reshape() failed";
-		return r;
+		goto clear_recovery_wait;
 	}

 	/*
@@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
 		r =3D pers->start_reshape(mddev);
 		if (r) {
 			rs->ti->error =3D "pers->start_reshape() failed";
-			return r;
+			goto clear_recovery_wait;
 		}
 	}

@@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
 	rs_update_sbs(rs);

 	return 0;
+
+clear_recovery_wait:
+	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
+	return r;
 }

 static int raid_preresume(struct dm_target *ti)


On Sun, 29 Nov 2026 15:15:54 +0800, yu kuai <yukuai@fygo.io> wrote:
> =E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:
>
> > From: Hristos Nenkov <nenkov2004@gmail.com>
> >
> > rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
> > from running before the table reload. If setup, check_reshape() or
> > start_reshape() fails, raid_preresume() logs the error and continues
> > without a reshape. There is no reshape-related table reload to wait for=
.
> >
> > Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
> > reshape setup succeeds.
> >
> > Suggested-by: Yu Kuai <yukuai@fygo.io>
> > Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fy=
go.io
> > Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
>
> With following tag:
> Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
>
> Reviewed-by: Yu Kuai <yukuai@fygo.io>
>
> > ---
> >   drivers/md/dm-raid.c | 10 +++++++---
> >   1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> > index ac019a0f5..e132951f3 100644
> > --- a/drivers/md/dm-raid.c
> > +++ b/drivers/md/dm-raid.c
> > @@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >
> >   	r =3D rs_setup_reshape(rs);
> >   	if (r)
> > -		return r;
> > +		goto clear_recovery_wait;
> >
> >   	/*
> >   	 * Check any reshape constraints enforced by the personalility
> > @@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	r =3D pers->check_reshape(mddev);
> >   	if (r) {
> >   		rs->ti->error =3D "pers->check_reshape() failed";
> > -		return r;
> > +		goto clear_recovery_wait;
> >   	}
> >
> >   	/*
> > @@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   		r =3D pers->start_reshape(mddev);
> >   		if (r) {
> >   			rs->ti->error =3D "pers->start_reshape() failed";
> > -			return r;
> > +			goto clear_recovery_wait;
> >   		}
> >   	}
> >
> > @@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	rs_update_sbs(rs);
> >
> >   	return 0;
> > +
> > +clear_recovery_wait:
> > +	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
> > +	return r;
> >   }
> >
> >   static int raid_preresume(struct dm_target *ti)
>
> --
> Thanks,
> Kuai
