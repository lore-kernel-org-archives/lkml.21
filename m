Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334595;
	b=iAu5i3XQ/VA0ATVjQ+eDcc0hq8WucWdPIQ/9BIz6ISILNtPa4Qz03okkgtIyPGqRALC5
	 AFx8Ssfm0edJlckomFQ9YNQ3yaMm3I6t7vrzD7SgKlJpW81Wp/S9tHYd+xR2qILOyvsE7
	 g1QFh+d6ih87mKWnwraP1Ssp3QbfpwPsHITuvtE183p1C/5pV2oNHF6X0omnEQd4hBMqA
	 bfwVogJe/wYvoXUSB4si8qgZjqKikiNmzoBF4MlU6gfwZ+x/iOGvFED30+Hxb/Z1ctx7U
	 YXnAJT9AGzRd14ajjr6gByBC3d+061E/WyxyIfRdpJhI8EYwe4zE2u5795WLP9oO4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
	b=gJvNmdDgcxY2iR9blf4kAAorH87mhLa7AKCr7D/jmHoAdNzOPSMKWW1QvfTEPNERltZa
	 V4yJDPLhnnZ7v8ZsA594Hlqv+GDKEUPzNhxUsI4fP6V8k/S54v0zVUgB8xKB4xSFDXtpU
	 Jic4p115ImaOw+MDXYX+bbVqK9UxZsEzkhnFza6zEEmw5QitjE6Fh94dKoWBR0tQXmyXc
	 sB5o8zk2tTvCu9JOFjr8DKDkLyO2rjrkGsW8/QfRpQCLdzaOOoQ1F5gLy3cVdoYxZqVLJ
	 biiieUJayIQPyYOcnLSslRan7hND8EBOQMH6wo2DY2xM+eXaGgvISOhr8ZPisVHztJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMJhNF+T;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3FD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMJhNF+T
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a43c0b706so796984eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334594; x=1797939394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
        b=ZMJhNF+T3xdHpc9GsHXvuxoksMgMyP82Baqs0ESDin3aWW4ZuMF69DiTFQvJNHKf6w
         47HK0EnENTiJBoFlBlZh6rVz0fwqpiV3e6gABczs0VVEWcJfKON1P7F1nY9U8JbVclg5
         rCHvAixYc2cenZ2ZcxrngIfVpSv6GqAuM839XoTys0pBdhVabf794oeTwkfaqFoMaP6Y
         g8NgJCRuw7Z0cvpmWiIc9JN6wAwAOLYrb4yOwy5SZ/Z9JPx+28XlPkN6wL2M3KFqe/K9
         UgkKW4ie9DSgqv7pDGRvOE75knzl7itYE/YjNwojAlNiLIfFarBWbmFs6eeVoRbG9HQC
         w2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334594; x=1797939394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
        b=r4a9NXQtbQvBSVDGTsC9MINypUvxe7ayi9vGrcNlaYsWF44bdvcCEYGhpMhQnjucw2
         HvP0Eu7UypK9eHC+lg01FdiXaFMxKljXNHQViZvUFKrE/h/J4VslFgfytKOQNDXrbkDE
         2Qm58ovoIVQNyTK5l1czkM5ytlrkGgoYDFzmEx4NIS4GxPqB6lo54tU8j9K9MQ4+arHR
         0O/5INv60EYSuXLpnF9fnCChyEHizsHrakltJ2CUtH9kJVUperlW3UZosZbnmCAH8dO3
         oth1JBMnCMODM77sRGWCNOEPNUumLWbt8Pba9YAl7lMe6fBi+/5mAzi5TgOzRC12VRo0
         mdEA==
X-Forwarded-Encrypted: i=1; AL+hErGMWrUt6GBDqAWvmbUepwhhnlp7zpUHXkz197ewF7R/l/atbLunCkFQl1dVzeBm5iYzvoQadFuBlXKsTB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/czGBRZN7KANhWFVPY7HGR8Ar7LKtrcL+J27yd0rNMFx9m4Lx
	gJGFeJBRq8FwNbcl4sNQa0SzBDrk298U9hncZvRk6osETBqNSWwjnsbo
X-Gm-Gg: AZFdTZfxRpdNRgcCmLIZZEmh2Wfp6A7BESi/wp8xSmq9Hoz10NwQvZEuW+FKDraHykb
	ZK2aIXkrdpwcGe8ni4RhfuDuOalmWVGZmUmJTkrg16+0aVeGGjV5bc8165OfhjFFz+G19W10St7
	TPTql2r2ssAnvPZD+s+UBwkI6z54vFa5LdsqFf/i+bHcLpZFjqBoN9oLE/GvoqiAUbe4A7rJtyv
	2jcO9XqRxeAH9AamepqCiLbpHKJ4VOdSAukUoni4XEzTiB1usHyqsxGIV4XeUw5BUhijzahP324
	5Tiu3XHFJ3EXDjlG+mq9Zk5Bo9ndvnOjrKG1Cpe7vZ3+mVUh+Ja3HXPR3LADiR/gobCkDqjJm3G
	CBZxdxkzkDZiO5/wKYutkhl+/xXyN5gEDD2XUTmY0XlO+sPg7LT3KzW6VnvKQOuv/jfqL73E72w
	+Sst7s75bzm1aTxGrPjj1H7R9StqT8bAmqEMERLNG0Mfx3hlCFKd7yApdUChuG4b9cGi6yz7J+N
	MKKsjTev/RjiJAgpR5E7XBeao5fTGmFfAXKpGwD2XbCxU76JUGSNPxhXB7zb4D+SPhp6dRxO3yc
	+CaDhkHh8u6y7WI/Pa0FTnS3n7nwrjM1aXkRAsg5+T6cXEFDGe2HR7CyRkkqJ5Z7Y4gC+W+7C8w
	=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr11384222eec.9.1797334593455;
        Tue, 15 Dec 2026 03:36:33 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:36:32 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Tue, 15 Dec 2026 11:36:12 +0000
Message-ID: <20261215113615.2018174-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sidong,

Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
stock rocket.ko and this series swapped with rmmod/insmod in one boot,
Mesa 26.3.1 Teflon.

1/3: 4 MiB, 2560 MiB and 4 MiB BOs in one file. Stock:

  failed to map buffer: size=-1610612736 request_size=2684354560
  iova: 0x0000000000400000 already mapped to 0x0000000101fc6000 cannot remap to phys: 0x000000027d489000 prot: 0x3
  failed to map buffer: size=-98 request_size=4194304

The 2560 MiB BO fails with ENOMEM and leaves its IOMMU mapping, so the
next 4 MiB BO fails too. With the series all three are created.

3/3: an LD_PRELOAD wrapper calls PREP_BO with timeout 0 right after each
SUBMIT, on the job's input BOs that it does not also write. MobileNet v1,
21 submits: stock returns 0 for 21 of 609 calls and -EBUSY for the
other 588. With the series all 609 are -EBUSY. SSDLite MobileDet: 21 of
2268 return 0 on stock, none with the series.

2/3: only the path it changes ran (PREP_BO -EBUSY, about 2900 times, no
fault); the skipped sync itself isn't observable.

Results are the same with and without the series (MobileNet top-1,
MobileDet's 12 detections). MobileNet, three processes at once, median
of 50: 13.54/13.66/13.68 ms stock, 13.59/13.52/13.72 ms with the series.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
