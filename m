Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834489;
	b=3TlsAvD1eC+4gQh9HcsYQVf3kRUiiDV5ve/QkOdUM3OE9qMypbLEOeaBeqNV5sJde3R5
	 j16vJvEy26cHsNIxqRj285tB0fkY3Sf8JJrTHJ9H9BtFdminIZ2TY0YT9X8rNSq5budKv
	 iotv11SJXuFilu6xXG7HckYqnAo1QB8DG/28NmYGDs62E7r5I3emygdz98pJwERr8fhDn
	 3ytEe33zRd1UtTnZNHadg1y12fLzSHrtj96McQnhmToAf+TIeYDv7fP+PJmeuTDKZ/Mr1
	 2mNndGGsVhtdD685ASI/3EEWFaDLPdE9whyE7eLVmkMngCfebAn133NMwzDxS0YPjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834489;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXWixBRXbDaFujgjf0szSWjaJXicb+PmlhI0J/z0Cpw=;
	b=Y/MLVvWn2Legg3wiApAr7RhqJAmtw77hcrH0ZmNWb1GWXEQxdsZgiwjmj0KcWtuGaua0
	 /M2loGW95JmAXi00PNPJsRiXgeoU2zwrD3rWdCZb5KRx666CO7Ew/2dNjQkB5RO0PPoK+
	 qzKsD6T3W7DZbRoFm7DPaNga9YmMNvUM0iqf+hEt7VmAHNJwrag6njs3kHcXxSLoa1DtO
	 6ahZQh4Gw3/euWaVjy3UCAqPo+C8k5JPLkNnUReC/K9yvfQ15mx4YU0m9mIl+pocGrL6Q
	 y5HBczIdOMAlmhGdonUX6dDHFrUPJjtR+V2OrNq64wOF88oRXZ1s8yM6JhAHScPpp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9xpWsSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE8D60A3832
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9xpWsSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D271F00AD9
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834489;
	bh=qXWixBRXbDaFujgjf0szSWjaJXicb+PmlhI0J/z0Cpw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c9xpWsSnp9acF98Wr1QvSmo6RoGYZZfQr9exYQK6/B5SsB+fJH7HIwhkZz0UQLGdd
	 OSswjcSOHmumqa9HRPbTk9CmUakeQ6g+e1Jv9RrLJWOSwFAiP8Wh2rzoxmma46Wzya
	 SY5E6BbQhk2Sq1YQpdbTVcQWfCSNzVk/0xojRJVQiRQkYfk1ZGEySpPX2Tdqxe+EdH
	 hMi02fn+2Pg8pe82DLJwzm9wO1hbzYUyxDoi0M13zWhF+1TdhEbeEt/ZS/TH4JVKH6
	 Nh8aUopqgCG9dF5LKbQlDrTCudZLrqnyFe45sPh34OPYtzHnPK1Z3YVS1zLWgx1IRT
	 YQ//7UY4jvlXQ==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1458686a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:41:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwik0/8wK3BRjucyvq3aAxEyTR5ksodibwVXjnMpvpGCsftWYOzySZW1omU9bprUeTsNLdcmv+qmEWh8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFnpLR2K3yI6I8q5WZbPft06W7VggjBAIKxB5LGtrqbQa+25Wm
	sdgqX4p41VMvzRESftQtK6Ve95HCDqjV8ut24d34fzxqr6B62xLYZB2PQWneBoW/TLjvkVgE5C4
	/DIHXGBQQip5C9CuDnwylOsgHpa1vEw==
X-Received: by 2002:a05:6402:c4c6:20b0:6bc:9242:fa69 with SMTP id
 4fb4d7f45d1cf-6be65f95e74mr1490904a12.31.1796834487838; Wed, 09 Dec 2026
 08:41:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com> <20261209163901.GA3115511-robh@kernel.org>
In-Reply-To: <20261209163901.GA3115511-robh@kernel.org>
From: Rob Herring <robh@kernel.org>
Date: Wed, 9 Dec 2026 10:41:15 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
X-Gm-Features: Aa3M54qD95medveaPUjGFwO6PFiVB8iUvZzV_xQk8PQSuxMX7ObfhBMtjs6nr4Q
Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:39=E2=80=AFAM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 09, 2026 at 03:28:34AM -0800, Qiang Yu wrote:
> > From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> >
> > QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
> > vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide=
 a
> > stable reference clock. Without these supplies, the PCIe PHYs cannot wo=
rk
> > properly. Mark them as required for the affected compatibles even thoug=
h
> > it breaks ABI.
> >
> > vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
> > compatibles. refgen-supply is required for QCS8300 only, as a workaroun=
d
> > for a hardware issue where QREF actually depends on refgen3 rather than
> > refgen2 as documented, so the PHY driver votes for refgen3 directly via
> > this supply.
> >
> > Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
> > ---
> > This patch depends on
> > [PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs830=
0 16 GT/s PHY
> > https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qu=
alcomm.com/
>
> Also, please ensure this patch is either merged with the .dts changes or
> after the .dts changes are in next. Otherwise, transcient warnings.

Actually, merging together is the only thing that works because it's
new properties added too.

Rob
