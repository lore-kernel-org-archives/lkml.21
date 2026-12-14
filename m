Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238349;
	b=vtzn63LJSM9kvlrdsjFjJ808h9wKnkLD7DeOZNWC9qSK9VXp4T5hponYSEd2PHqGZceu
	 9faW/eEwbU07vjMOZbnABjrtAcNOhj3AWnHNgYptI8XxkiLeAPf1sbItTAkMJv99O7ubd
	 rY8UwsP3NayhDfTu6w65W/EUIhLKWQrVgulWxMSsZAIM+rJF+5AKGmv/wwFkAJErwcigl
	 VOhgNObaHSFetQFy/9T5LGLhQWPlutwG8HEk7t44hF4hOQephN/aLbucVEi/1zOSfR9oz
	 lDI1fBEdFDm64a3eK64l/N2UTUx6gYem2iQDlAlq1kqMjOgzSjjVQNmKWdUKRHob5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
	b=eidaaWkqI21kwZI9nSAwvQpoUOi4NNKf1QA8dBks89qSr2BhbjEzHc04EHbWKhV1huGE
	 8l0txB5EkRGIVlrIYkT2v8CUnjLuAx5RBWBjJ6kiZYW36Kyu/1wgel9vTRKv2bcy/RoY8
	 /pBMs3f72g7rGgPPinrP7iSe7ojzFf2DYz60RvyGCic0np6bCN2HyF40FosK6ZVDCzZpg
	 sE2OH2XG5zJ74ZEvBP/+UNW6DGA4zrpJXeKsvH5VrgtjZhZDFbAVgL1NGXg49xB4yYncp
	 HWAz9Ltt7O95fDDjx0/c9N+oXZn5n+DAF27gkt/TXwfKSHoTfrvuJD+sQ9E8bT3+l5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E39B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E39B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1938864f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797238348; x=1797843148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=lqcE2gyiBnp0yu4d7VBbt+AWFbPQwnEWuujrQDBdEqac1yt2opkNcDVCsMhE1zboBJ
         oNmAPL02i+SXkhUG664UdnP0EG0St1Roo0xTbqZK/NVa3gzjelgK/Hj82fK0gULr3K7e
         uZilridyzLTclZLC8pN+VCdRHoaoZC379H1x3tknFOGUhdiWs91K3HbXhFFztgUtXNL7
         gwDx1Ad6uA/0y1aF1O0xC8FU76I5YR4WL+obm3ua4HgbluT87RMyEWDBhels8lmv92Uj
         hfGcPI9npGClpGlttm/BA4P0E5O+WetktokAGeee/GAwFQugCm6fhZk9H4anZTA5/hYX
         9yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238348; x=1797843148;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=2B3Kw/YkEJC+Q88grRCKEpEOAXj915I6N2HDU80uNGCJarVhjzbs/aVDGAZ59AyTiR
         zVWFRRIFlQuaz6WU9sK3HSaap5Nb99Se7GeV5SudEyZ8TfvYUj+Vsh0qCDCaj7qJlCW0
         E0LAgZDd4OL3swWYt4c5Cy+6Xw2COoef5ASD8OvNmNsqQeF74nM+r6hR30EeqRVeFDvL
         0mppSINvIfYeESsoJ+GI2/7Y6riSxqYrsb/UjJ7z6p/lN6h4Kxm92ccLeRSKj2KD1PCV
         MaC8L6SaYsXplpsT4mzdtZ+2Z6yZsqC3s68ywfU8Ea/EKvX5hwZzcawrZXqQnU8SqH2y
         fnzw==
X-Forwarded-Encrypted: i=1; AL+hErHGXf8HWRNRjB9o2OaN6zCV41/3OBFYV8lynMMu5TVW0pOADxKLFXzi4O0zf2iYppY7iOgAbOJrOI081eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8bOPYzQQRBJ6d+HlYKmWNw8yDYFc6+CW47FTBOueCe9q3DMJk
	82QbOhFv5EmkzP9rATPKiEc1arxcRcR7WmjiXZ54Z624sbzxNQ9a8fWBdLhkaU6oeAg=
X-Gm-Gg: AZFdTZf9e2iZwy+0Ia5dNXqyJjG+RU/YgWdGEE6gJDhHKP0qdjFeEFNZ0RPIt7HoPuv
	8jj7YjLz6KOGJG+VzvQsUjtfCqqJMIsy6LRfXpFPDMY+YOLHALdFWDp77uP5Jn+ICsTMgxgwiLf
	aP/WksjZMX9QC5eIvS5tk11tTaibTlPzkv3qaRz2E+E9q9sf4upnaO61vpTCfQ05HKWV7guaKBN
	bNFur9a4XZ6SLZI3/DJMDfvAjEj04vqXIUFUTAw7Whih6RjurIjgPFX2gdeBa9ac0nzXThL252L
	d/NcQA3iMXeMzjEI7F3G4hf+slufxWJ+5yP3omDHe/i9vqpaAJzowUs9uHrCPMNvCtli5TGaQRg
	ANhtKY15YuCaAMhBnhBEXim6OfqSqAIUBWGNe3eGr3yU0ZZXWqCqxVf5HFzbtp0I7rIp6hGJXSj
	c84gPgG0sDnEGaE5AkRmI9FJP7OqBIknIoCBvWk+yUce9kkD93lUfJwd41G013aySJj5wJr44aw
	9eCbcXDdrr2pPsIOEa/MyzmQNlncKiKtgdx77MVrlb6QSV05Dao7mhQE2SRUairyueFIPYY/3b0
	fM9t+xkzKRD1vdys+7lduPEiR0f6lSCe3XXskpl1rVM/LgYzZPlf6x7QyuXb1CGpMsNXtbU=
X-Received: by 2002:a05:6000:2c05:b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4e558708269mr8658968f8f.33.1797238347605;
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm8012800f8f.40.2026.12.14.00.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
Subject: Re: (subset) [PATCH v5 0/3] arm64: dts: qcom: add the Xiaomi Mi
 Pad 5 Pro 5G
Message-Id: <179723834678.2159851.2757046192208131085.b4-ty@b4>
Date: Mon, 14 Dec 2026 09:52:26 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 07 Dec 2026 15:16:55 +0100, Dawid Wróbel wrote:
> The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
> Mi Pad 5 Pro (elish). The two boards share a design, so this describes
> enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
> differ: the board ID the bootloader matches on, the panel compatible and
> the WiFi board data variant.
> 
> Unlike elish, enuma shipped with a single display variant, so there is
> one device tree rather than a per-panel pair. The vendor device trees
> key the touch configuration to a display maker, and enuma declares a
> single entry against elish's three:
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a9083f011185065cf8a5118ee16750175cf130a3

-- 
Neil

