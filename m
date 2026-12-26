Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317336;
	b=vmvF/0q86eE0+wji5SKNpi3qdsthD7RgAuc/6RATVNoDR+uvtWbuHF6CV11tj9ly7s7C
	 XVTBcooIVKxkdnTQHyRXYCp1NYbqYTTlYhGc2Z7ZazBz0H5tlnbb+PYFD406lqTcb9j4f
	 wkuQhT8Bu8yNTFOxdMZfbGEXxsKjojews/XtjoNLqrFu+tF5ZzOz5bZfD/wqU/3JoxWR0
	 HY+oyChNFFvE5vJpyORXrIJSjlphm8dzyXF6thIvyLUrnNkSTHP/vgWdpaz6mrH2i/KMo
	 a0gUdb2JsxSyBOsoT1GcYl4kVbwFhUbERc+ET99TNRZFtHm6sJmYC7BQlCMZ2v0Vo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
	b=QYQZoHIjDz8EKIkWDLsJuanG37my1eN20t8hyWh5foQALk7i1n6Al0i/UAs3gYy50KpS
	 g4vP9cYHonxNO1eG5W0r1LnKl6XowY5zYVhEGiGbNxtH3hvNNfODIr+lRVwXBgSAgJvXM
	 jhZRL5KSLcBdTTZLHeslJcS4nmHxybI3wrnYogLXFuDHg8muf2o8ZWlr25Dwr4CFA3ggX
	 wpMKjxal7/69Ol4xuGapn1ZVs6ibZTgFnacXbkDgXfMcPK48s6mr1cIkEqOA4IB6feLd/
	 f2jfo60bDO5AOzPlU2w+nS1fyBG1utF6DyufmhTwZdq8M3ejGY+YMUUosCeHCOYfjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zSU8olEG;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBA3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zSU8olEG
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5783180a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317335; x=1798922135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=zSU8olEG3KzExzAQXT+9XcgalmGIGunrE1yxYd7yL96P+7t5NdBSN3hmQ8E4SJifpD
         RUjL33G62gFSGV1yRg3h+hnZSsRHGPnthHphjEvVSjLrnFK/C1O9pm7CJbU6GN798XKM
         tPHoL1UHiUQyesEVlYM5uaRN012GMPk2DYkxeog1ihxChyaIBDcYqex2QieSMpQ47UnN
         YHZer7YeIAi9jY3/47EVYu41tLEl5U7iXI3xl0dU9fBVRdSSmkUfgUCWF0uBMYvstaIm
         RF+Y4CgfK7yLsCTQzvd/WqDC6c1nmHsusssjWHuK67qn+pv2iNjyO5fy+vZ0TeEHj38Y
         JmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317335; x=1798922135;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=uSQA8NrOjmfuuxcbWI9R0NFMxCbURppYRakBxEbvv9gIuf8XHKpOJohTD+uOZpoP/3
         e2yika1br5bKyPg9C6pACrUZ7WnN+5sEBRbd06rwQVvS9e2jhxfWGzBm/Knevh8Zvzt2
         TZxm/eTv9AtL0QiiwkFb2EYsKc4d2n16jih+EffhfbvHzaYSQeOHkjacCpNOPj0IQIrb
         Cam24MhCFm0rTwtbHyLE3BZZUEXmBdD9DEpYjyhO40zp4++2PVlYbpwy9QKP5fZwuuJ/
         b+anZOLPtrMk3dUlk0/gRCuLUMqiGrLZTvQKHIF8a6aUigCP08+wMpXMLcZStpF9ifay
         mkrQ==
X-Forwarded-Encrypted: i=1; AL+hErGgt/D7roRDpHtb1+9J/cQJ32oESj8VafYj6uhy0JsH4+prnY8Kg3Wt0gH6iGmBj1ii0gcVKS6K3b3mzsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvqVcoZm/A9ZyukMmMAu7/LVZrmELwASwQHmMfdX7sFa5wZQBN
	sAqBLuzRud/Ejo3zBPWZX0pE/2saRyp3FkIROtptpuLqI7BDyCll2bUhAzC9Z0vOwEV2pWH5soY
	rGzs=
X-Gm-Gg: AZFdTZer7BHB/27Uz7sHQ/w0Lz3h3oz793mxpapmFnY5k1wSNmWDnk2pP7LqDQyK8sG
	usJwLpUOnZhSWz/0gzg1VuQSQ2MkP87+tpoXQCJ7tztjGE6idiL1siLCZvncq+uFKcH4ckhdRQb
	qk2N5Hf9RZZdZjEgqkNSzDBipKxJH5Xib93/P17qRHlN9drJ6y6G1D4pNtgt7peN4zCh+ovRlJR
	96dXpwLyt6Hy5vpdrVcguv22AciZtXlMj4T1BmIpX7hVZgZVme9ZjyA/hQEpp3Ol+9P+Pay1GUS
	Q/n2vdQ1411q5OofUbz3k2DpQc9JzkrmU0oJD4kZBDL2xckW1vczdcmEXqjhDa0Y8QoRtYz+Z/J
	A+lPh7tzttf4VjFVdzYQbEXe0x5z9Adj8Hu1pwPpXeFygKiKta+UgJ3PDo0tTdwl/qyQm/0HAnk
	hVe5pYBRwdHR8hBPFKEMMqhOV+/CAohRmA9A1u/uWNRjLKbxl+han/wP6ncMEia6+dycWu/cNTu
	VPK8yZ83WPfB5e6d5jxplawq/2xUMnlmiOmfnLrYl/VM/mdiCv4QPSMQg/wrx7tlEI0fSPzRVFZ
	B0K1X3LFkctRrcISrAMYUUj26LI7apWFGi4sgnJIUYcmpy4/lnFUWWsKeWuOJumN6vOGgZEswh/
	BWQhd4nU6hq/KYM5+MDpO5iDpGZsCGEu4gijCgvhqNnYFQzMOCDRQ3SLkKT5wDVeXKWmKO2ITzT
	DlkSy1g7z7dkEtuNuya0WiN4hGC/VgWh7ygJsGyBR7SB13yH1cmBNGgdrvDkNvzNXyEuYU+CgYs
	MoDz/ZkcGUoO2OzFLlxlnNCwGdVNz5DjCDZMiwBfav7pu9N6hayrSjazhs73MqNiO0Aqon2YV+H
	Px/NSI1iBvs1SmwkicKRrgIFjN6aTOlMQx700rTGKzLih9TJvLSXwtYXlCwA8cXDT5AUS2GWUjo
	i7yFKj4SD+VgNrccYDGQM
X-Received: by 2002:a05:6402:42c1:b0:6d0:a9ad:5d09 with SMTP id 4fb4d7f45d1cf-6d2ffda416fmr10156796a12.39.1798317334670;
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm4266202a12.18.2026.12.26.12.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:35:33 +0100
Message-ID: <20261224-07-1225270-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sat, 28 Nov 2026 18:28:27 +0100, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each [...]

I withdraw this patch. Too many of my patches are pending. The fix will
come back as part of one bundle.

Julius
