Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811687;
	b=oX1JOsWwotYn7pQkGB7TsnmXWnpPWNHsGlxcfJK//A4a8p09P5hWL1ct2vUf8PLuz5SH
	 fl0y5qe5W4/4ECb+zKFu6eVyuJgccTHva5eb5dFfb1MUfPtHTlot8Dql58tXYNWGYupnw
	 sJZw08Z4Lqz89w9fr+aEzESBOlqS7E6EWXqc02u9jhgBYGColuBYTZdA/aql6VLax3BmE
	 gq81NCjdYeY/Jz9ILFYHQrkugjyQZ13MescXG6dI0wEDXdT1cMAD6WwhyYCvGXbj6zqXJ
	 oh22nSq1KxMQuM+T0eCjZWbJ0u+GzsZf2IBxiltKqmmT/2THnMfYj59lkpNjsHqDtZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811687;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=Oo2ljRB4SYpw6rjzprT97aBu/SqZzRZqRN5w1Ed4aSwY7lz0QwnUlLGzldi1uhqU6gZP
	 4qZ8keAnQj6x/2Pjj9odW3ANT4ju7yx5Zjq4yxED0gWcmjSJFm8Tq08/ZSmtw3+L6jalX
	 /T1NX5Xsw3evVmbE5fDIpdLknwfwQ2kxyFG8ah7768fsiVoL6IYWu61j6sm/Z8G4rnY3z
	 Fbe26iu8GOUln5SI7Ov7fLwV4WD7yLdLRQzrLWduKDAoWY8oROh8rDd5VpXSHOJuH3pjA
	 GXWotAyYQJM4ZRNa7GbO5s7CG4NK4rxsdTjOCQy6lBTsjaO1FfqXbUwrWqbxs1Is2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBEC606A6B8
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBEC606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=HpA4D+JELETYbNL2eZ8gNCgvH0NqUFvwySmkgq9//yQLwCV+q1uf2pTgTL0Azr/rDuiuOq
	xBBhkMAx5MCrUOvTpLjdi5MJQrjhLBTBZ5cUfqPrHYTPgXAo7IiqZJ704qyAk3kawHNFJl
	4IF7the0HXNAhi0i1rmg7f7iQzy597U=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-QQteo0_rMp22zgdtKWNZ-g-1; Mon, 21 Dec 2026 00:07:55 +0000
X-MC-Unique: QQteo0_rMp22zgdtKWNZ-g-1
X-Mimecast-MFC-AGG-ID: QQteo0_rMp22zgdtKWNZ-g_1797811670
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-49953abe51fso27017995e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797811670; x=1798416470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=GXBIqfLzG7ZNnVolM9yR1ybCjvA7I78iijUl3LWI+/A2dYNIiKhemcWGNLo6sKcmnF
         Ik6jbJsHo+N5jsZlbVJcJnGpUQHSmY0FXhbRR96d65iBYDTi3UUJOUmqhaKtJKhhxMFY
         EngqV6fEcPrvuZ51rt9QJhlYvxZKMJWlymwtK8YlQALRLRoE+V6N94Ik9UsG9LBCwMRr
         abUO4XZ3KdKfC+DLDXttbyLUTqWPGICfrdvNwHc16UsD9JMAG170idHEWpkTpVDjUgI5
         qB3ExP2xT1lMiFaBEqEm8yvaYHQgVUYLkYzDb6sT6uNRm1nm5SM4StxI9HADwXzaJBQ/
         9uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=J+E2dHWCV3ihqJ/Tb3fPDR1k0W2t9a1QSkdNSRgTL0yR9mbrV2iDOR0z6icJC02prM
         pWXtFgX43EjgaIbfnO0e/5w/HUMi8j7zQbPplTAKTtS0DXQ0pBl+Mn2r7bqIG2NqEsx0
         Y3VdGLC3pGqmG0wiXoMMEJSZnbdsvgRxy3AQoI+qUinwiKCQ9QPuVvU5k1f3TiVE75xZ
         +97oMryNG64ysx+33vuFjmjnpsRJ3Vt8ccBRPL4D8yVvLYl9NpXq0Rz+WQwow2tOXrYw
         FQO5jyksuvOujUprPQLenhjRnwXoDxmBnV0K5fI2Ha/heWVQ4gJkOx17iCeerrf3uDp/
         2icA==
X-Forwarded-Encrypted: i=1; AL+hErEY8oxiAg8qX6PFapyek4I6qRDXEWbGxz9e90RVaC+G6+b60Nc2l5SWNZHN8iTI5V/1uIp+hU1yS9TWpqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAkg8I1xGdosDC7Zh6UCA8RxdAFtqCrtX4iVDsJijp9+KM9B+V
	NnHOeyzpPYlrXUyjeXPIFPv4TdamAw3fGIxyxuXI8pwKokcSXEQ5awHuO+adguYEauO7tJ+X+B9
	ZVxZ3EA9K9NvXtDQGS1wb3fSIeu1Kvpz3jAi1Gg+6slibbaASlmVHj+0En69GvuUY0Q==
X-Gm-Gg: AZFdTZfsLBPyaBUvuORTRgoofvR3bDiByJj3RQXr76orCGDlHhQ3B/+xA1GQVxa+7W+
	M3/LWLzqPTbruGMGfmteHz6avF1v7MJ8fhEIJ06PYheXIQKjUFDzRADd8XteXaJSncLigPJjzfi
	6ttUqfEiB+LfMQ1zP5iPzUY3il6VUroHSuXpUEl7HbCzUtmrxvpyMoMp6FkoobFrhKdOQnKoOVz
	TMXKtNTWOdpYlSrQkEfCfnPoJwvOdRhW/wvKsq7C+sm69iBiIiKCiRzQyyZlll7buD7ya0OlcXk
	OhMMxtVJTDAeDJvetjsT7Eawgm7jjWDfXQcWzrxj5N/3fc4Y3v7THvhPp/4sC6ZV142sX9jSDX9
	XBQHGh9vqNEyVUFrS++ItAeBcJybOCRpUfgBDe+HhF8/zkPhn4TFb+w==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662385e9.6.1797811670335;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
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
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

