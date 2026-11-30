Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062019;
	b=Mip58e751jNC4NdTW54S5N3L1gOPsCTersp0Knz9pTJRUNupTlpxMiWYq4O6C7SUQQdv
	 VN5JxoAWJFnGJXiBMT9POj/c1qM6DqH6RfsJMVlzpvZA+9u60KfbphvmN7DOmOGlFKCnb
	 6WfUL0rLOs40piKkOvDGsL90gdXjDw351CFcTP7xfSki4cgyJrWBgVaHrBhxUpc8bFuxg
	 YrFC3vGZYRygFe4tf8kuip+zVgPcRhg6SZ8BSRl4492MO9jf5lgoLj5qOPQy+dVlDuhYw
	 /o9SzR4f/4vxt76zh6lIFcv6J8BIpzNpxoswvt1+DmaWZjDb4YQZpL+a90kyQTWbOWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062019;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=MH2NCbnnHsp6vhqwij6jPwBcMKI+uvRpwQ6AxRqIjYEkuoM0vRXg7yxmuwbyjHGhM411
	 OPQ3YPXUZY2MbTirLkPSDD+QFcP7g147qt6soXP6tdBAiGb9Nl2yRe1yzypontHTGtXrj
	 HbsllfbHtuUQOgAY3FC53qNx6HkcT2+na4BNjbtah/k8QhspmyjTMPITRunzvtL/x8Kc0
	 p5F8uZKvmOk03rcscYnPbRFunrBM+DCnWIdbo/fpiTShhh+jllko9RJiBbzo8n/JZ2mNP
	 a68LsVmuj23iEV7uMWrIYf0UDGQiUkqiU2hYtrV/ty+/toMLri/ZlrTxH0WSmJbre/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=My1r3e1q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vye16KOL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84603606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84603606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=My1r3e1q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vye16KOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=My1r3e1qjX3kFA/qvAV4LAwJ8Hn0FE7yZWJgyY5NxupEsZqDPJP/AYSDfSWhFMfMjZaFPx
	rkKMN8W4b5DyZZ3ewOtwKCWx+NtyE5W6IS/R7FYkm6IOuEdHsL1C1wJOgcjgji61OBKVwc
	2+NkKcZnTf8J4AcaxnjsJ9H1zMauGVE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-5YyOB0MiM1udn1SbgWELMQ-1; Mon, 30 Nov 2026 18:06:54 +0000
X-MC-Unique: 5YyOB0MiM1udn1SbgWELMQ-1
X-Mimecast-MFC-AGG-ID: 5YyOB0MiM1udn1SbgWELMQ_1796062013
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so6881888f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796062013; x=1796666813; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
        b=Vye16KOLuA/XwTqPohmtSUc/CERiY/e47Ue/5Yh5lpHJ/DZIOQ0S/DJlUXeCPAWBhW
         gh8K88nXoY+QCwjF+coSNqSQEEM1u/nVk1KA4IVzAQ+gVLnm1c+VP+w6DYS4rdvGG/tW
         LxnOJRuQbvQ8GHhjRYf69HcElqmyP8CElZQqvaz8YkAtABVvjUN+Pv76nSYfR6Femv6B
         Fk8M7fX8r5H3ofyYvwUsQq83I5npeIIIaUjJg/nze8mwIthEPGpd8EW9l6vsunigtJbw
         JC8SyWRJH84JQHvOWVJU02E05LA4hH8PQ2fkj1xPKDr8HgedVEyA31nbCnl9w+MzCOkW
         XOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062013; x=1796666813;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
        b=od7+UzVbyVlVDRKZ6Zwrdwl22zW3I0oy0bgWM4iNP7JwYM8HndtcV6reXDQPz3lVWO
         +T6WroWob6RR50G6rVODo9z7ktkZrTs+xArRir2sDGBwBQwWe8F6VsMloKu4DwBDXBdu
         KEc+cI5+yK4HIW2IHc9Bmz6CTOK9pm+7D4DfXR3Y8Mcmm9SHsVp7kGWC9qsFfmNPcjuK
         C0ZmaN25jAZx1oCFkrcBSKp7iNTNSwjaYvSPY1JslFMNlpB0uw1pW0yHeJYsMLndZwzS
         TZGbWTdjMKM6JwWIfbDSmGR8bqldEGlfL/przNNqHDunbS/huIBVNvopEoyG7CIpBnom
         4N0w==
X-Forwarded-Encrypted: i=1; AL+hErG4l6i11tQkIv1nriIksZkI5PXkyWSYwaGM36uKrPtFrDNSfHYQMNl537C08eqAgjeczCHxhfxDq8HoCUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lz+lH6qTxRUrSwQsgo8Bla0eXx6VPA3R02J3S+O22FAa8ziD2
	0A7thZ4I1YSEUOrIVBl4siyB7mw4DKru0GbOXF1YCXxJLKmdIVpL15WfhswIGYBGElCTu+8I51F
	oT38Fjd8d3nEGVpzgmS/BtDJHhAapHjMxoiGiaomhlXarfSX7aLB3u19YY49FTTISkQ==
X-Gm-Gg: AZFdTZd5mNJ3i5DKcULMkbVL7g5yFtRkqahPxrD8vJucrUEeU4pZdhLsvwt4oD6SdMX
	yBNcrqEzzKHc2mFiR7uycUc/dP1ECe+O4LHyW/heYAZElz0xU6R8DBMiZTeSKgE5ghevYAFnnAy
	5izXDjZ3chHlFFnxtriiWmMCADkJQgXzZ8E4EsRMQSrVctztKxx7AwJZb2mf4gmiiLYjmp03LqI
	OEZcTnd5jkBywHwJkmjhGjHHwmFil3ROf4b5t3XYFLVfLdm5TmdfkajydbV0IzHq6yDD5Epx8xF
	MgXFNaHRrTy+cxO90RBIGevGOBSs7ivTiIKYMJ6CVR/lPviDrlRTqZsD/b3O/dZ70xWiZVktjPk
	tmPtbA+jpouk616GCJFm31X2CLsT8t8HyJdVuSmXNaig=
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911763f8f.4.1796062012727;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911669f8f.4.1796062012105;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm65367744f8f.4.2026.11.30.10.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:06:51 -0800 (PST)
Date: Mon, 30 Nov 2026 13:06:47 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org,
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, david@kernel.org,
	elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it,
	gubin@cmss.chinamobile.com, jasowangio@gmail.com,
	jhubbard@nvidia.com, karthiproffesional@gmail.com,
	michael.christie@oracle.com, oss.patchbox@gmail.com,
	sashiko-bot@kernel.org, shakeel.butt@linux.dev,
	shunsheng1218@gmail.com, stjepan.poljak@gmail.com,
	syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
	virtualization@lists.linux.dev, yigejiang86@gmail.com,
	zhaimingbing@cmss.chinamobile.com, zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <20261130130622-mutt-send-email-mst@kernel.org>
References: <20261130105008-mutt-send-email-mst@kernel.org>
 <aw20CBoztBUHo2O-@monoceros>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw20CBoztBUHo2O-@monoceros>

On Mon, Nov 30, 2026 at 06:40:29PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> > Sadly, a bunch of issues still left. Working on testing and merging.
> > Notably vduse is still borken, and v3 of a fix just landed in my
> > inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> > [...]
> > Uwe Kleine-König (The Capable Hub) (1):
> >       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>
> 
> While I appreciate that my patch goes in, I'd expected it to be merge
> window material and not go in this late in the stabilization phase. So
> if you respin before Linus pulls for further fixes, feel free to drop my
> patch. (But then please schedule it for the next merge window :-)
> 
> Best regards
> Uwe

This?
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

It's trivial, I don't think it matters.

-- 
MST
