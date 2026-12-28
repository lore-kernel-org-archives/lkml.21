Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798483435;
	b=3n9MP2MdKUFCArKLEayyiQHU7cdRaSqs77RsBdP2UvqYnxDtq2b4eB916beXeEcJteNJ
	 OE7xIZt4kLFHcZgvDzwo+hLxAD2wPdEtVuV72jsGlCt6+TzB6WLGS1ZFIbDBc4fK5JTcU
	 N6jhOBgJjofosvEnXlqree1mZ2w0r6+KAAfzMs/qJkucg1C/U4xB+m/GlklgvyyZdldB1
	 HDjzfjBKwDSxRMJvO8w0Rp7/D2pwbRdhW3L/ng02EU2KN5u3ByIlL0RgIMRGlfGJO/3NM
	 7ZS9F8SYVxjUmrAqgEd/XLIUMVAF274xFndgzom3ULvfIxCXLg4XkFhkueygJ1+qL3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
	b=cOzPjmGjQV4g3G4nTihrKYjLFA4zAi2E0XNisibpfp3mTkTs/8jLfOsOKthlLFMMZ6X7
	 Ep5U2faeOhrZwc301pXMKvQxTkwDxLDzPa6yOquPxGDdwTD7L+ub4ztSdCxygkcgwqUed
	 nHt2O845Ndnl9onRfXVAYkTYb9265oPdd0sXXmsM7iVmyxd5wc0VHD6keTal8QYdgQVtu
	 hZaPKz2f+xyV6jsjQulpMJiBpyos3qZEy6EF2eDa3O3UEl4U6kCMyS416/DqLipji5iNY
	 FngVV1AHQPW6ZTeWSP/SFwlMQRKg0D4UFd58jnmSfLK05OhpM0W3vVB4FCtYxw+Ov4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeC76AMC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8479C606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8479C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeC76AMC
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so6278645a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798483433; cv=none;
        d=google.com; s=arc-20260327;
        b=Fx/9xOYwH0oY+1IePxqn4ePQxcamdLHAdGlXz7wMvwMbkaBjR5kyooNyYyIpizT3o0
         3q+psDyUU9BPNgDsEnVJv0jGTTQ3Jxw4Y0mrAbcZZpABuZkCYHO8nQMrGDWHzD2gp9jI
         v/aZx1rt8iQ8RX3BKzq1t0mMKMMZfvMr8VEu83FkEjWPtgXQ0qfth68obIL3q7AjhUdz
         J4Hx5923taauA+1uBaIVmAD8WBTgfHyZKV+e9Kd97P+MSjHW4zV26YMPQJ7O69gpqutT
         MB1fTHLResuolZE1hS7Z8jQxofNpqzbq04nU/XBzfHeGcUxs9tkONaVU9jt5CYHIIeM/
         jqEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        fh=G21A4aSK/id4yWayufC+c7EhNoygMnlhfXxal6rDsTY=;
        b=bphdyhw0kpuSMC2zV/DV0/Qqu80VR2PTKNf0ZlgyiE4sc393unGD/AQjtU24ixBO65
         JB1Z6DcNWUOI54xGK/nFGlVLQga4NCY1+QLheH7N9X2/cm0T/8miWeJl4f634KiKZ8W+
         f0uF8uKbNXFU+ONXfIY668OYbgURrPyDr2BvBTWMztZtmKZNeWrJj1zOGASeNy2sp8L1
         Y9HVLqPxpXE5vwHTKIFlU3f2LhZB22ceUpTA8WEfiDaxEtCWO88gc6RWS0X+ykG+ogJk
         A+B0gF9WxqU+aMOhOkRyS6+MDKWGi6kx6kEtCZaFUZE3Btf3FD9/XP6dB/bH96nrH9Xv
         8gdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483433; x=1799088233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        b=KeC76AMCMFigBMtLsuSYJ52HGxzqHOoGOljiGpU9B8GyzAVWG8gxGmxT+OZKM+p5K0
         9eYpgxXIBEjE4oIZ2B50ZkzGP5dtoQXtf5q+qYUlqJlPmIh/jtwbPrX4sjBeYvV93BaP
         H4MnLMZVe33jhDG1AvFKaTG2/G7eP8N080WdFmTprmxFJiVPrs6YyG/3RuWpW3CpiD+G
         U4s8FOqkBrxisloNsqBrmqbfMM1u2r9HoIOnoloXMYsP0wWZz3vaGqP7I786Z5Xf0mPH
         a0JWLFORzegytxDm3CcQUJkdIFObV7qHvdyr38WdrtfGGi5mV1n1W4psxMWTVCaGTx70
         70pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483433; x=1799088233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        b=dzZLwgYIMaajQhIUtpb3mwRHdW0CUqszb2BH4M7QM/RN/dAMKURUYocVCEj0tx+ov0
         JrhJNjA0EHI8N4AocetpmuP1udLAZnQFy2jelSfiX2qPW+RjfpvxgVNqLTq+L/7xIQgK
         v76cA9sYFhp9ICDR5kuGLF5asiOfz0T8OMB3T4H1ESDHpUERYZyX0N1S2daoICdMWK0K
         KMbRT/P6io9gNCb7VTvK0NnICC6NDfpNFvfDlSZWXk7t9nkIy0fraI9w0did4Jjhgs+4
         cqdpV2xFHXQPkxv/8FEWbk7Y8SULKkpuXVUDUsDm46uiWe7yh+N3tXN1m+jnVk7Q697+
         kicw==
X-Forwarded-Encrypted: i=1; AL+hErGjZFskdIvhJ48B0R3pHA5/zpRFtR7YjwOZWXxfx8zvng7U6fs3mF9O4+SaC1Q+NCWL+4Ctk4+M2KywmEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxjVUTe0v0y7Z66Lo4UsgmkKkGSSbKTaGJj3ZGBBYYTERAqM7Q
	7A3lef81CqufauZSvOLfYi9wcS67hz+upwLGfMcveoRT7PrfYb9jrxILI6o/y37GldzJqxc+gMs
	FuN7OQGlVtGTtLbdGkdsfxJg7Ow5rxI1jL0egrBEYbieG
X-Gm-Gg: AZFdTZd6Ryx8oP+n/VJKWCaNvdHCOXDqXCLk1l1FmKZCYq4ERg7TKhK6xymC/UnIjwV
	BdaQHC0uMD42QfTQ/w6YkgitL1CuLsVgFi1uWPIwCvl9p7CYh6EEMNkj124dR4mHWrmu3tkFcHE
	NKPFr2wwo0QpJz/BeJ0VNoLiAtcR686MtRL0P+xNqbz9rK+e5vTt/vTf2LyoN3oQcbeFSaPgDUp
	/s06fM0HkNK4TxmR7xxWVwASFpAP5kEBflJGSSRBL4QiKtoVXO7XM/EO+girHIYBYpdCJzNEIIU
	Ktum947Z1jppW3HDOTXn2cmvRmxcDslS4KoIc/UKzNnZk5W8v0gBh7lR1hjRV7wKbcZuhwrji2c
	y5uBWaQHVBJ4X6F4z5C3/hmteGHy6A8eLdaOnyqyktwBPFuOdJPXxTVIP6iwGZjSX1BsP7uy8R1
	xmB92/XosuKM3QWF0=
X-Received: by 2002:a05:6402:3643:b0:6d3:29dc:79e8 with SMTP id
 4fb4d7f45d1cf-6d329dc7b34mr9710830a12.41.1798483432696; Mon, 28 Dec 2026
 10:43:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261222153907.3967572-3-shshitrit@nvidia.com> <20261226094329.1977541-1-stjepan.poljak@gmail.com>
 <BL0PR12MB55057372AEE9B0438AEE893BDA22A@BL0PR12MB5505.namprd12.prod.outlook.com>
In-Reply-To: <BL0PR12MB55057372AEE9B0438AEE893BDA22A@BL0PR12MB5505.namprd12.prod.outlook.com>
From: Stjepan Poljak <stjepan.poljak@gmail.com>
Date: Mon, 28 Dec 2026 19:43:41 +0100
X-Gm-Features: Aa3M54oBXium2jnqNODTCe-KbsWyb_t_5PXwsBlOPYCnDRItCF6M9FVyjnviZDY
Message-ID: <CAKVkeTzadoeoQg9qONs91_HNwwrnr__PyLZ33GGdOPXWaczKjw@mail.gmail.com>
Subject: RE: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under
 its lock
To: shshitrit@nvidia.com
Cc: mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	eperezma@redhat.com, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Stjepan Poljak <stjepan.poljak@gmail.com>


On Mon, Dec 28, 2026 at 1:03=E2=80=AFPM Shahar Shitrit <shshitrit@nvidia.co=
m> wrote:
>
> Hi Stjepan,
>
> Thank you for the review!
>
> I don=E2=80=99t think this comment is necessary at this point, since, as =
you noted, reset and resize do not apply to the admin virtqueue.
> Given that, feel free to post your reviewed-by.
>
> thanks,
> Shahar
>
> -----Original Message-----
> From: Stjepan Poljak <stjepan.poljak@gmail.com>
> Sent: Saturday, December 26, 2026 11:40 AM
> To: Shahar Shitrit <shshitrit@nvidia.com>
> Cc: Michael S. Tsirkin <mst@redhat.com>; Jason Wang <jasowang@redhat.com>=
; Xuan Zhuo <xuanzhuo@linux.alibaba.com>; Eugenio P=C3=A9rez <eperezma@redh=
at.com>; virtualization@lists.linux.dev; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only =
under its lock
>
> Hi Shahar,
>
> I've taken a look at this patch series and after careful analysis, the lo=
cking and handling of admin_vq.info seem correct.
>
> I have only one observation: virtqueue_detach_unused_buf() is now called =
with admin_vq.lock, but other functions like virtqueue_reset() and virtqueu=
e_resize() reach it through virtqueue_disable_and_recycle() without admin_v=
q.lock.
>
> That is fine for now as these functions are not applicable to the admin v=
irtqueue. However, it's worth keeping in mind if someone later wants to add=
 admin virtqueue reset or resize support (e.g. for live migration or error =
recovery), especially as virtqueue reset and resize require synchronization=
 with other virtqueue operations themselves.
>
> I'll leave it up to you whether this should be left in form of a short co=
mment or some other documentation.
>
> Regards,
> Stjepan
