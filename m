Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474799;
	b=0ed2Ln6mLuOD3QRC8+eE36jfBwiaT6E8YoHSZK89C5XgW3dB4G3KWyqdfNOwDKnCx8uE
	 6DfqF++I/H81TGTLt3KWLOoATCwt+ldlZ5gyPWnGpS+0xteZD1/noGP6UAGzUICYc5LwX
	 m5ibaHeIOWzJFt77TrHD5KsJI+BHL7GvbGKgAmq9enQib982WCmOm0Cbgc83ognciIHjd
	 1Jh/aeytgWD5tDycbRxohzTfFgIbiTwvjoWv8sSqO3rpPj6sGQN9d1as90omJWFAM3Sji
	 w0N3xP9XavlKu5SXi7GVoT+xaZXeyUdHjPLbN3sUw5zmZ+BbEcWasOsvxs0k1IfeePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474799;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=KHljxK0uHwC0I3SfPQSph9I/9Cq6RaO/hrhnPnHqLsoBVEmUHuHLCpUj0R+Ia5uaHEM0
	 bi2/ORX7qpniLxzn5VbBbOlOOR4ih6wddQHY701gcAmskhT7OgEzNLSdh4u/w8HfoSjV6
	 UCGf4B7ULPNYKWj4TuXYauKazh7OnEEeEy7Npvzyi1VX0MomOA+hWgHDtu3JTaZsnF5ho
	 jwDcIZnk2iBLiCJGz0DAxzAKl95QuYL+/3VTuIep8zkOO2LRbIxmtWbLUK6Fq5zzW6RjW
	 6xdFXiTRT9dejgH7wVtkLCUwyiNh3ddoj2AWp0FQtfnBXungeqcEn0K6gjkpcqpCQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="gC/wz4Jh";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B164606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B164606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gC/wz4Jh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798474798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=gC/wz4Jh/ohevtwsdJ5kheT+EGzu5jLLniN0QXc3oCjO5OoPQ+aQUNbfO9xvaPzxCYzjSE
	h44wcZbSguX5ODx187fxeBW9U6QFxIafFoN/sVycUncD/wYsABeuJJIDuwrGeH89JkA2Fp
	MBwYNgt2GTn2RPsbvABHBk4DAT34MWg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-568-C8QjB6jIPWaMV73QJoyjtQ-1; Mon, 28 Dec 2026 16:19:46 +0000
X-MC-Unique: C8QjB6jIPWaMV73QJoyjtQ-1
X-Mimecast-MFC-AGG-ID: C8QjB6jIPWaMV73QJoyjtQ_1798474783
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bdca524a5fso47781165e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798474783; x=1799079583; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=ZztzN9fwVnMXUWg6rNBdYAuTzQ5R2gW6IMY6oaMnUtwUnKypoC00ybOqY6DWEXrKQT
         W2Js07y81kAG8pT1nt7Xmj9x+DHYT8g3uZ6XkfHztmDgGrD+Zac1ddrdo9e1BGKs/CE+
         8d/kc3BqcqRFNqxCRtP/9dD0nIjVJ8PZJ1TkRu3zELptN6ohKjfZ2ZwrlnM7tLmumu7X
         JvgcqGLumIJ9wGXniZxLJsvloFbM41xXMUCdSGwacGP7ao/07vfBIJepa2VyGnpyMVXK
         lPvHDYhPFKh/oDF8Vkx9WESbRhr3ZbnjxVFyLdDZ1lfG41lyekTP2X2MC8xvxgV7zZxN
         bYug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474783; x=1799079583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=fdW/xl9d0HFBnsxkZJwQG23BQuDBuVwQoG1ilktXYa++6db9anUSskfCFe0IGDVq+Z
         MgmaFUP2qq5jsS6U7R8pj2VeYtsK6pjw7PLNpMENDxT62uD0I4eTNQ5tYF+J9tcGIGUp
         wRa0LCxbtQjdqNKdoaUsXZgQGdt5YzKg14lZDe0RZR79l99o0/af5V4ok4iVNp7lXEyK
         IJ0oAzjZiGjShprjl3DZmrfduIpchI/Al9eoYKA4fjEBKo9gqy7xS19yO6lLa/wd0+gK
         GqIXCJO7o64d9ZePYhRfoWPPzVyT5q3Z59oLvFYtmhXuYxlGD0UgrRQTjUC9XnE9adGZ
         rpDA==
X-Forwarded-Encrypted: i=1; AL+hErHMRuAVarQcPmR4Pe5Fos3jpaA4fkE739AsXGt2VYTa7EY+z3fM8XPJXEzRkFzUA/KrcJmRqS8cT3XNY+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFfRKEKaMDMPwEG3sWcYGAvlV3jqZ2pZantGQ1urm6K9YVxpwk
	KSJi6KeNsaUD60XhjUleeV7TwBZJeVKx2In18mEYs27WW1lSgJ/5pV8rcGVZX6jy3rb8E0G/7b9
	wSCOu0Ak2RqKsfrDh6a1mF/rDveGZSd6JU3sqV4VWx6XPmg6cSXsHFXZNTqSxZNHVKQ==
X-Gm-Gg: AZFdTZemeCO8uMe/EZoLECJOXpGqzSjFYDe2J/RSLsyYg1MTPiQSYOX5XSTxH3GdkJG
	undtEIRMucRPz7baKDjK27S3Al4SNU6WrPVLliYXvyReXN+ovZVFMrZQ/EqNCRejSiNveL11y09
	UG2yBYvwUcK8hrwy0p64F3EveGYrEabHsKDlGVzpOXXbDzlJDCAVwZO4iGClpf+ahXpCy4Ji4j2
	FH03Hs293uLNOaxp0zAsr6CFWeB+k2wFlEXfP/L0ZkYPQ8gzptftyoK+IdWVYkzX2DxHVwOSJVw
	dDb6UStk4l201WSYF+9PKTNOWPWoU4l1LIpC8nczU1huRxtcfbMJBnw27Xetf1e2/GfmHMZu21j
	OlkrtxI8aRjkcJeUpYLajijQcjovohZgkX8X++8ZO+nDHqbBD+TPEd5Wf
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551485e9.0.1798474783432;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551135e9.0.1798474783039;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm565918685e9.1.2026.12.28.08.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:19:42 -0800 (PST)
Date: Mon, 28 Dec 2026 17:19:34 +0100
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
Subject: Re: [PATCH v2 1/2] can: virtio: fix RX/TX stall on interrupt before
 NAPI is enabled
Message-ID: <azKMFvd95rdGxv_u@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>

On Fri, Nov 20, 2026 at 03:56:03PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_open() sends the START command before it enables NAPI. Once
> the device has started, an RX or TX interrupt can arrive in between.
> The interrupt handler then disables the virtqueue callback and calls
> napi_schedule(), which does nothing because NAPI is still disabled.
> napi_enable() does not schedule a poll either, and only the poll
> function re-enables the callback, so the queue can stall until the
> device happens to send another interrupt.
> 
> Schedule NAPI once after napi_enable(), as virtio-net does in
> virtnet_napi_do_enable(). This processes buffers that are already used
> and re-enables the callback.
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  drivers/net/can/virtio_can.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..9055d7e43235 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -116,6 +116,19 @@ static void virtio_can_napi_enable(struct virtio_can_priv *priv)
>  	if (!priv->napi_active) {
>  		napi_enable(&priv->napi);
>  		napi_enable(&priv->napi_tx);
> +
> +		/* An interrupt that arrived while NAPI was disabled has
> +		 * disabled the virtqueue callback but could not schedule
> +		 * NAPI, so no further interrupt may come. Schedule NAPI once
> +		 * to process pending buffers and re-enable the callback.
> +		 */
> +		local_bh_disable();
> +		virtqueue_napi_schedule(&priv->napi,
> +					priv->vqs[VIRTIO_CAN_QUEUE_RX]);
> +		virtqueue_napi_schedule(&priv->napi_tx,
> +					priv->vqs[VIRTIO_CAN_QUEUE_TX]);
> +		local_bh_enable();
> +
>  		priv->napi_active = true;
>  	}
>  }
> 
> -- 
> 2.43.0
> 
> 
