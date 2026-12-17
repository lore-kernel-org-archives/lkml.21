Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542947;
	b=kqoHNYj/Wmy/UexLbvm3t/DnfOcEjPSAdRemg6P4lGMcYeFCBit/VkTo9z26kks0kltA
	 k9Ong60Z5FWCwvlj8Kdrp6BOubPOOT5pLaGNTlbpiCc+psnuOrIB+imGwxM2ca32c558h
	 4k+MDKUtIju/+x0qJEOgB1s+iNJSlCjMqCIvnnI6VdUk6tsryfXzdQsjz/DOZFy4SiRhn
	 NJh2sgLmA/MiYh3XYm9nkdR/S4mL32UT5qfbVmRV6tL5LUZ5nP650dgEQZdwbTjNxWUNF
	 4i1dj/SE+NMQB51aNSZFiwqJWeOJRXjtMjhIVkBPm0WKgkjd+2ls6lxuE+6IHS5P6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
	b=j87LFXJyJmNgFf3ohaogjyqkIZKyeM/8MelZdrOh4HAMYwjZi+L30NKaZuY4Vt2YZDHb
	 aQH2a5ZYAP0+M22I2kp9OLJDEd4MCfr25JafOfEzA40nYFFqoa6ptEetg5YlJYG5e0YSW
	 Jv2ywCg0DXFkI0k5RDsOjvKw/3VrdxcdgENHGxMmJMTQX6g+LWqq9v1unoP02bh9rzEs2
	 Az1fmUzn9RQLa+orsKde4ZSXQqsDzjv7R5+1X/xhJ3ujd5CxH2qb53kGI6c/NqQ2VyB+J
	 o9f/MWwt/liQEBgPq3z4GwdKQaTJP86AGn2zVYz0kEbmz5US6TkJ6iCfZsU+D29X0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZiZPBmew;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58DD606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZiZPBmew
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso1812794eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542946; x=1798147746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=ZiZPBmewfd23Tp63juRD9RthWsBSLgpC9azyvkZ2IxxtjtmMi6Z9WuzL3uXKtelx+j
         fp17+k40EE41fj0uY7nE0lU7mqUwpOgDJ6ypvsHYqiNWQEevlu1rfy9h/k4uhNSB/wwp
         LMb1DH4WbYK1+8h4wShTdwp2krJxbIVMuiefkjTCIl0C0IQJP5MZU+9dO1BHM3Wp4xim
         yWnxEKN2ruW4MrjAPHtr+6HkR62hYcIUupWpWSucl8IT3924sHFN3AXofRzfYMC8b3T2
         E2NRaSbP8kf9SYc5xQaEfiMtvQ2ydl5JOOYCmZ02b14XRSXtqPpPzFnuAmQs/adzhxys
         205w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542946; x=1798147746;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=mmLDtHh7AF71YoY0u1FX8eefw9SQCX9JNQKWnquVsiX08lTWRz+YJ8IZN7QAiDAJw0
         9iCqBchg0gw28N9HqlymAzPePbFz63WoU7YRkR+OS3ES7yyVX+lvhogRZTw3NM9WTeS4
         NpuYqymNkNmMwENn1oUQIh0EAmVqW/cB1k7igCaceQ0Xl8rVvwtfTAJOJ94/3I4Yy2g0
         KWe0O+v/eHflsMnvc0w7/m8vB7EqIaQ1YnjE1qvEMbF5fxBywckAw0j91jyqOCDKzA6F
         LGf9QXC+Cd0wlHxCrX9dgKSyZNqdKkfiLtOag8rRbr3AVtnj3TOamD8tYb57sS9vqzW6
         0Tmw==
X-Forwarded-Encrypted: i=1; AL+hErGJUn58OOubDSBUdDcJfWInVCENSTGv6O9uABzBaPeLyxe77VKvdlc/HNxgFn/WAxq6r4bX45mHiBa0hTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQNCIAkMOKQM/n11FSYOmlWiMBoegNyilTmJgweEhM3Ujuvl6e
	FoH2q0G0OMWqUBG9tdm5V2OjHm8EAEhEdaCvzkl0GXcyE2oq2PljPjsMtweId8B9ZWsW3jnfugj
	ud4nwZEw=
X-Gm-Gg: AZFdTZfGDCvI/5IJDrxPLMLyKAGVM8Bn3dUoV/jytl33FCs/zdzHxYTizlcK9UchVMZ
	RMQMcpS2gk4y0dOdzQeG6r7C6dA7UhqtQhnlDbBHL5EwKjM/mvyYlevNuvQWgV4Fp9sHDhI8Cgg
	AkPVHLVIAIO5BpQs3oOCkJa2+7ptrUXomTmyxl7LnQFpRMv2iNOfG1uB8hfm43MVDuIn/rEp8Zo
	c0C2f2JF+aRZL+plcPT/IHhVN5mT5RgQy256h9XSAYx1xSRDzpomvjcoMhsPYfc0plRP+Y9ulft
	eqHHkfKqNcKBMc48Wi1het6HZpcIwevcnM3eV14xHZWLphCRxo5u7BQb+EGRlJYwJdPajUUe7A+
	qNsLPEV1QwWA8aza+mdFozUbeoOzMXMRc4Wq4P3woL4iz6U+4bi+yqMpxTiDsZgZjSXtoK/D1TV
	1hCwX1fk9e8AFHRLTnEozWSh0zHBipNeO51ZaGeF7Y1mZRfgAKtLk8jpvepACR1Q0bXqOzCVwXl
	rryQWJBdzf7TF1x02vM/V2PFy/Sj7nHymNBdRt5MwxaCxqoehfz06YcOE0RUldxVO84Kx2Vpv4z
	OmI5gGUQAqlP5pAQ8kvTSj1CeTkglVzhx+pokiGQxWCROWVcJotOIOG94tuldEywwUdXDnJAhJQ
	Qe8WA6GIDk+CxPwfRO+UaxmNYmJVfzg1SOb1SwLjQ0blGzRpkqgrSQm1B5G498xzgVLxrdCg=
X-Received: by 2002:a05:7300:c87:b0:387:435c:c225 with SMTP id 5a478bee46e88-38a72602cfcmr3746762eec.24.1797542945830;
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm24974372eec.13.2026.12.17.13.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-Id: <179754294485.558498.1466614827983601481.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:29:04 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 15 Dec 2026 18:03:59 +0000, Yuho Choi wrote:
> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] virtio_blk: set up the queue locks before finding the virtqueues
      commit: e4e0c57b3ba9268862cf8feab23247bc02ef1f75

Best regards,
-- 
Jens Axboe



