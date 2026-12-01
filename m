Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144747;
	b=pPnOQL5XL7mSNjP0BRH1ZUmycOwhyzXGTKfL5a1he87yJkDCOhe/YZ3FVuplYIfJGSa9
	 vqaVBPVaFvjoe2SXwdc/Cm/8gXS7c26sgZNVqo1H41L0JBU3BHKel9kW/WQlr2Ajwi8W9
	 xt9WYat25VRGTzwh7TA+bXduTUTLZNJ7URw9dqhM0KNaHcJtp8Ys9srs55U8N6MhWbpCX
	 DShmnRdByBtaREllJox9K6wSXw+MjdGkgRW3NAOfO9E/HUx3rwTOoEW/QmVoShmCFVziL
	 QR8r4CbpzdkO6+SMAIBrvUwWk9+ivF/g06LYw/l5vWX6aSqAg6duGOBcVs5SwgVnDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144747;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
	b=f0urW7vLoIkwuluMBZzif5bG3V0lZYBc4SJkEV6/0J44B3AhEEKnFZB8hXk8mOGrNQqi
	 DhmtBxErPktIWAthTh7SGo9PEHT21eyPx+njjShfz4BkYIzfke/Kl21eZLUzuOTqtsKW3
	 qhGnYyHu9aqbMvjMPNjidIQ2ynJG/YNuQQZk/IY5V8rkPt8cB5wtxwbG+i+1v52XMAcN1
	 T/fYeFgn/NFhxYpcP2cw12MzrSva+UI2Z8CTBzN7HoDozAJ1RR5999gl7dZYHX43R5Pdq
	 MJuBfGYZP7T19QH9DoVA7FPhsjfK0hyKPoT/DBtVD9tJ58IrDjfF6S0/ITfd7EQBS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X7wTuNnY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WYkkNy8B;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1463C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1463C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X7wTuNnY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WYkkNy8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796144746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
	b=X7wTuNnYftRJ7JccvelF110yQM6zevVLjgofmd0KSuz5Swb4okBDnZx3f9vrnz+5OIIamn
	rgqJdG5ogqglA9j/QCxE+ItT9YKJNUBybGl96SyeETL2IdHIO8cB4gxoV+KmRoJhxSaBD2
	l2v+h+Y0dTRND1aIQtnuth+pcqRTZIk=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-478-35hdu_hGMV6UHztqAigW_w-1; Tue, 1 Dec 2026 17:05:43 +0000
X-MC-Unique: 35hdu_hGMV6UHztqAigW_w-1
X-Mimecast-MFC-AGG-ID: 35hdu_hGMV6UHztqAigW_w_1796144742
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso60688495e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796144742; x=1796749542; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
        b=WYkkNy8BM4WJm6xVdPmAGSseE0iZR+Mk0pcHQimD3m2SfZGnBvARu83Zeg+Baj8lCl
         sOUyBp84yJ+x+xPpSFG3yCkOu7rk++g4pNi1Hc8gNi/heL8gtSlelj0jF8KJZK/hxQUa
         6ynxIhp+zeB/6Kd/YAk43WF++APSizOBYFiiOKNz7tsJzwyxW9fQDWledt051y5TFUsk
         jDq0CljYWa8/bQASfYJTDI7lwJ2bjHk7deqOeaa88hAyiJw5ocfnB3qKRzFU3X6ebvlE
         nwqNG+GcjA/WFRLIqoK6Z0y6+ntTv6IMcL3msdNjcAdZSD2wL/+gpdu2dU5Fg/D2mZwU
         1h4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144742; x=1796749542;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
        b=wsAxQB3UQiKDW9vArwLejDaDfZz2dTIt3k9ZvYgdJ63MGcwmewmBt+bwDISmfDscvP
         RwkrsiolIlK3nFFpjUVVswbNAMkszk93vRGUfugMeZcrh1xa378NCShBBDD478z5z75i
         RQLw23lY2QIDPjZL5cpS654NzQrQ4MSRBVZNz+WkLpoOyhV0OET0XDQHA2w/UAxRzxEe
         MpEGILLsRekan9URNPqNMg0IGIyyIUFCwrTootZKy7il3JREGFM147HTxUro5LVwG8yN
         9TTijSnI4srKL5tcAPHKL1InXJJANLMMq8z7G4qr/KdDIbL9Q0SO9NyJDYlv/DD7fO+C
         s3Gw==
X-Forwarded-Encrypted: i=1; AL+hErE4573yJGfk28y5tMsPnMs/zuVpwoWXKnPriDVc0YdkdZecKD5XwUkR18lYyeVezxDSSnG/KXvy5ZS0BRE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WS4OV3h7kOhwXDsC3T/FHPyhAxV67t+OftSIgkdKGwweOsKBy
	v5HjF6E4yOCnYOvli73Zr2SSWvjZI2PgFWIyGAo3alxY/AsfNdeXY+v3xmq9DXv27Ox+e0BokLd
	v6rX6RYCY0mH27htVUAEjb/eh15BsloFpgsL4HKCOxgeZADJLWU6VCYwDQ88S30iSug==
X-Gm-Gg: AZFdTZehBASnXHBzMqJBICvbK10Rsg3bARd6WQxwJ5ndiTSLsold0kIDnFScPPodvy/
	kqyXxhPKXGRu8dFYNDWSJbd4fA/qZNCvihg7Vv8yCecdlIBztIfhVpUtou665f2REXXQ6GAMk+R
	hhMCUC1zkVla7sdcBb3L2ZrFJ4i64O2PqiKSVjiEqHphE3KlgsL/1ujDcSVw1AQhSL8DTM4mnOA
	LNm53aG0DC4co0pfA+ivocZXGsLam4oH1hR/8QCurpodJLvpMWq8MjWpeQ6g/6gmOTaHhMbSGim
	Xnqwz06Q5l0i8gyhczrMSVHmcJRsvY5RAEFYJySJ0hCsB7896E9Q7FUhHWDbHkkfhP955Ag2cCq
	+qhf0FiX65Pc/0yN7loV9T3rpw4kF19JRLZUvUaXl6PWjsiWjLv70syyb+U9QgJmBXSbfuu8aQZ
	P9eoDQKowqiccyoA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr739744565e9.3.1796144742332;
        Tue, 01 Dec 2026 09:05:42 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr739743885e9.3.1796144741883;
        Tue, 01 Dec 2026 09:05:41 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1074056465e9.3.2026.12.01.09.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:05:41 -0800 (PST)
Date: Tue, 1 Dec 2026 18:05:30 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
Message-ID: <aw7-Nh5fEE51GYNy@sgarzare-redhat>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>

On Mon, Nov 30, 2026 at 01:59:42PM +0900, Hu Xinyao wrote:
>virtio_transport_close() takes a socket reference and schedules
>vsk->close_work with vsk->close_work_scheduled set.
>
>Once a worker dequeues close_work, WORK_STRUCT_PENDING_BIT is cleared
>before virtio_transport_close_timeout() acquires lock_sock(sk). If a
>peer RST or SHUTDOWN arrives while close_timeout is waiting for the
>socket lock, virtio_transport_do_close(vsk, true) sets SOCK_DONE and
>calls virtio_transport_cancel_close_work(vsk, true), where
>cancel_delayed_work() returns false and skips releasing the close_work
>socket reference and removing the socket.
>
>When virtio_transport_close_timeout() then acquires lock_sock(sk), it
>sees SOCK_DONE already set, skips virtio_transport_do_close(vsk, false),
>and clears vsk->close_work_scheduled, permanently leaking the socket
>reference (and on OP_RST, leaving the socket in the connected table).
>
>Call virtio_transport_cancel_close_work(vsk, false) when SOCK_DONE is
>already set so whichever side runs last completes the cleanup.
>
>Found during a GLM-5.4-assisted code audit and verified manually against
>mainline; compile-tested only (not triggered at runtime).
>
>Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
>Cc: stable@vger.kernel.org
>Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
>---
> net/vmw_vsock/virtio_transport_common.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
>diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
>index 1e762a4..9dade6e 100644
>--- a/net/vmw_vsock/virtio_transport_common.c
>+++ b/net/vmw_vsock/virtio_transport_common.c
>@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> 		(void)virtio_transport_reset(vsk, NULL);
>
> 		virtio_transport_do_close(vsk, false);
>+	} else {
>+		virtio_transport_cancel_close_work(vsk, false);
> 	}
>
>-	vsk->close_work_scheduled = false;

Why we are removing this?

Thanks,
Stefano

>-
> 	release_sock(sk);
> 	sock_put(sk);
> }
>-- 
>2.43.0
>
