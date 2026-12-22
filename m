Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971207;
	b=pnIYi48jv7gjd6vBWImMl5EVi51JD8TxtQYen4R++kMPxOSu3ayvHe3703Eg/mdQwpJH
	 KizMgioNlWtX458d+Xjvr8MqWFHmRlfywmuDbmnBEcivlEBlhYLbkBaPGtmBYrIdzsFPa
	 1lAhZJBXMR/hrFKulICXyklJe9mGG1T/cbow3bwtbH8SLf3crFc1eoOlDKRU0c03TzM0h
	 4YPvdyf49kMzcWzxCjPPK5kCMnuM4qKDOS63mW6qW5/8ShY8Y1wstFodsHaFUQh4gyrf+
	 5xiNG8MlqP/7pLB96xskXhQUSCD1JLbMSfBWxq/cZo+FoasXFArj0XASW0oi/0OfLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
	b=u5Rx6ShNDG/DRmfk4hutBCaJb2/kpS9Bg5ys4F2yb+vhonU5MQQjbs+JlkvEwXUxVoC3
	 +Vum5r563Jjkkh37fNehBot7kEUAQD7+Ou5Fp9GWMOoOO4RlWYOrGmtXAcIAH5uGrWvvV
	 mcmDcvd0Qi3GQPPnIEIuLDL7Jra+rGST30daqTcCf6tqJ7ojYTppjv6wk8VNzg7tqumVt
	 ca+bCH1yw6SDDY+mOVfB5vmVXVIJAxuDVomh1GAhBZPxmfjOah6dF2hf0v2N63OrdmTo2
	 XHD7OU/ZFVpoJ88VJp5pBvDQG4RQrMaH0SyfsPyfp4TYQE7A0YjQ5hiuwX/5wMk7P2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B416F606A686
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B416F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59b602888cso185983866b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971205; x=1798576005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=zG1HSZd4feoCY/NymYHUDY4NWq59C4KCK2bg2CkTLT7LPC1BXAGDCVzQVH9MfhTviz
         a0tpNPNKBNQtpcC5+LhQQP63wQ1w5Wxqn3jVWJlV+UN42aDCTHF5mh9BJZBkLybb5nzq
         NxcQvGwcdWhIcbsHkjDGinCbzIGOacdJr/GKrBPfSOdz22HtfoArzYOWFPfToHM+aeUz
         5i1mHZLVFkhmqTvMZM2b6cP789ANXb0BVVq51p3N9vd9lt0Zzp9hO2iUx+tQhNrd/8eo
         pdMeVR/I/OOOZF1umtb6+2umopUoUQBCtuLuDgURXoZEMTQTseiy8vl9v6WyA+Fr+f3Y
         3UfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971205; x=1798576005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=HJf7SGKKiRcXKusMJtv/7LbrFliZNrxjbSa/3ffBkKttjnedoygXT7jZFJeqJ7Mtgw
         nX2jgqsjE3pPTC8XI8s5zmrOe5UR4sES8nBtH/yYgK4EAFiwBDvAQY+5g9rDd8FQF1ck
         giQKd6MgeHb3tXkKnKD+GgZp2uBGnTI3xrvfqplh+Q0yryy1RbytP7Cdo+5rVNlomj7I
         4xrQv74T6RpE2YGzdceeQtaQ9XB1vCDjWOnPvNe1e82woHu0PllGDH1IalrQIguw7QxO
         0JY3v/Tn43yOYrLL8OQUXumXaQAjzik1oZZONTM1Ngvm/9m877cjXdw4EyVOePoDlpZQ
         WTHw==
X-Forwarded-Encrypted: i=1; AL+hErHOR1Ud5YtzGjAMH+gydYieO5sIAH6bxeEKHsBXw/zK0UbYfdeyd2zFLIJHcFZ4T9Cl4YlSQ5gleX3EnOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+kMahNh9I+PIjvH2C9v84ov4Nk00Ejqvu1LnsPrSWv49VTJ2Q
	tTcTu2mhQTDwCQeFxW2iywkSm84iBRdZ4CabAPWQB/aEvax8SmFokysOCPokbO/7ww==
X-Gm-Gg: AZFdTZfoA1lLFR3yMBC8XOlb2oIRDIsokpzlk2UHB/xGVnrgr6bIVYGxlsBlYFBELs9
	cSt6apvpMQfWGu7ED2ufAT+tiVfyTr3zjUHbD1yHhzdSMoDwajjtXHPkXYyS2t3Vv19dI0jtjsU
	ASd/VLwqi/qbck6PyFMSsIENSxZMbhStg2Oboe/ZuQwruw9dysNXM+GEDRpFlouJdZ/HqYP45dK
	+QpxLF/eGaS2NMyjDDFFO2uQpQ8IAfmkZ6nTPSyj6w1uTXMFW6pHhqgo6SeWnL1zTGFs56VEcZS
	zj0fpEEnZls0aHYBrPneDbwBTi0u0MwHAo3+XubmzK1WR7vPxGls+Ra1V4D5dueQEetFsep6m0q
	dADTHghqNJ4JM7ReqcQ1gTZWDBhQYRmet5NVlTe4kRKAy27CCIbHBXxaV2womAj84njcYHr1P5C
	18joOIKiQR+ErdmSgp0Cq2QWeyCot9oAISUPr85rW87r66DW84EuzwDTMYRuyERvdDW6gxUFTQf
	OyhwWjN3rfHh/UNiIXzd7UG6RxuXa0hcWcpStTL03zObYHb7OOZoxzaRqxQgzcBBsEHJagL4HkJ
	zTK0utW0o6E7RAdKw2uv9JrJI3+LG3zyuTva5ZDtSgqBR0IM5MZUw3/MqvODvAE6A4v9jINzJy1
	+LlCXtEgLH13Um9yQ8jeLdKBqaNImW391a5709DNK28iFgUtuPgtK+g9jHfrQz9x+8+djU3dIwQ
	T577wBH6W0Rsu4fFQsyiPh4JWw/A8fKkIfoJ3DYhL3tab59zz+ww8A4ys16si5b0K7T8AQH1jtP
	L51JreZLrczN00NusDR02zoHVeyjDHlU/ZLiQ1reeFemzzgzM7mKAnOt4V++ZTn49NW+VgUd3b7
	mU6XbzBS513Hpfqi+xL8NEeAeBsN85U=
X-Received: by 2002:a17:907:9407:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c59ea4ce15fmr223392866b.0.1797971205108;
        Tue, 22 Dec 2026 12:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm271165966b.83.2026.12.22.12.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Tue, 22 Dec 2026 21:26:41 +0100
Message-ID: <20261222202642.2284585-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 21:16:58 +0100, Julius Bairaktaris wrote:
> Patch 3 records which sub channels opened and falls back to one queue
> otherwise. Patch 1 makes the channel count, the NAPIs added for it and
> the XDP program references held for it agree wherever the count is
> lowered, which the fallback relies on.

Please drop this series. Erni's "Hyper-V: VMBus and netvsc hot-remove
fixes" v2 changes the same functions, and it deletes the sub channel
NAPIs and falls back to one queue when no sub channel opened:
https://lore.kernel.org/all/20261222125904.95118-1-ernis@linux.microsoft.com/

The hang that is left when only some sub channels open is in my reply to
its 6/9.

Julius
