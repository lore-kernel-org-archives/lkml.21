Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322873;
	b=taMWSusf/DXCb1B2zaFMZbubINoEZLlE9wj10dGVgR3NwgClQTNOnTXCKY5ScjOF+BgF
	 okDGJryxpLABwHihbi6jfC51hZS1/EwfJu1j6SK4tgI2CcKGYoPBdjs4z4ruv0u/eUN0H
	 kxCzml9YbKHg5rTkdXPVrTOb7n6FkiSLVZQWL7vnY30u4rYfk21yZlXGX5POV+J7qTITZ
	 hG7NvfWySRD1jTYEZ82y+AKubx1g1CLCk47PoSUfzNoyaN64Xc/tURwBcRclf3JIZAQUD
	 Xsgx0snxPDQuxjrC7MPX+MjMGvgXpivc/QUdbr4Q9KwmpALPJYSTcGvo/3fiW1QChpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
	b=ySdE9BsxXhUl6WUpHULaUWwI8ZgUj1mfwdL5GLtKrNMfCR+MEJ+EUczRJgygmMF5VbdG
	 mcADurXeOm8ZotoY3zK6VGtsGs3CvzBlasF2w86IaHb3oOCQNsRL03dyfLCJAu17ix8xQ
	 kbSzfE4rrv6RpXm07J2meXH9NOT1bvGzClNx8wl5nOFFpQGc7bq/xFIcVeBtcB1UU5cNr
	 Vlyqu2AOFpf7oG3lOzFT4hGnwz9FhZWd4uEfB62GpPCqy7eNLf7DeLG310dTIjSAE05aU
	 +YRCfcCSWm7Qxv67T2l//zbu/LHCNuVOq4zp03UR8/Txh1vg6etoWLThnsFjU8NjHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D86606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmZwHQKD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso602895e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322871; x=1796927671; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=YmZwHQKDEF5S5jG8Yq66sctF1XYtPgdRoFg5rldTQrYpC6OPXAddnIAAsvEkOs9K/L
         X+JBH6zS0jgdTGQ2LR7NCoV04CQbDuTTaP+asrhryq7bbESCerR+1+ZDRPpQO/4EyYBq
         CE46HDqFiF+IjJTdYIxxa5rgnv/81STPv8zHBs2cy9bzxNekk1fUQmDqVPtrnsFnGbvi
         5fChx4YIYtxRpZ8VKAQLnFoEj6BlRiL5I82vLS/CMAE9wGJpHbZ4JoJMUkCd8/snk/Uz
         dduL1JuyfSP5JtJglr4lawHj5KgIHBZI9b5PumFCzR122Na88BYm1I7s+aYLfggC1fV6
         02hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322871; x=1796927671;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fULCfKdJwFK/11IcLdai5QSHR2Yi2ubudg23GmACCB4=;
        b=1UDa3ju1RCtd4Mj/Pnn3NBQHz0c0JoLXh3otvJnVUCX0ThZjzA1Ksh9hancn0GU/1S
         1a72jpxiedo05kDPpih2VfqEt2NERICFgGLMOMqgUCoBdoZ50NMfPgpJmM8GD3A7L8JD
         XntXXHtBa45pACeR9ba1tCSFdgF0CnAhC8+v7cuDc6NxgfOzN39oITrrb+h2FJ+LkGVE
         9cuftCz9cccpPVzuOTsz0HY7D1qouSp55Emuuj+5NDdKpDoZgJXbX/Y+3Vj9TaQv+lh7
         Vw5GP58X+f3YUfCFP18sSEbRKCxMd7QUAFa8S/XT1dYtyn418KksewMjh48s19vH8ZuU
         l9hg==
X-Forwarded-Encrypted: i=1; AL+hErEiDF03acajMouYU/vOMAn+ccVA9bj56Cu47QZHs+a0PCrcyngZXJuhZ9w853/ZK3gVOwV4BrNv8SJSI6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZDbLM4Y8b7GJknxwYeoy9b9/Zf/6NbxFtFgctVi13ooaNNnaM
	1fSOSrWgkp3BHJ4g0wvcrgceNjCzg/qo5XG18ZBOz3/BnKvsazQNHiDx1qOsZOm81YM=
X-Gm-Gg: AZFdTZci5M4v6/t4+JKvUc6Gl3L9WEAmGjmuyKaZW08nZyO6HDOCRiGbMDx8iGUze4d
	/Xayn1TTeftm/BoFMMVW/46wCymnRqevYcWBd6Yv5ANTPSOWq/MzNWa45Msp9caNbqlgQoE8VPy
	2MyTYMbI16TdzjMvNHINhkbIwM87SB1SJRz98lHPR2ugTMYA8+UwPy9FWEBnY7qcehkFcRAox33
	7N1BSu8RYnPNnyL2S4nHk2CgAYDqvCsKXrk93WOoQLsn3CvXC1v+XR2MTgVCUoaSnb/ZJAF+PNX
	Bz3l+9Vxj66C/JeYT3Uz0IE4ftLe5lrwloTKloM5HwcDV5T3V+J/s3thXztOzC2Xdh5YBWKfQ4k
	lqEssi779bEwNARSd7NaeWVeTpKt5ACbIatQipU42thvaSz/03hL43UkiTYlMk1Wcn/aPYJMx7l
	aBvivc90DIw50JJwIJvH/JURXRU5gLKNwbownDL5I5arNreBG0QnUheKuMJHN/+IiBci8CkNrJj
	KCftUzWBVAsw+5I9eLLU/2QCvznyANrz9leddKFDeSYSm6zPWBdFQhIcsuM62y5EuctVygzU9cu
	kxIBGWc4WsH6UnWUw9c5cN/XMjy7NHJ4kHTey9WKXPzwGw/t
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr103454145e9.22.1796322871383;
        Thu, 03 Dec 2026 10:34:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm676999f8f.26.2026.12.03.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:34:30 -0800 (PST)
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
Subject: Re: [PATCH v2 0/2] clk: sophgo: sg2042: Keep gates used by
 firmware enabled
From: Jerome Brunet <jbrunet@baylibre.com>
To: Yao Zi <me@ziyao.cc>
Cc: Icenowy Zheng <uwu@icenowy.me>, Rob Herring <robh@kernel.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axGvtPcYNBXVHOtK@pie>
References: <20261122-b4-sg2042-efi-rtc-v2-0-6d087e03e4e8@iscas.ac.cn>
 <179579169278.2788166.8963233310700352675.b4-review@b4>
 <20261202145034.GA768275-robh@kernel.org>
 <f295a9bf9e7d2a10e439c992053ea90ba1026f45.camel@icenowy.me>
 <axGvtPcYNBXVHOtK@pie>
Date: Thu, 03 Dec 2026 19:34:29 +0100
Message-Id: <179632286978.3916230.15353016991874586858.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3947; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4PqDGtDyz51Q52Em1hmSQGOoHnT77iE21pD/L00Pbbo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC20zz4iaz/+tcaOvSFR3fedtKe2tpk1Vs9Izkqdz7f
 j8SND/RUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIk8mcrwP7jg/dWbCZeiHbV/
 u/ct31bX/OYop2T22Z9vmPx8cwy+MzEyXBfUt4zczXaQJXaBtvzOR0VHKj1/Z9dOdHP/v4qnP+0
 yMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 18:06 +0000, Yao Zi wrote:
> On Thu, Dec 03, 2026 at 12:29:33AM +0800, Icenowy Zheng wrote:
> > 在 2026-12-02三的 08:50 -0600，Rob Herring写道：
> > > On Fri, Nov 27, 2026 at 04:01:32PM +0100, Jerome Brunet wrote:
> > > > > On Milk-V Pioneer, firmware uses I2C0 for the EFI RTC and the serial
> > > > > flash for its own image and EFI variables. Both sit behind clock gates
> > > > > shared with devices Linux drives, so runtime PM on the Linux side can
> > > > > turn them off under the firmware, and GetTime() returns EFI_NOT_READY.
> > > > > 
> > > > > Let firmware list such gates in protected-clocks on the clkgen node,
> > > > > and keep them enabled.
> > > > > 
> > > > > qcom, the only current user of protected-clocks, does not register such
> > > > > clocks at all. That would break the I2C controllers Linux uses, as the
> > > > > DesignWare driver needs the clock rate, so here they stay registered and
> > > > > are only kept on. I'm not sure this fits the intended use; suggestions
> > > > > welcome.
> > > > > 
> > > > > Tested on Milk-V Pioneer.
> > > > > 
> > > > > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > > > > ---
> > > > > Changes in v2:
> > > > > - Drop the EFI MMIO patch, Ard is taking it through the EFI tree
> > > > > - Use protected-clocks instead of scanning reserved nodes under /soc
> > > > >   (Krzysztof)
> > > > 
> > > > Hey Krzysztof,
> > > > 
> > > > Using protected-clocks in the way proposed in this series would give it a different
> > > > behavior/meaning compared to what introduced it in Qcom:
> > > > 
> > > > - Qualcomm skips registering listed clocks. A consumer requesting a listed ID gets NULL.
> > > > - SG2042 still registers listed gates and marks them CLK_IS_CRITICAL.
> > > >   A consumer gets a valid clock handle, can read its rate, but releasing its enable
> > > >   reference won’t turn off the hardware gate.
> > > > 
> > > > Having different meaning for the same property is not ideal, is it ?
> > > > Eventually that might be something we could fold into the framework, but that can only
> > > > happen if the meaning is consistent.
> > 
> > Well in fact the purpose isn't the same on QCOM and SG2042 here:
> > 
> > - On Qualcomm platforms, all resources specified as "protected" in DT is
> > really protected by the TEE. If Linux even dare to touch these resources,
> > the TEE will consider this as tamper of TEE security and hang the system,
> > so these resources should never be touched by Linux.
> > - On SG2042, there's no security enforcement on these resources, and Linux
> > has the permission to access them. However this will render some part of
> > the EFI runtime service unavailable, so for the sake of EFI runtime service
> > availability these resources need to be kept on by Linux.
> > 
> > These two behaviors are not possible to be unified, although the latter
> > isn't restricted to SG2042 and is common on EFI-booted embedded systems.
> > 
> > Maybe a new name (instead of protected-*) could be chosen for the latter
> > behavior. Considering it would behaves like the `assigned-clock*` family
> > when in the clock framework, maybe something like `assigned-clock-on = <0>
> > /* doing nothing */, <1> /* keep the corresponding assigned-clocks entry on
> > */;` ?
> 
> If we are introducing a property to protect clocks used by firmware,
> it should probably protect all its states from changing, e.g., rate.
> 
> The firmware might expect a specific rate for the clock, and if its rate
> is changed by requests to sibling clocks sharing the same parent, the
> firmware wouldn't be able to restore the expected state without racing
> with the kernel.
> 
> assigned-clock-rates/parents aren't a solution here, since they're only
> initial settings and not exclusive.

Maybe something on the same model as gpio-hog ? the use-case looks very similar.

-- 
Jerome

