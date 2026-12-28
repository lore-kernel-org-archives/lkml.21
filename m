Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479935;
	b=CxTE9yGcpch2g4aHKSQyoG55kSGD+erdwQYLlV9NP85GAnDDSh9pN3OGkqdHL9wRy0aP
	 ax/v53V/PrMvSMY8fFThoPzpd6D7gt+7RWG9UFAH47QbCqY4NJ4KyblO8j7LxqvgD43V8
	 jcJMR121mzXckAux0YU6sSZ+LSLPYYn+LnwfvsUT+5uqfETsKRrFGBKI2Trg2yumkgBO5
	 kRgWY3wyRmy8BKn7iav0AivhhVZwY0YvbjSqIa/Nl8QT5mDkanN3sIBJls1fwp/NSNXwU
	 YdcTJcgsMb/dERR72rlQ/m5WQBDJMW6RMyexUIDQpd7pyZzAvZMnQMNzfeksBdJaoFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
	b=4wimuFb8RVVF1uQStLhhT2yf3blM0kgNYPf3l2d6/zifmEJjVuYiZA2ZgCAkWKwCxHCG
	 Zpu/iWq/yMbvHXbNDGzolPLV6bFo9jLHyi9vN5LHe/Mw/v6uCf1wptdvS2OpMw5z1KeJi
	 i5aIBtyZS7HveYq+amxN99W8sKy/I6MaW7uoYuDHBYzctky2d3DWx/bh98ORPlRkZLGtg
	 +60TOktvoofrWpiiRIwCbCGIV5slsQYkhbc0pEm84okWZIhlW7T7CRBCs9JXp5MvIv5J9
	 LCNHEvDYgsnyE8bGEKFPIk99cRKeqYIB1JfO6heF4/0kZEKU5/OX07RzeUZyUxbkrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OSTDZmfe;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894E2606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894E2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OSTDZmfe
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598afac7ebso696370866b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479934; x=1799084734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=OSTDZmfeboD7g+QwYl2GaxxZ2iX75BkoT+cuDDuZDY3FUuFUBOohMrksxidZ3VTlSV
         yqXvZYbeTE6ZGmxFliA5Tw8qEC2FmBfxS4/HOceNcE+w4dNOgUKDEFnAMuAAT7E4nDXs
         xrbJQNZhLCceREEwG6am/azZ5wB++wpwmLUD4Z6E95WYq7fBSyUnutUimDGFejOVctAI
         aJCAoxL3SUNyuqq/oDe3iOT7dzOCHDhsH293fQ1U6LxWUI16ujZoj2BSxfUxehJwfiHe
         foIQODnNCW3fn3RrV1d1vXtmsifmq6tPwNq/XBrvpivx8miFAcWISxGJO3K9W1uqFJ/G
         QbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479934; x=1799084734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=s8B+N19aepzrc/BAVTvfPVAAh6n/dOYYCKkO2B9CZaU1AXyj/1w58Rfdyhgm16E90L
         pfSlwjRyKPfnqjaNNR1y6iS4kEhSuCZjOY+erxs5IH8llSKDijUPnVUdrEToMjN6tyXG
         1CV2RfGJB8+H9awcS6L9xfn3z+EeJYnFYd2zSPVPj5j7T+f2aODWSXpsggRM1VM4Zdi3
         F+wO2YEp+t5jp+uES0IkDfg9s2jObI7Ui6AG+ZtUEJZR1DKhK2QX24z0AtxmfVYdzwh6
         ckqepiht5X2zQ6gqdEmkAVL+iuizZ2f+EYlM4F7bxA6b63jRdD4SYs3R1fqOaLbWdT+P
         mcdw==
X-Forwarded-Encrypted: i=1; AL+hErF0lPXSqD9ymgNSYZSR7ruyVrIaBSIDeNwBGLNhSN6JTCLHKy8yqfJMewxeoW35kUde1JAxgQOm394yvCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+4C6Q+PoywwyoS7J+HIbYqbHRn3S3OUgPoihCetWbe1KXje1r
	hF3NnXmUaCdnqzmTlfpMyXw4BLjc5dWma4yrLXNy2G8kL57CLg10oqMxDiFOnfhLPg==
X-Gm-Gg: AZFdTZdvXKuUsxIYvhTGn8VcuosXifYzBZBtxCh6YewP9QAIBc3qvB6vEFOW/XejD+n
	IxnL/+W6aWziU4CPdUGmQH4vmVwqpUoO0YHAEs8qUK2+fFY8tSdy1Sxhx6UA76UM/cc+cKrIuUZ
	LghEsHNm0mayZWXJCsGVd2uktFGvFT0uUK4rYehq8zBAp3WpwFT7jNZnJmhRIAjKXXatYoyVJW2
	pcHBFrSGF5pDsXsHHCjm+qsiLBXM1vB+vr9DxUhwakXN0V/77rXYHp8xnCsCLO/ykDzQ4H9mljU
	kbcxfiTnYlsT6Rs5tdmMnCbNC/vitvpaQ1HHgchFFZMuYA43PWmE0ovn3LLFixhj58C6ainj5Uz
	piqd3nt5Gbqy14P3IDSTfkeRaZIWP4KTK16zeQ4oICibM/1kMoBcvGzuAumW6FlMkXq+5oVFqoQ
	BepMwxnqn9if+wydm34jMrH2yNUMi4uLs/8vw/3j1yGntGRgnwpXkoY3nmC63gsKR2ksAybCRg/
	FmZASlXXFAdm9myhYLNkKe3RurMm7LHPWnXRebHNk8egMciXOQj4iNv7UT4UVeWT1omajdKyBG4
	ZSKNc/sx6YM56Ni0AzX2HDT6GdMaWPWTz/HbgjGehJ+Z35N0zzGOwnGG8kAxyBQ3bW78ZBQ/hZl
	MxRQHBfYScoccLfPIV1K57t6unarDsdWHqGZ7U/SQzJQUZMfo2b/L2or4gr3DTsgQH1vI87ABDF
	1oxYbopu3nUi2MKH1h/kOPz6IQuc6DFVL576tXU/n95a8Ow+/zPmfPiCkN8CeM2TSFSflYQE4IX
	RKWzKiXaGeG56T+sk71VCcK0wVtNpoK3aWIwdK8HEP81WZ0f67GEvvKqLN4QNQHrwbMWP9UEFXh
	3nRtXxIqyuMzlQWZ6Z9V0Bhwy/DyW0Q91IQ8REhHguVBDMe+WpK6GWaV4G5d6g==
X-Received: by 2002:a17:907:94cf:b0:c56:c0e0:900b with SMTP id a640c23a62f3a-c59ea811600mr1211403166b.26.1798479933845;
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm792708266b.57.2026.12.28.09.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	johannes@sipsolutions.net,
	chaitanya.mgit@gmail.com,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: reconnect the stations of an AP after a restart
Date: Mon, 28 Dec 2026 18:45:31 +0100
Message-ID: <20261228174531.3511461-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
References: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com> <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> hostapd then disassociates the station, if disassoc_low_ack is set, and
> it comes back with a new key and new numbers.

It does so on my AP too, an AX3600 (IPQ8074 hw2.0,
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with ath11k from backports 7.2
on 7.3.11 and my recovery series [1]. A WPA2 station pinged the AP five
times a second while I crashed the firmware, 3 runs per build:

  without the patch: 0 of 596 pings answered after the crash in each run
  with the patch: 572 of 597, 590 of 596 and 573 of 597, with data back
  after 3.4, 1.2 and 3.4 seconds

Tested-by: Julius Bairaktaris <julius@bairaktaris.de>

[1] https://lore.kernel.org/r/20261222215457.2646267-1-julius@bairaktaris.de

Julius
