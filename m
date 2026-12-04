Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352101;
	b=Ca0fXzr/pR2pY6ingvQbLeUk5zLP+ZisFxMbBGTHYrRinS8paRXxVI2q3WnJs30n5EAs
	 627epKa/c9pk7mC/nTFBJ3uZR7BAKE6ItjEnb5R+p/s45yMdvgOqX63T3npYbbyow1h9H
	 v+mdnjdfw0k0iBrlnE+hY20D0uT3e+qTk7WauD+LL0MtHO2Qil9STMScS0jqLsQz4f5Bn
	 kjWoa9hA0tCH5OrZkYNCJ9tSJ4aMaTVtm9PFPCtD+CKZUu74nedm4TwpGaqKqqh7XgC7H
	 NnsqxjB/yfXNizW1uDE8Yt1a6E75ljLs+I0e+PieF0Uqip+VgZwlDmB1xMiflU/ip4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
	b=zfdNDQRXjx+zs2FXyca1X3p4eobNkGCyChbudsxkl52Wpo+XJ1Aj7KFpQfoX2qvzhvLe
	 46CXgu4BcEu/SR28aWYd6kGiY9+zkLU/UKTfsM7fLYUCzDUVwAFtVS36KDqlB5ONcriSL
	 SzFWAldan97g+eIezrjTE3GrpWbn0uD9TI04ll434jm5crolLjuAiLynciBhelt3zQ7vB
	 8ryWFlJdyJsfR1T02w3VptfnCu1uqUX+DGPd0b/VL77AmVfGkGaDbXL0ClKkFkshhCTOu
	 T2Ffpf4cN4WzmfXgi0iLTHHVm3bh9ZRs5FSE9y00pJgOGOtF2mK0R40jyF09+le2eZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1F9606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so4536735ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352100; x=1796956900; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=mrkO+HrEr8u55ww8LvvzNwFxvHxmWXc39IzN1Amw3KB4wOd7EIjS79KeUYUzSalzRM
         vqyLAzjILTLOko/Sgy9zE5KtqEC9P1NZBS8iGBcixrqv7rXkWZ7RkaDxFn0m0EDXjW/Z
         Xdf5N2VKZZLNh6wJbQReFqvdOMz0r4XOPDcPPvhbMbrlogeMEwU+hJAx3k9CfDecE9QR
         QjNuZ5ThJlIxNO3NSEGaRM3NlKKdeGBVFd6WCdjelJQH53yC0HngGicRkbvEI3wsaime
         LS8EEe+jrNG3hLOtFrXXLoTd6qBDG07hF5qZcFG9BtvkCedHu1ZuMWwMxTMHGEMzPiwX
         UoTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352100; x=1796956900;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=seHscQVp5Wq/BpUzmc/lg7vn3eGw3V0pCRekIDOwogo+0F84v8Yo3fqXhasQbEWnhG
         olM+XBtSm4/+SIp3lVZkGGA4UMq0Df3xRBxL3f4INGEv8L1fHGH8nI/qklRZ9eZnwoEY
         EEoGqAu3lW5gATpMUspTKAvn/uOwoEXNOqpZ6j9dPkyT3qu4lQ9BZqFaHafslU1IIHp/
         o0OTkGpR+oNZpYfxpI9qEGh1h63JkMY3fTQ/X1tFnYnVUK6TOSftBA4tamoE5PJGkiUD
         iShnA1aqI1aM/lMxpI/vV5c13jaFrFtjeEC0z7a9La7quEeXY8uFqvq5J2q4wB+TosYg
         XxrA==
X-Forwarded-Encrypted: i=1; AL+hErEmLArLb0XI9RqFZGlDGToZlxa9VCiD1u6yBlqFSFx1n9CRQYkroYz3oLJFWwjVvLbbGQlgyeSaj85ZH3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JFYP7BkHSsENteWHU83de9P4K8lGb++fMCUEvBavjex7/oenm
	7rffSUmShDXVvonGstJIeBP4N8ZYjA8EIFrkOYZU9jx8BuDfwAKylsjb
X-Gm-Gg: AZFdTZcTFCSvYjrkxcKzJ9ZkJEsLpida1WIhFLJBwy517VtkOU87Mo0dDRiL5+UnNq+
	KqJspjEc6wF/W6yqlPvuYXJSo/8e6F73r/zdunsRUzr/BxRsj4wndWv6MtodzT1K0uqV22XFabS
	05SvJR8ovjJwbqc8LhcGZfBJYeWOdD2CaUP6h1TPsk2M0HiIgAj/Zx1WV+KRcLhiSpQdekMEjPd
	KE+LawEkDVefoiW67qpia+QiFJ1wvK0GBixA/d5g+WBcLCx7IEA0T6/uRr1mvVIH0zc0y0K8qgK
	0rsOIKz5yQyz0Zaf9yVn9WWazeBrpCG/aVbw65mX0JJSPqpQutmN3/8zd1S669haJrO7Tb6K2Lt
	Mn8wMEBpBbxopoxfTC/0q/PQC0iSYh+QhLItrSbo6KL2Rd6F5L7mkys6WB7KjQ6HsAYeuD5R5po
	GredCBBnO9JWmAv5V+5f/RUSwI+vbwERw0fPvSjJdCYtG18bfem+VqY2ufwAX9+PHRmFQ42sIRN
	o8CRvcZMo+CzV+R+DkBbIZrasoMAvCL7DJXx3ASHKwIzcggGIOb4iMk+eUwrXYPhVTY5gh7PkGi
	XJnZewyiAEgW1nMADgKnqDx1GA==
X-Received: by 2002:a17:90a:dfcc:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b5e05533b5mr470529a91.3.1796352099684;
        Thu, 03 Dec 2026 18:41:39 -0800 (PST)
Received: from archie.me ([210.87.74.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb003esm513677b3a.37.2026.12.03.18.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:41:38 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
	id 037A442527D6; Fri, 04 Dec 2026 09:41:34 +0700 (WIB)
Date: Fri, 4 Dec 2026 09:41:34 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	mchehab@kernel.org, aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
	bvanassche@acm.org, takano32@gmail.com
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
Message-ID: <axIoWDmi87DtZbq4@archie.me>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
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
	protocol="application/pgp-signature"; boundary="PXx+mgj6iIx53kvi"
Content-Disposition: inline
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>

--PXx+mgj6iIx53kvi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 10:16:16PM +0100, Omokefe Emmanuel Onanaroghene wro=
te:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops the=
ir
> member names.
>=20
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.

Works for me, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--PXx+mgj6iIx53kvi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxIoWAAKCRD2uYlJVVFO
o85kAQCzrgWzR1Aclr/6gIbIOs0oorZ416VLiwIbjFtsvDyj9gEA3p5L3+j7JI0H
LpTecRx7t+yZbPa4iIaC33oSbDontwI=
=v2e8
-----END PGP SIGNATURE-----

--PXx+mgj6iIx53kvi--
