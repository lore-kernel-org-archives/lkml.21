Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297736;
	b=jIJRoe7Fxk7YkakbJ2DhiepeydKM7ivUW+78Q6+674Slo86Mlzh+eet7JPrl2b3DLPMA
	 PKXb/Cf6X7F422gKPAuYGWCOAxf2qQ2EvLvIUidNicF4IMO37cK7xfPPFIEsPJIu0XlWn
	 mUK35MZWj+F30nzIAVSkL6rbWM0PZRBuckh4+/EpbpqT9K+tCSS4FexMsMs0e8TaYsy66
	 6N2supZ/4wvIXmcxlxfXcGrGdQFVWzEXgAVV5B5QOQCU15N8EeitH40C89OY03gFUbrbf
	 OHcsqqzWIZcNlF88g7CUR/28GVKxyemw0Z707Cy5LE+G1XKWozi7ujpT/YSNGfbgW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297736;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=qgQy0McLiYJNfl2mJ/HIygOdMxuVQ8rF8JtUDEy3S7/d9Bj/kl6sa2mYcqr1fjEFOu5M
	 NHeF/Qu97AUpUyK76hSCdU6+n9S8xEs6qI6+fD37SvodE5yScQ05rU3MlW9fK0edepF0B
	 magKJezE+ThduT8YQJh80lZW1AfzFxxrpwjdKoVQZyQcbPrYww+2SwySyTu8Z/FnFLuHL
	 oQCus2Zcp+DQHaz15Sdre144PSp0Hz7qyjhhX1BHha/v9ddNMqpoCsXNONDrdf/W/1eyN
	 kVsT5PvOB1Fw7wUiBMoIaRvvgiv8O0QXTUMp6XGZDoOpDUkJODhXLgLRdNzraSlNFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="LR/ioE/3";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79605606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79605606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LR/ioE/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297734;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=NpbqJszcp+tQCY8uDZXV8co7feJo9+NeJp0IlBDpmfpa1v7K2595L1ajRJZk3D//tW2pTv
	xwfJ40YqUVhy7MahPvZ8uYVHaZBqbfZYVxEFOE/FkrVj1Z0jUzT0sI9QIkz/CLusOQUM/2
	+07WWP1Ab1xyOMFpWtzsE9xnpRJbhhs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-q6dibT-OMVq0htZJpnQOIA-1; Thu, 3 Dec 2026 11:35:33 +0000
X-MC-Unique: q6dibT-OMVq0htZJpnQOIA-1
X-Mimecast-MFC-AGG-ID: q6dibT-OMVq0htZJpnQOIA_1796297732
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so11644126f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297732; x=1796902532; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=LR/ioE/3QNrSVbOSomgwfMTWsFn6k9FOo+svtgRlDlnXl3CRpBOfBFFpVbFoJP9i8C
         YwXqHEr1PKxCGOQVe9uComDmKUcXHCYYUJmIGL5bmgiCau1gOy1Dd0dRV5Jao+2940zu
         dS+2yKANXlCsXIONt+utgYVPYLm88WDPzncH4MIm5gjpCxUrjSQ0EVOjgPCpDn9/vaAG
         VqUfW0344AWdAodInM+ZZtx9Gj72qNygWD8jNVadgABTO2fb5wEUdboScdgVOjL3e+2k
         Gu6rI/0abqDo6OH4jTKhz7ut14LdpmjPyvgmLLj5/x928GBXi2CaHRK9wsfAYp/NAqn9
         n2Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297732; x=1796902532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=Dm2Qw+HfGed6TW0Lpl+0oE+0r08SkgtsJt1JMWKAwoQ48HfgnnH6kHY0FzL0CP46TS
         AjRJkJvbzGeVytYXPipdtRnsK5XuVebjEgbV8XcB5arg7gRjK626f9aUGj1Kcz8V36Ez
         oVIl3k4BPLeeaw3mV90LpGLhLmM1RSkNBlFDj0vIGBEU80P84Zr8XvDZvWbDRhTJ9e0s
         9Bd6dw/nx0L/fe4V85EEBs6PeYqrpgWz+U9xXSslKhqrUDL+NtzjDhBdwaBFFS8Qa4NA
         ta7F3mkEySbB9KaTKiOXaJmX7TgpNNE8imDNmnd917iZkI+D1tUbvqdlO1BpP7UxzoXu
         PxlQ==
X-Forwarded-Encrypted: i=1; AL+hErEZjJp7OeHbaBNeProT1+z2rgvjNqfwYtFKRAObiDgRWDM71p9u1ECbEupzLPWzssLrSnWDhWeu2h24hWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x7zKE9Yxdr9oDhLygHqFETSZi+u7W95ot7Ttq8Vzl3hVdsrR7
	nzHy8IdOPULGaw6SUm9l+kySFE66JoMaaEuDTn3c+ZAAE6rwVkSGyoaZv+/2t6fXUKfOE4Z3BC8
	vpLz/tidkwcGyKELo3+JVKQddxwpDGEQ5rK2cvvxVuVPMmoovjCpw6LwdgMDVExZLsQ==
X-Gm-Gg: AZFdTZfDKIvd4fFR7WOy2iipsxds3Q+c/tiVCcL1Pqg0h/bwgpsrQAFMJ5q5Kgo3rAE
	gtazOu9GHJcqzpNC8EvX4bWohZmYgH3EEhcRiD0wSBYcEFL2txqtDaIR43SGkvR68GnEMHHMjnx
	kMYt4opMfYJxqETS6SWTxiLll5S4p9fqTn5D38HcE96nHx03cU3bK/eQJg/5aiPNzfJDZKcawW/
	XkPyZG5JBCkMJ+n3jMwuMGeZAgPgb6ItJd8VfOGI9HGVowtTGTovWQez4wJqiUtwUNGii5XB92L
	Gt7IfkU5qYfdHRkVga9xalx8Z5022hHIzNOpGpwrHExF3GZfTHJ8ZjMOMurnXL8MOhD3Bta7+dO
	PI8eU1Fltt8nry0NTfWnIH5H6Le2pyzMNsoJZaMUNbA==
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735321f8f.41.1796297731754;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735263f8f.41.1796297731174;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm104975835f8f.21.2026.12.03.03.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:35:30 -0800 (PST)
Date: Thu, 3 Dec 2026 06:35:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Seonghyeon Lim <forfortuna@naver.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203063458-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
 <20261203033538-mutt-send-email-mst@kernel.org>
 <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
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
In-Reply-To: <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>

On Thu, Dec 03, 2026 at 08:19:27PM +0900, Seonghyeon Lim wrote:
> On Thu, Dec 03, 2026 at 03:35:38AM -0500, Michael S. Tsirkin wrote:
> > > +   virtio_device_ready(vdev);
> > > +
> > >     virtio_can_populate_rx_vq(vdev);
> > >
> > >     err = register_virtio_can_dev(dev);
> >
> > But this means device is now enabled on register failure.
> > You have to reset it on failure then.
> 
> The failure path already does that: when register_virtio_can_dev()
> fails, probe calls virtio_can_del_vq(), which starts with
> virtio_reset_device() before deleting the virtqueues. The same goes for
> restore when virtio_can_open() fails.
> 
> I can add a note about this to the commit message if you'd like.
> 
> Thanks,
> Seonghyeon


Ah, right. No, no need I think.

-- 
MST
