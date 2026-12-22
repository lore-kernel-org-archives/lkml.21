Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930957;
	b=B1djirfdBHU0fSmZWHwGWFd6Ew0YygQ1TSxFiKM4s/aeHogqQmOov0wGzYxscjPRFssb
	 NHicEWzIPmeKcrvOmGJ5Pcx2dBfbMAe+LafSGbUle5CJhdnXLyO4BLQdR9rWnMOsHk5Ym
	 rH5PguUBiOe8zF7t2uCzMwGa0PhWSs7iOCouagDlr8WaFhrHa5QIGHpwSXaJ5Po7vzXoC
	 WJ96dlOI66a5Uc0jrVtFe54SLwrhHjad3M5O1tXn+VjV3P/RmQo11J/raclgQRUsuLmKo
	 OkipMhXtRX1A/kxBf6o9KPAFfK2et4MENkMN9a/XiSqmOiOuLjtL+/wtq0mYhFbXXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
	b=HwQbXrMejmb4io1aca/nUPZk5KHJHRtS29xayvUK9d0F9gpHdEInga2CfP1tOVmyMb7X
	 qYo0O6XQ++XkhYPUqFOHBbE8kcYRpaaOmAK0ZyAqIiyIB+BrIVamGjpgz03iViEeXTrCp
	 YHM++gpQMYn60DaYyTLR8zzIpV3CSyfMXLw1IH+r9hhHmFT7KR+jNJruCo4TzlrsdrUHD
	 /LUc9reFOyappGvpYxgM+ab2W6XblM5ZD/3B7rr6EIBwhrV7MTv559VQS7+qon6PeFnCp
	 vV7sJHLP6F4+a3X7Zo0+VddzBVyj6UJlL4Qmybo0AHdYlN0HYpg4La8OisEbKJu3umA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA22606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA22606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8649a867ecdso674514a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797930956; x=1798535756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=ZKHDD9Wj5yndgh+YANg7hhECplYBEBNSw0HwhcPAegvRdDukOdqVHWYqsSdSObsj9i
         1+bqcjmy1IrwnXp0fX1/sABD4+qlft4nCnRH1BedERJEgsDzL3dfp8/QQR/bcduU83FI
         jCUCcptcSthYpxGBPlaMJeuFwJlP+0crv8PTtvuFixyK1YSl9xBRFgfqmwb32Sw68QxQ
         /kdojuwb3g3ZDHpdINWEIkN8rnsIK+9b+jN3ik0il8WbImhRUd5Sw5nB2MADb7xFVgQ0
         SPV9myzhzt1uChhrPRdXWdjRcaqaKivPBPVJhTUOemVi6UcTkSFU01N3hn808zoY9C6y
         lMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930956; x=1798535756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=B93KbyzNfZUI6p2QLVKzF2ugT0JndvAkS0xrS72yKKjaAm1tsvOLMa6orGgp2/AzD6
         07B96k6zXZepEVNh3jYutBLsF3Tdu0q8l+NJi1oVouuMT6o7RQFQVLNPfQQwG/m4Mo/V
         QrctT7euHni79OdvgaIA18uzKjpoGF1STmOpKH7WIrOPrUmE38y7Os+sVcPg2RPzwSVw
         tq8EWCP3VtGDiuuS90Fp9f9Oknw6fcCUa3TrB79uT9luHL7Y2F2eUdzFNFYUg2SKA1xe
         E1WwZI1WdlXltsyjDXacm6NVVHnOOHdfR1l8/NES4fDk303DSMtz3+7pFaRZbMyveET5
         3YZQ==
X-Forwarded-Encrypted: i=1; AL+hErF6mGe4YE22b5rkMIXqVTX52LNjMPK3ZxOZTnDensnc8sssG4VERL6u6nU6UVY+9fahq569xSqMizQ+0bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+8d+ZuSMbV+f07wt9sJMypJYjZVYbeE+DAIFTUHxrJWoUeGRK
	ZlUxB/iSvnWQWxUaEllufj9oFtPWSv6aN/FLha1qniC9Tw5fiq8KLn1CPnOGGkAudOenWNnqA2C
	Tvy+eEgAZ4o8yB/BKAQ==
X-Received: from jabay34.prod.google.com ([2002:a05:6638:4122:b0:624:e10c:c439])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2f18:b0:54f:c850:fa53 with SMTP id 5614622812f47-5899d7afa7emr1285781b6e.17.1797930955918;
 Tue, 22 Dec 2026 01:15:55 -0800 (PST)
Date: Tue, 22 Dec 2026 09:15:51 +0000
In-Reply-To: <179772738464.3147.14700195299737192752@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-3-starchang@google.com> <179772738464.3147.14700195299737192752@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222091552.3736021-1-starchang@google.com>
Subject: Re: [PATCH net-next v9 2/2] selftests: net: Add arp_no_learn_l2_multicast
 test
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	starchang@google.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All three points are valid; v10 will address them
once net-next reopens for v7.6:

2/2 [Medium]: Agreed. v10 drops the arping dependency and uses a small
Python AF_PACKET helper instead, avoiding the iputils vs. Thomas Habets'
arping incompatibilities and checking send failures directly.

2/2 [Low]: v10 extends the selftest to cover L2 multicast frames
(PACKET_MULTICAST), conf/all (IN_DEV_ORCONF), IN_DEV_FORWARD + proxy_arp,
and pending INCOMPLETE entry resolution by broadcast vs. unicast
replies.

1/2 [Low]: v10 clarifies in Documentation/networking/ip-sysctl.rst that
the knob protects IPv4 (ARP) neighbour entries and does not cover IPv6
neighbour discovery (such as multicast Neighbor Solicitation with SLLAO).

pw-bot: cr
