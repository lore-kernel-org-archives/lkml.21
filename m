Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189511;
	b=ScV2mRCzWoyFMam9707uk0v/YExB4JxJNXeHq7m8ccrC/yloZw1W9/DVg/dGt3FqSA1/
	 t4vZCvVLfwWboHgbxHYULLgavgvJRs/k7SwzEk1hgD7lm8ntMB4NHL1aNM6d/bnvJzjyh
	 y47HIasoVE8ozCodfyuXtd/k6wsAi5x7+PhpfHMnBNzTudxmtVo+rTahCevF9Q7iXuoL9
	 jxpBTmfOpYgFdEqHuV5IX0glTUsYcC1iC6z2lnWLjIRDX57AfvyfBAbfGCLi46lkBJQ6D
	 3PxH0DCO3tUVQkFdBFbqzA/QzusffqgYlXaZUTPSzZutLyhOG7JiyHZ4jwACJ3zSDcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
	b=K8WxJiGZ51oKWyobWqfiOyT6kDfMLQm4PkLdtuSZumnd9MSxmUwwkQOUOII4wWLB+5a9
	 FzTeJv15rFwpWuZ7+EqXK0GeVvLXV/NZexGgm510mxacf4nKndBjvEB6EVaYYdWLHk5ns
	 oQfNdu+CH4xW1J0NrndH2V8+ZMsBKu8E7nuYfk5Hj0lRD+qxNkv17gLVlmx/VzYvAtF+t
	 t1xt93ZkCs5A8Mq0q90lPxzbfubWyps5MpePeQ8s6vrZWAS/X2hfeesUKerjIzT9qBNtv
	 Wn/243ucImFetGNVEY5IPNXpFMqeuZoINudSlRSNY8VryLJPzPW8AeNs1TyxVOwiekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSfMjg9X;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6813A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6813A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSfMjg9X
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b271e573adso1579131b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189511; x=1798794311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
        b=sSfMjg9XU28/oYo22A5UZYSB8oZYisBEwSfD6KdyFHPbAdkmVjyX8TedxdTO0SfBIr
         uqRkWDOijoVUbCdt5gjmGIl01bzXaGtqOqYOwSubFFZraoStzP7349laU1y1Gd6v25Ps
         bEmPpYXAgbXpH5j/GDQMVkIsqmrHcZ8ra6g6aQNXL0HE6v67QmVMsaeCc05qbtbSe6/I
         I4ogmHskbzWy3hazsnfT5DDrw3Uu7MSWPaMzvbpNnkGxDwGRk9DTfHz2IdHLkbY315m+
         6/mcFo+NL/7DqYveiyPmJSPZ6899+sYYRxaP8ztEFZhXe4FD945vUnVaP2woMvdPM9VG
         k37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189511; x=1798794311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
        b=gkHI9azwXPSXWdIN8Ki8K81NQ4mKZebIXsdXWgzF3qEylbBw19jkNy+PTGBhKCRtK2
         d3gXrCkuQJealVhMRR7NFmH/pVbSvCq4skGsmOckR8kb9fAruowhm+ETHR7CZGcldXXc
         bTvVjTnWqCettX2X64WymNwxN59GblkMuWzX6aTK6/0cJ6G+uRBAd8QxewUFbDLPML/w
         7pkyLVIHj2iqSNP2J0KvX2YXic+VbL7I0qtZfYIwuYR8wENjPtixI0g3pXeQc0G3nRHw
         5UWEBc1vva13XMePgUH0I7S+vmwRP0jQHHunKKd4ymVCSek54V6rQq/tvKbHLC+mtCzv
         km2Q==
X-Forwarded-Encrypted: i=1; AL+hErGV8ukccuhVssm6sQSXBhd22VEoI1irL4Nh2l97F30Neat0VIQPIi9mEVO7KIkHvj/aocixKjWJqnbX4EM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgS4LhqmzbeTcdsIo9IifzZrOPj/6A30G0sx2Htns/bx0yBCj5
	FXH2iCy9ACp1BkN5l2BKMj1WDQY/LpsbEK1LG+31HvadjFW1wBksfjd/
X-Gm-Gg: AZFdTZevv/7ZZFWsTS1JeMflGEW42x8D9AXfeGhWGwKbLajWVcenOcO3XFT3jBiz1sN
	6AKXGynbYwD26xZJo1g46kp4bzGEXHBXOXlxKhrHMt+x9Zt3d4s0jFXHPXXfg4KOxsW1O76ZiWR
	gkOvYcFkU9zkLgsQgloMNXYSWwOA4vHnJwhPEKo0Lh/wqM9QSy1Eu5GWSKwAI101KMn+rbJmaMH
	H7fdVzYyxmiPt97ka1m0JtqAgR6Zw4+Qr22Vn7rGCbncxZActfDi5uqn8oIj2OFmQjkh7nKUMon
	mS5JyGYZ+rj+e1TcGhQvhiGqFE1J/Nh1lxJFEI1OtFKZ6SJje88jWoTzxtX8gnQn65r+bnVnJuH
	UqKqOwXbe4WSdLxlr/68tSvWc7Pu/Op14DEGA4kAfNtAdu8oFzZZXePyAoW0Ff+qksaUpI74p3r
	DEExFS9nvuj8bqc1cpbSshP03Z43P/wcfAkS0nejAMbAd118/FVjAJP8ag5djtGX6+w3EqQRs8B
	vNyc7+knZjpfEUkuQRtzObnRbDFSMCL4cGNvybXH+923S4BlWcy5CvKqU89BL8SeVq6J5rAFbMf
	Xu8tE8ANndjsT1ZSECBPcy++KsTwhw3M/PKDfr1jpKL37w==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr7491838a91.8.1798189510769;
        Fri, 25 Dec 2026 01:05:10 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm31938420a91.6.2026.12.25.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:10 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] Bluetooth: L2CAP: ECRED PDUs over BR/EDR
Date: Fri, 25 Dec 2026 16:05:04 +0700
Message-Id: <20261225090504.468224-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Luiz, Marcel,

net/bluetooth/l2cap_sock.c still has a TODO in l2cap_set_mode() for
supporting L2CAP_MODE_EXT_FLOWCTL (ECRED PDUs) over BR/EDR.

Is BR/EDR ECRED support still wanted? If so, I plan to implement it
(advertising L2CAP_FEAT_EXT_FLOWCTL / bit 10 in the extended feature
mask, dispatching L2CAP_LE_CREDITS and L2CAP_ECRED_* in
l2cap_bredr_sig_cmd(), and updating the BR/EDR connection/security/CID
paths) and add BR/EDR ECRED test cases to BlueZ l2cap-tester over
hci_vhci.

Are there any constraints or in-flight work I should know about before
starting?

Thanks,
Cong
