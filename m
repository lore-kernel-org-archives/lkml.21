Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624462;
	b=dAq2rWxKMT1K2xcYVeoE0WcgFUbEVoqqgPdteS4jERFIkx3sFlWQwiFYdvdchONpXPSM
	 /LyGJyxk0h2bi0fmoNs15OzTyqxVmYu/2GG/KwvQ5Jr3EZRR+6RSJhVIopFP4L6qGNc4c
	 HtEWPMid+P0YO6BD36TcXeoC2TlsFz7FvoTINp0XmTW1DzB0hUTXqJgcavzo1PPzNmHRq
	 etDad0Rh8jlFdhFA5Yay2y7J9l9WsJ8LV9i1JTzKygneMU0IilngNBKBof2iqggc/OcpN
	 wyaqPlZqjTRgGK6yeFmglpRjLH20pME6HStSl6+c55s/8YE6lTkkGcgW/0R+q8GWBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
	b=A/R7s3wHH9Bc3WQSj0HDOxGTbxUT1la/Sqk255jpdUGzI87WtH/9XhktZpVEh1NDxphT
	 uRcV1CDLHGOaIG0e5XU3auKOZlyd+OhUwKRqImTSCbMX7A2Yoh3X/6x1q3HbdELukX3rz
	 F7bRcwii6zNUHTjKoa+1vwaYOqiCcml7tR5qL8YeUfjttKqpg1ktqcl8Jd1Yhye9yanJa
	 PR7PoOenATsGgLlJN96S5YZpXSeq21swZeB9Qng70DaF2Z5aAtwQc0E+BozR1WxJGfDld
	 H91jLHXSNEjZjpjqpDFrbur460LKQGYbqIXsWwQcp1j8TK9Y5LfawS+dSUdKJpPZJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN7GpjcE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3D7606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3D7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN7GpjcE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so2446984eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624462; x=1799229262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=wN7GpjcEbwuz+odcBRPlb+0Bar+wbxSmD1JBjw1GBJtupHxIecBuMZPVNEdfbxYaCt
         IKDKB1ioUQrqNs8czdQiErt65IKSE9pW24Vy2QUYgIfJT2I1E8bkJ+dkJRnwXjU0s6cK
         Kh007xovVzmrQKGGWm9y2rUlzwDcod4tWndMT+jowm0oQIOnZC0sw/TMkpGYlOB6DAbE
         P2wBknZSKs6IMPrI9JpgEhjyvDheM09Iv0TpgkTpu94nqnmRBRX9UZx9++1o4uyTcAkF
         pAopmP8W7vdepi7Cz+kr3GOiiZ/hYAhKoeNbUbCWKV+TSeA60VBtnMBfMsCT+zxGqg8L
         s/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624462; x=1799229262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=qV5PShqWe41LLXDlwew4L/ZKz4wcHFeSsn3TX+EaUbBdg2ichtbpnntaSljUWKrrkr
         pTe1XO+LWgYxYxVpeGllkUZDdxqcr6sB7IWGa0CDgu9QhTFHLpkmYW4lrZ8wWYmLsj6F
         FntxnB28zmYF8a6gzuO65rJUcMgFOs7mM6A+k7MeGVxRokIHRC3i4ufOhySzVAXa0PFs
         UGxV4VXyvVEql5Zo75EaNkou/CyeEIoWKLSOrvgLWxTQWWdmjCm1w9rIHf+7YEl5v/JL
         hqksGFZOS0/zeHVKqQIXQZqmQr4mYB3ut9SYwa74wCEOacKp59hZD3VHsWCc9gOJLJHb
         8k4w==
X-Forwarded-Encrypted: i=1; AL+hErG9rQf9TktuXt4/eI2W5VC2U+f5NyJs9s4p+RgCK/32sw+ctHyFGdooDKwLNylYuxrr8SXnIJDpXisiStY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQi33xM+EaaYqOrbb2XctA2OhEzMvNKVtPU5pxsS2ta8llKJEH
	ZKVXhkCtuYSSvsBdJoEYmkLgp/9OUJYXsKhNSto3TDGvb+8P45T+bwnn
X-Gm-Gg: AZFdTZd1+6s5pC5LTO6hKs4QWecGSI7DS8YMDAB89BFY5TtfUA5x+8f2y5QmmA5DoTN
	C8KOs42QjmtMr0j6fgoWwE60UCwOVRishBIFlwA0MtPx24rDQeLatvbXgGE42A/S+1KrsBMoYTy
	ly82B+U1ShtRWpSKWXL8LPz8KE3uWsCv3PvoJBwMIVVrLgiooRmyfdnmk90LbHls1zGyMiKCeFe
	qtT/DnxZS3GwsT3jHzCURtRRCiBbpY7B9bb2ppzuNYWXDsuOM+sd0Q4vJWvyAg7iZ1flWNJa/D9
	l+NDXE9kvFNIhaLDXFPdd4MaH8Ueo9Ej/agdj+OQZ994Lnu2BxRmS8V9bj6WL1d467jHU8PM/Po
	5RLuAFeZ0uFiu0lLoF6q2iyR2VqJPxxWnE5xf7Orsbhz3IISpGuqJJUS25leOwk18lQPc7QRsOF
	T7yes2AmyVCndVfRA4+QGXGpRjTOlejf958WVUJl+Py/O82DC8znSkwu8rhOr0OaDigfVf3zw5I
	Rua0mp9MeF2egoDiqLWRgEXhEEWl6m16Z0pXnFpYbBbFg48cIZDtNwT42qgoXabA1bafA586sVw
	1U7wEejLRxdv2dZFE/ZZGzs5P/zMSMtTqR8k8l0cgR7mbw==
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr39623530eec.10.1798624461580;
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59839432eec.20.2026.12.30.01.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core  response handlers
Date: Wed, 30 Dec 2026 16:54:14 +0700
Message-Id: <20261230095414.195095-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179859026847.2435140.3572804867177510136@kernel.org>
References: <20261227082229.4072512-1-congnt264@gmail.com> <179859026847.2435140.3572804867177510136@kernel.org>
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

Thanks for the review. The untrimmed plen validation in 1/2, the
!conn_info handling in nci_hci_resp_received() for 2/2, and the Fixes
tag (15d4a8da0e44) are legitimate findings. I will wait for any
additional reviewer feedback and address them in v2.

Thanks,
Cong

pw-bot: cr
