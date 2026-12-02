Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219665;
	b=F6HTymbTUylghvMZHmdQd8mP++MLSwq6vG1rVeHFecOot5zvFKn54DKR9Czp3Ah9ulRs
	 1peHypkb9ND0fhZTROqn0ZhJldcv05FzMtPiT8impKkn32XZRJ0QjqOY1kvHbaewaVPPA
	 OJHs9K1GpH5zBFs26O97dP1AAv0TqFFAJHsTDl5suETQhT7AnnZ6BW9tRLUPtLCjAeDy1
	 a04kb7VeDoYLtoC7w9YD6XUcGM9El9HcBx52ZX2nzFhw4mvQ5f7sKVEs5pTiN/zmE+Wr9
	 pAttZSXQHF012066XVzsxvmpy7MrjqZ/2qTRBbZBedLpxVUaYO9JlNnp0JyTydnZnPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
	b=V1VfXYzBwY1PAlH6L2UtXvjo07HBx/kXNz3iUW5gPtQHznSfVXRI1EXNyTGN8+Hj2bN+
	 94I57jUvt4I3d3p8ypQ+tpEtj16OcpZwSogEcN/inQiaEdJfyUH8ejE6Df1FESz6sZ1K9
	 EITSqyAP/7WORSQYQNp6SsEaPRESGy2bG/4HQw3cPeFMHHq7SS6vRVqYUTYiVdyrS95Ky
	 rbMOFPZdPmzzIZAE6MafM2KPQzd2ssttPCF780Mqx43xlEaHMD19nSXbGaQ+H1gXwPvIG
	 gvUzW0dib8iLtSvdHpaDconHc4/mpmf1fWOg7mciSqVMFkCenjHJeF7XnJWpbl5tJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="QOh/CYFB";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDEB606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDEB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=QOh/CYFB
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c523e545e45so79667766b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796219662; x=1796824462; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=QOh/CYFBuRasUflpVnmCi2qLJOF22DMHaiBshy4tLlTVaPN+BujfTDQgA92mQ+SyqY
         Lkxmf5Vh0RsFvqscjMRseg1XPqg6fjwjWq/Hubwdtd8kyiEcgQwXCvOKN+uynOK3xm5K
         hroSR58IJKf1TZxH38kcLZ9RJQYG5KdkknqNAtvzifPS9dycKVtsH5HxLO7WZFKDceKO
         8oJxpS8V+o1cjpb7nex0sP1yhLtJhca+z7DpEtj6L9AylYyEKTvPeBg8YNgBAourotpH
         KQFMfHrUsn3nIypa879Slbv85E6uZn6zuYw1bpuCSQPQiN9c9iYFWJpo0ZNBcpRY+yAf
         1Ruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219662; x=1796824462;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=sv1IDc1dZocU+cLaKVjN3oGe74EmbGnIKjjXOiuHs1NCSIeI3LvU595x6j9dnLa7tD
         5ZLIK2dJU+KD7XsTkmKHyofKvfNp2s4c4fB8bYYO2N/ItJ8jglg5PNmNI9tKDb7wqw+R
         18S3kbcNRxWQ6sK1cse8Z0FkbVSPqlU1ydWlTZ33hCq9z+/VWCK4soCx71qSFbHjx4jg
         Nf4pttNwqrc1wc+h3PcAznalOvo76tChEJw3cDqPs57y5bLikxmwdH9MWTPjx9v00wuB
         MwXAA+8aXqrbLxpFFqaCcIoNoQ100ai6Wepr76HLwuUcm3dZrHiFLtKdMpURSyoHFXch
         59qg==
X-Forwarded-Encrypted: i=1; AL+hErFw2EN6AuEphCOLPXRzc6pS/52TupwI7TpgMNVEkO9l5LTHQg+X9q5qTSWCj2Mg1E0ETU/BmF2eUCEgB+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bK7wwc1pIjiAtqlS6uqv5tOc146l8JqUc2SlUexhf+S4/3ldK
	3OTWNFo51cPN9Ff/F1HP8hqiFV6wylyrIBF+r5dzudDSXh53uf2mdGkSgcie9dfGbf8=
X-Gm-Gg: AZFdTZdRLp6sNBsU6BiDVYGNSwZmPzHhr+g7JT5qBHTREktWIzGgOojIrjJvzBG4tZi
	Ib/tC2fpp1Ecj/9RBkCmbZpA0NfTNdH01k9Zjn6m6YfcLq66ejOO0RSSl2wR/9Ys37Z3otnB2QJ
	nohXPjRtsYfQxejtaEVK+LL9TXjRRLQPWaf+wA+vymournUWOJEj37xr72kx1YwXkJIaSIm4eyE
	S8a00zPDwi7sxn5fPT/HSmMIrVtdw3RRxOE1YK369AHkSr/A7zfzAoUF2nSwhSCXc4zW5DTt6AS
	Akuod4wpsMbXnPS7Y29ZoMhkLbJZX4ZGtgugSbmuXTtv9iX8E9jvB1eFQftLcvvkpkcOYK+rjCi
	Xy6o/JIbfaYrZXOrh+O2bK44yImejCDAI9+yBLBVE5srKU5BDncEK6lgE5uN28Zkeee8wECFnhY
	YjCOBnKgQfQcaj6mGPVCGpHTMSRUVKDWJzXd6Qv8AoFg6Yr9OGlGIooKaZVapmbJudT+YyE0C8r
	vWWFbnnTnMtG5QYnmkRaE+lzmY+VmIz0KpS/B4k837jH55lsXzibG5SdCxsiXsuNliMLXOjVOwE
	s5vpnY3MTvLrPqNIWmE4K0RWKenHdSPpkA==
X-Received: by 2002:a17:906:b18b:b0:c42:4750:8d33 with SMTP id a640c23a62f3a-c513a9abf0dmr2547243466b.28.1796219661873;
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
Received: from localhost ([185.104.138.186])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b190esm160686987b3.18.2026.12.02.05.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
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
Date: Wed, 02 Dec 2026 14:53:55 +0100
Message-Id: <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-remoteproc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the
 WCNSS remoteproc
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: <arapaille@atlr-engineering.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Mathieu Poirier" <mathieu.poirier@linaro.org>,
 "Val Packett" <val@packett.cool>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca@lucaweiss.eu>, "Alexandre
 Messier" <alex@me.ssier.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>

Hi Alexandre,

On Wed Dec 2, 2026 at 2:49 PM CET, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
>
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.

Thanks for looking into this and sending the patch!

> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc n=
ode")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>

Actually originally suggested by Alexandre Messier in
https://github.com/msm8974-mainline/linux/pull/12#discussion_r1527896241
:)

Regards
Luca

> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index f300de74c47d..240e92a8618b 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -766,7 +766,7 @@ rng@f9bff000 {
>  		};
> =20
>  		pronto: remoteproc@fb204000 {
> -			compatible =3D "qcom,pronto-v2-pil", "qcom,pronto";
> +			compatible =3D "qcom,pronto-v1-pil", "qcom,pronto";
>  			reg =3D <0xfb204000 0x2000>, <0xfb202000 0x1000>, <0xfb21b000 0x3000>=
;
>  			reg-names =3D "ccu", "dxe", "pmu";
> =20


