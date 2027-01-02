Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883814;
	b=mulIcfbI9pCeH7s4dsnbJiqUzejDg/U8tdmIibWjGLqnVwDapwC0O6gEk9IOi3k63tOd
	 hlaM6aHR/4gBOCLCvosu+nUUWWCxsKKNkqRGwYTl5imuoWkPXsc1OD6trSnZRL5Aqa5TO
	 my5FCzsTsANryEqJgkNUmOl7+zTla63YSwTvnE+IALAEIsEA3qzeilaFJzfEk17nw5U1D
	 PgNYZSoA695e7L8cJHINxsj6w6w+5w3z9D/0p3jXXDmY0z2BqdOoAJdjRNP3EwztaC+5A
	 +NQSTKCCfZAEHd6CS9p2yITWOlpeQJC/kLaCKdGQ2LpzxXo6xtj7x4PbpYKiUw0nYvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883814;
	h=DMARC-Filter:DKIM-Signature:Date:MIME-Version:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	b=i35c5i1eVARYIkZGQzCzqhQG+CJ1gsvlpooXZW0DTW5fUzLr5nceGiW3pPiyVLyk5/EL
	 rF5eUU/5vcP8kScKj9HlER/Nu+20c0kT+vO5TMLpq67JQQyHAr+wc7hd9UQ3tpwYATnQ5
	 /FmGJIeUv4Cm/JSzY1jdhPeDcISTaN1dut/Clr/7MH2BmBqYuVRxTuryEWkb9BvPPZPYo
	 4rlMfRwgfePKY1lhqJjC030tnCtPiZa9lH/xH9pZG3fMVLrLenrWONjstjVcyOlN9NWSa
	 qbfoOJDg6eUSezC+SgAPWSfnW7Zv/V8KAsGXDCV7K/THIlqSblU5km1aJnLndMi9j4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miliangchuan.cn;
	spf=pass smtp.mailfrom=miliangchuan.cn;
	dkim=pass header.d=miliangchuan.cn header.i=@miliangchuan.cn header.a=rsa-sha256 header.s=dkim header.b=tK5RJYOP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146F9606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miliangchuan.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miliangchuan.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=miliangchuan.cn header.i=@miliangchuan.cn header.a=rsa-sha256 header.s=dkim header.b=tK5RJYOP
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1798883806;
	cv=none; b=DC8zK9Yz6bpuTNnICL+i5fi+ETTvDxH2ughAV+xHNs4pErSMRFv7Y5KxU8lVREekJhqo6s5Xo1A0og1jKrC4gAQPWIh2RLHx+T0uE+3/HXQ5aDAErn4Y5Kue2uI5upAMmYk0tFXJp/6TSOKv2nCYPjoygfVdQgz26QieSJm3vOaYZ62E/9w2hZON3k0tpLnoEfQjQncjKw6SSqF4iZKk3NIOV4W8A0lzM063uRJke2fS/M0W3LVBA01fZOdXFgG+hhFgaXpPTOvSIyzGznYCb6SzJgD6oBVx3t49/WdZ49/LqCqTzyGCQCVCUntYxsAgFXsl+LCqFdEU2mCBBSyQHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1798883806; c=relaxed/simple;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=ruEXgFW895SgnKTR/EhAJJ62sswJ2RrLwOuhqRS/ClfIHBabyPbRe/ZN2GVtJIJYJtDAz4N6mgDSzHQiTRdsuKq2UjsaXv8YGIMOsQJL26gx+f0Ja4xMuKEhT2mBT/M1iS7SzngrWVmNNIMb8hZEsKC50Ly22dI/xyrT/D3uCGfdMv+4zEHIt8RcQ0aDa+A+gJSkTt6fM/tn0ipEM27iND174svtdNeWsSKZz0a1MJ6jK7TdIVsimIFSdTUM9aLmx5lK484RjUH7YzyX3IMj4wlembbbCjMiFK284UUCWpKWVCm5wjU4/KYp52i1sXaRlMJ3Cn7mMs8bYZ9vouxKxA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=miliangchuan.cn;
	s=dkim; t=1798883806;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	b=tK5RJYOPkBPMTF+BnagA8Xa+02bO2wqBYNMj3eDDSuuj+RBMecSs9fqnoONZsViXaS9gqA
	8dK4lkn5ByLmyidW+KZrA4PkEokqJbV8cQR3ia24yFeZVHc+H38U/kASZ0hfebY21H74rg
	VxjrIxgSWaPHskCWQFHMKNaCcCuD9Lw=
Date: Sat, 2 Jan 2027 17:56:26 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] thermal/drivers/mediatek/lvts: add missing fields for
 mt7987
In-Reply-To: <20260312202433.39092-1-linux@fw-web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
From: Liangchuan Mi <dev@miliangchuan.cn>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,Daniel Lezcano
 <daniel.lezcano@kernel.org>,Zhang Rui <rui.zhang@intel.com>,Lukasz Luba
 <lukasz.luba@arm.com>,Matthias Brugger
 <matthias.bgg@gmail.com>,AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>,linux-pm@vger.kernel.org,linux-kernel@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linux-mediatek@lists.infradead.org,Daniel
 Golle <daniel@makrotopia.org>,Laura Nao <laura.nao@collabora.com>
Message-ID: <179888380487.7.9184061004147008858.1909624436@miliangchuan.cn>
References: <20260312202433.39092-1-linux@fw-web.de>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1909624447
X-SimpleLogin-Want-Signing: yes

Hi Frank,

I tested the two additions from your v2 on an MT7987B router, and the
driver does not crash. I used the latest driver from the thermal tree
with your patch, built as a module and loaded on a 6.12 system, so it
was not a full new kernel.

I also found that gt_calib_bit_offset should be 24 instead of 32. I sent
a separate patch on top of yours and Cc'd you:
https://lore.kernel.org/r/20270102-mt7987-golden-temp-v1-1-3ccb35602a3b@miliangchuan.cn

Thanks,
Liangchuan


