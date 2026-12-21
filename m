Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848620;
	b=Pgxd/bKepkllBhXYmYo84sfDfb0BivGolv3A5gyXydEXh6xERy1Yw2ynNhbISADhe72M
	 oA2SPMSZq/NBXU9wHQaJLIRSbeA+5b067cpD4qsgVSZib1M6MhEM4O/Tz/pm57aX3L542
	 QI5baMM3M9L42DDRSpwWLYI6j2KMQWmpoHQwWyw7vH6nZEn1xsRwrt577b9Eeg4gDvfS5
	 M3HcKhy/A2TjggkfGEiLYdNEd8wUrn2koH/u5nqiXR6WF9lCMdUsrOabaptZ7iuLi181x
	 sN5jFtSaYfomldIqIdXT49sCvqJ7Knm4MvmNpwAFd74SHuYg1M8FuTWjfJVA82Syq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WgSButq1OLcUb9nzQe7DG2Y7MRAWBRX5nBEuYLUPtL0=;
	b=b303gGhMfPrNEn/tbLL/MmV+KHR41o9Mg5sho4z1EO5EDXeXPDcdA+KqVA6n2aNDR3HE
	 7nXDjllWxQ7M5A3HCc0+bK1EruEwNWBmzl7ZFThtWN+sZs/bNYNcx8vrs8v/W+fIj3cHa
	 SDwFc/0djrLoDgbxYc6fi/V5AM1WeFkNT4hu9O+vA8838qNL6WuWn0FtQfpQ55ApR7p65
	 GqERP38GLk4/d7OQJvP9QMUq5/jKRT8Htw58sGAEQm0PGIAbT2UCtZUHuwpyiV0qZBnyw
	 fd6/1G9mEFYpos1w5SehPZJcQwJCfWr1HUvU/tEo9tTtKiLZ7mlWpzjFOP15cx+9aOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gezOKe3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3547F606A31A;
	Mon, 21 Dec 2026 10:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gezOKe3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408361F000D9;
	Mon, 21 Dec 2026 10:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848619;
	bh=WgSButq1OLcUb9nzQe7DG2Y7MRAWBRX5nBEuYLUPtL0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gezOKe3n3deAAB7RLtVDLFkRQF2pEKbPGXQ00FKzfwOMHpojaLHWFLwjvUxwBUVZG
	 +iR3Jd1s99o2sX6EV6xePrj4gqgbD5wwqCK38VhLQFBlxuwyu8bdpcK8F0aAhtSI54
	 6NcB1Ju4LwEFSXhmu1QHeGxz+bEPRkOOe88q0KaMktUNU2mZPXDc6XYeToDqRDSBXM
	 zm+PqzIaVqLVvOZstPdWp3BYoCt+epnS6QeExvP9PM7F+EL/7lj+tW89SCvaUh4h3Z
	 eSu409wp44JMabQpbuKrI1NX0c/e5MgF/IweyDGaHGOE1/jGvvynoWrfCtuxpl00aq
	 FxiNGXvgE/9Vw==
Date: Mon, 21 Dec 2026 11:23:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and
 OLED)
Message-ID: <20261221-petite-icy-ibis-dd0e9e@quoll>
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
 <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>

On Mon, Dec 07, 2026 at 08:33:01PM -0500, Haipeng Lin wrote:
> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> new file mode 100644
> index 000000000000..dd34e7abf320
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> @@ -0,0 +1,13 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1e80100-microsoft-denali-oled.dts"
> +#include "x1-microsoft-denali-5g.dtsi"

I don't think this is manageable - final DTS is consisting of completely
three independent paths: SoC DTSI, Denali DTSI and now this Denali 5G
DTSI. This should be still maximum two, especially that "Denali 5G" is
not a separate component, which would justify mapping hardware to DTSI.

Best regards,
Krzysztof

