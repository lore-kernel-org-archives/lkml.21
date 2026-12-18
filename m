Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=TK8R3oymRXhUKjPb4D10VNXDytSaEaKkfhap3gBsVebNl3AnOeZCG55Y+T0CYW34ONlz
	 gqiLg8NO9M5jxEuALWI8lR61jOggvFGaXF7S1jTfLe43GglBi83hRU3fmAa92xbdudKoh
	 oV0UqwtUmtMXag9c9laimEqJShK7+pk9T6bqTqsjdUGHXj4R0AmmiQt38X86zsiP+1CPF
	 VTNEz4ikM2/pW8dDQbJ8zR4WmlVcGRtGPifwum4X5XwcNc+9maE+fpiYcaYbRwB8kqpCz
	 Jdnk1ZmlETOLqlpGZ84djq30/PH5t1y29aFDKvnqX331NA+LyZkqlZbfOUSls9ugVeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=DP6WUI5AcoahZ6trGEnoAt4lb2Si/BbJ0z66EjDn9u4Tij458MVzt35za9+YItWiIFBV
	 kvHChumXRsNz4fHGQAePHY4BCaNhg8dJWT3o+Cr4R/e+HkhjQOf2nKQkZArqG1ha9Brol
	 20EnGj7M5EKARmkIpQYwufl+gylPLZgDhSIdDCNxILXt/caUTsDTlUgIpqenC+1IFo7Q2
	 0kzAzBRPQh9HBFqy2J7MqqmJv7vXXfGPlwLl7a2K7lYnatE0w+zqdvKAPyOm4joKUw9zo
	 nkC8FwAErKmqGuW+DnsP6JgiakcZvJBLgoc0n2zWx/AOcGBCrIbTz+XGD1F1x3RAWig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F336606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F336606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3024029a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=b82iiycJtS4HaiZzqKkVJi43ii4/ceRH8F0FTEM4H+SXK9zyglM+j/QPwbglG8XEpd
         tX4zkm1gFIHCu1sJEtA6vQbG8DgXvEOHrAJXHsuhQzmaDd0DCqcJFB4KVMC3JVWeaqmh
         T8N0OHUCkY+00QvKiEvJt0SeVCz4Mt8mv/Ncg1Fg3A0m2iqwVTAXMzzwG/QET7MAL9pN
         mvWpTcZsVZFqzs5GNlMVMhZ8P97KNFO0TT92gvSGFJTrL0ks77ETlm0hkGwn7HV7H9m7
         qvmLl42fTrWSj+xolu8fQvC5ZD2qiDmIzRyC2Cv+0ytTgvm7mHCzA8Ru8yzTiUGQr0KR
         9Liw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=J6IM0+AIu7LHdFkmKTaUKvjKjSI6UHnr7j/R2Y4yF8Q=;
        b=BGlUuV5thgiZsTOmspYsCplPefCPnqchQvRYF/WzeKFfUMwgrdAURqU9ptqGehtTq6
         2kMQlkqdsfbk+MKmv2j0mWFzz29j8E1/NqoqPPLp9LYO1XT5oXG6AOQx5Pso0uC+gTGf
         MesPNv1k6IC7uHCdEl0piodSDv2DfQxqsptSwhqgtI45CdYdm1Gze3IBP8tkD1rCp1J7
         +Ic5MYF1zXl8TCBwbopW5W2CH0ALEeAkOGTjWcR9uB3ISj76WTyRi0HYrJhDFYga7VpV
         yZAEMOLOnnvemo4XMgG4z2hhmoluIuW9KEQfYaDLeiJTEMeRoQQbRZB1CY2HJh4uWz0C
         WxBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=cq1BbnKwhfkWDgu8ILxChuR7YsxIAOP5O9uEuJSn1rdUUmb+XmwQ+PENLOWKpS/d6q
         KSNmuDCxaanGjDx1sV4R2rqPwTxRKt1/0DZ3CPKKVjl7qf0M0zqeR8SQtnr2GmToUL7R
         56hcd1r/jciznNLXg4mrrqZ9n9oPyxhQU1qxcD+Oi3DaLJlYg6SEA5kV65Ao/dPYEO6X
         wkkNjkfgl/lq0tq5q79DmTWF67ET9Ncbj9+GO+jbda5TNOz7j573+KGwkN2EqLrsneL2
         RVHo1ayyE9RbzcNhKh7/HKHiPxqn43xbettJA26YmDXNaurjpdz5vdNoCxLCIKtYuKjc
         DIeg==
X-Forwarded-Encrypted: i=1; AL+hErFOl/9REwWL+0zsbNJ+GKnHBSr3GzlZZYbHkFHF9O1utGG49ihXi7zIJY9nRWMDIj/sCS0Vtp/KmEH61U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF//6EXqsiPppO9gfT+Jrp91Hn+VlkD8oLTjHV6DWesBeNKZar8
	fAIDu4ISs5I1HEf+y7gqcLKiPirSy8Gu0peuJublQ0obUgyjrso+HrR9tPk5484pWSLO2YiO5wO
	LQ71UcyN0KbaD6pYvzKsrsRMlAnXS8zyLWsIc0C1ZpyTFXFYoDCm4xegj
X-Gm-Gg: AZFdTZc0nuJPE1rWeM0uiIObgdyhCp5tzoXXBVkLpjHcyJ1PptSoNhZnm2BtTOlccJJ
	foOeiDagD8RtCyk16wE2ai7Sgo9Rf0otvkrM5kpQlZRZ8hAS2n4ZGdam/BieNRZXc06rqL7M7ws
	Gi914glVYzq5o1BWoAoDozayljuXVRgewjuoZVHvVplSfvMmXq1PeaFefFIrY/Vfkel+QZXywIr
	bMNn9v+zgIjBZM8KpNr9HF2g6bizWsLlC5IsqLmu6PKIw0+UjhMKbH0HttfJPJd4lDsUqHjPZmh
	S2c5/phXSPHScE4VFKs5Iqr1NkKRa+7HnUO3vHKYEvpQ2CkdQt6GrV8xSIKAvDJs0lbX61r6u6o
	fiNVsWU+4WZUucpZR/mYACOxh6b9xeBpBqtnWWovnKojXUSI78qaJUOEbb5sxmbYuV9cJi28rKB
	eiiwMRsxK928RdfNau
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
