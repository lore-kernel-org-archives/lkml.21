Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302352;
	b=f+vy0ik/LSyGgWnhuYb8WeNE04hFkIUnnlyM8xbAlSyI2koVWTmsF8D7b9+atAsNtctL
	 QSvPX1U/MqTUQJ3PaxbUzyq5Y/X0M3ijM7uTCdaHDEKt2KqRMVCpkH7LVEfVC7ICPa199
	 aZnD91RFFqLKQvScvt2RLSqKQr1iWRWhdBJ0bOFs08qqZ5CpyO233s5GrQj1AOGTPzap1
	 T40QDf/C7bSag+8HAkk0XuCPRM5CT6vqi1OnA3NN0l2/9mBK44OmD1USNuJBdKJNEDP5A
	 hgWUa8tycdmHqP03Lv3tg0yPw6bl5KQd27Sv4o+5UMhnXrQVpCb79glTkBBiBY+CvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302352;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=TNFdT8mAwJM1s0C6PeepCDmM/cpnraJUfTNIpS0wzpekKOEcFCKu9P6FdphGdTrpxV4r
	 fBWiBvjEvs02egY1UrNdFj0lLdy8RX+3Ycimq/Y7OXf+bzIRoX2uAuJbqjRjmJqPDOohU
	 erTklfltkfeQM2DnOYSg0YKK9tlgcG6huOycBbdCIPdmCeFus1dpV4u54PwbZ9SLsHoc7
	 OQGqhhErPrG2ysg9qlJasICvFYPVUv/vrLpF7HIpT1MwZU7+JbYIOUxCn/qHo9EVNXy2b
	 gdJAHUD3qLbLvFW+F8kR2xEY0LCVUMKmIehPqD4zTFcovivZWxe63/smAdHlsrs7S3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVw5eDhW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GGOACrxb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B37606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B37606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YVw5eDhW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GGOACrxb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796302351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=YVw5eDhWiwUVcCHzyymv4GemdXRwqWYJTExnt5XtDmt7/PoMtTC4W0SFq1zuH1JyXsoO5q
	nLAj5XqIEWVeMjNzeT+iueEgxvOUeef2qeP/D1OvYvlHF5U4c3+L33TbQqeCV86pJMSkWS
	Dc/dsiyv1+hepsYqV5X39kXu4J6F4KQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-JD5l6TdMO_W9T0Shy6_WZA-1; Thu, 3 Dec 2026 12:52:28 +0000
X-MC-Unique: JD5l6TdMO_W9T0Shy6_WZA-1
X-Mimecast-MFC-AGG-ID: JD5l6TdMO_W9T0Shy6_WZA_1796302348
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-49953abe51fso101576265e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796302347; x=1796907147; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
        b=GGOACrxbXoyxxoBwwMXOB0ugWoeSyhiDo1wemi9eWraVeBXMYN5mUq0H4uyw3fx3wk
         AZ+so4EyNfWLjy1ApW5N4lL4KJXNbjZmGrraz5ErKCzJ+q4bzOyfA0w8pbEY1SQ7MvPr
         XAr03xCt/OF0ju7Jt4a/8zRhtzAHNv7GleSPqkQ7SSqkMXfagRwuHkCz97zIW2i5sTk0
         mVYZ8KfheqGSHllMkWSAyuFDJwwQEHlR0yfg3+Gqiq8yDXbwIOOmzvqCpnCrD8iioGRf
         Y7ZLeiDmxkU8ZCylKxvp7yBaGA+cv3hlCvK1vYreu5Nt32ZKt58Tw5ioTGW3SOPBCNzU
         4lNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302347; x=1796907147;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
        b=BX7PFKR5vGamR28rmAV4kq5WvLdIe5dpJ6ty+fV07ko+QzAo3+WY17V1YoZHa4h61R
         6wTSd+JEgZnHS2TpjaaMbEtVQLxpQ1Q2f21FO/himNIgqtvIE+jQsIyMAkT8H/SeJztQ
         cZHoMYsAoLgXU0AHqqOGDXDTe9jcEE/rDNVwPUs2WmA+Hiqz16uD/u1ZRIC2iOAndElr
         s6MYbcttS5pbMQKqimaKawA2otOmnUSk4bNXaKfRNKEjP1TRSOMx8X8nxFXLoCGN8s0M
         wJx+GQmzID82L6/wnrDOWLJhE+FZytDfv40VyfNWp48QjzArzhcnK7zzOhCnTu9hj8bf
         NPuw==
X-Forwarded-Encrypted: i=1; AL+hErHVIXOgl0y7aDfl4stDT961Xg3swrqmSLtmldkwgnsmNAdNdBOWI28ISOWj6ucg8SnmvVvELTqpiYBj6dU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rCUHZr+PeQZiPNd1v92Kqw0PnkDR88OS7xnwt60rN0Y6hMZel
	44kkn+M44DmpwtRFET/nB7jUHC8u7TM8vgmn0soZoFNflw+m3lhgpehGSCK5uyJXvi8l5XGTh1z
	ZJoCLO9hMsZmvv9aGt4h1MgMIxQpd7IYL1wh/uGUpkju0CD/DrzKH3QHZ5GBEfDz4ZA==
X-Gm-Gg: AZFdTZcO4AJQdYfuOJ9UMLYXcoV0Z6dDefJKTRR2pLfDBjhG3I7lHBjF1kBoruv746K
	Y8AUSFJWFkAd2iavNIvXRNmkVCtd/km6Zy3ExbKe8tGpXFTFRGm2OcIpKvww62jti92sM2uUx6r
	iGGUiBy4E+l4gV5T5DFqW6Um462Yhf6N0rCexUh/woS5RHnLBlGChCJoLUjKDfQkBCGHn+xfo/t
	MrHXpBuZK4y6zDn5/QB9L/A//zcqX+9G8B6OSNgVlS9enHhz71ZFAOiUNQ9YuJ8w5Mlx1XufB/8
	lUQWkqhKhT66v8ddmNIp6JWqb8Yuoo5gk+woeDttfRHCoJMVOlVSuudB5hgX+Z8USSAqF4vDhPQ
	yVx/droxCKZ+mqfELpmlva2MRNP0aJ8yVAm8P17NB0Q==
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847715355e9.1.1796302347489;
        Thu, 03 Dec 2026 04:52:27 -0800 (PST)
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847714625e9.1.1796302346850;
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066414sm71732635e9.10.2026.12.03.04.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Date: Thu, 3 Dec 2026 07:52:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] can: virtio: fix NAPI stall and virtqueue use
 before DRIVER_OK
Message-ID: <20261203075217-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>

On Fri, Nov 20, 2026 at 03:56:02PM +0900, Seonghyeon Lim via B4 Relay wrote:
> This series fixes two issues in the virtio CAN driver.
> 
> Patch 1 fixes an RX/TX stall when an interrupt arrives after the START
> command but before NAPI is enabled in virtio_can_open().
> 
> Patch 2 calls virtio_device_ready() before the first virtqueue use in
> probe and restore. Without it, resume hangs if the interface was up.
> 
> Patch 1 goes first: without patch 2, restore hangs waiting for the
> START reply before it reaches that window, so patch 2 alone would
> expose the stall.
> 
> The interrupt handlers could also use virtqueue_napi_schedule() like
> virtio-net does. I left that for a follow-up cleanup.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> Tested with QEMU 8.2 and vhost-device-can:
> - With the interface up, suspend/resume (pm_test=devices) hangs
>   without patch 2 and completes with the series.
> - With a temporary delay before napi_enable() and continuous traffic,
>   RX interrupts arrive while NAPI is disabled and napi_schedule_prep()
>   fails. With patch 1, NAPI is scheduled right after napi_enable() and
>   the RX poll runs without waiting for another interrupt.
>   vhost-device-can keeps sending interrupts, which hides the stall
>   without patch 1.
> - RX traffic and repeated down/up work. No lockdep warnings.
> 
> ---
> Changes in v2:
> - Add patch 1 for the NAPI stall reported by sashiko-bot. With patch 2
>   the restore path can reach it (Michael's question about callbacks
>   after virtio_device_ready()).
> - Patch 2: describe the callbacks, add the hung task trace and
>   Cc: stable.
> - Link to v1: https://patch.msgid.link/20261111-virtio-can-ready-v1-1-0b4dd020af0b@naver.com
> 
> ---
> Seonghyeon Lim (2):
>       can: virtio: fix RX/TX stall on interrupt before NAPI is enabled
>       can: virtio: fix virtqueue use before DRIVER_OK
> 
>  drivers/net/can/virtio_can.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261111-virtio-can-ready-85cefff06a84
> 
> Best regards,
> --  
> Seonghyeon Lim <forfortuna@naver.com>
> 
