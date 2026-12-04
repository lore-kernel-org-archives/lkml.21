Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347476;
	b=4GDj9ybgCTYuFssAkytvSSkNcxu4nwnaUn0tHrjWoFua+i2mtp34CClFWl+6J/evLW+5
	 56kiqQOwbCYlpu7TN5g0DDBIArkIIGC80WRCPF4A31VewBoXS886zET9OXqfGCnurXc60
	 P2SQEN8a/AQpW2iJrKo6UY9OmXnZPm9oAo2D77R109ko7FgT87yzS4Vy0PIzo1CkraS5q
	 SiYetzSf/aFuokhNgHz5Wrf45Ydv+cVi9IVVme/RyNU9s5+9eXVVYE7drc4o/8SigZCdl
	 duVgOFJZ0bXx1jVF2pUO5qJ2SycV5wfq8UaKe12oOI6za+Ki+R0hpKkflS7sHz/PN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347476;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
	b=sUWmPHFf3KRWY3MSp2jUyCLSTc9WQQFBXI5yDLgiMKWoFitGLHPbat1HMLtnbR4N4T5R
	 INyB0gFe4ND6fehazogEyz6enQ7GHWOXkn2RjVBg+T6I/tmsZnAc12pwmWjvogND78iSe
	 padQnn9JotzLW9LOxvpeyVGblRLSek3hLLZUZu6biKz8VnO5QC/gbcqMe67PICIBECtdc
	 Ko7zRpvPS55p7xfWcg0zHHumDCZmjanLPBn8BEFyUgbTjVy24fZkudNQ8+fM0Bg55pweg
	 pd4t12B6E2bLV+Cn3ts0dOUiHItfjlUM8STDf/3+B+/ctHcnnRNdUGi7cTCZBpE+XrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=alymA5uc;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=ByjsSLo9;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54A9606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54A9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=alymA5uc;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=ByjsSLo9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796347470;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=alymA5ucmE2D5Tm/+FRk6TJWgIzi4XnIqZ2JvPg36lGFh+B6/ZZN8WfsgNdIw+81emNVA/+jd
 lWucJ17Eklf9Nf3W9PfEbqRCqDdSJuyNFXOLMRpq/g9vHRxhvx8yTkHpx9pX5aU7kBXIsJUD3FU
 zIDPjLT7mjtBIR9cN+5rhcg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796347470;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=ByjsSLo9YPY5iK4gQHoLqsZXK5xnddg3NTke5yPvFW1uA/iDr/+TzBPVNNF2fxk6KiZ1DnOa0
 bsCV4UiBZ0lNcMd2jjk6ld8yfzbKlKhTPKsxzgT3qImIWUyFa4DfDU81zH4a+ZJ8SQThzfTAucD
 4OWnHFp25/vipDKVumA1ZjE=
CFBL-Feedback-ID: 6b121642d6840ded548fba92:8b94c71cb29da36226994f08e1081ee2
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b121642d6840ded548fba92
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <333d391a5633f5b2e0d6b616c825a41d1fd65ac9.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/iccsense: Free temporary BIOS rail table
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Haoxiang Li <haoxiang_li2024@163.com>, dakr@kernel.org, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 	airlied@gmail.com, simona@ffwll.ch, martin.peres@free.fr,
 nouveau@karolherbst.de
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 20:24:17 -0500
In-Reply-To: <20261119041556.2837468-1-haoxiang_li2024@163.com>
References: <20261119041556.2837468-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Thu, 2026-11-19 at 12:15 +0800, Haoxiang Li wrote:
> nvbios_iccsense_parse() allocates stbl.rail, but=C2=A0 never releases it,
> leaking the allocation both on successful initialization and when
> allocating a runtime rail fails.
>=20
> The sensor and runtime rail objects store copies of the parsed
> fields, so the temporary table is not owned or freed by the
> subdevice destructor.
>=20
> Free stbl.rail after processing the entries and before returning
> on runtime rail allocation failure.
>=20
> Fixes: b71c0892631a ("drm/nouveau/iccsense: implement for ina209,
> ina219 and ina3221")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c | 5 ++++-
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> index 3ccdbbe2fad0..85fd891442e4 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> @@ -280,8 +280,10 @@ nvkm_iccsense_oneinit(struct nvkm_subdev
> *subdev)
> =C2=A0			}
> =C2=A0
> =C2=A0			rail =3D kmalloc_obj(*rail);
> -			if (!rail)
> +			if (!rail) {
> +				kfree(stbl.rail);
> =C2=A0				return -ENOMEM;
> +			}
> =C2=A0
> =C2=A0			rail->read =3D read;
> =C2=A0			rail->sensor =3D sensor;
> @@ -291,6 +293,7 @@ nvkm_iccsense_oneinit(struct nvkm_subdev *subdev)
> =C2=A0			list_add_tail(&rail->head, &iccsense-
> >rails);
> =C2=A0		}
> =C2=A0	}
> +	kfree(stbl.rail);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
