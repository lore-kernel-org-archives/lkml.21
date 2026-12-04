Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358078;
	b=aj3i+Jd1WTPCHoN6cNudvdVR66Eg5f/0BbT+rXk9pyd/XSRDu9jzFPOoR1MG4+Corogb
	 3fRo9zE8zLiPEJE7dKhdjl/NoiL5AC83hcecfTaAAyIFBAlcK3CBEOqBZSCXpAGVwSN8G
	 nHRLziKw2zCG+e1Pqna0OmgF3O4MYA28fL1pdOOazcGeNvSnDectCro+am1JhStFnDTEg
	 ddFvLkxxcgiWGvL5OTWbTcsdE5Ki3BP5uyYXtIt3iq8JmoMR5hV5wKgDM2hpjKRWBctbE
	 nF8RvOSkrxwAEaklv+YM1/Wj7RG4AfZS+9uqiraSfRaSz1ZPFz/BSmL9Hb1ZqSpaq1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
	b=iU7apaQPXqKtVWIk1gYyNVL5x/yI6h8CqT0lcJiQ/dqzKEG2oIFMhCvyzl8+lMaOvMH2
	 TDp+vIz4qzcdOHwXLZbEHN6yX2TaPn0T2rpBY++sfZRPbwbGKRnQGn4yc4+bjTetISrLj
	 /90CUHGj9JKSMEz8VpxFLf4r5kaYqpin5VYAmKkHUM3NPY34FV2hgbA00f8Fx5LxhH0Fh
	 HQ3cHl4QhbZ3pAHODVNz2kA4RahggiZyYOgjVy/0IUbi4RcF1KfXKU0lEyqNaIopxedbf
	 BA6soQUUYgquQZpDF3Cu6IjO+eeCjt9z8U1lFEBTz5tsiLbDNISHXZM3taM9xwUWiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLsXAPv1;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE3D606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE3D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLsXAPv1
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03f3631b2so3733955ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796358077; x=1796962877; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
        b=nLsXAPv1SbjwgRczFiCrwtzgLusZfFaak6+5Q49aLUSzDDNduvtk6POOn8y9zBT3M+
         OTBwJsie//VPylCpFyNyKJXmsdYm+wHV7GCgSSyPWb4Z0PPQAx9hUxhLrZoRfA7XLC5u
         U6LkWGoOprcT8iuqskPuXGqo7qhQk6lfWnNJDXOVyHkW6askJvHehU4Uf9bjhAEpaWl0
         Zy5BCpPxhaXd7ym2q4dKM/sC7w1UPpNxhZuky1PPmVwT//ekKuPRNhWAg0cielxKhgmi
         iZ/x6aCxg1ZHdxkAtqIi23a9eGgYSd4xQR8XSnUBGO+Z6+hyyToDCCjwDY6mawr0q37P
         xadQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358077; x=1796962877;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
        b=0mCM1JYRIQTJTUlEplB9NJlgTeZlnGMS0yeLYfPYKb7ONvJu8N7n4Xo8/dWty7BVCs
         TYm5lIy6a9YL5Zdj2c3fEswu0V2i7BEJYGz8hNNX2iFD/hISsF3vWGoymFCwbTGfo70z
         F6Sidq+TaGvGgSUIAbfpORD4E2yTiWHhgDCW5nLlq6TkOb/1PQLyY/p/Upzs2ZKSBCEj
         s778t0zXojKfmd3dwIFdbHx89J8j1Kol/UT4iNZxU7TPCK4VYLlC9OMfTuxcuJbxZLfW
         GuDjSRKWOpu3q3G6X69m6+eE+1vpxkqx1+ohx6dKAPDhDZaGpMD47qeLGHrY7JU/10VX
         s8qQ==
X-Forwarded-Encrypted: i=1; AL+hErHt+9Og8GDPDAUePW1pbKLS4WNchmt7Yn5/WMGbGUoUeNgOPk2sbCOKdwcofN/Wo29ds2JgddsUnuEXcF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qpMLrZ7tE308xC6OVRVOVy1e3IOF918GdlAzEkczPSjyA/nny
	EjxVfVS12GOSUnPre8+Nd/ciW6CqxnEpZG4M03AgzLFPmTmaBqhLCwt4
X-Gm-Gg: AZFdTZckQIy3Y9BAdfcaMNDzMVLpzhDkIGfBCzyFEKjM4KhXPaUPUny8fhGbzcCf8nD
	KfwgS3Q6pq8vMDAxL7BHef24hNDO4LQRyCHEEdct0XAgAHO8CD6vXCriV8RQNaLrn2oEU8aQWed
	ZaD7RCR2Ypg2IUru8VF+cFTRUKZEGnvfH2701XQshQLWBFI1jQdwHuPIp/24Abq3f+PM1x0Rwh/
	AZn1bKyn1qGjnXYdd7kmJanb3wla4butvHjiEiuicafwIODLf4/kcoZs31HciqkbPzWUbwvzBG7
	FTLEEsob1PhcY506wd+1w7NO8/shUGTutlDSMTFBZMcqZVn/xb9TTcJ1lKV6nja6MtTidF6zQm4
	T1QJWDmaPfN7Ew4wxrUMaDroHXg56ymHos57sOB0YQyE7E6A0KSQ7pgx1iKTeytXe0ZQb2UOzmt
	yrCpa6/KqZEwwoD5De/Hic13XlDpQFuwommE4si/oeEohFlptm5mb75U9G48B9gglKBMfocAJBI
	aQyJIR+p+byX15KqyCNz3Q1TT/ZGODQSWnyt+dhFV5FdwO2yT9fWWOnrJWaXeUvkuJ1Bgi4pipp
	3tt1KpaE6UhGCJlHTd3rJaGGB+3VtMHMi4BzgLJ6aIJYN7Ub3PzhhCTFPSLG5pPCMjlNcsD/UDc
	shXtiWuhJCjtc0IxjppbcZyoeBHRe0N8zzEraP7pLBzH4
X-Received: by 2002:a17:902:e849:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f1ba16c19amr7009605ad.52.1796358076720;
        Thu, 03 Dec 2026 20:21:16 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ece3sm4101965ad.71.2026.12.03.20.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:21:16 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: renesas: rzv2h-ivc: stop interrupt before
 disabling clocks on suspend
In-Reply-To: <axEyoRy2-xx3BmwU@zed>
References:
 <20261203085319.2392838-1-shunsheng1218@gmail.com> <axEyoRy2-xx3BmwU@zed>
Date: Fri, 04 Dec 2026 12:21:11 +0800
Message-ID: <179635807187.411924.11989264330254263148@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jacopo,

On Thu, Dec 03, 2026 at 10:19:22AM +0100, Jacopo Mondi wrote:
> On Thu, Dec 03, 2026 at 04:53:19PM +0800, Yaohan Li wrote:
> > rzv2h_ivc_runtime_suspend() tears these down in the wrong order: it
> > asserts resets and disables all three clocks while RZV2H_IVC_REG_FM_INT_EN
> > is still enabled and before calling free_irq().  If an interrupt arrives
> 
> How can an interrupt arrive ater the reset signal has been asserted ?

You're right -- saying a new interrupt could arrive after reset was
imprecise.

My concern is an interrupt handler that is already running on another CPU
when runtime_suspend() asserts the resets and disables the clocks.  Since
free_irq() currently runs after both, nothing waits for an in-flight
handler before the clocks are gated.

Also, the driver gets shared resets via
devm_reset_control_bulk_get_optional_shared(), so asserting them does not
necessarily assert the physical reset line if another consumer still holds
it deasserted.

My QEMU test only checks the teardown order, not real RZ/V2H interrupt
behavior.  Does the streaming stop path already guarantee that no handler
can still be running when runtime_suspend() is entered?

Thanks,
Yaohan
