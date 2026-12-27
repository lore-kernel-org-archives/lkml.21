Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=fdzDDpB5MbnTQyh4/ZVMVidbFx1E3jw7mQ5d8N90t9T8sjrpbDurt1LHR4bKWEpEEN2R
	 cXluGmA+fYiPN2yupmgQZUwyezZcoD0hI59IIk+oy4b06nlguUFWEUikYHtDP7o0JsaRM
	 3sl9WQ2AKIYElCIxcPHRQVU4oBDznV3wc0T2knz8PIfqi2MceavooerWapD1Qy2PVbski
	 zFhM700AZbeY3EMLc8lGklF0PVpewRXqaVFu8now9xoTTe5Ekyc3NvCVMsiDwGhqLwRXP
	 NnQ0r6b0u+R1luxixklZ2F0MiWUHFm/TcOJ54PtpI00vv0id/AdtvMcnvYLRv6e+mxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=Z4LdYDIrQPqrodVX4JEhlsxlffQOQV1XjvGzecKhxrkMoamTHMqQ85/sjH9aUHgpQrOm
	 d1/I5pcN32b68ndWc6z5Fr/nPWK+M72cizUrKPFPxCxIybQUlB7eUVN9NhJEvEUZVpleR
	 XvP8XxibVKlH8/UKUk1eqiOqH7aPKxDLpPZCjMuiMIBO+sejYUOj+t6zdpsbtAiHBNfMx
	 es5GMp+jcmtIJhG+OVAsbSF0bqtUvErU6VqVicCgbSrseeZrWgSPl/AZeRRI+/JoTncX1
	 aIjl+vV/qEE0UQ4Wh9MMY/4sch0raLZ3ejI3eTBIx7cox4fBYkbsYlcuvAjHiEPExBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BDF606A334
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BDF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso36331655e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=iv0fnDO6nWqlzxf2nJT72xJ8AENP99dVNVb7kDZO4CzcF8SgUXEKO9IgfH0U98BeJE
         Lq2Gy4eQ0GTHF2T+Ih2sPRUlKniES6i4QzeXeca3P3v5hgSpXc/6pk1nEF+iDzfo2WPX
         hl0jBalN75q6WeVWG+G7ViDOj69v6tEQVYgR7csMnNYQFWG9MwqNrmmPSCxsYsvxrVVm
         NyVSHHGbJG/KxccMdiQ/EXIsBEQhcvMvRR3XEXRYxgT7eZerYbi1++h/yAja992llljV
         /o0+qm6NLwJbYsyLaKLEO8Vw+X2Z6OScfezx4RbA/6yJgRRZB6lqZvGhfbYPkEf3oROP
         BXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=DqNNNuICzhAjpc0pJpVj4D38DNQ7wyLMgRnY0WPaqYtgWtxUWMj8YcVEP376b0uaK+
         gAW06y1G/HtMfXy+MqoChKNaoTtGIbXqSD2JB2mUCvxa+S9B9+lzBlLnpY6suCF92TkX
         DD2v/PGwVZVN4x3xCxWZY6RRtpHMF2+RE1MR5idS+UaTz73PIHeCere2Jbe/i6jUY8sW
         Wzh18D0u/H28zg/F7OHyJdLdtASKm5PrDD3jMCvYvUXDo7HoWSr1xNWfYQ6b4IGkuVQc
         8y0pPv7uISqZpx3hubWwIm1MuFkWajql5wPZk5lLV+y2v49crxkGzRmuuAfDuAIM6mQu
         +Hcg==
X-Forwarded-Encrypted: i=1; AL+hErG8PS87sFj6dtkvEgHkmrrrroPRF7ouDOGKR1yiby5zuYDxBViG+ezezkVFOrIo6yxhP0KYMyTgPRbqiMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjaCwBx9Ro7nBrncD6JYrscLnjl7XCeZzfJGPVCKIaDt7M8apy
	cDaepJ+mhVSANOfTW0lg+k4y6PsP71uLQels3a7dUB1hb7fBhcSzzSHZUEIHL59wn/E=
X-Gm-Gg: AZFdTZczZVIgDZFxCpopEHZX4L41uKciVHoO8Pj00N0/j98SOcqag17wJ4peYLS3edK
	G5HIu47oSzsaytsRXgU4SHBnE/o+oNkpJd82gLdhObWBLSLrWZSZHhkPYKX5fbzVRfeoMuqnDgM
	16ku2qhn2VLGClk+XHFvT5XyDzpDX6a0FetwFJeJN9lGLIobvSZj9CFp2WGsLosA+Px4NKWxFiu
	e7WeceaEn8y1uA+99RM5LjDTQUVPWhq7SiYYtAR/ngt6IGOAKg1mNFw6BMk90HFHRGsmt/gcHct
	ypW1jsUTtpWQS8wn23Ve1X2pBqMZASJ83wdyk/M8ljJI7VxR70OwWkyvaTI5UldNi6jtP2EhvGu
	B3lRo+V7lo1FzRMuv63hGOteWXNtf0RlLcsR++f2Jr7exvA0eBr/Cr0udUf48sS8/1/n0ChcC+f
	vRbe6iPnVX5DEABz2KepQG2Z/TDkx18d9u3Mhpp03Aa5STSB8AbZ4MITduh9uCbYv9oF57jrWFd
	uZVNB1bktCFQMjF35Eqr2fTegp2UlqrBpEr42wEbR3SvNQUI74Vix/AgapAEixg/SGs5wEdHxtW
	OjmrFnUUv5Trt8hUuvZhapHtlGqkuzXp385F9YpgKbpoYeL/5h2qhmBg
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
