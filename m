Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759424;
	b=nS5UpNMWHU6oQP1yYJ10zXoaUIkHMGxYbI/kP4JnoJdIS1uUNVgh1ztJo5F1SZlCawh0
	 LdJlhUkayMI/qRMwWJhjbqgxEsR54ARuBfKt7D50F9gSwl/RaCRbl108FvLQwCJLa0can
	 r79neWMZXu9/gBhqUJGp3391bHtJjX1eUoEYo5BzTXnSBCZQ2EGy/91u2Ozc8dmA3fGBL
	 igQ+Ok7WvmF4Ct0/7uJbmwtUiAAixM8hlEeKsHqoWrTzyYI4mwDgSp7Lj+CHUHGeZbOCA
	 BH5n3k5i09rsn7wOuTQ5qOCpU7IKpV7xUZoseO+THLjKvXJjpnPtRKO+S6ixHQIz/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
	b=5ZNFFGxNYT4YI7A03IzGbFtk2tHOYvgcFcmY+2lPjpJP+Zk9igQ+vbIM587ev6sKCBea
	 Wmma0xZNVIQPkt6NwtAH/XTC2D69tx/p1/l8FVQuvAtEc4a4vlG64nVHZxo1qnLWe0APd
	 7Z5MkrUe9NlIbkghBnb8+vWUnVmR4G18tWjYI9nWNrLnT8Xln7dJtMTql8XyrlalmtnYg
	 9yqui3O+7skSgZ6BfvMfS3C1hkKtx+IbgbvmfX3Zkdv68Q5qIeRvkceQOiOXPcXkH6deq
	 NvYeOGLEd377SDMigFRyqT2UyJTZkiLD4ZT2umsXaYJbLo6Ohw6lMv8trrJaVSdEigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBAqauKy;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3252B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3252B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBAqauKy
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so23258045e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759422; x=1798364222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
        b=IBAqauKyX/piDPMYcI39yUrRmJZvQ6Qp/D4jdRZ+CgDDvzJy84irYEE7PgX0bPfrFx
         ZdLBs9GXV4JM1ZmVcFFvPjr0wjH563SExVibCeABN69OHqANMr8EBrfAlIruAytW9dEA
         YnetCuUttkcC1DdjHJ+BtOpoipDyQn02vfCRM0w1Do7JxeImhgoaDvugIwsFo+w3o/Pv
         4E9VFYliGVkqztE1ApegAbq5zddKPhVUVw4z2nrIyJEvE0ll+NnPzrFzhw3RcQ7Wfux9
         nB/LoxQRpeSm8iHZ1p5TVJo5GgY417E6DkvxXcDwQMdLRAY8RJUSQIS/AoCiFNeoZohw
         dH4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759422; x=1798364222;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
        b=JaeaSel+ZgDGeRRwDvEwiVfoaHh3YlW5ymHcQYqkUpPKpGDiwWbsmDKqixNJujQqnP
         FhIGggNli7kkKAxDAJ+FWP9ko8kKz37Bxak4y77IPfyFUJ9M9F4SAHoUIgh0wAal4JYy
         3hfV6u6NHHk/1AeRjS8aWvETwrDWOBB5L/137Uj2e+bHH7LBZS7WsYAdsOuJRwo775Ym
         cPTLRhWOjS93qKS6Lox9FV/aBdYC6VwEDB7Qjl5ijsVA4lz453fkr87Td0KOqxUElc1S
         qi3hX4d6/w7yeIB/qCK6nbeKVOBjbbR+HnECDegV3WjKLmwx4nGRvsekouwq+057UbIV
         ipdg==
X-Forwarded-Encrypted: i=1; AL+hErFS/BQQI/Ksak8CuA5sAeXNMDbshBVFc3zv/WDBJrbnUm6tTWiBpnDlpac850rcYHud+yXa3X8NnH6ssFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkbw7zSuZaeD5/yj6Rg3iFsskpO0EqfWePXZ3egEhe06D4R1of
	wukI2NQqT1Np16pF1CDZxHzn0CdGfaHzFzYkvKjJDY4a/cJZ9uVhtDu+
X-Gm-Gg: AZFdTZen4/NEPPhmFmvI3auP++ejR6pSjCbaTUQdNq2MGE678D2DqhDV50W4lRSMpa5
	0e7xRVPY+B9EuHtRtUzrK5bHOQpej4MOjaP//4UPasvStBAnwruflqzsLyAZeN71LHSpPq1TbJ9
	uB8IfjPnzztsB+ZIsdZAWBfqiBPmnj+FLldlgnQqt8QI0cZpDLolojEVaMjcR5ttVpCzNUzkhdv
	lsuARovTDlbVVli5d6ii3Gk4S8YBhVa4B3ibiCp0zy8Lmy9ttbwyAnt1iIyFSOzt3xSXZhJg21z
	K8TE5K1pMAbusnDGoGpvnrzUWg8dkLqWxzOsFm/eNVPdvz/ZsZ2+IbqoY3FgwIv5QYcRkoz+AL2
	YGOgxJrmIDjYWSDsDwP2DbsQH3+DNnEPVgWZ4wKP/ktaBZn8vzerjExQqnzAS/3impC/BhAutB/
	wWxvhkcfU68WgZobqCV0dgA3IQnk8rwtd1Jf2KDHC/BTELrvSXCYreLqjgtgvS235MBw+IH2EnY
	tEP7FeUiFrXnLf+cI8iuAbQK6ppRw92EHsxmiRvHhqt0pn0b8A/JqBPr4R7mUTRZJmzvIORhOOR
	EA8XEXFeI1GxM3KIvVmTHB5AED3fKE5tGe8iHjfeyJazW5JXYn68ugBk
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr66829605e9.1.1797759422294;
        Sun, 20 Dec 2026 01:37:02 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:c634:c207:4393:47c9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm3830993f8f.58.2026.12.20.01.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:37:01 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Hyokyung Kim <pulpannie@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio-pci: validate admin virtqueue range
Date: Sun, 20 Dec 2026 10:36:46 +0100
Message-ID: <20261220093650.152083-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215065235.2180912-1-pulpannie@gmail.com>
References: <20261208165511.16525-1-pulpannie@gmail.com>
 <20261215065235.2180912-1-pulpannie@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Hi Hyokyung,=0D
=0D
Good v2 - the pre-creation check fixes the v1 crash cleanly.=0D
=0D
Two things:=0D
=0D
1. vp_check_avq_index() assumes contiguous VQ indices - this is my main=0D
concern.=0D
=0D
On Tue, Dec 15, 2026 at 03:52:03PM +0900, Hyokyung Kim wrote:=0D
> +/* The admin virtqueue must not share an index with a regular virtqueue.=
 */=0D
> +static int vp_check_avq_index(struct virtio_device *vdev, unsigned int n=
vqs,=0D
> +			      struct virtqueue_info vqs_info[], u16 avq_index)=0D
> +{=0D
> +	unsigned int i, nr_vqs =3D 0;=0D
> +=0D
> +	for (i =3D 0; i < nvqs; i++) {=0D
> +		if (vqs_info[i].name)=0D
> +			nr_vqs++;=0D
> +	}=0D
> +=0D
> +	if (avq_index < nr_vqs) {=0D
=0D
This is correct only because the creation loop assigns indices sequentially=
=0D
via queue_idx (0..nr_vqs-1, no gaps):=0D
=0D
	queue_idx =3D 0;=0D
	for (i =3D 0; i < nvqs; ++i) {=0D
		vqi =3D &vqs_info[i];=0D
		if (!vqi->name) {=0D
			vqs[i] =3D NULL;=0D
			continue;=0D
		}=0D
		vqs[i] =3D vp_find_one_vq_msix(vdev, queue_idx, ...);=0D
		queue_idx++;=0D
	}=0D
=0D
Just for example, consider if someone violates this logic, we could=0D
have 0, 1, .. 11 vqs, but if, e.g., 7 becomes NULL, your check will say=0D
there are 11 vqs, and if admin vq index is 11 it might alias with a vq.=0D
=0D
Not sure how likely someone or something is to change this logic, but=0D
at a minimum I would write a comment that we are counting on vqs being=0D
contiguous (i.e. no gaps). Or even a small check for gaps in your loop=0D
would work to make it more robust and resistant to theoretical changes.=0D
=0D
2. NULL deref in vp_modern_avq_cleanup()=0D
=0D
This is from Sashiko, I think the PM path is what's problematic here:=0D
freeze clears admin_vq.info via your vp_del_vq() change, restore fails=0D
at find_vqs(), then device removal calls del_vqs() again and=0D
admin_vq.info->vq derefs NULL. virtio_reset_device() doesn't clear=0D
features_array, so virtio_has_feature(VIRTIO_F_ADMIN_VQ) still returns=0D
true.=0D
=0D
A simple fix would be:=0D
=0D
	static void vp_modern_avq_cleanup(struct virtio_device *vdev)=0D
	{=0D
		...=0D
		if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))=0D
			return;=0D
=0D
+		if (!vp_dev->admin_vq.info)=0D
+			return;=0D
+=0D
		vq =3D vp_dev->admin_vq.info->vq;=0D
		if (!vq)=0D
			return;=0D
		...=0D
	}=0D
=0D
Same NULL check needed in virtqueue_exec_admin_cmd() before=0D
dereferencing admin_vq->info->vq.=0D
=0D
Regards,=0D
Stjepan=0D
