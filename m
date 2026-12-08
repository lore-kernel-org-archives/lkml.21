Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739216;
	b=bxaoNUkakiLaXHNXqfg1z60fVlpkCB7QngvOX2byoOHRIbCvQjXD0V/7lSBgyiueSkMV
	 wnEZirB2E71vy7h0kt1twr9ky2OjG8lljb4Io3N9HUSiu5s6/pWheyLFPrZLle5f1kX7/
	 +m8Tv8tkgBKXS9vNOBLbhtoe57RvLRxf0g7X6D8PMHIiijPi70CYE+J+prVYeM9VVrW2I
	 q/cz1LUbjIyso0A8J43qAJQswUCDZPpl4ho0L76Zi4aGt91z3ncLNW7WIx5SwudElQOmS
	 FRs28DmOw07Uf8fVGuOay21AVGHXsJxvEmk12lZg+e7huYu5FlgppPFqRED2fLwT5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
	b=Veo+nMpLHborwYIudPT++fTkZhYyOBIudVZ6wFFHWXXbcQ901wmrmXFRT/2z6/FgJdGO
	 xwWkiVIY7G3SdVxTGgyHfd27zcqIPxaY3LjQnU8Ulvy0sLQcxgWi2mPlaC+etd0qQ/YED
	 RXE2Xnxu4bErVFI8XEYgH4IRtpmJR5RG6z2D217V/B2IMefQ5CPnZVTozrIDL207z4d2m
	 JrFZVdwoHDd8bfGiDXHuhdK4FS+V1DwsGIc6TfojJ1l8JSo5L7uWM2HybdELte46ahqK1
	 1L61gPh0Jf3qIeXb+Cgqx9JQ+3LRdsCCMsH9vWV01vr26u8f5VqL/OmiJUQC7IMqeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28FE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so2196187f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739214; x=1797344014; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=vqRE5URdc1x+RaJjkfhcmZHnx1VVRqmmq23HTU54zt1fwde4HnaEQOo8bDA96ZvFSh
         nR2rmLQrHirbNIvPqNuk7q4mZo0z+pV4nMG9Jp5efFQU9EAXiJQU7cKvrPxxU7oQD518
         abVCVZCJygUjC1RR/zmQDlyo4GyfrL2W0Qmss+TlfeRUaAsqYY9TojXrP/S423TXtKyD
         cFL/1bZCbcvHj4eVxKXdvVIkLwDDVPUq5v52VV52De+XqzhSyDkhKXn4CTfpcnNA8eRt
         L2xZHyTNHpWU3nVHaOqgIiH0pDug8vzQvqxZLEziJtd8Te/FiZFdhWHCD75OLn3uqAnv
         demQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739214; x=1797344014;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=FE95yxjfq5Vz1e/ekW3LhMgcAfzDVlVc97CmaGBW8MJcIHXbEA+KFy1roNCBhRipTE
         w5kNOVl6fCNKOcyHxHhpwFJRXwm4c8eIBY0OK00zmLdmi9JK+iX7rUwsRBc/sNwu6QtL
         dTt20zRpbVUpihZveYet3/0vDPMcw81xfE2JRWKAP+EONYhCEzJDEDNq2ZIPC0TXo5C+
         LM4HIjSCi93KvIxcGV11syALXrAW6LpOZBkp87R+PLVIquF1Z3EH6+pDvWf/X8QYlCPp
         bQyjygsN+hcRx7V4RErkTzdzgm2kSVq5FSMYEL0BGlqMcX4lCf8r7IVMtnnsTlcw7syZ
         B25Q==
X-Forwarded-Encrypted: i=1; AL+hErEzVA0uuewo4lZTB1e5Eft/9QEt7mYwl3dGwRD/FZ08HqcZfiN4FHRUFrriW81AkizkYQ5OQ/6zb08qfKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVNFvYCk04APnSxGFLI4KAE/zz+0mexsgHKTWflL/sdhaJ/6Hd
	5VTJaYrWDOfj5l5ataIohvbFk+feqoYgG7inFygriemFNsIcFrKZ0ah2Q2iPNgcgkhc=
X-Gm-Gg: AZFdTZf/wYEuF8X/hQgs1Z63zvnrEmvuHec3gVeSpPDCFJ075LQE94fZNmL0zDLpn7i
	8zH075NpL8kdcfFekN3gJ7BZqjkr1G/DnUQAd8F9X5PYGvs2p1wgcHSj9F8WhIhwKupipgb80SG
	TToWNS4NIken52QQ6X+t8dyUO436z2F48WyuEGUmuB+r14zw4pg9ZDv+Ew18hUE0jKQrHZMIPQB
	oSHZgAVrUY7eQgsY4wo82Dz5jb1Zw6kkrk6zMVr+KmAXWgX+zabBcoU7BWbksp0EzHoodeWXU6o
	9kB2/ic3sAQRg6qGOmE+uv7yAG0+l6LrBXrLxe0+CPI+obVkltZmQeo+WcudsZAw1rSQGf4tWOe
	9T/PWlO/Yx763DPy+BZqO4ewwVqL+xUifrzOpoSVpjwryjE4qsMnsZBSidt04V/QzVfDDm5WU0W
	O1nUn+viTRZ3oR132fH1FWpB2ClnrIETb3YjsyXxzTjuWen3leBnBJVTlLpmN+izN3sKb5nqQiE
	nmJJIDV/OS7iFKeLXRMRy7CPgnddKM5eziAdOt/ojoW6wC7Ged34ONr2lOZXBYslm5qkwKqAwYq
	wFrscUxkF2Z698C0i7n6CqsiQ83fp0ZrOn7Z1PW8L0G7CX5CpeRWNxMQQxb2qApSoNthbe4+FjW
	KKpX68P203O2YQcUPc/7X0+XYBqcvnmVon19gsVQir1frf4HQgsrdy2kYXgYtpbnMDEfAH+t3U4
	eIrb3R
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr27455250f8f.9.1796739213871;
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm29803174f8f.46.2026.12.08.06.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:13:32 +0000
Message-Id: <DNFEW78WAR8L.18QG6EZI441T@linaro.org>
Cc: "Peter Griffin" <peter.griffin@linaro.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Alim Akhtar" <alim.akhtar@samsung.com>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring" <robh@kernel.org>, "Sam
 Protsenko" <semen.protsenko@linaro.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen
 Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Initial Exynos850 ACPM support for exynos-acpm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
In-Reply-To: <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>

On Sat Oct 3, 2026 at 3:08 PM BST, Krzysztof Kozlowski wrote:
> On 29/09/2026 04:11, Alexey Klimov wrote:
>> This series adds support for the Exynos850 SoC to the Samsung ACPM
>> firmware IPC driver.
>>=20
>> The Exynos850 contains an APM co-processor that handles IPC messages for
>> clocks, power, thermal management, and PMIC control. While it uses the
>> same underlying ACPM communication machinery and protocols set as
>> the GS101, the exact implementation details vary between the two SoCs.
>>=20
>> Those protocol-specific differences will be managed individually by the
>> corresponding protocol drivers. However, a dedicated compatible string
>> is still required for the core IPC driver because the Exynos850 firmware
>> utilizes a different initialisation data base offset.
>>=20
>> First patch updates the google,gs101-acpm-ipc dt-bindings to include the
>> new "samsung,exynos850-acpm-ipc" compatible string and adds clocks
>> descriptions for clocks that can be controlled via ACPM or by Linux
>> directly.
>>=20
>> Second patch adds the corresponding match data, base offset, and clock
>> device name to the exynos-acpm firmware driver.
>>=20
>> There is a dependency for driver changes on clk-acpm exynos850 series
>> which seems to be accepted/merged:
>> https://lore.kernel.org/linux-samsung-soc/20260915-exynos850-acpm-clk-v2=
-0-ffad4a6b3fb1@linaro.org/
>
>
> I don't understand this dependency. Why does a firmware driver depend on
> clock one?

Sorry for the delay. You're right, it looks like there is no
dependency.
Originally, I thought that=20
acpm_clk_pdev =3D	platform_device_register_data(dev, match_data->acpm_clk_d=
ev_name
						PLATFORM_DEVID_NONE, NULL, 0);
and adding description of clocks in dt bindings constitutes a dependency.

> You do understand that mentioning fake dependencies only stalls the
> patchset? I would have applied it now, but because of this question, it
> will wait and due to conferences might miss this merge window.

Yep. Well, we have now more understanding what is going on with ACPM
clocks, which ideally need to be fixed to know what should be in dt
bindings.

Thanks,
Alexey
