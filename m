Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868374;
	b=oGRclxt6ojH93pJBpykXIa9TyZ4xdiJP1eTQTSpr57Y/XoRhxJjFbK/r8gpgEVX16cAA
	 CFToy+R9BYfEK84oKg2dLw0MSr88xj5FdcFdF6P5ty98LGwlqmyfaCsSxoH4QC1Hxz6EI
	 GDrryZxqfK1h+hSjnukQ/K0B1YECt7OOv+uMQ1hVrdDI6/Q7MxcWrqp3QXDLcZHAtq21E
	 KwZGDRGh1p7KycmV0UzImrXSKlBpvuFD8ujJRcYRlSRJpFPT+Zc5FvCIoOK3Qj3R3fsW0
	 G5aYvJ7TzDwvAh5VjrJbWK8ndLeGu2Ny/tFOa8KFjlw/1KcL1VASK6L1H0qL6vQ2uSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
	b=sZi5ZGlZNsaUHfm8r8uxZRXYSdYPcynS0BP9fzKdVIQNZg9i9SijxDtDgAXh7Je+pmZN
	 v8hBxkURyIfPmsS70jgrQHLGdhe5h9jxrOdpozUTjbq+6Vv5P/bRruuq0TWCwEgATHSTC
	 m+dZifGK+/EhKadE0qJXbtFRQ92k0boafFH9YIV9lq8dwyRncjYoya0D4KT5T4ev1Qw0k
	 KikjJFpxDU+lP4nVD7vA2FJirpX9MJyOebr8GpWhZsVjFsM2lU3IvtQCHE9+634GoqNtV
	 Pn5juFqtUzplS74avbW4Ju1y7SZZ0rI6jnEyF+MrlZ5JwbEA5ib/BHuz/UZTdgmdiXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E153esWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5488606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5488606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E153esWG
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2920057e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868372; cv=none;
        d=google.com; s=arc-20260327;
        b=JzLS0ro6ciS4vQG41OG1q04O3+dZdcawiEddJ3X+AP43RrDriaJtlSwjM2lt8u/bA5
         6lRPpZXoRBH6E3RGOjQvHzpOlQbygFypH3mrVWe/3QBEu0sHIBcS+8OD+VGmzwlw5Obw
         veLntxECBShdwciWG6BIz/x+DAhVhpUiweb+/gNq8n+cklhzOOul7vcztpKXZ2twOPts
         L4BkjEM7CVzZugdT3oih5KLSAA+M9too4oupThmjS8Yj9g4/j2qgBvTNKsQSu4V8bQP0
         7tJ/SmszNLK77bt6IaV1bayPzYDaOf3sQb0Jl5QO/3WSjPZw+nykF+UAnR9LK5s69nMp
         xgqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        fh=r9EbAgT7JqTnuc8qVjBGB8+e7tFceT5k5UnX/13eqpc=;
        b=LwxNEfSCZDPcPXpdsn1oCbqGrTWqbtsjlR8pTOi9FU2c5djN6/37gYZZEr5/JjClB8
         09ZMAXpN5mbqUoOr+vpzD+MqS/xXKxN2zw8MzEI9GvYttN+I2KCqjSmt6pAg0Vq7P6HU
         OVaIJEe1qRiq4RUc1Yo6hHLKxvkAJt67JXi3TTR2TfgwB2W6fLs4N5xy7HRDa+saAAWn
         blNulzGK2vxwFnlMiom1/tswuB9/je1NuGNWXLEYDIKyxwMzdGgg3zWlsZ7urV89UmGI
         ctwFcRH0/9/YqV9A7OGXH39rxdJU/aJDFGlhLGE0Lgo5UYXPx1rJBGgejvBOFihldn3b
         ENiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868372; x=1798473172; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=E153esWGMg+jIfZRuq5rDOvbVxnsrV4h8eW6wrczCGLc/BrvFjy+zbTAvRIhSq4mnA
         57IxrCzVIfHKqPQnKDKKd3DLsL0iu0HSiO6zRlsXoqcTiQvqfOweoAmbpToNcGGa4iL/
         JQpx5ViXDiJxQxk7I9rVCEQQsK+q3KcDDggRPYqCmzOvR4zl1lggVkJapVOZYXvY47tx
         qxkcDpcHsPIZupX/FH6P7G11gcBB6Qap9rxg6UlDmb/5WybvvCwlVJWdpVPVVtvS4veE
         bXrmR57+XWZSJXDtu+ogAsTVlrJZa+iBuG2xpfeTkYNReeS7auKIcR+tBmJ/my27EcUI
         ueJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868372; x=1798473172;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=sluYJPdKw/MCDmaESUsO9ncpIp37hDEm/5NL/zU+yNf9QFOUVp22D0xs4ZubQysN8x
         tYhRNO1XTGdA3qTME/5DfpSSrjxW5jDPq4M7SnZErZyaYRfJu60PP05JsiSdYW3k0xtq
         nSfryB5dY8k3W2XMfOPtFIoXQHeOw0nrKiNwSgbnie1hhdpCDS2jT4JOrxMRrv31AAmC
         SuRiQ+NfP10/BVmUInZkgvkKKemacOKF0OJthBH62c4GvjvnfCo0qv6cIRCuUFpYOZxt
         cIWimwX9cb8XhunPbPbmOQ4cH0xfJ2rIfNLRrUimbgh9QZqfArDMIinxX0yDZcgINZ0/
         j7Fg==
X-Forwarded-Encrypted: i=1; AL+hErE7lq2p3yJ7F43e7cuB+jpZJxL0y6mJwUpn9fXAaoO0jm/4jojaWsLu6bQ9T+wfkWH8fROv4Vj/4J9x6OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQCRp7Fr6JBbZudR5KibXDgIyy8dZBxlHoxNhJZoUjuQBn/o40
	8TLXNhs6qAF1RndkhkIQin8AUOKpXEVPLwfOOfWlV8zmhwDm/tHKTAntcVtvRG7AEfpc6GmTCIf
	jRHqkxYuOlw5jMXgeDkrgdEQBbFgob64=
X-Gm-Gg: AZFdTZeXjdlgmm9sY0Lwr4G9rceHXGX1ym6cOYeDCuirpdKjfBnKZ+IBX7PoLYTatHy
	kvLH4DS0L30E5ARHHqWNQFA+xuebE2zyfMt8ENIjtwWUfdoedbryNMFscE2fZa1ga7PO8A7x9tt
	55BpipII+xUzajXlH/Bt0RTZPGJi9KfIBBDTLzMPtekPbZJLxB3bXyiRzNTj9bDP2PQDOyn0H1w
	4ryM6HIgL1QtGE2FRG7ckc2AVi79lmSUg2MvNxIAqIQ+6frxzFcl4hK+E3XO2h/23Z7Jq6/8r/W
	3HNf1juDv/cwF1Gi7tqaxx78vzTfKhW9rwHv8o4d3i2ZE7eWXxERfIcUBptU4PHPTsIJ9ddMgJ4
	Eog70TV9w0E+3YuJcMeKRNh4aJXNUPPNrrP4V6QvjtHaNaZvzdK3PSOD52V7Z3L9dTOwLEVXr9K
	c3i9G3UXT43JqAMlS/AGuTpfgI0se6BYC10DQ=
X-Received: by 2002:a05:6512:31d0:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c580ac09demr1718878e87.57.1797868371874; Mon, 21 Dec 2026
 07:52:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:52:39 -0500
X-Gm-Features: Aa3M54oG-NVk5Hpsley2l87n7Lrsu2UPoHRVGryJ589oGGBkavb5lG3ejo8hMzA
Message-ID: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
Subject: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Patch 1 checks the length of an admin result. It returns an error if
the device reports more bytes than the driver submitted. Patch 2
clears new and reused VFIO migration buffers. This prevents old data
from appearing in bytes that the device did not write.

In v2, patch 2 also syncs the zeros for DMA and yields between pages.
It accepts a result that fits the submitted buffers if device state
grows after the metadata query. The code in patch 1 is unchanged.

I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
guest. Five cases passed. The test checked an honest result, an
oversized result, a new buffer, and a reused PRE_COPY buffer. It also
checked that 5984 unwritten bytes were zero after the device reported
a 6000-byte result. I did not test physical virtio hardware or a
noncoherent system.

James Widner (2):
  virtio-pci: Reject admin results longer than the submitted buffers
  vfio/virtio: Clear device state buffers before DMA

 drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
 include/linux/virtio.h             |  1 +
 3 files changed, 74 insertions(+), 6 deletions(-)

--
2.43.0
