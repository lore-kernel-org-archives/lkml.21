Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323153;
	b=lFAuzhH/CTokdMj3qGJcAzKoUrwcO0LENuqXDyzm46WyUkuw8ZGX8FSjbHrQZpar8p7B
	 bLLFCBkVSvflVzyHeDfkRdjnHB3aT2QtmwzOA7oXsjNgBaxupMdY832nx0uqJ4uNm/JNt
	 6SS5pKmKVnDyFUeukab+Kpp6m3KyDuP0IZgDk63kghmOGjCwe/Xvd3Tm6qanbtTv5ErJ2
	 fNvre4XvT5GyXLZWUs6Y7+8xDCi1E+TqaJV6/pxSVRue0H1gJxis6J/tBGBAegiVLdmJe
	 OEY0LWVBOnsTqp3Tb52N9IR0Sg5H+TalEHeyOhSV5qyCiiE1zHDgbmYsLacdvEmI9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Nff3NegXrawmd3gGDiDJmaoKK8jOBE3W4XWf4X8y0ueBDjs2Nxfg7HqtgJq6K2JZtyUb
	 BB0opiG5hBSeUso8arz+FfTH+RPC/X9fkeV9wRsSjqzLg385uqHCcFNJZ3CvcO6fOGBB5
	 XMtlRKVqQWQ3aFbt+rn+Lqq//Zr5mWQdALXPLXpjyDx4+PvshMsMD7RGqmpNQFUENgfo0
	 5lFAIiwSlV3GK+qd8C1IOV5jjCvlb7y0BOyZkBnvsrwOLpLk7TUquMH15eA1xlZ23SaNF
	 z54C8yDGGF/i4j0RGE/YTsbD5CiDS3KtUqIW+oSUAKUkCurl6nHCwgE8zPZSc1HxfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCloROSR;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C40F606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C40F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCloROSR
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso116394c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323152; x=1796927952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=PCloROSRVcyoveT9wudF0M5h4vavPYAcLWjAKj0cY/TQj1CNHhogc+9jEjov4zavWc
         XRSou+PDzNvDYx7yEtsrFhVL9O1E2aLUJej9ejLUKSKF3vd53Hy8vhkJgxIeo2T//dY7
         Lpijeirp+s3cnHrsLrbqGhrkVVhII7f3yTSR0dLvNzJAV/taQhVMgWcBj/t5OpTlBw1K
         jrF3p75TkQcEIDtAd5Jj9M5VoJ5p05Awdypazvj3pa94p3kIHQ8DFQ0TlMQ3IvXI7vGo
         jb+oRQXCLaexYe85uBiX6ANRstSBeI8ADNa9e8j4xxGwUitQV9j5EsXN2OTRv7pH+LoJ
         V0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323152; x=1796927952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=lfZPgbg1ZrlvXMKXiA9DVasQ4NidftdX3F26K9295PwypyAfzjQSchjRA6FYSVZ1Gk
         Zxf5dItzfgjbfxzaEHqb9RLDpZgUa9YFT8cQ1OXvTOKUAcZ7rbaPzbLDL5Iu0hWGr1nX
         54GApPgDyxtKopkxjIaTGlKBbCgtC5B94nMflI55uFyXieL4bMm6cD0MpZ3dCMIo6LEr
         ZetWGL++2oucXvpMQeArFhPb5GwDvgRkIvtaTw6qrNj6ozUFgIuF1pnmQpzRUajz153X
         L4wqAIH1F/DeGmx8cOxOjgyEtUXI8irFF4l6KSEVnRcAzm+Lh3u4ZniD/ZEkcRUE+COR
         s6VQ==
X-Forwarded-Encrypted: i=1; AL+hErEuJDfmKJc2QJ8EutwIRjSNmwiAR0myGv3B5ztgmWU35bqgosL8yro7O7EoDs4E+v33Ao4gAACCLMNgjKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oazFPJFk9CtYK9DfDdRio4mAb0slYj+An5tg+ZEkzmgDW3Gg+
	kULwcCey/VzZyZoxJlU2wuuwfY9B6DFVd6zRW6kbLlQjfUClypaXSxQG
X-Gm-Gg: AZFdTZeUDQdHn2DuWaP/rPWaVvCNQLbShImJV67AP2M8qKevc8AwBgwEnqDSdqjsVeJ
	9/DaiZWY7jOeX0eq2IXe4JVZk/s+ZbGNeeg71Xep0G+hW7Jsoy8tyP0rCpaU2TYhQVsHLECIRHB
	IDCzmFpyjqJe0SKupxWhApWxPs597XttpxG57jj2KQfWC8krLP3QNHWRtliYKvZSCEbCsWSDxbg
	3Qsl315xHYc4m+1OrqNjbjGDEoArurjYVilSTKyafGhj4T1OUaCkQ2oNV2CtCkotTzUIwhR35+1
	OFEpNjE0HiWWpXefmYGoEgqLGllG2dGWCEj0GmHMHV77/8T025SF26mmJt3DvsxOAWBxddsB84+
	y4JDRso0hrIywzYIJtWOpveIvqcgYHIHMQmzIqk+dh8iqZAGHuYusPQ2+a6NM1c9XZ/nBVzzg62
	+c/5Kf6l5rDXKWmx5ijOrm+jTgLDTVd1vgDm0fECmyBbojQghGCBYOdZYGDuObx2N/GWbTrFlrW
	U146koWNM4xH2LWXyfCmEJ6xXr62bhzdeONuD/dGv/bee+lLP7WRySMnDogEVsrGhq08jICBDie
	GjDbSniogMsk2btwX+hzede8Yx6FYQtb0WbWsJCDc3Rv+LYPVpuz
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr39687603eec.32.1796323151561;
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm139119133eec.14.2026.12.03.10.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:39:11 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:38:48 +0000
Message-ID: <20261203183848.6205-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q27wtn9.wl-tiwai@suse.de>
References: <878q27wtn9.wl-tiwai@suse.de>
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
