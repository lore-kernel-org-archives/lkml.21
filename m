Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.141.101.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132523;
	b=pf/anZ9f+NoGSAGqzoeJpsN5fQzYzsE8xUYZhfV5QWPkUCEiG3QqWx3e/mKBzBZUAW0u
	 aFX4ZfNIRuJhUWItRErLWSdSAT37WA6Vk0cxdUwGnRANSbSFEkbb/IOEWPBwMPIbP+b68
	 9kLA1x1gT6WjbObiZvP9wPVXtu5kgKSaFjZ5ishKIDkuB3n97lQpBpZs/32Zr/8jyT7vj
	 X8RV1s0MCs8w/2gTMaPOdvHwuawKZPK+sftSkcv68eSx8zl9kiOdPblpe/ZuQp6HBYbcB
	 6xLYr7wI7Hw4bo1PfcgDikPF6nJPqky+aiZxvNRknQODz4iXFJiZmDAY1wlCZv7HZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132523;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=OuX2GbDKgSTU5EKCtZIAgiZFwCgvmQnE9Nc9WEy3gEk=;
	b=r3FCigSv5k06JwhKeYCmOlTiraQX04qu52AwqNZ2M7m6avA+7uJTegnxgC0EE8lzea2M
	 kDGy47QUXlYOuE7G6RDLh4RToqG775d0UYbqVuvQtm0No5ClasGHR0Fh34/m7w2NJ9uEf
	 +t0f3GT4tYx3Dr6L2FbVY6+uEB1SBOA38dl4yUQ7EnxW1LCKwcWqrXZvHx9XRDzCKjfgf
	 AEZnhlGn+ARK3OnqY5jt5dqNVtRhDwHOnbSVlziQUDNri0tlCFVtm4ReUx6pZf/AliuOO
	 Ott71PbCd+bk8GZuCU3nyDSOAz4T/KD+1I8Lhdj2kjzDuc0b8A99+uey63twhbxLu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trvn.ru;
	spf=pass smtp.mailfrom=trvn.ru;
	dkim=pass header.d=trvn.ru header.i=@trvn.ru header.a=rsa-sha256 header.s=mail header.b=C8bYKle5;
	arc=none smtp.remote-ip=45.141.101.25
Received: from box.trvn.ru (box.trvn.ru [45.141.101.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AF3606A329;
	Tue,  1 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trvn.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trvn.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trvn.ru header.i=@trvn.ru header.a=rsa-sha256 header.s=mail header.b=C8bYKle5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=trvn.ru; s=mail;
	t=1796132514; bh=ricu3ezbiIPallcEIdbz9jG/X9FR8AD6vu2+Yb02FmY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=C8bYKle5arR5z6iMU4GAOSjifIOffLDkoxt/NK7cvhSkdxteTNmxmy1Lc6cJftVEp
	 IZvgGdG1UJb9kwaqZDcuBkP3LyVbxbRhi4rbVD2LCxPiZjqmZ470qQZOuke8EuvLVB
	 X8Jok9Q7ZXASgVD8Q9bkyAFlC8pEWgULf6zfloUx+MBwsQXlrZKhwVIk5l/2wZxcIO
	 CiXAFa/sgIGJ2lIqyC5SWt7hx6DvkhaiuKGIVd13Cri5LS/fJgYj1v4TyVyu2ANFe9
	 DAsEXiYUQdOQrLtmPELx1Q6NABOph6bJHjpxsCUoLvBLTuXVW5H3njgUpfCx4lwnB8
	 EzLS/hJBv/YWw==
Received: from authenticated-user (box.trvn.ru [45.141.101.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by box.trvn.ru (Postfix) with ESMTPSA id A1C3852130;
	Tue,  1 Dec 2026 18:41:54 +0500 (+05)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 18:41:54 +0500
From: Nikita Travkin <nikita@trvn.ru>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio
 <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephan Gerhold
 <stephan.gerhold@linaro.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
In-Reply-To: <20261129001334.988276-4-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
 <20261129001334.988276-4-vlwwwwww@gmail.com>
Message-ID: <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
X-Sender: nikita@trvn.ru
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vladimir Bely писал(а) 29.11.2026 05:13:
> Add devicetree for the Samsung Galaxy A3 (2015) SM-A300F (a3lte). It is
> hardware-identical to the SM-A300FU (msm8916-samsung-a3u-eur.dts) except
> that its modem firmware uses a smaller reserved memory region
> (0x5100000 vs 0x5400000, freeing 3 MiB of RAM on a 1 GiB device).
> 
> Include msm8916-samsung-a3u-eur.dts and override model, compatible, and
> &mpss_mem. Tested on SM-A300F (display, Wi-Fi, audio, modem).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                 |  1 +
>  .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
>  2 files changed, 16 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 193108793..c48c4463c 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -118,6 +118,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-harpia.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-osprey.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-surnia.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-mtp.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3lte.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3u-eur.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a5u-eur.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-coreprimeltevzw.dtb
> diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
> new file mode 100644
> index 000000000..7d402948d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
> @@ -0,0 +1,15 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/dts-v1/;
> +
> +#include "msm8916-samsung-a3u-eur.dts"
> +
> +/ {
> +	model = "Samsung Galaxy A3 (SM-A300F)";
> +	compatible = "samsung,a3lte", "samsung,a3u-eur", "qcom,msm8916";
> +};
> +
> +/* The SM-A300F modem firmware uses a smaller region than SM-A300FU */

I'm a bit confused by this... Per my understanding the firmware size
in part depends on a specific android version the blob was taken from,
and some distros (i.e. Nura) deliberately load the firmware from the
modem partition (thus depending on whichever android was there). So
it may happen that a device has a version of modem firmwrae that in
fact needs those extra 3MiB...

A lot of work was done in downstream/distros to avoid having those
problems that stem from vendors like Samsung having firmware 
differences (like different pk hash) in device variants that are
otherwise fully compatible hardware wise. Thus, while a3/a5 was
upstreamed before that work (and thus had a specific name from the
abundance of caution), it was treated as "all a3 hardware" downstream
for a long while. I'm not sure 3MiB are worth going down the madness
of supporting tens (hundreds?) of regional variants for those
devices as separate models when there's no actual hw difference.

Is adding a new dtb actually warranted here?

Nikita

> +&mpss_mem {
> +	reg = <0x0 0x86800000 0x0 0x5100000>;
> +};
