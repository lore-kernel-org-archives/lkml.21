Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122454;
	b=T+3/5Shk3YtJ9RLv2eVYoknobPpLG7N8uqE0QRnx2Ldncd0XZIKn7zsoNCVyzuiA28Fz
	 vbs3bp8ETqBmQfjeKAoKchWt7w7WuXeLD/HKewdAx2ZMFCgpFu2og0ux3yIxt+vrKUPWV
	 qZvwavHQNJoz6CZYtbN6EeesPfGA6iluIBUT+gWfShO3Y3hoGhhC04uhNB3S4CDqPriWa
	 cY+7zrDu1IS2K0h3oqMVY0zKmACZ2vf1VLSdSxMCt0nMGan19fP+HuNj+RqYjwViVSSMD
	 ozz5TxJGE/RegxhVqJT4fUowmynh5th9CDs/9mrmDLWRtrTd1DyFoSdz704oMG1vBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
	b=Wq6+Nu7K87J1xdXxgkn6+vl6vJnYQwkYBoH4hoUEVHmn79b+cNvz3PwVVIjKpxhkD+mD
	 guyy6GgHq/V4Csi8ZsjFrgj03Dmfy9iLcB7pBxc1koLcb0Ath97tLQJc3Lrz/pncGge+O
	 ufmmQeP9o/fbw3QpHyIZvO1s2nOrBEXpEev4WVSaZBt4zSCUqXFoEzN4pzRNYu7n+8yqx
	 0IjYU6C4la45oDGXw/xz6Nc8ioK2AQa/QK9m0c/8rE+4bFMiw7l/CLWs1BOr9SdBRcPyI
	 Xh7YLx45czLmyTRNXz3JUwqwBz5AfxxLXGNWCKmF2iH3GZ1InbJ21q2yhRnTScbp/pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4elc+1;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E244D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E244D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4elc+1
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d822a548so744462eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122453; x=1796727253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
        b=Hm4elc+1xEFyjZRpwJ8ihYQx/m2auAC+w6TSeJKyQvjdag5XXQlJZe6gc0UakwiC7J
         fvjuArEJIJMwS+Uj4Hu5urMX2gWmxOsqf9JJetVtq0OvxGD4Fpx43HC7dCk4HQ2wsHhh
         hoN+EbTPiYxcfbgXPM3FiHIUfdnDj0Ap/IxgHtW0bbW1eIqVKewZX5VDLyC8KjqIsOda
         cgMM6gJc12PMprGtijR4G4OMZwLklAAZmgPWdX0MuYgLp+OipJNaztzsElIEHt/HBOQ1
         pC9PoRXmCrrpEAxJgDnQQeXbCVRlA315fNd2B1JvkkEWvxAuwDWeOuh61T2qzwenZHGM
         6IEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122453; x=1796727253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
        b=qjGH9dVGWpmeAUdyLgrKlWRoU++HhcrV+1At8W3WrED06X3oDqOamyRXrQLTbsqeTq
         qcnLAQZsW6ILTzmuNQ8rdLYmuPf2/J8tAaMxwfW9Swiau9j/DcLULGAsozQpNO2vHb5e
         06803sbnMYkhZjO4xLQ2YgUzOfRq2Ls+CP9yE2Cl6S0tVwYYkqWDRvnCYDp1DpSzvRmG
         mwRR2kk/heBiHt1HZl2w0LecQUibufT9V7eaw9VWm3MTE1hivBusRTNdkhKEBRdNDytN
         RdvIvdwXdLp7z/TCHyJr454tMpTXEXBeXZ3kisLntmgKOrtEvZkhEMlaMBfWmSa5hb4k
         Eq1w==
X-Forwarded-Encrypted: i=1; AL+hErHRRn4GxMlnKHJ+OX13yWKRmrAOkFBGaL0Y7xIqDDESflGMYshYyRyESzjY/lys/g+XHVF77tt6vVU2gMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/lSKiJSMxCBNLnX5BwbrNGR7WSAOdYP/XXqOC7kAgPOPqbC6n
	Y/+t7Nvmrpk77Kntb//h9cXvHppNPvxZKS7NdA0lANVcSpfnAVdatIeX
X-Gm-Gg: AZFdTZcgM4I/N5LmRlmhuRJqFj9HN+ySEVOZDp6RRSWApCtAZZsakiyFX9rqkrb/4ED
	A6VeYG0LqF03KUmlhdIF++fe1BM8MfNt/KtO4lbHNDuIcIkUZmk4ot0/9hmAZxTAN8RnRfBpOHP
	6zbcdEZiJJV9Eh670kiveLTen07oQq6O2sqLN3gd5BEDg2wfNWQF4ZOaR2lAHHrOuPvOfndqy9j
	MpaI9TDgcqWXyKtvQScsawTyVq5bvEEceT/cJSdPikRuyPRswMTIrhxvXVabzzrrwmPPYIE02vc
	kdhoQ3X89bC7Cmq8mdx0hWfUA6dMDuYCzI+Y55dZrcwnWawakSNuwseWIWxaDECGPewuYRXEWCI
	u3pliaPdCpk8CRRAHGbznSIROLX0ICPxGwYWbUpWh7ueSkW+mBfhaw2pqe8ZyXIKwH5XKxXnR7g
	43mRY0d2BStyxQJMB9+cCttMfutCKEANgShwxK2XZzbkEuuesOmO4CeaaJGU9oWpfencZKzjYsj
	pJrKsah0lqZ0QG6pjDUiB8Y8fnfiwXjais4jtiltnlRNau2aT/vaO435deju2ypGJ0uPquHTD/J
	2w9uR7Qr37GAaz8ndP6T2PDiuc2CXJBCq1mkaNKfQw0OUSD2C/xBygMnjhNTm7GReS1Uvof7uVv
	Er74RWx5W8/+ECo9/xb6tF2iGx0EWVcph9ES6y0ZoC2inSlBD2257j40HH0fIVmrmA1W66OHv5k
	WKIW3BGncdHAlB
X-Received: by 2002:a05:693c:63d2:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-386c9b4a666mr30101342eec.2.1796122452916;
        Tue, 01 Dec 2026 02:54:12 -0800 (PST)
Received: from esteban.lan ([2001:f71:5160:2b00:ae2a:b9d5:71b7:3bb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm75005584eec.9.2026.12.01.02.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:54:12 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Tony Garcia <tony@loafecho.com>
Cc: Ruslan Bay <ruslanbey@proton.me>,
	linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	hansg@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dan.scally@ideasonboard.com,
	djrscally@gmail.com,
	dmanresa@gmail.com,
	dave.stevenson@raspberrypi.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for Surface Book 2
Date: Tue,  1 Dec 2026 19:54:09 +0900
Message-ID: <20261201105409.503504-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <listreply-54add1dd7a4c348da7bd@loafecho.com>
References: <20261113024059.1087031-1-antoine.pichot@gmail.com> <listreply-e807c0bae167d0ba7e4b@loafecho.com> <listreply-54add1dd7a4c348da7bd@loafecho.com>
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

Hi Tony,

Thank you for testing Howdy end to end, it's great to see face unlock
working on the Pro 7. I've copied Ruslan, as his series is cited below.

The "DPHY non-recoverable synchronization error" string comes from
Ruslan's IPU4P series ("[RFC PATCH v2 09/12] media: ipu6: Add IPU4P
ISYS ISR handling"). Patch 10/12 writes the receiver's termination and
settle delays as computed by the IPU6 function
ipu6_isys_csi2_calc_timing() from the sensor's link frequency. Patch
11/12 replaces them with a value reverse-engineered from the Windows
driver, but only for port 2 with two lanes (the front camera), because
its commit message says the calculated timings cause capture errors
there. Your error is on csi2-1, so with v2 that port still gets the
calculated timings.

With patches 1 and 2 of my series, the sensor runs at 319.2 MHz, the
only link frequency ipu-bridge gives it; before them it ran at 240 MHz.

My hunch is that the delays calculated for 319.2 MHz leave little
margin on that port, which would fit an error that comes and goes
between boots. I don't have the hardware to test it, so I'm not sure I
can help much more. On my Surface Book 2 (IPU3) I have seen no DPHY or
CSI-2 receiver error.

Kind regards,
Antoine
