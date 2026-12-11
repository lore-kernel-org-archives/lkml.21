Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030934;
	b=l6l9LWixUSm5lTDaZhs5U+TJjyR5gOYIxpB9mxtzPQJ5jES6ZanOMVaC8AyBXltXirMS
	 a1BafwMVRi8XaVqj3GJyYUqatSsTvV8kzWr1L9AtcpRhkOLy1vGWF0AnrmvZypT5TkiM6
	 FFN7Okx6AuUFetJNLwS+XqSTIvqAKwvN/dqugNSTEXbn+KXU/c4js6ZyJfkssI7qnTdof
	 7xjiG2IiH75oOycc3c9Vmde68yD6MVaF0mYoIeGaE8NM4rpD724fZi1DAd5OIz8kxBZYu
	 fNJxAnUHcicRqBWGfJH/AX5e3HLtZFHyn4ZXS044Yf0dxihkHam2cnzrjixbQLq+/JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
	b=viSASiypL1Bjz3jbCTf/z3U8zWz2Gy66IQYuVPuynEH5cJnAVUhvg+W3qP2wKLN18x05
	 tc6RyasLRZORUm88ToPjL8VqczwX8w/zO9PKLW7HiSek5YRhB5A3uwLuUA1XuzSD83Ohs
	 SHaYz8OTvmVACosqHOUuOfr6COKKzyU1Wv0szaPinDyqmlOkm2WWpKlyQcF6KYKCa3YRK
	 8GUTqEmL4Zt4OiyrbmlMoegkcqQEoWCNvfyUzq8imISTcobmg4Uz07Vrn3XyZvTaP93Ky
	 aA6WF1eYBkCN6nG9ZdsIXWvxm70eMCQyhRA/WhPzPQOFDPVQrZTqNexs/tgvDLfkH3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/pD3KYm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F3606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/pD3KYm
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso11921625ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030933; cv=none;
        d=google.com; s=arc-20260327;
        b=P+PO9951rzS0VTZuesTH0pmTJLrFqOD518ss7zObeayxrOR23ftISeu8aMaGJXkqdF
         e4BkXVJi2dRrJrxRYRq7loNS1mOu1kK+wd45K85Mv8HLrD9E25+XqX80MJxkANnkkaGR
         MHdVLiSlu28RXhYIR53yqfvE7gvzd555VtvHH/un2xLMq/dO84IBcMImwWWO5XEvDWX5
         pvwJQXq0SozdoR2nFIfsUq08VLqga+Z0vC0bZoUO/kn+/sM2x/EzcUCRnZAx40FqNXsz
         VUFGNh1Xb18vBkZkBixyaB5Fe6UcbyahdTAh/Vd1HV1eAXdwzANfrFSGK7gPtlIQpTpw
         nmfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        fh=G1/9b7clfQ/5w4fnSXOyeOZLIZ9Hwpw/oaIEm0U/X3E=;
        b=Qw1x/9XxPesHdvGQ0GJPQkASgpWUL7cSOKZxHDqPRZ5XcARZZFOftko5mSLD1JwO0m
         upyldudqGMkakeHmV+EWBVc5OrVfbhFr2j/bfVf2eH/mFgIP8Il+HlgwTMriOn6V3VRh
         0/HKu7+qRPsRgIvy9o9WpGYeRjqV5SjXKBhKXSoFK/cD0RC9Lr4pdpRVasTLEzr8bUQ9
         MSM3uPlrTbxYJ45FCswQ7vueDrfGXShKHNozzObHShH+MRUVk6pl7s+BrYvRt+TJvb3z
         DddDus64Jei2sgQsWB0XN88Rq0pKxauNjZFiXjg6J3U3ltyoryj8cK3E1xIpkENHclq2
         rsMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030933; x=1797635733; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=V/pD3KYmh/CJg/R2BEFTOEwWvKCL1BXe432xd+Kvryfws94/NRH35duqoAgw2uBHOy
         vrfww7UUPo4b9e8jKkb8Q59Zr2PUn/zx8wf/d+quMbZNSpZ4Fn7Mhvm53cMqqqRB1xr4
         FUbqwRZjcN7qLAiLih3KCLt+r6gOabsbFRwsYo6jkiprT+gnYuyEARgenuhJJMC5IexQ
         d3D2ZeeJgzmlzvfYdFfbX5caZTJI6ZI4kSVFpYIk82HGJ5g/TvAg/RqD9SaCmA4B+1wI
         clqvoQxPRdmgsIvzQkucq+9iFRHZd94kKws0Obw5Nrlu4PaYiLbWMq+X0lsVcEaOS+Gg
         Ew3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030933; x=1797635733;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=labxJfMupURhhpEfyzLCsyNhQGa4Bj1EKaj835OZ5J8=;
        b=CzMVGJkZCNQ1wQKzjrKBDrrOOk4btoa4AIVqhKYxFaqh+zIrDJHt+00YGDY8oSgfPQ
         JJTAOXu+A2tHSbsL296bCvVqCLK+Ibl2rKNtUJ6TumeOEPZqUA8YQPspp1jVY+GBJwUU
         YhBqBdK1PHOpfDP8UXLEiojVBAngaaP/c9MlsWC/uWlzYAuu+RvX1eR1zlkbl8aZqLkO
         KupRdgJAyiIdKoGi0JJgftURPJmgjR8hX07O5egQHcmnNfwMQGyvotK66iCH+UHl2ahX
         TaPVLSBY7FYSosIXzC/JlskW3l+WbCyZMxt5QHKvkeSSTrSflMIQCglCOMUqEh4OOAyg
         ZsVA==
X-Forwarded-Encrypted: i=1; AL+hErHyCiAvpwdQyfN/0qEs7B0x5cakBeXViDQPj37+hK0yi6GQb1JvLlvVvvm2I2oASwJ2FHOHm4WTCaY3NYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBa4Y4ruALPgAwhc8HEDwJv0wOGlD1N7tIZQkHMB9B90GLQ5UR
	my0MIWvMMFD0Fn07erSkwXwjxHucuCFapYfgog+NmfRuJe5a3nW0XkwqDAurSoai68jH9aLTSM8
	RJyQv+o02ggQL4rz/LDxgKLzPROqJjyw=
X-Gm-Gg: AZFdTZdJN7a4LK5viNYFjMrorjH3kyJSCmRwUV34o7kjnJDSiefOwzcd+1efA9QvJWs
	ba3inmViryGkRNyqu0w4ELWCHZ30LYye/qGcg1sSbnHuL05eXlgaKnqr/UmacA0/rLT3rve4iLm
	w8ZKNI0QZx2YJguONTULHdbPHnFnLAUbkHRVsF+jsZCJTZNU6OhNIjIDTR2wg5uU6Tu0BQ69xl8
	baDzw75y05XA/hFjD6/bc9oGzBwX4xux/58l1Y3aJhekmbw+/oXebLriCo5IK50H5XBobNNBXRT
	f7w3osgN+u0ISIFdr44sVTxjtdQhEAcXWDZVYeFeRSrybUKGEH/UkUp8IPKJ6StTp80I0nIq5h7
	x+4jn8o+BGUmv3WfcX5zeXqVngN7p76zUvEnhSIfDO0Vz4zVV4ItSYcuiA1hcECaYGVYRE+DxYs
	jZtgi6HxiB2RQu4A7wR2G6BI1ol2FxOWU98WatS0dtynD3FIvFVU2Sa3Uzt9UW9HN4ZhKw17ehr
	DW+SdyDYENrC1Fbw+mgk62RB54KmzaPdDF9VUQxzdXXOtFV83j+DkwQmeRQeCPXOMm77JCe8w1B
	bDYKv8Rzqp16MacE6N7G92GlBudSWVtq7ddERENq
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id
 d9443c01a7336-2f49f55aa3amr1046255ad.45.1797030932978; Fri, 11 Dec 2026
 15:15:32 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 23:15:31 +0000
In-Reply-To: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jesse Casco <jesse.casco@gmail.com>
Date: Fri, 11 Dec 2026 23:15:31 +0000
X-Gm-Features: Aa3M54rM_6qSaJ2e-tTnTsxdrHY6nZWefxKdich89XKvG7qHL_bsfR3YPvtPb34
Message-ID: <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Jesse Casco <jesse.casco@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Abel Vesa <abelvesa@kernel.org>, Herman van Hazendonk <github.com@herrie.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-arm-msm@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 05:05:02PM +0100, Konrad Dybcio wrote:
> Do you think we could introduce a devm_pm_genpd_init() instead?

Yes, though provider and subdomain removal still have to run ahead of
pm_genpd_remove(), and a new pmdomain helper wouldn't be suitable for
stable. Happy to send that as a follow-up if you want this fix in
first, or I can spin a v2 with devm_pm_genpd_init() instead.
