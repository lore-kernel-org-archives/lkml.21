Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032483;
	b=LwS00KspKsKZd/uZ7K3lCsPc1KYWyGUUKbzwnW6Sw0LF4Irbdpxsqycrg0HxgLjm3+3U
	 M+HuHJAxAC7aUXB3Ivhwi6Hp8qKIMLsxeCw8JE6Q7Suv0RlRGoBbqJLtGlDTVNi1yAjiW
	 S3EeFlg7r48YzebXZVHFmMUkfRp1FlXE9FYbx8IeYoz3NAzYUw8wdEzpnzujnEiljHGIV
	 VUqSZ/tyfAY4xCZtr5LIjqBiycToZL0ajqAWuW/EDBMJ/27g/jAu9Wh8qeYyKDbYgYvQe
	 PyEFw93KcWdhBBxmYQdbrYWJ3ONUCwYyz3AyUXt2Hg6WnHbXT+AAvBe0elGP5G/BUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqYaj3Lk/pLzPxLqt0/D6WqdRjBkGcszRt5UIwaDz/U=;
	b=gJ9bSt3ArtjJk33EaEdIU77Auc2H1cA6wZtSy210xgHUTFnvccKsI5v1hnsOXcHPaXIl
	 gxbdMgYIY3x8bNPibJYIFBpnlhq4euteSnrHa5ah5rPR6CEMUOG7gvQC9HwMAuIPAhe+x
	 nwhO9MojY4lSOhU/aEzGIdw7jUsIUJAQNE5vdKgy8NmkcSthDZsUNI7tjuiTjwP88VNQo
	 /S6jk1KBrdyrYvkCOINlIFWl2FdX2oMpqe9Xt5VGxq2tVXdWGJPbV2liuiQMgDFbRmcw+
	 5wJe78txQRp5cXcRrNYgEzLE9Nmy0jo5k7VtX2hbhNesKK7qrl9XdB9HDhRBy8Yg6Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl3kmcxG;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA7B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl3kmcxG
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso891188a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032482; x=1798637282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqYaj3Lk/pLzPxLqt0/D6WqdRjBkGcszRt5UIwaDz/U=;
        b=Xl3kmcxGyVnyYI4X+S4pyVa950yUve0Bmb7QmZBdNDBtSAENORdqXwTLcHWo5jdb5Z
         y2SGw6qrfRtU8rP8gMeUGUTacmYPEMegLDj0WT2LZaRjZohkQVldW5VcneXUnTJKkwdD
         e/bpM1n1/JWm6uKABXE2hfb0NcEDmGfwQaNg4syed7qFXIVpMdEZbRK+twcVz6MUpcw2
         FW6JbgiGIGIyO5yx/03IhTo8ES3Jug9Dsjt0dzqEp5LY0MzIBZqZZRh3NyFg2gHnCZd3
         n+wsw0aDWVdP0blOXdAAqWC66PEiRzvhkWc9qcAqNerCnQiURMNrgcOu0S7XRiMeFpyl
         8LxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032482; x=1798637282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqYaj3Lk/pLzPxLqt0/D6WqdRjBkGcszRt5UIwaDz/U=;
        b=tkFeMvZ9xQLWFvhE5t8lqC787uuC+jUzHaYAMUoWQ/mIz6w5SvGmI/sw4zcxPZl6oU
         Wg3A1JyK2M54nXX8WpeipCWeOMqHM1rsJ7ePxcgSwAFg3u9abPyqvPBYClwQ3yWqOdpG
         B2QJ5dh78npPBQuRkXkga2Y3hlXhrfAQrfVkYdeJK98wS75j1LUO/amkuLsADIvlUuGc
         avdPNpe1RL77IOo1wjyIv9lJuiA6It/qKYuHR9D5BvKcnMx0ewIqUKzpUzi0OrTseGKz
         UL3IQvu+FgWakK2N4zfOJIwSvxCDyKDOYcgFrj8ZPMC7f4PVaDCRZJiz133zGYybr/Ox
         on/Q==
X-Forwarded-Encrypted: i=1; AL+hErFwOrU1YC8PbfxSpDTiyiAaF7sbRs95ix8e+NtGU30LQWQ7zULTStqcKwGFvTYpEsV+cYhDaOe4aVPFMgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFzat2/qk1MpTCfPOPIw+09vkvayIfQZ4lWdxX8p5tHCYQ3gj/
	lGGaXMiusTbI9eSAO0Sj5JUpghgvs1meN4ixSjs2TUuFUaZwto1fpY+GhrzuTr3jmRQR3w==
X-Gm-Gg: AZFdTZck9jwvtwUFPrqZMtXEt26vanJsapyJl+Rdskiz7cwN1Xk1TO/VHWXLV0sWeYR
	LAw0zunuda/pO+Cp2Bfanq931y9lxoCyz+XuprmsfFI7S5n4o5rtVGXMEgDf1UDnTlYmK730vRH
	Ts+hzCvt56MsxPG+LksrWJlUV0zFwos7lEZzYjbakidOyru3yBbIqrONGOIXLSlPO6ZAuaJBfKN
	//6FoaPL0RophYmWNtcuW57Vfu6vzLnzbf8NoaA4jJU5k7LpbUNFc1imO4NU96mlD2C7RwvlOWi
	4XKOP4gi5qba0MWERSbbc6o47VnQBl6whylvYRRPsRj2leztYPMHDY5841luGlGPb5C3WvZuY1/
	sOrb85/jDTyHPDcnuvH5tV1T+LeszDeHxuGaykHmgpZ6UD2dNa7fSspd+Qg8zgToR9laW6mQ9T9
	UG+11pvh4mNLrD2LCRiXUtFx6nuPR4nJCktbCv69IDLpSqpy6v/DzMy2pqXSa0bFWiTc6UlVeks
	1x7lAc/NxywIO9aBanXdPMZ1XRYnCT10X6nB/ICjMVv3Kog3kDT8lYIYZbVlfm6FFVFySFLau0S
	1SIBWLAR220PO+cUGVDUoUmI6dSEStZDy7QF7n+mx6zOs2NbBFQ=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr5134138a91.60.1798032481891;
        Wed, 23 Dec 2026 05:28:01 -0800 (PST)
Received: from hygon.. ([106.120.127.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm23335718a91.16.2026.12.23.05.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:28:01 -0800 (PST)
From: Duan Tingyin <tingyin.duan@gmail.com>
To: fuhao@open-hieco.net
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	puwen@hygon.cn,
	tglx@kernel.org,
	tingyin.duan@gmail.com,
	x86@kernel.org
Subject: Re: [PATCH v6 0/3] Add support for Hygon family 18h models 4h-8h
Date: Wed, 23 Dec 2026 21:27:55 +0800
Message-ID: <20261223132755.66251-1-tingyin.duan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797842595.git.fuhao@open-hieco.net>
References: <cover.1797842595.git.fuhao@open-hieco.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

VGhhbmtzIGZvciBzZW5kaW5nIHRoZSBuZXcgcGF0Y2ggc2VyaWVzLgoKSSd2ZSB0ZXN0ZWQgdGhl
bSBvbiBteSBIeWdvbiBzZXJ2ZXJzIChtb2RlbCA0aCwgNmgsIDdoLCA4aCkgIAp3aXRoIGtlcm5l
bCB2ZXJzaW9uIDcuNCBhbmQgZXZlcnl0aGluZyB3b3JrcyBhcyBleHBlY3RlZC4KClRlc3RlZC1i
eTogVGluZ3lpbiBEdWFuIDx0aW5neWluLmR1YW5AZ21haWwuY29tPgo=
