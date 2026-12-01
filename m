Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133698;
	b=aJfoJ9NjHntyUVzuPzNBmX/X4NKhUKQ/gyrOkcNP5zAd800CtrY9hB8zYztrpZUnOwjz
	 hBNVFXxBG4g1M99xqjno3JMt3fdI7oze/YzC6+KP6q6Cw7uvO3Jff7/AP7B6HsLmvNAzC
	 AZ2LZ08RwmOiqvvHblbBOx15HG+3ecCED0ewEbLHyUKYrqlSBqPf+Z6gB6RRbeP8J9q/u
	 YaOxO8J+VErx0c3Yq0eEKgFDf3MsjUomJyOROmJjrPQYIles2qYK4aCqTfJ+jVwgE+oeE
	 nWf8fhb2sZVYxXW3BMIyEixu/C+H1jYdHUZ/svo4bJ+jw1IIDXEo5soTCsnedaSv52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133698;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
	b=A42Ler/tUWgCNXMXyQNBwlBNsOYYqjgt/niVneDJ86frbwbolL2rLlcgTxRxaFfIW9xi
	 bkDn8Bi+330haTfFmUGt/XBA/QsM2M3AS1l3kjP1CMsmKguMOlLAgzFRDSHAR0Fx+T54R
	 1BHJENjXSnvS6PCfWqAVUBo36oomJ0bI1Rbbw7pL8+vT6gqsR/8ahf6i28WkuG8k9Z307
	 +Ek+qgqhIXe5qQmAK15k4ibNjO3VY+VlR2G+MB3rTh9q5xd3JOUJeJ6AMWP1soySaiAZW
	 9IkZdcx9JsFKLivKxq5M4Tt2IE/iCDhgW5TeK46vxgDLRg+TE/nIkYKl0brssVZ6RZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NghSFG1R;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LgUVqjjE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E882A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E882A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NghSFG1R;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LgUVqjjE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796133696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
	b=NghSFG1RbTAEqzhHmd69rYaza8Npf8ArOn70LcItOh8D6Z1lIsKMUI+MCcnYTaTAN/NbyP
	OUNizaXStGZZOb47g2uuyhIl33U2Ddarjke/X4Y0Z12KrxSrTrrAuNUlxsLUz93uhXiVHJ
	oO7SrswO6erKC0S00pUPFXNATuERmFg=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-XkN1LNgnOkiOAKc-yaXrAw-1; Tue, 1 Dec 2026 14:01:34 +0000
X-MC-Unique: XkN1LNgnOkiOAKc-yaXrAw-1
X-Mimecast-MFC-AGG-ID: XkN1LNgnOkiOAKc-yaXrAw_1796133693
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so103264355e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796133693; x=1796738493; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
        b=LgUVqjjE2Qjs4HcmQPzUckl4Zcdng6NZsVSOFGB9WHU7zMwN92TIpr8KfDku3Btw0L
         6yc3cHtOd/ASlpqdZ0E4isAS4pyyoMn3SLBA987IsiqVO4GRLercdKzsheQflIDO+yHz
         kvmwDTOMKEA9kXmEEQ/B/mvpdOxf3WmiZ6rf38taRjXINAMu7Cu2YHRzvBv3n9tpHKLi
         lrBPcGKUUhFvkgpQydVGZVTc9o9ykoMNzVvF56Dyc+rzQz0syE+Za83eXyaVFJ43nSDg
         HV+ARQiH5knxS4uY7CQ7FfkVubPh8IY3VVRfAq4DNCl7XQYxrJJAugHQlQszz86WsRwU
         IFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133693; x=1796738493;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
        b=bcjFTuUt9dOg2uiBqfw6NZ8cUmqTxj9I8nyT0/QxGLe3d+P+mKkxh3Ugshbo7L1gEh
         htmBtv/Z2e3HfLeHMEVS8InlvVnkIs5N/Xm85CGOT9HkZXmWz+3bHbmeDdxPvFkCVmN6
         YEdpDb9iNRKsPRhtGvIl8/XEIg6NpXYA2IVWrgShvb4mNljTEJFgFd3W6GaBP12VwMf4
         pZl5jAoYyoO8++rFWePpktp62clEf4jpMk3ycBbPW8WkPKyzJALC8GIRmj9uxA1jc8mq
         B8jqE7tH9hnH5+idlutSWbaacV+Jq/BHlZdaICyaE4gmZWIeJ2+yxnnabkwS+k0HeVy4
         T72Q==
X-Forwarded-Encrypted: i=1; AL+hErHE0q7CKMZ/xLQ//+s0vFmeaAwzjYbeLEtubNSahUsQNZ60G2Oh4hg+greFBjevohlTZZgYwDq9fvR+LWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hN4TaI1fHvktxN+5YTwILXcOfMRnKGEBsrzbQZ8WtO7JC7CWu
	N11FYAmT2SiYyyuHQtWgVLOYUUNDL8w3Rcxc13A+iA7sczKvkhLBmPvATooOkmVwEyJRw0Ohzwa
	KX1oS8apt+5N+ElTPWBAjPkW4FmJpIrKYS/tn2urmEzXKlJ8nKdmFWwClNmgFriZtDA==
X-Gm-Gg: AZFdTZcsvhWxzRAK3UQWfnbovcQTV2KPYbiSTD4T1NnkSr2DPPwefbbfrfg/CVsB73Z
	F2mEfKZMyGxXuIENw4SxWP3QYULAFlh+yosiGH7k/KwftGbU3QSGlY3fpj60we/CyuWRADzNydq
	6E2Pm1wc0rsEgYWs5K8TnU20mMpp/w905jSQh8YmhwSXxJeLf9sYXfpzVwi2hYfssHweCFd0Z5w
	3QLI+1BE+EnUxYS7huMFc+N8L9fD8TjIGZu6IJwOMptuG8BNbZQctZVQ+i5hBWXCp1ciRdyJAOT
	8SwsX2OkgCFgAyWDBv5K1yAV3b65eTpnzyCfU4Ep509h5DKLgnN9Zt76bF0p5Ha8UjlX5xscA8E
	Xz7BLsbYW31skeEZSZs3GQ1D4s9wlCplowl/YMgL5oa/ABvaoL9b3+TGi318vdQHRbcELaS9Sv4
	nrV12uyevYepT4+10MLI0UpRCezAKtKaxM3Z44lvA=
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr763074395e9.21.1796133693073;
        Tue, 01 Dec 2026 06:01:33 -0800 (PST)
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr763073485e9.21.1796133692132;
        Tue, 01 Dec 2026 06:01:32 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1061643635e9.3.2026.12.01.06.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:01:31 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 5/5] drm/verisilicon: nuke planes' atomic_disable hooks
In-Reply-To: <20261118153448.375639-6-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-6-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 15:01:30 +0100
Message-ID: <xlv1qzg1p0at.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> As the plane disable routine is called in atomic_update hooks and the
> atomic_enable hooks doesn't exit any longer, having atomic_disable hooks
> seems to be meaningless and misleading.
>
> Nuke the hooks and leave the disabling routines as subroutines of
> atomic_update hooks.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
