Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477589;
	b=Cja7b18PnhtXwH35ohlkuMQhme0kyxZQvlaItbtGAEJilp8u4NoMpU7jF6ACK4uFeNsB
	 sYgmv+QZhWNw3+f4IY6RvnURHxTfa1Y+pKP780WaK6udFrnA/mcwqnVz6Ry4yrMpXlUlz
	 Dqd1Vrq0RYIMdP3Q24PoT+U9VkMUW2UZ2zs2OogUcbqGbCe/hq8ALXX0TxnqeBRiYfk4K
	 X+MrZn9nu1bwBxvl/JSPsPnHMmtKG9PlTQ66sfluYvv/D0ynat/EphA2xoTyjEUOG3jcB
	 8HYqUaGMKKvJ/nwNp6SYAW769eGWCJhbDgCuboO5Uptwujb5hdgORpNAT1Ab2MRYyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
	b=IpkpbIlB3pEXHh+hsocCjLNUtr8eRle40b/SlCiu3h/fNPdiNJcBDWyz3Z7tr9FvwsgB
	 sk428lWcmpsjY3QDwWOomaldi/spHzhZrGfj8RGy4IohZQoi5d3trPXu8Q22Te+DgBbj6
	 fqqTuk/ZE4i1/5h3lYBx3CsvUBb8v+0rZA3eUZj6c4RGf8mnbEp59R15E7VSWVXFNkdjr
	 FZB88oLBG1NnI/brBBZkkb4wNBmdvhrgHha+oAc5DKU2r9/KA7HG6UWk/7Agkwma4wzSm
	 4bTjGk7Lt/xxLgCOHiWKoEGThaLM9urtZxNuayXcguYRz8agGDzUegBlzp071AbZDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C3A606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C3A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9247e3a4c23so38842126d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477588; x=1799082388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=k8eeYdlUclRXjFWoM4Hkkdly9nUmMDsbCpL/FZFk/S+RAZqGYl53mw03DwyrtA/uDW
         26qDlhdU81T4EjnE9K0fJsrf4gJQ1gk8cjuPqOgeAj1EmyPLjXYy+igO0GUTlXkm5Myx
         P8/5cYo1V/uPMoCIreFp+hmmszKHhesXD6QkYE2OBenaHfxvsaReEouKugitW0Jt7QmW
         /lEMcMI0S69xO0djeMMsBmQPwExpwfPEvuBgQwGfPn0zXsLNVkzXMJo/9pJOID4vuTe8
         DRHK+cXk17XN1jWYiGfVaqCl1hFk8AVcXGvJ+V+IzVcftRJR6bDm+CdYXHH5CebEHY7s
         HomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477588; x=1799082388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=R59lPsl/mqVT4c3D0tcXXDfcB2ITn9jVoh8XAk/b+GI17d4++KZmaiDZdbudk1Y5M4
         r4tsEG0RG/sBYsxQC+z4Y3h+Kh7mFIkQWG2Y+pjj2+ZsJ8zasOeIKfMGelk0KaaoNM2R
         w+fa/0WMAoavu0QNct7z+36bP4i+363pbReAxkAmPk+vEqL7E9vWxwe7HHpmgauHaIkq
         3BWc9wnH8xR23Ux8RoWVLtMii4X4ANxzh2e9w0OJzeMIRJM96WEBiS1EyADr5F6Z6ddF
         DS8zsT8WDeHNplnQcXYyIUgx3obH8cbOpJ9RSqF67e78poEEPPC4vKgC0isVbYZ3Fx1C
         HEuQ==
X-Forwarded-Encrypted: i=1; AL+hErHtEepAHCgGm64Ll7jjEVIvrhJHmx819y0znsb65mOjS7M34QYV0IKqon3ejYfgYzWB5VdXPLRMhuZ6Oig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKwyKDdjgdKMZmcob6DPN1vX+4BzTWswofBY8w8r0yVMpk5DUx
	vV1aYsi8jCywrVHUwMn1Yj4ge4rS1bhP3qM2YEMrCfFLzu2Go+h64LUZ
X-Gm-Gg: AZFdTZfEkeX99zgXHjAkMwzaFXgWxgTTW1Y1up1tyItiww3ezHOhpE8VBAND7xyzOa6
	TuwTFTUvVSvqM4B51nsQkNR3UXOfTOXrnsqQLTl4Wolfx2wI++NPZnCFQfT8K/FdY3LVZg8ynfU
	+ylNIiQPSvsEBbHeOsPEyB0iy+ms1UuBM7trAfntpuAsRoi5EdD4Y8cP8f5Q77Les2/eNLSZzub
	TNOAID5hsxr15WkGFQ7jzO54/m4jWAw1xkO6SKqFEypDFelzan35j6YfRxrYNoBzB5TvjEPN9TA
	xWjro7y7B4+2rgLFRxqyWlrG0kpUmEKKbzplvxipYt0ufNYzaImGmsBP7+KwcFhhdK+bxWduRM0
	JgVFRUyS1HzNqK0r+8VqBdSfcLyyMZgVrtPZPCovqEigDm0EV2O3z3cUUhJfBB11E0fVbMCGWdk
	Gi3Su2eccLhrvQXGLjsGnd6guDdOHw2Z0YRmfJOZ+Uys97Jk2iZDF2Ols8ChiU7cdmJRXuIAzEL
	knTtx2889lsMT0lRcI970TkHgQZTV/Bdq6y0789SWnO2R1HUHSW0yVmg3rArJVIN+LFRTRUJ5+6
	xCzWIINdAAxnS3cNfbIyqP8wSy7arWJoVHJNjHB4hLpSjuQ3cLz+KTztvd+L94wwpXbBajsUy0V
	PLhbHSpMA4ywEnN134nu8irtVRy2oAFn5TFhwKy7CG4kcA0yCMPDy3jUAeabEUAR3GLoIkC6Mmv
	4L4Mcjw+DN0OvG0NapGAVVmGXz0tLpLxRiVDXT6NwZvXZ6IuLjHZKh
X-Received: by 2002:a05:6214:4009:b0:926:4a4b:a6d4 with SMTP id 6a1803df08f44-9264a4ba839mr358538306d6.48.1798477588209;
        Mon, 28 Dec 2026 09:06:28 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm123760656d6.38.2026.12.28.09.06.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:06:27 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Date: Mon, 28 Dec 2026 12:05:55 -0500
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
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

I tested the series on the Galaxy S5 (SM-G900W8, MSM8974Pro), backported
to 7.3.10 together with my bounce buffer patch and your RPM message RAM
patch. The kernel also has other local changes for this phone.

Restarts that came back:

  all of the above, without my send fix:  45 of 45
  all of the above, with my send fix:     30 of 30

There were no RPM timeouts in the logs. Earlier kernels with neither your
patches nor my send fix froze in 3 of 43 restarts.

So your patches may well fix my boot problem too, but 45 restarts are not
enough to be sure, and I did not test which patch makes the difference.

The modem is not running on this phone yet, so this only covers the RPM
channel, not the GPS stalls or the large packets of patch 4.

Best regards,
Olivier
