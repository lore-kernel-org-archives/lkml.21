Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479376;
	b=t3sCZ+bz37xelvFNbFkkyZxw/gck4MAe9+KeNRJUulTmRzugTzXVPu4pN8E0RNCUVSbg
	 nIy2TiDd5bDGl52fhYy5Fx4mTdIrzXLxhSO873wPCWBiugWwna7HSROOjUoKvK2xccV0n
	 lUlfhauym2R1QAv86xbNwdgl9quvXfGQCtouv1pG4u7f5U+B+neHfN4DXSG3H1FgQ8gVm
	 VHOZnnd9x7fTDFVhbwtAIBNphKlLSuLrK/KVy6Grl+bqwNNyVSYZdTnc4GmoQpXLqVpxg
	 vJsEWneW80kAW5HFL/zBjsI5ud7/XdVEfyTGAE73+X6dk3eMO68k/QRIPynKM6L2o4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
	b=K27CV2AAgcGQIDNd2xXlz2hu4SM5ItkvtA7OTrngN81W2CjWwRAXFY4anoJ0Kb9oCt9p
	 f+cAHcWk6IZLLEzivvxm3tr5+ZjKs7SlWjIJ4qOFdrof8cW/KIJ3izpolDebfSSeXcbk7
	 jjGjUdVSCzg4UaX5A29BJmuz91ag4oGk+51ps0vQq0Mp9zFMftP1bk/Yqpb809IfYtc5s
	 Zck9WdvCWRC0SrQMR8Bkc2ZTAPnHIPR30XY52UrVYUp5CdbV+ONo5qID9jx3db1jpT0tN
	 O7vflAUGvL70mV6SDpJWFDnfa6iX4sgJ5HPR1/XlL5buZmHD/hnNbpygKK6gOzAj7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ6Vv8HF;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE6E606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ6Vv8HF
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so437098eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479375; x=1798084175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=tZ6Vv8HFKjjnHqlam0f+kBFN0CyB3JuxjT1zQMCM4Yy8IQXQZwmXzLTiWLWhvOJwHS
         LLZgPhneKdMYFVjaFQcytEwqZCE/EHPzKRtCW0gdSPBlZZu2QRmFc0eDQDBSAvcaCqm8
         m8FYt7QykeDEoLWK3Qr3DGG8jo38z5204ZMOmMc/MfvkUhL4jKokpXQF11r04HTDEUkY
         ucPQCTRA7mjqvspsZMv9YOnoruvdtcx+kCR+Q+2UDUOLHzvpps/DXGN60HEACP/tOEYh
         VTO2Q3gp3pj+Xb0jv9pq1pGJa4/9ksXh3OAGyeaUmrFCSAqKv7j/mMY4rNfzZVz/fLo/
         C1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479375; x=1798084175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=mRuU3eh7PMh/bs7xq+JcIjn3BhoooGSvR/y5WMiaKvgiBDA7exuBWr9RQDhjt2cJww
         koplq5CVUrZdWB/i2auGGf65Myu97CJCXW++pJ5R+fh3qGaT7M4/qD/XqVp6pLHPYzCJ
         0LAPX85UhLGqsEyd0SCyBQjjKoe8cgtZXbhvSfa4SZqyJrhitzEz5lTXSrvP06IUtVN8
         ahxSId82kipjN+shFvYQzJ6hA9rfwX+CjeT++UwfNPGYTshD1wTj3aCJMpl+XFlojfwR
         jGVKjvKQKXQxvMMa+OA9OInqvSLtIpK0zUP4EIWQG+PM4s4TRHQSW4Pu0EqCy3CAyCeI
         sreA==
X-Forwarded-Encrypted: i=1; AL+hErHEL0va8Kw2dt3x1z3xnGWafNsbxe/67x3XiH4QtnfBvK8/eULTLhsSCrjn4NNg7IxT1++RYwWIdz/q0YY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjb2i4OADWY2cOTzWe1xDSClw8D5aWcmEJMSjLopu/ziBw1dTQ
	uuJ/a3OxnK8dSvjH+zKHIgonK29croMs6pObE+IXnJEEpKLtArXzmMAh
X-Gm-Gg: AZFdTZcCcLyJ9H6CC8y2/4699B8rlSCtltXOZk9h85ULfw29HSdEpMIj/onHMRUUaqG
	3ACqqlOpvcXs/Ii9ozjn8pWJu7i1sleOE6DE/8eTlEtueqbt7n2+ocXTUROVQFdynHtmv8aIo7g
	voEp5CMfDFPUIHpax2Td4LlNomqzTcqqA8K+/Ej1zYasEQReQTAbzVzcnFyo6Gzpj6cCoaU5mm5
	yGreDGz9EMRSHIiuoLMFGvr6NiiGO0RtBKwbV7/oj3OhV4A1bUSL20lDnaF+jlToBxx6fRsSM2l
	TXvSNtXDsJ73Yco9QTZz3Z+/w6/Sq58vo22W8GmKNIMxn/AomlQ+HP25STgwAYVJsrN215zmAmZ
	zizDLbYem/UlS6TTRgLCDC7VbSE49rS07tjxQdlS8Iab8ZBvCwgNwiMyorA0p+BJ4UMQiQ7p7rq
	qSainjbKTCD+b2pO9LRk1PTnRR+DrXUS5vAAAayWb81ZO1MiUejmC2YBjFqx56v8JpXPCTIn9Za
	8b4+VT0YM2EOaLt9Iz8UEX1aDVvOBuCAYxnOr/xeIWsuoJL9ViJ/HsGd5lD+WHW05Vdu7W/t0wN
	UUtEXpItC/QNKH4v+3OZdn2SMENLSffEB0Ne6bEXflyNdSTexNAiXTTDzO31AEey0bPfyD8yHS0
	m6uOLgHcDsg5mD6OsWfA9z/mCOXuJfhqlm6INBJ8nFg==
X-Received: by 2002:a05:7300:730a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a7268e4b7mr561560eec.24.1797479374279;
        Wed, 16 Dec 2026 19:49:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm9875810eec.18.2026.12.16.19.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:49:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Thu, 17 Dec 2026 03:49:12 +0000
Message-ID: <20261217034914.2230703-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.

Built and booted on a Raspberry Pi 5 (arm64, 16K pages): the Raspberry
Pi rpi-7.3.y tree at 7.3.9 with patch-7.3.10-rc1 on top (three hunks
resolved by hand against the Pi tree's own changes, in ahci.c, gpiolib.c
and mmc/core/sd.c). No new warnings in the build, nothing in dmesg.

On this bench:
- cdc-acm: the CH347F MISSING_CAP_BRK quirk works from the stock module
  (BREAK on all four ports of two CH347Fs, a CH583 taken out of its
  application by it, no probe error on the vendor interface).
- Bluetooth: our hardware test of the advertising-set fixes on a
  single-set controller passes 5 of 5; mgmt-tester 507 of 518, with
  /sys/module/bluetooth/refcnt flat across the run (the sk reference
  fix); the failures are in Read Ext Controller Info and LL Privacy,
  where this mgmt-tester (BlueZ master) also fails cases on 7.4-rc2.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
