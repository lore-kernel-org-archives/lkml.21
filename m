Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736053;
	b=LPV9j+/zdJaOOdGJx+y5mv1cjrFUzv675FOClJXvX11XD+QRPUJk1po+p6POfXXyLklY
	 1OzFmCUfvpbs91RxHF81601i3NWcLz46qD6J+Lcuua+rUQ3cV7iQfUQfeq/VPKfMj5llb
	 Rk/2epBatGiT6gMb4uxBkvbYoZCd90MGSjJpOdUC5Ix8pOlEs0QoVNoRvkuHRmds96xEU
	 2DRjtI5sF2RiVpIqGBzm32ett/O1Xc8PklFS0GTBvlZx+numwb81SBLKq1NxLOgBo7y5S
	 mSNu4WlfngT0W7v0d9MxdL22lbNhENZB0WxCv9xdP0WbdLXphwom2DswBTP0e5fzOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=CQbaWLZsC/Psaumeo7RIHLzaENKWZg3ta7Z4hubEY55tXRFQwe9D5DVIPp38h7HxhNtk
	 qjyXz0Y4mksVuqTXshenLDOXbVHJ5inw4d9K+ABdUctlsKZr11GcTLlCBHYySKv2TfzvM
	 RpHHPEZk7K9KNL9UCWGKc3XtrtUchwx0jQoFjiUeOFEUE0gVh1uVcNrUAQBfEoWIwQOr3
	 jff1EBvTnumjmT6eu2U9JWl2CL26TCOh6Fn6Xj2Qkd6wXmZXfNW7W9vesQM7MLriNrbXk
	 4ODpZeKGJQiZ7Nz8WnqyIoIlgMDwXBJC0VjnDA5jU+8gHq+1uyPmdJRB/3G7zbjEFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnekJegb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1460606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1460606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnekJegb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso445856a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736052; x=1797340852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=ZnekJegbg4gM2eBq7cmdOenSeXEt4gc5ciuouDU4YpesK+KdUoVcm2W80VspXDmrry
         +aR9D8ivYGdlS34Bt9EcGPRFt4mO20sGJnUzon0c2MFAuIxMeVkSOAc6EgY5ARE6yG8P
         oN2RNuvwo6SH3hg3bh93zzVyRLptO6T4ep21N+u3k6MKH09YWpPId4bi7ZfoxDmU0RdJ
         +e5zjivZz7YzLqxv7ewxxr09Y5/fmfKxAPx8WNrzlgrgaO1oRkmRU+w/h8nb3ss9LRm1
         LXhI7YXZ33PIbwdXiZtvH1vqVYC8yqEQTSyh7tkvz/6pdc4tIadkP8bF3/6z3Mj8SY5l
         S83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736052; x=1797340852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=SuGlE3YUy4jm5hOp+legpOZYrChfOnU2zTFcTnP+H8Sc360qqx3uOfwS3W+krMU3f3
         YKxPO4K/cXQADWPQgE8cqTyyuJ4kYRuwzO5AmkPau4+OWa2Xe1qSINgfz+nMDgFDyYG3
         1fWVJml5zN9+MAOfwncl0kqD/juLrx6xL8FwqThEuzOUalZr51NcnENoqoIld3c4OLrI
         Fx9SyU8pSTQqVjR+T69SZjEKNP9XcKroqcyrzCq+DrwVwXvkjS08TljCECkd7gCzAEO5
         s6JXJc9ONqFywc5ZZsrNAVIi55S/hux7oUQdKp403YSxAQhDuPXV5vFdGs8YkggfyjCz
         TKHQ==
X-Gm-Message-State: AB4q+uGuLvTFK39wWg25lTk7PJHw9ee5wI2QBqICmDQnKvXDgOd3VXZd
	MHZfEYZsY1oTL+KNOZBOFezt1tZK5isGGMmoQ98kn28HAQ7k/6jbe88L
X-Gm-Gg: AZFdTZdQaJ3v+/1ZdWl9DsTeq81NzSTDXXLkfe/xf+eyW4bKaQvSffcNjLIifFwaVmZ
	fl+7X0J9/ERnfywaZ4PBtP9IzdKtTC02XSG7AzHVtWT2cvwnv4BfWVnsjQ9+S67a12MRC0NITXX
	lQnAvYJge3vGjMsL7gAZbdMm2+X1oqI0LfEDTAYpsxckwHMoKhfFkiXVP1WuAVdkPEjjc71ixwz
	nD5RfzHOFB9MUHVazI9f/lyGfJ60mDp/eBOiRXmtl1AtTURZdRshSDDlgdGTtggFSDIcX0x/P/w
	2byiUSpMKcfT53g65Oa8LUeU1nszzVmjXEyDBFm5leOqYpQJ+lOLjpsUNs9Ydqnxm8TbQ3tmxb4
	kVQsB3QvWCnU1UZGI0iMZb10QXkPDDprof/1FyfwA6pKAqzfFYY1zQrYmTcCfMeq3XCdRYp8vT/
	Nhp+mZR2FW3aLp9R0xPllEcgTGv5JfQ2vNusNTNPiQ3iPaBIVArKcJ45TV8kMFCVq+FRig0WhSW
	zqw8UK2bDqtWzIvP2QIhxFOlQS4AMWyFiPl/JHc9HcZTOETXdZLBUa9WKWFY4OHzS4pi/Sn+Y6q
	a7Db5+0DuH0nmQxd6A62LpDSBrJBCbOTYgVDOnFfaNMSnocs+ADOsMLBl4Sp9AmIEzyfzEyowQ=
	=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr12809191a91.18.1796736051979;
        Tue, 08 Dec 2026 05:20:51 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbcef1esm4484581a91.0.2026.12.08.05.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:20:51 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Tue,  8 Dec 2026 13:20:23 +0000
Message-ID: <20261208132023.4012-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87se07oqw5.wl-tiwai@suse.de>
References: <87se07oqw5.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
