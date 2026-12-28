Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472433;
	b=cNSJXEmj+2Ce5gjpCvdo68n71a1AYTIB7tFnFkp8vTY4ASdtyMk/4diPyPM7dy9Chpva
	 O+pLWzx4Rp4OQARnb7fSAOPlhLb66oIvD9V7nVyyyhcjDCMCcsfops3BueCXLmsOsc39m
	 7UN+kmRU6VUYW6Jn+olumN6bGTrvjPxeSUNS45J/64RgcPBPy5HIlh0EH2u64sNth+cYL
	 Ca6hC8wtL+lf5qkeM4ysjSWsyhrBHCI7DVfTdjQKKUpWKG9PXHCRAjeQ4xWC0jI8revJS
	 Nd4wWWScZIBIVrfEMHdWGd0qwr3nF3VRLBf7IfgzLIs8Hmzk792pq+GGTVBUzNekBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472433;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=GN+Awlji9fzl7Zw5xrCj+J3jIzlFBzav9ABpjABsEoJTR4Uca95+oW9CgeP1APUDIYjB
	 Vj4IMGmnn0MS7k0UruAHtSG2mHdCLjfDjupvtyIIGmuI14Ha1gc663E/jNulviK3Yc5wc
	 D3JJR8EXol/54ZyVJc7H0LQl0kPKOY9MSKHGD1rkkwHet/BZSUi5y4HWPo+XGrN8INuCD
	 vFCBG/JwEy0hhIcebdQ0OtnyNrZKL/SB80LmDrRGhRFEd72t+qk5rk4qguFPzjqGApku2
	 +sVHOpoRMjmGNaX0x8/2VbixI7Atl5/adra2QIFdSGIf2JUdi1dEOt9UOpTGzq8MEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KQSndYZR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E56E606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E56E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KQSndYZR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798472432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=KQSndYZR77iexr4KJnQGigtJnZNwuy1DzCZAhokp2t+u7U2Eu5Ra3gdraHO1oITBAr2vQY
	y/iQk85a0Uymo1e5LynvP9nuAKIT/4/dZk8OKnUzZFcUqv2wOymC8rGezo/BtvAYvt8c4O
	uxW/NasrUCBloZDB+0WGLUMkcsnYn8I=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-41-d5elaF4SNZSnDCbGUDobdg-1; Mon, 28 Dec 2026 15:40:29 +0000
X-MC-Unique: d5elaF4SNZSnDCbGUDobdg-1
X-Mimecast-MFC-AGG-ID: d5elaF4SNZSnDCbGUDobdg_1798472428
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-490c1867460so3320642f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798472428; x=1799077228; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=Hf4xFOM2bjokZECHnOxOpxkwE/hN1X3QKNYxybDhx7RNg3fdBDsVEegHcrNoQ81vYe
         cTw7MVzDxGLM9woUs2bZRyqqWuZgt8ZAy83upufL+3KDoaX7r/l3QfzSQ0nnTq84Ea+z
         7RGOB1BlYoASRu8TTw5MI4fFPuGEBEDEaslCi+o0o2mz4hxZp0uGpRDFRTmQCUBs/DyY
         J8PzC9MAwsBoGrclLR9QGDAedRTGpMoUfbxtRSDLV3+WNSDzAqi+p6COMtvXJ/EBtG0h
         pskBnGK77N9DpMJ3hjHq/HZYI6muhYrjKv0samMSr5ffrPC+CQueMrszaOYJI6JRGAua
         5zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472428; x=1799077228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=LRlKxqCZT3t8cqCna2bdvUiUXw+Pf6J1p8MmPI0lji2Frwcb/qZ7srxiqVd7ktjGOe
         JHnXQpIXCnmRU49cm5aI6l+2hUL3aleC4Bi3j+dzChW/qq1e0iCIk1FFi1QHEi5jRzYu
         pI0fhCKSNqRL+OwSdfBG2Wd2w93bhoNN17MTul8oNQxt4Ylt8o3a1ZyyqbG973s9y6vQ
         /Gy528WzeIQA0sYIFFIOBc1Y+ajXNF9HMJLuT19W2WhRQ0kmLJbK8SvKrpY4GzhBuN6o
         SS2fcvq+NqOCT9k7nUz77DqPmLkiKx/a4ll/Z1jNAApvzSILbTktpzeKI1tgYNquDt6j
         mP9Q==
X-Forwarded-Encrypted: i=1; AL+hErFA5oCbD/voTcuESsPiKKSgXgPKhkLuNazZHtKb3yadtx25KQ761fGkhYiRwvdJp6huFkppB+MV2PRe63g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIjaxISWu4yzhRqOz2YTALhQK3ENkjhHpzDVBufqSgZWW1rVO3
	WMr7DADCsPxhE11UiaS4Q8wyJgVe8XrO9SHKGWbTM2rUxXVgE08vzluWYCfmRjxJOWuc9Hmq5HR
	WN0x7ThSmA+wiSvNTDYv8A2ABNI0ggaPff8RXThZPNv1LNKUvANn222rTjWbnCI1u+g==
X-Gm-Gg: AZFdTZfn6QVi+8l5X4lUq6CwyPCdpS6A67Z4D0wAu6JEQOZAvdIDhR5G01tXPWBOqt8
	0Ft8IoExWaLJv0EATnzYdh1HgQ6p31J/dga8w++8MCZOOx5Ny0gHqPLrxb90DFv4/4M3Q3vwvzh
	jFTtVsCyw7LMmMUcEyQhavO64FDN7ibX7PCi5WMFCT33QebelZv96g08hpg+OHd9GcfXfwInuIV
	FrBcUuQTDf4mcmAOoc0N9sodN77q/6bb/32rECTZ7OADMph5cklEN5CsJ+DbgI4ZHuhb2GYenhv
	yBBoCcjbjcTk3/+WuTEHWNu1hu30tulxCXlBi/GN0D6w73TzIdxsiqbRyO970Nm7sCvpPaCSBaD
	7dzCDrocaMKfv2cTCFLbkr0nWEagjESIgTfQ81xgt9Br0Ex6kKyAxXOfC
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648425f8f.23.1798472428493;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648393f8f.23.1798472428090;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm2415209f8f.12.2026.12.28.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:40:27 -0800 (PST)
Date: Mon, 28 Dec 2026 16:40:18 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <azKC4sNaUUXhVsKT@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>

Thanks for this!

On Fri, Nov 20, 2026 at 03:56:04PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_probe() and virtio_can_restore() fill the RX virtqueue and
> kick it before the device is set DRIVER_OK. The virtio specification
> does not allow the driver to notify the device before DRIVER_OK.
> 
> In restore, if the interface was up, virtio_can_open() then sends a
> START control message and waits for the reply. DRIVER_OK is only set
> by the virtio core after restore returns, so the device may never
> handle the request and the wait never completes, which hangs system
> resume:
> 
>   task:kworker/u4:5 state:D
>   Workqueue: async async_run_entry_fn
>   Call Trace:
>    __wait_for_common
>    virtio_can_send_ctrl_msg
>    virtio_can_open
>    virtio_can_restore
>    virtio_device_restore_priv
>    dpm_run_callback
>    device_resume
> 
> In probe, an ndo_open() right after register_candev() can likewise
> send the START message before DRIVER_OK.
> 
> Call virtio_device_ready() before the first virtqueue use in both
> probe and restore, as virtio-net does. Config change callbacks are
> still deferred by the virtio core until probe or restore returns, and
> virtqueue callbacks that arrive before NAPI is enabled are handled in
> virtio_can_napi_enable().
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  drivers/net/can/virtio_can.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index 9055d7e43235..549e8d789d74 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -925,6 +925,9 @@ static int virtio_can_probe(struct virtio_device *vdev)
>  		err = -ENOMEM;
>  		goto on_failure;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	err = register_virtio_can_dev(dev);
> @@ -979,6 +982,9 @@ static int __maybe_unused virtio_can_restore(struct virtio_device *vdev)
>  		virtio_can_del_vq(vdev);
>  		return -ENOMEM;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	if (netif_running(ndev)) {
> 
> -- 
> 2.43.0
> 
> 
