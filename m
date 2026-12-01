Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129417;
	b=pyCx5hSu49DgmL9mJ+Fy1sCBf3noLNgkvrza7wXWuoM6r5Vr5dNY/ISH0L0xBJuOVyOc
	 ENI/ZLVF/q/3oW9hOXuO5zQMWzMb5teJ3XtpBiPMiqiulfldikP9x2xzluhfd9VCMyRAQ
	 8ajFtJ3l5tAyB9ALxCt8jOsU7mFVDs8wxkhhhRRVtoGsN5XCkoKmLuiPjTXHZku3l7ILc
	 eJCMZ+l6jxZz47c10RM8yW46ouRLQF3sCBHspckMHDxJts2soIFb75C25mYkAZ0JpupME
	 XxUOdQiTkJFsth7XiBZGZoqkodmAvVo5rAbmKLd0F/HWee5ylk0CZu5vMjKmx7huDLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=ZWlWYv9u+Ex1KFYekJoSWyao1QyN5OxizvoXryM6YgYZUU0Wc2rcWsci5SZSGQsGa55j
	 Niqbb1UEiBJq3eYzwd+S1gUv2DCuKSqo5//+1++ipieWn8CcdyN6ZyD4JqRh3eQhed7LH
	 FusDBODesM5DxiLxh91t6lGVAdtPD7WYs/Q9oHUigws0V2Cbku/Rfh9IGmHwA5uICbRqb
	 HdWT8MBWvo+5qC62ZHzWWA4cUDGvX3ziYVdsnBEiMpUvzy73p8tnYTprf2z5Tu/7vyko6
	 a3CthAY5NwI36k7meSKIDv5nuLgvzM+/ieLJliVE9M6S3+ogw6IwTffk45E3dR2N0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN3oe1s7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBBD606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN3oe1s7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-380c28f9e35so12477324eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129416; x=1796734216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=SN3oe1s71A6CJcylipaUjdE1zREEbV3RdHodyJHgHbWs5QpiFCAMBc4PNS9NZ3+leG
         IBsO+Y4wLBdAKQQUGihBnC2XJoU6hL5wp3o0cNugn13HSrFr/tcfoILEO6j1wYiDjQfl
         rpCzlbqxwld1nr1cG9oJ/mZwl7XxSKlF3hPOFe+4ljWcgL5vJ0D91qS0ETbJnf9C5MF4
         YkgmsnoIMc77WdGCkdUWWB79WuksMRhiWZdJ4z9YalJciSkbSU2CGykEWQMF7hBVE0fm
         pcYBwlCewCYlFBa8gp0p6+pFsXKdlpgyHJRvDuJ3AEaoqy7rord72KydL3jY+XdRWFIX
         OE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129416; x=1796734216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=jgRe7WxKjbwE1+103eTHhW2QonXwkkRnJMEvM2C6R0Nlm9m6kWX54hM2dRryZMHtdN
         wCXlG1qG7hz5tpUJRWZcC5QZBo7oJ/H5RV6PbTGEw4hfjuNxzgNVRATkoHohDe/QGyDJ
         4E02fMde5H2JSTVHJsavgadeuNgM+6jDZDhcSyMbAKk0EYHYOpLJT+qc1PFaCJQuJ0Bs
         MhyBSLboJPPBySP8pwFXV/3XqtMZ8hnAM7bQIz8bLiFpksNebgmld2itD0CFvBGVghgp
         Ry7Cgn878M/Dc8QCbohzxNGqFRBSmLzO1JjFR4JuWkucqykd6+7Cuak4XmnBZu/TT86r
         fnjA==
X-Forwarded-Encrypted: i=1; AL+hErFXGlWWotiNEq3zXTnW804cvI0tQHBdaHGa+yN/OK3JMQl1AUJjjkEKeUwOS+vSiBC2r/SJ4OWj5LC/C6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P1yli9A0DA4OBTslu1TvWtvm/6y5kbirYsPqUE3asxUdou6H0
	h98LS7j5m2zbV+ykbApRAfWK+0Y7AG6whvpAkW9/4qzf8NHUJ6dhsaLK
X-Gm-Gg: AZFdTZfJgDcUiJoehvK5S1mImkYIUClAzLbz6nsQw0Oivh5N8sX/+PZ+LRAkb5NT+K6
	VD8Cdjw5lybc6XwgHluBV7R3rH83CjUB3YSt4W+FmtDc8/Uma7q+A3PChaZE7wbu2RH6q/K1YrB
	tVEa2bJd/CdrxtzrpXd3j0FDlkhtfkHv0vAPWzgufPZEzOOnwL85j5zM4/B9lUdZlfuZdmSpHAZ
	IPXG4EfOIOYupvLcCcI1atkBYAixotmoRX0pP2ZsYmgahHiiba6dB8irfiUO/CGA/tSSZI3NMsG
	XeG3GiYaYuc8k6HQAlwY2xL5jZp8egbIy/bf6rzXKUxvNIkHnbZ2DoIBQ1BuHj9OPaFSF3Nhbcw
	3d3kc99YXoAiljACqqhsmx2Dm7OvYJ9cisgysglLmjGoPTwxO02enYWs6HBudo7xYetZ4y1QPlC
	VhM26k1B9jAhRcjiiHOFQWEny8J5tDOlim1r1I3pcREoL2nl2Qi10Pm2b5RZjrByCQUv5z9UgaQ
	QPLEbKA9ehrrc06bxHVqrKlnml8XH7X9pmGXG3cWFTbMPOR+rShlYrRC9WtkVCBZaV0v4FfPqO9
	6C8/+V7q8ejOxBBESER2IrLXBs4bSI9Tvitd2d5ziXF1KQNNu9wpiY6tGFN4xt8S6CehD76NeQ=
	=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr34944333eec.12.1796129415913;
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm35338231eec.27.2026.12.01.04.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:50:15 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix codec unregister handling
Date: Tue,  1 Dec 2026 12:49:53 +0000
Message-ID: <20261201124953.3129-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <8733sh1lk4.wl-tiwai@suse.de>
References: <8733sh1lk4.wl-tiwai@suse.de>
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
