Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131846;
	b=SqiUGTsUFo4rPPSwyV5YwfzNR0798cxZ7kEW0QxqLq1hP/TZZErKvH2LGS5FqgtfewIO
	 BYbwA9ZyunMTJ2G9dVXfp67E1N41/Cz67TZk3f6zKreT9QkPmEriNkBr6O2hx+86cJP4b
	 G2ECfqu4AkkCJ++CkV5PrjoQ4WLNsVj3riLed8mk8HaAXFxgk2r2IawN5mdekX34pVAiR
	 IWUdxx3NgINpVkQHhfVTn3bgAHuiwJXRWWTa+wSmISWLump8lD/8b89OrRkJ/K89BoAIR
	 iyWdybCMu0vXXblJsK44iZxkkwYNWfImKO1Dnmd9Z85iu481Grtr6Z/HawLp03nZaHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
	b=x/nGkAhxMWyR/SrRz7vzvuNuL3oFjJHEZDJFwYf6bRKs9361lSz9JKt3Hgi0K8zp4vLK
	 a+vyLu+8LXFxIZof73KMMesvcyvldG77ogB8pomlpG6QWorhN7L43t3+LZCz7N/m8nE6B
	 RgS+OlKEQeciO9rhXUWHNjinO/QZ+ps47O0l9JRJ5RyKb7dwtiH7zug40clNuJRx34473
	 dVWFe2knn7jJVvHPWGaweu3X8dC1zifdky+6SlN2YH6AIgnIVl8Uh338oyGuzi1R/2UmC
	 568rYnVlVCcJhib6uA5FfUtLFnxBl1cXE04VhYXTxVbHtB5vRWLCCSciUZRpPcXl6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lv6p6kiR;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DED606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8DED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lv6p6kiR
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55dc111ae86so43674021cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796131845; x=1796736645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
        b=Lv6p6kiRgVk7kYztS/+D4B9F+jLYIhR1l3d1pOkInrj5X+1AJ7aLXmfGgKik9yeYi1
         XiiIvKBPA65LG6l0MU7X/R0c+3LoRI9MMWrt9JCarqxsJ4N+jwb2S68obU4fUxUX5RM3
         ccm9ne/a4xEJJ0+o2Aesmy0MaR7p/AQXuWvvSHXy3dHYwobP5MaZfeI26mID2gm9iOG9
         rDABG56h6ItxTRl+QvH2+xYtOb2Pf5YqLmcZQmDCaYUprHMkr9bu8It4h/s6smCAfQE7
         W/dPOEnpR1t+TaHalew+Kkt+Stf2UX/00gKprlDsoz8oQfJy707jyZIOux72CoLudfe+
         IcZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131845; x=1796736645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
        b=CLxefPz4+uSFjLmYJrXA64f25mRxcHJLMIzDiT3Xvrb1ZNiUBPaBsrEXElS34j2rzR
         exaEIduXGCVJXeKkkW8x99K28zo1+FIEOEqXt3KdUt6uy8eOrbL/GyeIGbcZMRAnKAgh
         wLNtw5Lqn8A01hLUexbjjDSvxd5Jt60n1yIWh12gMsbA2/ga+ZNSnCfoOslFmEfaMPqT
         lL4Tt4aK9JbjqXFEFFIdtXSEixX5FSNOp2/QcFBZPslgf4suHZz9TsBMLwwx9OU5LJRa
         EIMxWQe/LkrdKbeX5tyBVCdJt3POYvo3AFTV5wZhXEOQIZgWA2ul42ZSk1NQ2mnt8MpF
         Mh4w==
X-Forwarded-Encrypted: i=1; AL+hErGBmLvKhoYqqu5gfqUjlwBMrRHhREhvJLQ8wvBTqYOz3sygcXGk6ti5ivVmZARyEacXa94kqiY8iyWF2mA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yqP3BghAOUJT0eUa9XQJNc3C/K6Zc73LLe9yPstQ93ZNqoaDg
	ddPiUmJd5mzh8JHE4HFjw9v/abi4sfx1WAuEnU+zeEEtwCBzyUiE2UMezU1A3l0lwiI=
X-Gm-Gg: AZFdTZceS9juD5hCvSlFnM/84KXas5ipiws9bA6S6WxhvGE3Vy+P+APutytCsGm1Y3Y
	ci+bDUUp8QgZYiFsLtEhkM3GaWn89r5OBhJNVioA1qAuhQedV5RDqXohzaC2OSpdfhpOJLzEEk2
	jmneN3F/c6DD3puiE0gy/Acc6aZqdqsgtasyiEB2qNhLYoKJ9P2ciiBFjYcTXjB7ZB3kwHYTN61
	xFNNW/wPa1NDxu2iqy5BtAmDeFW9IBRUwTqO3gp4vBmxK4DpuvBLmGvV46+/hQJb/SkMYZ+VZ/R
	puWkkboq8pZ8aa8uWtidTA8yYv6n6LaLPpjcxFtvA4w7t6DRcFnGp3fzGg4xj333Zw/AwIdr450
	+6j59p/oRfZBJTty7M7h/tXaqQV+fPbQaXqfxCDs3GZIMBVA1WejY6Y1ooacy5nVyG89J27ZKnI
	1X6nRr72OCG+HLum9DB9STMcRFZ9PI+1LtAme4vdmgZLdJOPFNvbxgxJ2szC530AA77KkSMmD6q
	bRBYKzb1R5fhPeisfwdVexricQgFiJZNkxfEJ9i8oXr1F+4jjsdpmL8Q2bepEDPmxw84sT6Qx5b
	ThfukImvhB7CPG0nOt8y2CmR2TevkTheyoYrt4mMKgolI07dZoSA3l9UZcaWZUJhCgBTQOrqsQp
	QXCwd71f4gs57EpDl/mFWIPY=
X-Received: by 2002:a05:622a:48d:b0:55d:3689:913 with SMTP id d75a77b69052e-55d76aad14fmr683987411cf.77.1796131840932;
        Tue, 01 Dec 2026 05:30:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm314245941cf.2.2026.12.01.05.30.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 05:30:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Tue,  1 Dec 2026 08:30:39 -0500
Message-ID: <20261201133039.21399-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e7ef0930-f64a-448f-a8d6-ef5ef12813ad@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev> <20261129001904.79077-1-bugs@stellman-greene.com> <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev> <20261129135306.80838-1-bugs@stellman-greene.com> <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev> <20261130041003.16909-1-bugs@stellman-greene.com> <920a6176-c633-4e10-97aa-cde8103e94b5@linux.dev> <20261130221231.76622-1-bugs@stellman-greene.com> <e7ef0930-f64a-448f-a8d6-ef5ef12813ad@linux.dev>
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

On Mon, Nov 30, 2026 at 08:53:55PM -0800, Zhu Yanjun wrote:
> Interesting. Would you like to add logs to check if the returned value
> of the function mr_page_size is changed?

I added a log inside the copy loop in rxe_mr_copy_xarray() and reran
the same NVMe/RDMA scatter test (arm64 QEMU, 64 KiB pages, KASAN). In
the copy loop, mr_page_size(mr) returned 4096 and PAGE_SIZE was 65536,
with and without the patch.

For a copy that started at offset 3584 in an MR page, the unpatched
module copied 1024 bytes in one chunk. With the patch it copied 512
bytes, then the other 512 bytes from the next MR page.

The scattered read-back failed in all three runs without the patch,
passed in all three with it, and failed again in all three after going
back to the unpatched module. Aligned 4 KiB I/O passed on both.

I can send the probe patch, test program and logs off-list if you'd
like them.

Andrew
