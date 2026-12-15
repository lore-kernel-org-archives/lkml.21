Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354266;
	b=wiF/huNblNTo7fMAkvlKBUv+yxP+wCwDDGA71Cy3B1YnjHzjDxrFW7tNFUELEJXHPmfk
	 otNvIb1Z53CPgrk54DyrGO8PkBN9pesB/smRpXKgOL9zs2iRvf63lypf3VHzEqzZJalMB
	 ENcSip3PeZsJUClqvoWTt89z3C5YXbtjZ5QXDm0DiKJBUXI7+8gTemoN160GNd2tCbJoI
	 scBOMJ4Op3ZBKJRMpBsgaWmhSz5DSQ5MWHPnjIx05PU8459fe2myHzICPVRzhgpzTyzLw
	 74G6hfNtooENFOBXKhb3FZ8Ar6U+TLad3fllX/zlynyfjPfzRW+FOMpXhR8vEat9CEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
	b=MrQF/xomzEeO1DJUtmUSToFk29o/HOjlaVswSXgHXjYg+diL2fweXtxUUwwqbbxH/N2U
	 P5KjqpPGxkNDamPXdKMA2Pkfyva3BDJz7Pom2MF471iE985GoMFn9ABSKpHJ88qTbglv3
	 7UFF95c8XyZdyF/TA3k7ffuvEzR6mU/7WeyOCBUvCtaNwmBVOcVv0mZotlq9OFUMpZUTG
	 RdZOuWzL5+/vgRdUnTlq6Kjc6MeQR/ckIddxHzJzS/g5WFOBoRv93M6Tby9TkU3TxbAk/
	 HQlcOUBhB4i+BVcW7qtMnLQX+llx1XAO8V53YvXvFFOle/s+V8K0HUX+CdSRfBjVbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9/0eiuG";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B0C606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9/0eiuG
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1544256eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354265; x=1797959065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=n9/0eiuGvmMF5yEw9N6mIzBet8/hBwCyLcYlJ4m17+pL749U2AcrgvIfo4u/7q5VoC
         nIzTXVqTQXcW22EvIavGzy5YOJTrZy18myO9JsonxeTn+akMAK5Ij+UWq5j5fXOyKTvO
         Bvz9VJLO8kf50yfLj4dLsv/LKzrVUXgrqcLU4xRBhV1eKFW4LzpkyaeQwQHyxeePV7uT
         9OUd429QLskU/l0qhuHgFwIqCBepXeD+RlknXILbkrk4Ks6hVHFk7O7EaH9FcLFhvSFB
         Ll+kKVFYUU5Bw6YSLj7HmBZOfd2onGOqcPX7ego9bgoT/lvemi6FMwGuxjBT1kGnDdVp
         STqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354265; x=1797959065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=dI9LDtkoy6HwHI3lVwXnmR915vwrQ+smuSfa5bN2Ub+aCqMKUUS/Qz1Gb2O5kAKyjB
         7B/WotFfwB4k7jc74EJD1FwBLPpobQ1cwLw1Stu/QTvLFyO7OVlqzBeiVMQw0elYV1jN
         H520FO2ybKxgTJEkl+9FJ7qd6ZRTOmbDiPLlywcAZG/DpzxIN5sPvQKaqrrGtLKT2EmD
         zCtjmprb+Hv18gbHSwgAg10df24VLCM2RjbXWNuilNu0ngMl1Xw31tmFWwVXd3DppSkG
         VhchOxUYPoShjPuJJhOdRQuXdd9jG7ktPdacVo+hh+MN8sIiiYj5BK6B78y9EhnEMO3g
         vKLw==
X-Forwarded-Encrypted: i=1; AL+hErEndoz/btXe58I69j0GAIZoFf/4L6mRnoNO2qc1DuY7RK6EiQKYfnDbgKWN2/ccte/Seaf/5cfR8zZSfqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm4A6w910sO/cAZnMIycXuN20wRxplmBom6hlxVh1lcMtg4byq
	D+k/eRjb6/U8m16xFuQd3gQTu5s9W8BOTC5oRd0mnex2lYXVBDJTVGdr
X-Gm-Gg: AZFdTZfosILN+cLJKckfkjp5V/4pGX1nkv/pVbKVdpKxQkXmX/086NVWJSdPvHQ+twx
	ifi0PPZDObJlTzMRD+h1WE4Ih8FP6HOTMYLY3K73GWUDD4pfkz4TZVELoEKWNnW5S+eKpYdwhgV
	xudn2fkVJ9aZrERwBSjeSHG2PSAQw/AfyfI/MMdgVzyyGfspbgsWRbySg4eE5AUTVNkA2zybj+4
	bSFOADEm3YQjll/C/dvNblGBYa4kNWXDgT2D7HZETCRhhbRSy8/jky1kvBt7v66WvyGRGW8awB6
	pOqq+HcA9S1VuCvJ+DIX3v1XNzsQMH3ReAGduD0FeUJy2p0lW/QCFwZvdun/GjyWZYIC/L1Dooc
	T3/6mmEbv5FwWrs3s0lwhPO/cg3TxV2gwl+G1e+yZJhTPEC/dI4HhBJc3ftkDSoAhd4PlTK+HMB
	+CeJv63ZamFB8xpE0xnpiBxiQYiQxLzSFAikLCTSyfUa44ynhU54Oz/WbGmkhAAs3e38TvM97zK
	d//sPEY7GYE7NA0PFsyAQEY1vpeSTgHigF/xX81eQDOtq5z7kKFRf/EhBWsfRnp7rFjU+azkV6j
	4MonmUQff6K8b2HH4BSEaMh9ipmlZ+czBuFrw/SPG0bM6DBePCsdYXs+rAsefttZC/RG7o+iQB9
	Tej6uveZONgMnI4IZcGFF
X-Received: by 2002:a05:7300:b599:b0:387:474a:c46c with SMTP id 5a478bee46e88-389fc92dc25mr12616651eec.12.1797354264756;
        Tue, 15 Dec 2026 09:04:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm2430984eec.24.2026.12.15.09.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:04:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 17:04:03 +0000
Message-ID: <20261215170405.2073856-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com> <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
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

On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> +	if (option3 & SC8886_OTG_RANGE_LOW)
> +		return field * SC8886_OTG_VOLT_STEP_UV;
> +
> +	return SC8886_OTG_VOLT_OFFSET_UV +
> +	       field * SC8886_OTG_VOLT_STEP_UV;

Hi Jun,

On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
never used), with nothing in Linux writing the OTG registers, OTG_VOLT
(0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
microvolts reads 1.28 V (1280000).

That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
minimum. What does the datasheet say the output is for OTG_VOLT values
below the selected range's minimum? If it clamps, the getter could
report that; if not, probe may want to program a valid value. I haven't
enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
constraints.

Thanks,
Weihong
