Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651185;
	b=39obgpvbhGhRkgmcYN4ZkYDtAPOK83deTk8HWWPyBMo0h+zEtovgOlLN/ziDC41XK6xp
	 6xTElzUdfd40YcWig7pBMmxfwAvc07k5kAuvjpKXNWxheUvAjmOWCdYsmm5IhWdLIo6wq
	 3fRuN009tyGA/ElNlidStQfdQzyu5BeuszUbgt94j+WKvNLXDsUshBxdnSNV9X3mNFO48
	 hb2hPz0mN0ZrTQLS1PvXtZxr6LIiGRQRBVX0jfOnI1OSbBAYGadeGzTpXbvOMk2k5SkYy
	 XjZy/rIAIUNDguexpyOtiOKm1SlNd09pjtDhqRFY36wjbP6AAEFoZeGVvP7BjBL++9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
	b=4xSlWEgo4tQitsy7eRfZUQTChoKjKunfb3nwemZJ0dMckvEnaTWtUviD+NdTl9UzNl1H
	 iV+kf6+Ba8SNdLp1/ejIEibiJCLDderfwBDCatNzLUcbGLvqoNn6JRbY03a/R09hFTnz9
	 pRCMEPq8Fj13O+g7XEeFOMnq9vQ0P07NVWmYwMe6GKH03wM6K4cPnOfBxW4J6Dtqtllfn
	 Ve4FK0rjdjmrO7YkfwLxRdvReyUiZMEwnlNdoAzVdj7v+aT7VOXqf/juttc/IQoiYluPi
	 AsO+9lwyEbFzbO9pBpd7wIqa9K+HI7ujb5sfSYtJR2kcdK2flJFCPAz1GENk1REUJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84CF606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1785463a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651184; x=1797255984; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=NCxuv0SNicErorypMShqxSpcWPdvbJd5A5yyifET7Rn3w5dzXxFZw9MM6QO+a16kgx
         Tgg0MXBIcS4MyqzC+N9Vm7Q1piMrzHuxB250bpGsgsublbs7A1hcvK1UsqSZM5/MwhcS
         eoAGSSwzIs4icY6z0dmTdps2aGB7VXFCkY6U8usmB0l1uT+EhCSt1aS5bwNbS04XgmOp
         epCB3NCdgU8JbzvOv1PHOouTTBhop7G224H8XGC4FJAAIxZYao80zJWe7HtBpPeZLVUx
         9UC2aWlYOUmvUfgDJeXz3F+0ZiQ8X/ZS9LsMTIBgsnV9AqFe6muR7TeCkw0cKAY+I1UP
         LfVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651184; x=1797255984;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=yiSCbdi1iJ95phzj6rDnAPySLdXqOo6KQhr3WQ6KR27Klqj7V/er7hOioeirEbu48V
         DcKAVXBqVO8+6viqb6CE+8govEzhl2SGsWASUqgy2F41pxED7EmFLfT72fptoy/Shbhi
         6xta4XeuC8diAghLBnJ/x19OCk32pjLnNvvV9ddKbAKN7J9IZTL4GX3W+85HPGPo2U+q
         WEK3Ew0T2sD5aQrtCilFMzUPaP25amb1ORU+EjmHedVwm8qUuyKps0PjeP17PX1kaHYD
         D5oQm81xZZM3BjyQYPhnA7QqGFylYOKM2lr7diXQ5DBhln2cNyG4Tv+IXjSw3DB0XGS+
         JUcA==
X-Forwarded-Encrypted: i=1; AL+hErGdAt0BDExwPjdHuuKbjpoQOB5xeoMo5j3+U0M0MAAK4/qtSIQRBFSJjj/zUtUPs+3elqBB6bpU+/+bdGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zc7UdXDdXZARX7DItNwyT7jyag96O3Tcs+RHwoxSeWtVcHJhs
	nEF48KfhUq/mZ8xDMYG1Mp33rhziTFXp3zUxfzQE0P6c0uqPS9rjALyx
X-Gm-Gg: AZFdTZfGUCtVAflIr3LnLHUch3sOBawe6kmfMNttzVDcxEbr1tP9rkYV2pnqPNme5hS
	rkTPRB6sM8maycbOw8DqZ67kL8cLHWMDW0TmMus6rFxwH9+F6SFTTBUufkdjAOvOyTTczNX/sja
	S5cR4c+4T+7GSNHNAPOs+8eJAtYx5EfpQDcR53m7R/0iyoiXnEcMM16wO7xQOcsj7THOMEeotZl
	oDfIKL8i08tuPhSFBbgGe6YIcHkhfdDaJTEKXPqdQ5rCv2wkSGM8W+MJLQy1QFeGgcxroXPHdHH
	h1sWRmiupmath6lnVdQ+sIqKLktQLylo846E5t41rXPMH8GtBwcLiizzo22kzIl/tGPa9I3IsBR
	H+rDNZMXmLANtvbmjINqprlsEdG3DRq04GK534P0k130EH/QD5Hb9M26JhpXymfQruPbFFIrsuy
	7Djy0oxuf51Wg1nujWzK7ovfpA7xi37b7YuThSeaKjfcr6WOO7n6SODKI3RGTjl6WpNSfD0c8FW
	H5uAj5DM1vuPL9icuATeJ2es6qI2Ha0mLeVaQIJ9xoZqG7Pq8tOpLviu9jPFOJhiohc4sJQ1Npv
	D/NogeE4iALmVe/1XNugsLAqewNR7ugnMPJDYxx9DPUyOD98M4Cc
X-Received: by 2002:a05:6a21:9189:b0:3e2:1823:2b46 with SMTP id adf61e73a8af0-4155ef152e2mr11642998637.6.1796651184134;
        Mon, 07 Dec 2026 05:46:24 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5242451a12.8.2026.12.07.05.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:46:23 -0800 (PST)
Date: Mon, 7 Dec 2026 21:46:10 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: me@dawidwrobel.com
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5
 Pro 5G
Message-ID: <axa4omOh4AzbW2LP@localhost.localdomain>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
 <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>

On Sun, Dec 06, 2026 at 09:24:14PM +0100, Dawid Wr??bel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
> 5 Pro (elish) and shares its board design, so it falls back to the elish
> compatible.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
> index 23d12e07e20f..872c5b49816f 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -1200,6 +1200,11 @@ properties:
>        items:
>          - enum:
>              - xiaomi,elish-boe
>              - xiaomi,elish-csot

I would like you add xiaomi,enuma here instead of creating a new item entry.

>            - const: xiaomi,elish
>            - const: qcom,sm8250
>  
> +      - items:
> +          - const: xiaomi,enuma
> +          - const: xiaomi,elish
> +          - const: qcom,sm8250
> +
>        - items:
>            - enum:
>                - microsoft,surface-duo2
> 
> -- 
> 2.56.1
> 
> 
