Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828922;
	b=PZ9o2hebjbN36LHButuPAIPk4YQ9zUtUsMunDePs87O78KpnvfCNASPHezknfGhkwLSx
	 HLjcxEVDtJ7BiEWNh3m/x9WUXQD91qA9Tig78oUri0FM+z2RfORGjNz4+DRleG6IJO3hU
	 AnkUiUxMOTUgqdxh9o2C9/xTUzIr341VtSSqZAvGAc3p+G645rV2DQQGyfBnV23gPd4eG
	 S2DYdxog/hOJmo3zCkvB5Kl6ygc4nMgwlcceCwbEOhB2AN8PUyNvsHd3hopSTjZasKKXv
	 BtJspggh5fYAgSkf99DE+mqOG0nLRO6a/72Ai3Efcb5AuEjobc3M4FDE0Y1bcr0qhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
	b=qHOoN+P9rHlJ8yvL8bNhnPUDJZOzpAp4CSUpN4PrswK1FL3Z6fs4Ia/D0Fs1ltfUbEGk
	 VybAYn2Td9DXfXyCZQ+MWe+8HuG7GbF5ADET15FyyC43V09sY41fVREE3meT0AxPXWby1
	 qDa/wPSpHnqYvE4AzmaXJ1l6zdmq4bb7pFrxgaq8Qc4ZFpbhgzazJYviJJ0owsoXfp76f
	 WJR3++yXhLDgQZUxK5wTIzwFy5xJ7QySdib6ojw0DYKFZdAfJonzeQbw+m2kzS3i/aBgo
	 onZN5litAXnJyJQbmLESeBT3T+MSL6yp6Hjo7MyT2VTka2S6dJf8pMC857LZHuepM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vZXJ/e0Q";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8053606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZXJ/e0Q
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2290484eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=vZXJ/e0QvmmeGsNmzwoXueM6kKdtisSRXDRHTAW4vBvG4UUODR/g/xL2p7Oskt5M0M
         lAVKEg2qjo3SmLcRjbVibINmRrhTrveUafwY/ieCy3auUik34ZbVf6ASWdOpINyrQVJA
         q/z0GSbttQ/Y1cs9YfCcZJBo4rcPBkimw27eq9M/zbITc9jE2lNHVvDnw3ie6q4B4Hyg
         YiwZI9fGdVOTldcqZobP+bvhKe1zD0GrSVqlqmaRAvzk47lxBLXEVwrgHU36CpBCx/qm
         Kj0lecMlYntJwFboEDCQpq5uYFq6qIDOI36JaimvG0GpDxBpsTE8z3eDVtSETXzNZU2g
         mnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=GuKJKNgLu2/HV5HyLNOVSWq7WxIrCto/tIOaL29OjeeShYSlcDLomJ7RggEMNUIbjl
         IhHDwRaMv90OqpIL47ioIiNGGnnk9cUS99ozG8xfZI7z/OsM1xjJJ65yF7d7O4uyFlXg
         D3OM7yL8+QLQN5scefvP0X2ORuwDn8az+Zg2Gs0yVJeWWiDmKemOcTcECXoAeORdSflU
         I+KwFpc6Qxe3U9zSxSveJncKjazaDunSerN8Bx/NETL2BDWT3bhB5vK4WHUr/hK71wln
         08kgXw6LrDkxniBg5RAC8K4FeehcAYCw3lwboHRHiwruVUO2PVoS9qU2M+Dm/KQLNm+N
         z27w==
X-Forwarded-Encrypted: i=1; AL+hErFqJAkvGF7Yh4QCv76dRUdyxW3QPR0SFfroyDgVibim846K5SXxTNWGEIqJgy9PaLU+EzN4BhdMGxxpbDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHSSQ1MaIEo3PwtGE+JSvpFYcaYO/yvbNY6929Nym/1XUiOaHN
	Qm4J/fKoZFhs6gtUmTBUfONc3rsgokAwg73Sp5q1SJVs493VgFMhW9H448K4/WYpicw=
X-Gm-Gg: AZFdTZfVENLez2pfKa/+qXQZygHAGFaKBwGcy+tkNZW82L6PA+stYd2Ukh3d7piSQy6
	r7GS069KthZGMwcxWlC61gh2bR4UU6s6Z/Bp6V/UVtsNj4D7h0F+31GMQPFdB0OjU+o67pJbeBQ
	v0QhOZcAPs2cH6gA1m9mCDW79ClInZsEUOcYV93gSpbDTcXBtlCAt1Rot4ephLP3rqLgl2UA7K6
	AYMCHf9I303niktw9E3K6A5cXu13ZY/0IS5oE5A/Ax7vAeeozUIc9y+Ze/6ZAq7a+U2H6nNf60u
	IXWUPkKU/T0hqLVa1wKhstJbvzIyBgRxgzq/qoLGNYV1Hpvg1WQUnqpjSHViGpybIGUT+jjeaLc
	Tw3OQVO4AdupVPTqs6rd53+/73SFyR1/HUPAWwR1NDSLaGHy7ynsws1mC1SMoy1rQPg0LgyKVni
	yPHTchdJBduR3IEcAnkG/edSd6OA3Rr5EbyTU2S+AYRqZ+ywUhCAGgJlE4wujYivLkgcJNKRpqe
	DhrQIIR4ngutUg+1ixGOb4ENvNa+Io6XFOm67zh2prVCAP5IfT/lt/TxRMefq5P0n65wIiPryTc
	LEpj6q3nTP2YConFTsAA0qI6ffKRdMCbViPYFmrBpc7HEMAUHbM=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh
