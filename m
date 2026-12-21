Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869184;
	b=No2WaMLPk1oMJ/x7nWH9TQjwqRWtc3VVaqThfSJDxeKxz19caFODgwqNgyfPSodv6qFq
	 CsWd2PtjZL6JO+g9WK4V6X8M2ICjPHeoi3FqSydE3nER4grZPgAZeFOvre2+apERGhlzm
	 Hg+VBYqzFkAoHwQTTlMCamcDTSYVpJ1Uk/sTY/xMeML0ZUgwwwI3uwH5bE8IjCSv/cHzb
	 Ry5ahujfS+qp0WYzwB0oBa/XZETxAQ8ebnbEKBkdyv9gLcPMgakcDWsWreGE0OHxP/Fz+
	 DzvRKg/y8B6jQAnKHeKxw47ghS0KGqpNB6e1XZ7BE/DtcgSuBHW8HAJyJLgqc5kMALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869184;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=SBjPE5hvHK5vNlA3Yr2DFan2q7QbihC+VQdGSa4tduPY5SVP5Yy5U57xZ+byB9pDPrAc
	 pf2bqORRumO3q6XjqTyWoHtPDX07Pr89FPKvsHpCiVQKu4SEeYzG/hu1dL/5BA8+u3LSz
	 KjZA3mqHgccnvEHZKfBBguFz1dWt4exuMrStqQOhburgdSce90b1CdC2icGCj5GsX8bPY
	 m6KWuuuh2hS38DewLQT6GKgZ/UCvvbF9m5CiWNTfv87ze1fJ3lmgw0CWizGf9678KDO1P
	 6UYkt7aoXLbFsQNLpXe6YGMKITuadagK44QztaNCTPOY0QP8d51J/J8zq5iydJE/vEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QymWRBLL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbhLjyXM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0027606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0027606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QymWRBLL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbhLjyXM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=QymWRBLLKG7Y/kYIfqO3zDGBn4Izd0MeOEiXWIbMY8RYqJfr5tbZiioJ8VbMB9E5sLZYdb
	7NkmjPn8QKQdyYZG5trTFp3XoJLIpyqK0tYTb8+HHNjFdR2e/Q6SSZw3WevTprIs8sUBRS
	QnFuluzz64gx8qq6/TtKi84bYWuVUiM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-21-e3zFmiqKNxeun76gno7hrg-1; Mon, 21 Dec 2026 16:06:19 +0000
X-MC-Unique: e3zFmiqKNxeun76gno7hrg-1
X-Mimecast-MFC-AGG-ID: e3zFmiqKNxeun76gno7hrg_1797869178
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so33813235e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797869177; x=1798473977; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
        b=LbhLjyXM3faHkRkT8+nLhcG6gjS3b7WMYKBrtr7v7Ov8hXVDZgH1jpjs3tQrRiOS/n
         zvGZM1FMSK3fwAQyGsL2uaB36p54TXGhdq1QwkVoI8g8lFms3IKhr0ql2Y/9fJM2seb3
         chq5WSVsWCSJwhIU9n5fxJoiOsmT0zqQOPZnvoevaozW9wKZzMCYfxKGhwmKxY6hT32N
         4WUenKTK2alEaKRp72DIQC2RDxg0q+lvpS4qLOtZgEB9gc24LXBpOKpfHAXAaVVLz6V+
         7QZyI7xaFCJ7Y3IcocJ6sz/QHnNd3Uq479O2Z6N/lu6br76AoKu6/yCqQzKxVUX2FtWZ
         oQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869177; x=1798473977;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
        b=f0rIQojwNnYkY3nD5KbNkURynqW2RcLepOEvnsle5z8MFyjKKcVk6ssDbbPqNIXfBb
         ZIdMACaSlbqaBjWP4epSPKToGt7QrQhVy6SjSGiDdZazao4edOAGI7fGMH8S4nT5pGND
         4DgoFcZeu16USAT5pMLaF/O+PnK8G2ZHN8c4LmTZFLB7jv8PsQUf/BlPM2ndcqY/IBQ4
         GRdHUzVuRkxcGv7BnEliK9TXahFBe6dOb0czPM0JTXH1mgrPN8EyyIH3tHKkowFKayXx
         vfDakjOgwN9KzMdxLnhDFHXh9sI67uZUbdGnXidcp6O43aENxgxGmSSg/EqL62eIoYbe
         chHw==
X-Forwarded-Encrypted: i=1; AL+hErHoVFhLGwOHU99kmf9tv4MGZoQFz0k23/iSLVqJekyRy2DY7mgGgb14p7HqgktqM2wQhbd+wUtFGZZWevU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAE+TvsOKnNl2iFGRLePH71leXTLO4YKbfOnsHeRfU7IVwE9Da
	KNKIeA6m1G7KG9jourLCSKAp2TDxIP6k/65AkjDPe1aCeTmONqhJQGZRMvg8kWEx3vOcuU5Ur24
	4/UukX0L0tRa1+6Q/E+3oJmY1U9k3ojLyVLvuJlsPY4HaoVPOZQJpbetK+Ejp2S1iZA==
X-Gm-Gg: AZFdTZexxxx7QhKSwFq47N+sYOUKpiA+d+cLjrf+8vjOwGSkppr1kYWqpGvP2H7vUtY
	K1UwGlvdyt3myUznNYnmVlLh+mLx/Xpjao6eRYfaOpHk3MzNjFs+oUEmuTtUH1dm8JMrwot9Mqi
	68/JAHHmAdo9udbadRLsHJkXLioAAYSZFXggCvfDzvv3VwB7kbWIdnEDOTWebSVYSBHKJAQkPv/
	pveBdYJlaQT0nYIVIJ1LG+l0Eny+6i/ElEqEdqN11jTG/8fVrvSQjRofflSzUcNkLFR/tP9JHG5
	teSzSoSnRflxiHkpBDhm9daTqweHbPVJ1bByGKragE4VrE++D4BySibPm1+CtWKRfLb79o2mHRy
	DRjhEt3fznH0WRtiLwnSen6MMKk2T4Hr29pF1+DwbokI4YQDK1N0E2A==
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26465635e9.25.1797869177458;
        Mon, 21 Dec 2026 08:06:17 -0800 (PST)
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26464785e9.25.1797869176924;
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm191445125e9.4.2026.12.21.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Date: Mon, 21 Dec 2026 11:06:13 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear
 migration buffers
Message-ID: <20261221110418-mutt-send-email-mst@kernel.org>
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>

On Mon, Dec 21, 2026 at 10:52:39AM -0500, James Widner wrote:
> Patch 1 checks the length of an admin result. It returns an error if
> the device reports more bytes than the driver submitted. Patch 2
> clears new and reused VFIO migration buffers. This prevents old data
> from appearing in bytes that the device did not write.
> 
> In v2, patch 2 also syncs the zeros for DMA and yields between pages.
> It accepts a result that fits the submitted buffers if device state
> grows after the metadata query. The code in patch 1 is unchanged.
> 
> I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
> guest. Five cases passed. The test checked an honest result, an
> oversized result, a new buffer, and a reused PRE_COPY buffer. It also
> checked that 5984 unwritten bytes were zero after the device reported
> a 6000-byte result. I did not test physical virtio hardware or a
> noncoherent system.


This is not how a cover letter should look like.

What is being achieved here? Why? What was the situation before,
what is it after?


And I have an allergy to the word "honest" at this point.



> James Widner (2):
>   virtio-pci: Reject admin results longer than the submitted buffers
>   vfio/virtio: Clear device state buffers before DMA
> 
>  drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
>  drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
>  include/linux/virtio.h             |  1 +
>  3 files changed, 74 insertions(+), 6 deletions(-)
> 
> --
> 2.43.0
