Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929951;
	b=nmbHuJZP5D0+51rvE4oBovHzBw30AD8F9o3DnX0TwAuipSB1dHG5KILZ1SK6vg95nTex
	 CVkh0aJgLjTAOe+Dx+jtzr+XzdzKeywEBeAGFDmd1e6Sl0IeNTN9mdJpW1Yr1eoAj+17S
	 m4+ZiVbmoK7fBZ4+ACWsGJ5HX2weR4M3KWZaJ8SDToaG7ZBvIUzAy1vo+spTcSLKCZT7I
	 w6VWXIu9y7rmGppTWfGTdThXsA0DrOiqc4FSz+J9NdUXamTWBLwNL/LU9eSyKmfcSvMKB
	 cDKdc0Ew+oN/PtUGxGygT1YBc5G8q+lYI93368awDmUbHAPBCnl/GCJI2vQPUUvSD2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
	b=eCJKB4YAWU7VnOzlfhHgx4ktZkCXIpBefLBjzybjA5je3YFkVlxaadatyvPGSbKx2Szw
	 WtdShSWBGAJEHzdG+OYsj9/uBGKaSYUXJZhFDcC9Ib4lmpWMppUIVFtQIsi+izRRcafnK
	 kcsRYBWSPEcaEpCPWOkP43PFyUVLHjWTikhMZx4NoAuHfEf1N/+PJlQRlcqFathcgfXrL
	 Bpa9/Dam2k6Qz0eUzGcPje5MJPU3ZIpKHHjmN2OKe4y68NAPXp2xNJ8xY3iw6tJOQDc1k
	 wtEoDKjpY1RrdFEl9v0hySBsb0LW5zvHy0584I9P4WbKm5ZHnUbVvvYETiFiVHXcR4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SyK8lSPy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p4oH1HTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6035606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6035606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SyK8lSPy;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p4oH1HTA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796929949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
	b=SyK8lSPyRzY5Bn/IwRYvM0vJya8WnuBnMWFGhTvPDi10UqC4bZyHzxKTIQUU6Dvhzmhoya
	XdRaF3fwXb5zblsTuwn3FXcWQTT0/Kp92598SCGF1Cpenj3/Vb5ZwHfUPcm1Ch4dmAQKK2
	J3Wl/thCCLUM+Nj4FOEInHWkDHXDFT8=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-EqzGcnFQPPWid54EepnIgw-1; Thu, 10 Dec 2026 19:12:27 +0000
X-MC-Unique: EqzGcnFQPPWid54EepnIgw-1
X-Mimecast-MFC-AGG-ID: EqzGcnFQPPWid54EepnIgw_1796929947
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so1283821cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:12:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796929947; cv=none;
        d=google.com; s=arc-20260327;
        b=a8aqLLxc0etgzHXRbjvbMt76pVU/dkYIvmt/nML7o+CZUhfN/26yRfSIok7Eess2kJ
         I4rmSpn55T1sTTqMD9YXlwWyJ36QQ89+Fz2YS7Qg5NZE+dCTl1YfCJZv1iMUZ0njvYMN
         Pi8UjHSEXy/AnsuJqt7z392Wm0QC7W/EgLPprzeeVTwpH+eFjZlFi4tyLKbuu6f2F/Vl
         9emgB7mmE8HsPJT0fGppbrA4IG31GY+arabwTNNPWG+O82iqPhejShw0KcIvqVhW5qDV
         Kg2SE2B6I8itr2F0g/2s5rbNdzj4KQz22oGX5lIaT3h+zaK+qNM02YGffSkKjEjXofqA
         A0Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        fh=HQ7DwbuF1um0ktvzIUeu451TyPLrmmxXvV3QE/2I1eo=;
        b=F7rSRZ+qTO+pVAwD/vKBvoQDleHTSzJxfdUybvF3KsCZM2+V+GKn7/HgjoEErump5/
         J9s/KnOFi0GFdMX3b3ng7DLw6auFXpw/ZXxqof/UeSwWajVxJr7aK2SGyRTRq60Zdr+V
         VAijCTR6S+5lrBdOgV79DbdSN5z2n9tl99I7yBJE1/tdff2nrMKnBzMXqR5xC9V+/vsX
         /7NeWEwT81I/NBljLqE6Fh+gTVpxVTBBiufbjuOyVlvF24kiBfdtohtiC7RTSqrscrDl
         cTAXrHOPszNPPTWAly92BAmY3GM8CRLs9OAhTuWpmheYjX9frgyNA3vjhi88inJNlMKe
         +mYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796929947; x=1797534747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        b=p4oH1HTAAYpQjJ/aaF8DonRm/BoD1RhwQ6BsVWoaEwS1xAFT43xX8lFBnDa7Pc6QPt
         efZWugAsxlEKsZpifN/dk+7WdWFyAbbgYnmoFpSxk/7HmSX+PeHMgAT2iCZ0KjDqK2TP
         k7XHmj/NFkkLRNXLd5WieqOa5x16Dgj0AfemFcyPKX4dQs5td8zzlwaCeYzwlPwAFwIu
         9bRa5iN9fZNiV+R5EqMMedzejI9QU1Tpm7Ktc+GOC1+qAoHTs4hjTmt1yurJMjBedAzA
         2+8XELJJGVh/oXzFaqRiscTdoNbi7aKF/unJZuIpFK7duALxONeRuykowf6q3o+lN5kU
         9UcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929947; x=1797534747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        b=XWzNBP++mNoF6WOl3/DcIWIuIxU+/+l6S6VkU9pXUR0lleqxUyZGkXLmoeilceWRMT
         +VPw3A3AgS9lym3Y1vYGdfa/39WEQLbe16aezeJM0qiLm0WHCzirO2+33QI2r4cO2M3B
         2HuKFiJCOzUxbjifzHRtxjuoNSbVqJ9w4H7LOSGzphRbar9ebLLIFdhC9UHJFRoIhwPl
         DNP5NyVRgcxY2swC+VeSEDWnJwQBEby7KMDoRNZf59ejKQxCGA1v7ZC5NSs3Jilu0NA6
         0dImxdMTAuJlSRSVBW9d2VKVuQA8oMBam7lgxYwJNUbGkkHOIUFhd5Ce0Fis2ILYwnZA
         G7Gg==
X-Forwarded-Encrypted: i=1; AL+hErFuH/YXFV44WQkrdb0tmOibIUG9viRZFEhV2pZvZPBNijL8EePBduq4ZElSEFa5ZXZdv8uY7OGND5eXepI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HGpCzn+y5xM+Zl88jntK0fcDzQQfHrMwe5naqpM1z0dj8Z+kd
	su6vUu0VG86DFGhd5nNCyus6LTcZe+iqaFIQsC9Flu2dwERrfB6oOqpOgdPT8Rx+Hno1j3/46Vw
	JH/8af/vV9htitazDsGnqXYvTiRQyTDtQbsoF8GlclwtUE+WYnBTX0S+LW+dGPTmp1RidIuIH3E
	Pj4Rp8+/FHRHFVaq3c2rW/XHP2P3ZZvUKqGNYsrO6a
X-Gm-Gg: AZFdTZcaujPsYcRAGfCf2wVgqsHmQk4sNjK0BWg8QyS5NZr60OlZdCHaHoZ9ftp30QJ
	zXWu8KmIwjccYo4iIkDcXIwSl5kmMWhrGgGhYemZyZ7+y050ffKHc/OVa5w/b2Twr6UKuptG0yO
	3R0oHMTGJ2gzdoirPDu2quHsyx4D7Pxndcz7FW8/9vo/lWmJ9cm29e+91+HA==
X-Received: by 2002:a05:622a:313:b0:55d:3721:872e with SMTP id d75a77b69052e-55e9921b2b9mr10221411cf.69.1796929946639;
        Thu, 10 Dec 2026 11:12:26 -0800 (PST)
X-Received: by 2002:a05:622a:313:b0:55d:3721:872e with SMTP id
 d75a77b69052e-55e9921b2b9mr10220891cf.69.1796929946057; Thu, 10 Dec 2026
 11:12:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130073409.232816-1-snishika@redhat.com> <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
 <20261210044858.2960240-1-snishika@redhat.com>
In-Reply-To: <20261210044858.2960240-1-snishika@redhat.com>
From: Paul Ely <paely@redhat.com>
Date: Thu, 10 Dec 2026 14:12:14 -0500
X-Gm-Features: Aa3M54pm5Kcd3qVGImKeG1VJrDiRndsx-OYZK3d9LeWLE90h5Id5AbzXh511dt8
Message-ID: <CA+dkvxT7rfK8noQixax_4fuYu4Z6sOSpQqXfQ64WdqiDAwJfWQ@mail.gmail.com>
Subject: Re: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only
 in UNUSED state
To: Seiji Nishikawa <snishika@redhat.com>
Cc: paul.ely@broadcom.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, Nigel.Kirkland@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Seiji,

We have a fix for this bug planned for our 15.0.0.2 release. We are
trying to push this out as soon as we can.

The real issue is that a node for the domain controller is not like a
traditional node that goes through PLOGI/REG_RPI/PRLI. But it is the
node that get EDC and RDF.  So the real issue is that the block you
fixed doesn't belong there.  Our fix just removes it.
This fix tests successfully at other customer sites.

Please watch for 15.0.0.2.

Thanks

Paul


On Wed, Dec 9, 2026 at 11:49=E2=80=AFPM Seiji Nishikawa <snishika@redhat.co=
m> wrote:
>
> > How was this uncovered and how did you test the fix? This has been an
> > area of focus for Broadcom and I need to test it.
>
> Hi Paul,
>
> The vmcore analysis revealed that lpfc_dev_loss_tmo_callbk() hit the
> NULL pointer dereference for DID xfffffd. The log shows that the Fabric
> Controller ndlp on the crashing port had NLP_DROPPED set and refcnt 2 at
> rport unregister, while the one on the other port had refcnt 3. The
> missing reference comes from the path in lpfc_cmpl_els_disc_cmd() that
> puts the initial reference while the REG_LOGIN is not finished.
>
> This path was found while looking into the NULL pointer dereference
> fixed by commit 8dbdaf88f4b9 ("scsi: lpfc: Update correct ndlp refcnt
> when rejecting an unsolicited PLOGI"). The NULL pointer dereference in
> lpfc_dev_loss_tmo_callbk() happened again on a kernel that already has
> 8dbdaf88f4b9. The vmcore of that crash showed DID xfffffd, not DID
> xfffc01 as in the crash fixed by 8dbdaf88f4b9. Starting from this, the
> crash was found to be a use-after-free that comes from commit
> 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller
> ndlps").
>
> I tested the fix by building it only. I do not have lpfc hardware to
> reproduce the crash or to test the fix.
>
> Thanks,
> Seiji
>
