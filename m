Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587593;
	b=DGJPhSp+IwD3UUZiorFmkcrYu/2e6zno0YvXaRenrxBiqvRNjQhKdAmqv8i84d9OOQU5
	 9qINZCQP434sVepJr7+tYViAeqqbgddaop4tap3MzphFXz7YgEORe2znq4WGs8mdcBCVq
	 K2hpNxkhHt7BkfkYswq4XZHgRkjrpcuoLhr6U63EkwgGBiIfp6PYi6ihH0QOVl4GOtiWv
	 HpbdiNsbtH/mDAENxLdNs7chhv8xw4/JxHpvRjAvj3OZLQLPx3StjpB4cYFjU0JO90/0T
	 cwluUnxKNajIn25Ms0a68VsbpIsJAbbF4cUetXrsRZXHMlSO7ncp4Tkavd7iNiKdU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
	b=nJW18n0YH/OL+bHICjU9h4n3H+Ygu//o+1YNVlvMmUZJt4UIOblJrN+DPoenS0ttDFjA
	 l+s4aXHmWd70HWMMkIMmXd2HIsrSjzGtWM56azXd333vk6wb6W94euUnLVZUrkrxVvIxq
	 q+F2rWIUcia4tLS0tqpyYaEljrylq01woX4TIywjAwar3Oy3sEY+oJdNZ11YwTjUjl0nF
	 H2fg1bJ6qmlRRJXURWIQQsVHqDuEjJczxEOciarMbML4TaDY/ogl8iOVx7wE/yMgJMbx7
	 wAq0h1GQpV0dnquCbPYnJmRYc1P5rfn0j14dkxfs78mDHiGuNu7y/EcEcAEvVE7IPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tsGce0Bq;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BF8606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tsGce0Bq
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1397893f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797587590; x=1798192390; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
        b=tsGce0BqiUsGvPZmxqPKbypaykBK80sWS4RXic1Da2DvIKlS6ouSASVz1e9DLwIZba
         ryqqh64xo52F7XoH4DHjNcKQedPrkhQWfj3+cbrzoExJGMA7AzRaoFc5KFgBvYYcluJU
         ABKOUXyqTkKin2L/DbnSpNmbwjxo5maxXTyHS4ViNdgneRykGDLd6n35+oMoeKNzeF+j
         TnoLf/yDVpgeZveLdlkZMX/CsX0HGYwasfix06YTX1NwVLTehnh9pUkwPDqnhC4hzKDP
         BtURhdjJ1OUSoCDOb1doF4QM5teV+K9jaPZZBtbCk1dHQnAlX8Ezds8Yjlo4bl599xt3
         bkAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587590; x=1798192390;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
        b=Ar7JDavXSJGtPEXh7jdcduSRGJWu2XJd45gc8j4wGvQbUbrFOjJpmw+69onrYLaSsb
         v5qsyOMZr51BI8FS3OQZpUkiUfxVNMFOvqcfC0zpaV2z8+CGzKte4MYBphqy6sH4mQ/d
         gra7CMYinURjDVVbGrsBikBQAnYPCFX8MaEB9ZhUVbf+U2o4ZINbcZUP1f0UtzBTZb8D
         4GngXAcFJLAOYHh9tumG+IsfnCjoRWRzahYSHFjPhUwDgTo8dr09yi4z+RNwX5166J/5
         cYAdueId0ufOuV+DVZmdmOah34LT/DUXEnjW21XAQySYOLontbMRVyjBQvh2wxHPfyyY
         xeVQ==
X-Forwarded-Encrypted: i=1; AL+hErFKfBNr5idcAl14/20Jf3W0Jc0sTCc1YimwoBMIANxlx475k5GZTGPjHEGbYXoIrXqVvPBsjpvO7TMhAZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7+k3/tJ6WBgiKw4IiRSdQ7MXGS+nDQCvUxdcu+ZA/pASMqry8
	Qaqs0wLVNoCY5X1QEgjw+Go/J6bINC+OxTHHxFR0GOwj/9N6ZQO1QoD/WlMjnEHT+EG7
X-Gm-Gg: AZFdTZeObpgtFy7L4+7JPA1qRv4RhynSV5dQq8d7dYY4y2rYTtXayojNeL6vlDPqxRG
	mtd9aTqcJ2TrHFg4XTflB2PajYDG1oWHQMs5GS/QOKP1JWr7KnoqVcBWCBeLHMK5Q+muRqwYUSJ
	0OctFvuG7Vh/EX1PTxe1Wof3ecHSAHXG/eCX6k3B2QPtIpOoq/+759XxXeCBVrIxFs4wtRk2tbD
	3wcE1caf5WXU/4Abx/7JhBaraa9O/dXp9C5kHcI8g5MOZPcX1kSohddj+mMeWed6g6HgkvBTIlx
	nLWcRCni88QioqvPpPoMs9EBXz8IsiBzJyuNW5AmIcIeUgO1n/AB5wH4LJCsLY1NuMB3vURBpvO
	drQzWzcazMdHDvZ1sL4l3p8SNXoEipjy2WgRK5M0JnrgjRkmNKDg1h84x+i+MXw41chl7oTMmaJ
	3aSpoAt8tl4WiAqPYrgGSCyf92qYv80D8fz0MS1uY6fhBUMzgmQszyhpldcoWbh5LWcZ7WmczJI
	RpSmGRABpzbJxH5FiF37MacxxDj5swmhy/ev5i9suxOcDkaVGgvZxZRE9BEtG1+99/7JzifL412
	4o07t21fnbb2PHjPfjQnN6h7Q6mFwI0Iauaq0uOjD5Z/RSvbnI/y9RGVOfpbETN9AHGcFchypEN
	0J5MkbFGjWQ==
X-Received: by 2002:a05:6000:250e:b0:4eb:d1b:e51e with SMTP id ffacd0b85a97d-4ec2001b027mr9152446f8f.34.1797587590176;
        Fri, 18 Dec 2026 01:53:10 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19816723f8f.19.2026.12.18.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:53:09 -0800 (PST)
Message-ID: <cb091a4c6d757cf60c581eeb318a76acf78754a6.camel@amutable.com>
Subject: Re: [PATCH] gfs2: hash the quota id instead of struct kqid
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 10:53:08 +0100
In-Reply-To: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
References: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Josef,

On Wed, 2026-12-16 at 15:17 -0500, Josef Bacik wrote:
> gfs2_qd_hash() hashes all the bytes of struct kqid.=C2=A0 That only works
> because it doesn't have any padding.=C2=A0 If somebody makes kuid_t
> bigger,
> there'd be padding, and the same id could end up in different
> buckets.
>=20
> Hash the id and the type instead.=C2=A0 No functional change.
>=20

If I understood it right, your point is that once we go with
k{u,g}id_t extension, padding can contain garbage after passing
struct kqid by value or returning it (or even copying), right?

> Signed-off-by: Josef Bacik <josef@bacik.io>

Anyways, this change makes code cleaner, because we should never
rely on how (struct kqid) is built. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/gfs2/quota.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/gfs2/quota.c b/fs/gfs2/quota.c
> index b2984fb7b35c3..ade7e341be3fb 100644
> --- a/fs/gfs2/quota.c
> +++ b/fs/gfs2/quota.c
> @@ -88,7 +88,7 @@ static unsigned int gfs2_qd_hash(const struct
> gfs2_sbd *sdp,
> =C2=A0	unsigned int h;
> =C2=A0
> =C2=A0	h =3D jhash(&sdp, sizeof(struct gfs2_sbd *), 0);
> -	h =3D jhash(&qid, sizeof(struct kqid), h);
> +	h =3D jhash_2words(from_kqid(&init_user_ns, qid), qid.type,
> h);
> =C2=A0
> =C2=A0	return h & GFS2_QD_HASH_MASK;
> =C2=A0}
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-gfs2-quota-hash-1ce700f487af
