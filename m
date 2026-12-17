Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531549;
	b=Mm5LnaAq1FENGG6BOS2nEakXUudgsjrrRxPW2YvzcMBdDapdoa+19H0wP7gvJoJwrKgX
	 RwslDgYUPde0vXcdA++AgJgs/+vXQ1eag9wri/UmOZt3gicZ0dzcPncHnt62Rb2w2dNbw
	 Rcr/jAPdQOfFQ+2zYy99EGG4r41qxsj+PE70/ZT+TJiHn5IGBznfBToNq2PvgladV8yEi
	 m8rxjC/Df3p+bhZzbk+pji1mgsGgro6JHgotQLA4MpBFnvyz318Kp/aQhQFYh+58m+eeJ
	 k7BLUnWUUKrp7phQoKPsh5JUu15OOk+O3BRnFDVK+Kw0/DmmxlMFN+2lS3xcoxwnE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
	b=xMZ+sypt1VrWmcVyJV6XKiIxRYlykuOwy1hbBfAGz726bGATNl2zPY12A5i3NA2rhiY+
	 zqMp1JBQFJViM61kx9HACtN2DbCPXXpFdU4HLz5r70NqOmV4tGZEM7L4Tv0j+7zgd7otW
	 2rDsstpqWtilhi/VrOfzDfn1W1Oz5B67HLnV6xJgKLXK5KPVhbbc90fTORsfbw974TAmv
	 Sok+GncUzeUSQT0mIWC+OCn33F7l7F/z32NGglt0O62hC39SAv5Q1OJ3nru34x0BTCtTn
	 nroGWXBev8GAc8NXWIHY5EAgZj7hl8kxFfZzx5kVlQKeirMWRZGArsJsrfT4qn3+GEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=meO9VN5U;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41623606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41623606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=meO9VN5U
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso10344175e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531548; x=1798136348; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=meO9VN5UmgJRo14yFNXn8gYWQd5IKumNV9XgEHSN8gz/9X8J3deCqMw3r6NeiQeDV9
         YiwpP7yGqnY40vQCfyrGic+8RVhyJreo4/5Vsss6V3KgaqmUJBjFfQ4xaCsXxIp7ebg7
         i6Rmp5i0PpBG/dWBzdWpdmUCG4KYLDI/qJjv0kZDM4erxuC64qkvjRpAGyDCuN6PaeGN
         /ZyjXA4ElMzD6Lx+CyE19HutbEB0YWZMP7dbIxcsCp8nJZRvXpRjwA8idCzKjr3uHZtk
         nUqciLLp9lzJWC59n+Vmn4byPK/Qg+v/rmK4iCx78kqlrr1awi4083u8vmMxCBtNotF/
         Laxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531548; x=1798136348;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=0L90pp9Vyc3Vx6mJat1znIUqxScqJhhj+oLKQQweXSsCCvyvZZERI4G1ATH5vhiMR0
         2yKiis8UbYqmRR7rnvyoh6ZrUk2dMHxKUDZ4stgqVEWh6F/gljR/CQ6Sr4cWjFAiNzRz
         3/Crzps1ZSKBATCXlDpIGjEVtfH4STXEG4CDW6WHRxqfF4H5reS1e8/iXJ7i01fdxUwO
         J3o6CrsQhZgbvToMFBmRZg2/eXGSY6I0IeuecdLbuCBVTs1mUJFTWVhfsLC1DOLf7X9f
         +JfBQXtsJaQrLnWwb0e3cxVIkTw6E6SFdaqsqsjLS+Jvo0gJ+/vqDrrrVTnLK+N3dpiT
         iEJw==
X-Forwarded-Encrypted: i=1; AL+hErE+sV3D4eA2fn+hoGheiQHMNUyfbiaoAqRov9h0OGiFgOx+lXctqBDyqd9yPKYawBvsTfpN5wMGMUfjLZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgJBBGDsC2W1ic9fJjsDWDNlVVdlgJF7Kq2lEzzllOaomspsP3
	4UXdE9GD9VPF1vv2g2tedIuKklzwZRAJICK76zORAmRzgLZU7bNwjUqH6W1pmP2Kx98=
X-Gm-Gg: AZFdTZd487v4KxOx/Q57fFhh6/SqcrYa4yy37sGPKrK5nz8aLHSfdWVIodiph6jKX1b
	/E6caW+KJ0kZXldEznH6riDyYqxH3GUqXFQaGCVcwlj8dRzp135q87UKlnRqhPR/QX1iGeeLodR
	KkBf0lnwwAgNAE1+cBtq9SPNKtuKRzjs1qovM7NrMkpDeEpGnzmPFulihiC+vknXTbla26EOlfs
	+HZ/j9Lqwnf/Hy97To9sS1t0Vggb2O1JbaC+u/tqnQEwwVYW47G0sMVNdlif448LRvmYP/RcrKu
	EXMQmHX5X9bK82tJjpKE4fHJFlOIKpiYld6lW2FAPlAQ9v8AjBV2wfhm9bLDbDaRMjNtO73nIy0
	WNyz49FoQF+uueJuvnvq3dZtlwz0aaqSDpeYaQ0yrrDbfmbbLeV1XDBOcTyHW+oLPlQ941MYqXJ
	52dOfFRvRCsZ3LhqR51B+ltO5xlV/vDBN5kknLqNknFqpL71gsx9kAd2PWIpPyHnOSt+17GY5qL
	C+1cISv1mIEDXT5eE9D1CejuyRkmdfK1AgeOw5b3es5r2IPJRhoFwCWiwv5sp/3hwdArFfeOUE1
	g/6Epn9t99dLBkjdatLxfyp1VRoYx7y7VI9U1yWyQTr2cTLnlXMlzcI7mbMewHKv9EVNHIxW2lg
	M
X-Received: by 2002:a05:600c:19c6:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd9e10c927mr44490875e9.10.1797531547644;
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8881945f8f.34.2026.12.17.10.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Message-ID: <f86acd36859ffc7d5c7d1fa4464eaf8b08713986.camel@linaro.org>
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Thu, 17 Dec 2026 18:19:46 +0000
In-Reply-To: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
	 <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:16 +0200, Tudor Ambarus wrote:
> > +    bool enabled;
>
> nit: unrelated change

Since this patch adds 'temp' and updates the comment to
"Protected by the thermal zone lock", leaving 'enabled' below it
would make it look as if it was also protected by the thermal zone
lock rather than 'sensor->lock' (which is what actually protects it,
e.g. during suspend/resume in acpm_tmu_control()). That's why I moved
it up here.

> > +    if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> > +        return -EINVAL;
>
> nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
> runs after a successful .get_temp() in the same tz->lock section. Fine
> to keep as a guard.

True. I'll keep it in case another caller or ordering ever invokes
.get_trend() before a successful .get_temp().

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thank you,
Andre'

