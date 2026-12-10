Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906126;
	b=2rhfTH5ivy15rhzxuRMTZZu+n/S7ejopP9aKfl0u6E6shbR81Txs5p3YVA0r6lT2rFyE
	 vglkfbIJkn6FTs9/Iz+VAkAZna1UsV2Do1JeiOIRDO5Y7nzjFXowHdHh78ezSfd7tR38o
	 BLBZa59bKCTwTLme/pP39Wz24WuaDPqwyV4T3xXzZ3rwc5yLWMfzxm3ZqSI/XT4MN6490
	 pLjx7qSeHEKSp1hgGyqcidOAEtWnfXQ+0GOBjmDPzV/5ujMjkkJvBplfc26sNaIlcMpDA
	 Uly1oK65tdUHrwc6/bFx3XxMxZaPZzyuQjO9xu2VdMXfGwC1rEp5INsYLcuS/Z6Dhdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
	b=UnPNduZHutQMl1js4O3YcN5DVo9dH2LC9i8dxz355/wsdXXSWea+M/TXyF0v43GUoTIi
	 knoEUQSlWlYE+d9fsxM0yB370K+l5VCeewrkL1wfHiq2wYJj+drAh9KS77IqCYNTvviGu
	 BUfm7fzBUYKyiUJFwjqIcsDnko8a6T+n8QaABEGSwuXwngbZ8UbwB4TsKz++0xy2nW8jA
	 hkV8DYNYstIM1XoqQ03qTbLGvAEoHMW6INAWwSa2nUmpU3+3cRLEQQpDohuoYj6+5tf4n
	 VuW5mfztsTCHlgmq4/QA8PBz8JjFozXQMeECpSjMpyZs6QoZHl0T5vH+J4VZNiQJyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGmbhV9B;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A30860A2601
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A30860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGmbhV9B
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so3139200eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906125; x=1797510925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=EGmbhV9BK+hUrFd4ccC0bFk4uw7NXJjIhbMcBvEB7OEh9nTWBVTtkSci507xToZwsf
         jK7CxIQIlWiFE9yFmWj6xeLN4sRWAODDIK9yXw9Zh8KW+urqIkL+VO6h6o7+5E7mBHg3
         d92EY1kp54Px1X/EjRyFevmRDXFH/vjS0X2bY6nrMnbF/O6kMb8zkPQpjajRJXe+rhol
         uAxUHA3UglGdUB75AxeDvTIgIEQAlkBIjhbxPjupybJwAiF35exLbN88pnoULu3XPrJn
         wAmbBk64oq59K5vLlXCl2uInGfcIh+sagaENO1wi4bGxTSX/CqRWfVts2za3IxQeOdb9
         xu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906125; x=1797510925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=ELKKgWdinBsTaVrAcNL5QPQvexLszEQR1CkyfQhB+x9agFGM1oeOpGnIG02gBKNjSx
         LmsAgbyvd2d/sn5ZAfPUKaxgnJH6gS2sg93+tXdWYflE9CXtJRbR99h9MP8xh3SHQOxt
         lFrwRBmEAXCJEVZRPCb3E7hdKB4VonFLz/nCWySv5wQq695QOwr1f9FaeoePlFJAg0rI
         dG6H1H+JOfIp8uBaWTm3ECVO8hBQMm7ej+TaV66RpAJ9uXrL1Na6by0AtvB/1d61IIjb
         fnsgwTsQLfq51LGQlsfJn789OmdTbbne+17fk5tOv0+RkNb+bSv4bOG3DitzphSxYwGT
         1GHw==
X-Forwarded-Encrypted: i=1; AL+hErFJwe45Z/pFg8EtDEQbs6Dn17wW8eyXO88mZnsanjEsvJLqkdeNCz7r94wFginLGdcx6FTxL/UuNXuLiiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhaOp1peqTh0BGPJ1Z/Q10NK/RR791kYLxgF91kY52Mc1GkAVM
	RwQtBnAcvrxemMA6NIFFAFHJsAmr9teCJWeMLY/HDiBYVKS33OPLB8f5
X-Gm-Gg: AZFdTZe+fbZLGplsl+yVYkfsgAkIguZ+EOz6NqonCEscf7fI5/Cd4/yROez4rvUAOpw
	SYDDFdNqQV+Hs10XzoVHE4MDRJvX1UPZQ8HWoyTuNGTq6HUxkQDPYJGRIrHriCu18VzIzua5e37
	SIrlvaPXLZ5S0zL1IVbOJJN3kDJrXirhmEo9Es1+jmr1tPKQu+1vO9YH+vy3HFPNxR4ESpEB/4K
	1sSItRjbgAzc87hZ1zILBhjNQPe/TznsyuI1QfyM0IRKhtwJ3UNVNboZclOYFvdvwUlHaggTjPW
	jTiacP1M1gV8/Jr9c1ZDTUXEDSa6DE7P9V0fzV8az+G/q4y1g1rLOrh8U51ZYoSqNGb3uNNI2v+
	6MDzxcvpgvCihUNRITgWqNfC/cj9wvQ4c9D6jUNDpzOPaoBwJdsPGkCw8+Ey3Yf3kvEHy/kWWXV
	sfDM8ZIoFwy0hdGZcLo+J8LmWjmHAhsL+LF4OveOuNxXrMiIME16csTcPvijrM1IOULQflyxxnf
	dYg2OB0nAfF5zYsyRdWMxvh6Wf6ar+WjtDskl/1zH2gXcTvcTge4sVCg0SAoyXyL3v7ZUiYI9Bm
	KBHIhH7shvK6AI8puqex02YzK567Smnmh4wWpKkLzt43g9x1KWFBN34jhpxWXYU2JfRuTzCCSk7
	D7zDotH80pr/lHxyZdbbRiw==
X-Received: by 2002:a05:7300:42d3:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389bc6597ebmr6158876eec.38.1796906125279;
        Thu, 10 Dec 2026 04:35:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm17294653eec.4.2026.12.10.04.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Eric Anderson <ejona86@gmail.com>,
	mfd@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 12:35:09 +0000
Message-ID: <20261210123512.1471995-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
References: <20261210014155.1436295-1-weihong.guan@gmail.com> <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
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

Hi Heiko,

On Thursday, 10 December 2026, Heiko Stübner wrote:
> With a recent change to the SPI framework [0], we now can also do atomic
> transfers - so this late poweroff for example natively.
>
> So this is definitly not needed.

Thanks, I had missed your series. I've tried it since: on 7.4-rc6 with
this patch reverted and your v4 applied, the CodeBook (RK806 on SPI)
powers off from the final stage without the warning, and the board does
switch off; restart is clean as well. So please consider this patch
withdrawn.

Thanks,
Weihong
