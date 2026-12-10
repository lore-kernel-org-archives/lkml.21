Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944373;
	b=MAvnmcH7+0Z2BBXlT1w/0SIPkO2HeJENkmarmG8eAsa6hH6yf9KA46ijGvbC3CHKWuJt
	 wsaTktHJPiFvJLH/Be0tnz8fdrcIrIKUYHmQ8jHPlkn5wikCkqA7fE7wHsiiWzaOfjN3S
	 hISc8Nk3vPpnTptzKiFlClDrI8w9tESyAaoRltFEItARwgRzLLTryyDqmfFhaA0U9Np+G
	 g4TZIlray9pPeK8Gh29qyO8dGMYiByALpKOq+Nn4nxfyoMeVca1i0ajfoXsozZcCDYY4S
	 NAFFlx/1dfK4Hvo3GsYS5RyUwHAnk5l8WzrbYfICZfwVa0x7tEoQ+c5m7sBBPXS6d8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
	b=0/ewHziF3bwT3xmix6NYeEVI+Xy9sP7vix2eSnEuRaxst2B9DGfrg5CFpwBEc7RykOtT
	 hdl0MbFLUYOtOhyoOfodenT0nKFyQqgEz3VetyfW7myKL0KuJknb+xmwwmLevhfKNrQ8v
	 8+rm/pwrT/jD4tTgLq0R3Dz8wZb6tWl9BSp5H9YS8uQy3b2tk3NUuhRGt9ROH0Svql0qe
	 5K5/KKwKIOCo27rv03LzV/TGXI0REzK8/7trtIa/umMmZJpT5PuzCHUTbwS3oqkV6HGkv
	 EdgPeOZSLEVcCGpN0VXuU8qCRLMObBR4lbVgCwHvvcAuxUSQAXnwLpxjwTi606XGWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1493C606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1493C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so26763f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944371; x=1797549171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=Lgn2HUqWWbYro1zv86vDtV4+5C8yopfipVXfhSDupCrwSCfKuF+7KbqcYhqveem7OW
         Ttg6hFUMHBhzM+s2b+Dyl3s51FPBVbjmRLq+b07WZBaWM4SmMAfxRn/M5L/KY5V1XhVM
         xgZofBQgxlqzlR6u+QsRJiNJjYd4YPbg9cL+YdP45oOdsIrsU/WDPC1020ROp4R5GlAJ
         Zg9ugUZFFjERUEmziWc9hMMCDSt1NgjG5rOyqeb+ZJqwF4/SgKAtg/r+wjYeEf4wjaGD
         Zcdi3tBs0anXF9kPZyDk8r6OVmrFuglRKR+bN0o+OYHLBAF8+++gzRHtTM1YUPYDtZGb
         6ZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944371; x=1797549171;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=KZNq0XltceGRxCqphsDGrTWug7Fl2QAXG/EYw4OYHGn0deEUfzLzw40qUquvJ2/G08
         GuVtSuULQolpVDyAoDfvysYeYq+YGlgKKQ4llO5ocVVEDWy6yaUs7hS+q1brzpB3Fp5e
         WX5GM1u9/zso6ioOJ1V7eA1PFHel++xa8zRMCQpGDRXQay3Nm9zUzs7x5YtmflMt6Z0x
         +Nk1lca9Dxgu2Gn5xAui+cvuoSG0T3W9Cfe6RgUPYIcK5fJibzg5M0yFOHbKQAzePszm
         DKEx1dnQRe+NpA0v2caAdQy/WKouyu2bVgxk/YK40dq7+xrwZvi7DjwocTx2lAM2DDHP
         W0rw==
X-Forwarded-Encrypted: i=1; AL+hErHDfgWqR6iH7sY8Q3SvyTmWegxZkrKLg9735mpgrpyD2i8A9ZaWaweh0qN6HRh64RvkB6PcVdZp1nqq77A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDr34tptWukE8wc1+gXx/ANrsOswGcUx15cjDXyzRc9kG9C0Yo
	Evb/vYkRMxW0ORUBL6/GLFBw3eO4MzlCPDG2AEVVUY3wSDazeKhTHaCT
X-Gm-Gg: AZFdTZcwzjpR24Hxn58vpKB37bZL01Kt0q9Yb+jslkh4ImQ/fEh+qNRboHl6zYVCFMH
	sX6BdijU5RfCE3thgMtvnZakxokX4X1GXIDbvPJ1JNf1lsbMxB0hdZfUNcOabcTwG64eU+Mxeh+
	ntCaL5D+CtOsy9RWCT/Tgo4TN57YfzlkFIo68gHHizsOjAv/Q8bOhN8YOSz6o1qxcMxpLsz7mnQ
	V0MKu/EKFvNbS2ctrb7QaVd6+z953mkV/neJ4tBXid069gcI+YjG/L6TCZtD88Y5kUCKuPkF42f
	dYyADcULnVtUobed8dbodRjwXwr4YISU1zsAi1Y+ZEvoU/6J7CRtaqM79wBkkQE7JU2IfpcjB6W
	EXH+emPSw305phb4hnEfw1k0XlJoFgFB9E0chxprLeFPMwV24KNPppAzqY24l952fU5BFS01kGq
	SvaXEw1LwRex/9EO1EtcMSySMILlC451/eO7AzhkpEtFEfWjCpRpRdZ7OOf4xJQ5f+YbWmOsgqG
	7qYEdThWPhcD9E5UI2+/DM3fYYUSX2+joetwwro/klWTQ795/0BBytU/zMjAugGm3jil+0XxYE6
	gvQF0k7Dlsns7lgIFHdXyG/11NBVTLOH3Lx+mS0i8Unuyud9Dx+6IhgBkn057wJ99WSasHLmC/i
	v1syD2/HEMRyUwpEY++NzxlB3Kpzy4q4ljF+2GqV0VQto583eJQfc5vxpHgYBmd64ohbMYNnaPr
	KQfM5LwYZZL5D0ApkBV48DgT9s/zTx+Gpet6pBHvTBBsC794pITftonR/tRMvGdzB+LNomSQ==
X-Received: by 2002:adf:e19e:0:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e336e1ecb7mr1244832f8f.0.1796944371374;
        Thu, 10 Dec 2026 15:12:51 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342817050sm1448452f8f.44.2026.12.10.15.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:12:50 -0800 (PST)
Message-ID: <babcfcc2-d354-46ea-8719-03cc1237b95f@gmail.com>
Date: Fri, 11 Dec 2026 00:12:48 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v11 1/3] net: hsr: segment GSO before per-frame
 forwarding
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-2-xiexinet@gmail.com>
 <179693874249.3148.8660209847134149057@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179693874249.3148.8660209847134149057@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> Is this RX cost for locally received TCP on these ports intended?

Yes. Up to v10 the series turned GRO off on the ports. v11 dropped
that patch, so this entry is what keeps forwarding per frame whatever
the ports are set to. For that reason it does not look at the port
type or at the port's features.

> The second case is HSR slaves with NETIF_F_HW_HSR_TAG_RM. In-tree these
> are icssg_prueth and xrs700x. Both also set NETIF_F_HW_HSR_FWD, so
> hsr_drop_frame() takes this branch:

On icssg the four HSR bits are separate hw_features and off by
default, and ndo_fix_features only ties DUP and TAG_INS together. So
tag removal can be on while forwarding offload is off. hsr_drop_frame()
then does not stop the frame, and without the segmentation
hsr_forward_do() would give the whole de-tagged aggregate to the other
ring port, where hsr_create_tagged_frame() puts one software tag on it
when tag insertion is not offloaded. It is not a sensible
configuration, but the kernel accepts it.

The cost is real: plain TCP received on LAN A/B is segmented again
after GRO. That is traffic from a SAN on a PRP LAN, and local receive
on ports that remove the HSR tag in hardware. I have not measured it.
The commit message only names the cost of the hw_features change; I
will add this one if there is another version.

> Could the out_drop path in hsr_forward_skb() be changed
> to count the same way?

That counter is older code and I did not want to change it in a fix.

-- 
Xin
