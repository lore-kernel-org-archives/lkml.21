Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920509;
	b=FoSJyTjF1Y1fLvua4B65q+a6FifLdIk8l5eTXC13s5NYGd56eA6/0cP36UBW2V7tgqIa
	 vvo7tvP5eBLN58rxjEWayE1wVeXl6sB1CYARhHK0zdZZwzhzg8PjHQSxjVt87lTWgMQbT
	 feg5AM1eSSOwZS+YfSRmYFadFYs8Ve9xfzlkOavbTuXHSZM0V20oOXWjAlfSrcLBH99ra
	 MjOsagg450Oq4gdQK/9sfU4Ifl1NUzwYH0/zUDMxYp4A7Pdto8jmU9nzLEAW6UTmRDJKN
	 UGK0GEBkjldn4BfZ2yctGvGAYu2ku+FYfxdZF0STMisu5p2leaD+KGPfsCd1a+8oquQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
	b=kEGQRWpIyII/mFQ2ndp+dZPTCprhI6fzHVeg0z1nYRvyJMu8g4ZafRnq4YjZrbiMF9I+
	 5Yf0muUPDZITlQG4ngjhnQ+cksGUOzTSo7zgXK3oLzgfPZLfhqlTsdyo+b9XYvMeYHKAV
	 wd7VzW6kU29ILdwoK1NzCSX3p7mHVPb3K+QN8ihCMUQcdC7Xt8fh08W7XUiMcgToUdT03
	 RNDz+me10A8h56pHtWLGy0dL1phofNpvkDio4OOBqn/eNqUegxlNc+CowOXQfYyBGOxIJ
	 B3ICqRP8QWxBAW2jB0agZqJ0I0faK63Wju4WLH9Bgtuu43IBezdmsxpRb01GaeMrEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CBB606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CBB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so3398692eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920508; x=1797525308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=FN5wmtOrtd/fbj8iDRM9yEihVIwoOFyiSi0og1AimTCduHqDBreGGCnXiAMMVwd7tO
         sjgu9bIQCotcZ43qNY2r2JMcf+AeTXTaPDp5R9NlCXuRkU//anBO8HiqYPbhOY9KKfXj
         JwUsXb346K77y/SDFzklaffrCoK4VqEOe+bHpv6LyWiH1xa3+81phccTLdUC2bpahQfL
         YXWa9l6TbZpM38CDA2KrOrAy+iAymd25DV+av5FZiy2yru3DGZFHVNhf7/CxFd/P73UB
         snWRa9gLdWtpeFMZdifpW//vylOqjm4zHtQdybyKyHTly3DotmAP4nOfkg22F+gHs+wJ
         3+sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920508; x=1797525308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=P7i/m5IFTletco8Zz11DvwEK5srljM1mViENnTxpH9dNh5PkXgWXl9dJ3EqxpfzuuV
         Ex5cf+oeyh6ghc3uwy8+ilj2Lq7VwDbMcVKK5NbqfvN9IOll1PIQiP8ERnqfw3R4kr0i
         f4gmkpdrJC68Y6xaL4eEQJiLQbQIzeF7sAFWz6QNQBowPxjS696/KUK7QM+1I8FGlKY3
         BpCctHowcZdqH26pk+15Xc7Em6nT0s+U4XYYIGfiv635/dE9zZNZkVWc3xC3ThmlkFFb
         OT4TFL2YjiRj/mOEAb5IBanmexTzMAfj1lNsY6UM3PRG7PPR+DTjSRhPK0KHlhlZr9x7
         pdCw==
X-Forwarded-Encrypted: i=1; AL+hErFQABHNrShAnGVwCRiEaUtSpP4VuB//VCI/CPs7IKYQErg8zbQRO3MBQ9asfKSd/2M2nWajGnIZkM03dSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpURjQhNx409ypRbe41d6xBOTy89PvWUmCva0BPe0hC5O4ebcs
	i5w3EHmj1wrUrpW0hFCJg6d/mrw2kEjTz5GStUN/fdT4bAaE9utapmmY
X-Gm-Gg: AZFdTZera9stF4jDsruzyZRxCy4/DR9XV+ReqtYyOJYrUGqebOyk+dp1E48JddFUWhz
	SeevERN6GTI/kGD6lNNJV0MdnvFYpXEOXof+ZsGY/B/f90YhoU5Cqc8TboRNbR6uMS7HjhFkfCn
	EFrP/7sgC81lLHMinNZ3CtCWgS1mnV+IydolQOd56KkM/oEV1GvWYSLPjHgJlgYWQpgixKhKfmn
	Z1K61MgVokPaUf36jn6/mavPouti03aVerhTY2L4pIJJf/9+gDHg08OZGCojPDCo2ff+mybyojr
	Pvz6zNN+cGqGaKADKSbkPlFK+hlC5jz8xE7DNQWuuYp+6xPuJm4MsL/rgvD0Ta++d34WdUqdGoc
	H1nEnyaTrWfstEK6ZxQ8Zj1kpVowdS2dgRMhVS5eYV303dT4AmAWpXizzUzAlszLBrbm5X8vveM
	g0cRwwvkC/3rdK6+yvLpN1XoMDa8Hkp9Z2r/BbU/gGPiK1QZ7dGYPg3XDZTKCxjTGO99f3kDKzm
	lvXjJHikE3NgLkkcbNk5jMqgxgyHxPDi0PNL3/9wUiJJ1DKXIxHSU2i6XM9U9e61vYZdivoDnwW
	BsgUFGBczX9sZOSUzZwudWEJeN/krGLAQsrK+c15GX9ccdYXs3rxrHs3LDmX6VqzCbLVnTR5gvI
	=
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr8377410eec.23.1796920507693;
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 16:34:47 +0000
Message-ID: <20261210163450.1573095-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-7-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com>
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

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> +	if (manufact_id != SC8886S_MANUFACT_ID)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
> +				     manufact_id, SC8886S_MANUFACT_ID);

A data point from a related part: the YourLand CodeBook, an RK3588
laptop, has a charger at 0x6b that its vendor kernel describes as a
Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
0x01, not 0x03.

With your series on 7.4-rc6 (this patch's id-table lines added by hand,
as our base still has the older table style) and the node switched to
"southchip,sc8886s", the probe stops here:

  bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expected 0x03)

We have been driving it as "ti,bq25703a": it charges, and its charge
voltage register reads 0x21f0 (8688 mV), which decodes the same at
16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
range. Do you know whether the two differ beyond the ID? If they don't,
a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
fallback) would cover this laptop; I can test it.

Thanks,
Weihong
