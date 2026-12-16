Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433985;
	b=X5KlHzinctyH9QTCKA+jvyt0b63PLnNfhuu5zb36+v1vO1a736TztxZNvLu40kvTNy/4
	 hSNaID8LFAEcopa5jRJSQUk+R4fAOgGAnAyMd6eaucAhaZH/sq3F41DOHH7DaGfFLDwV4
	 id1Ku4wyT5NylHoLQ9WTQRTrkxawMROuWsFrNpsUTXOnBK2MU6BIdMOb45Laj2yEX4NUw
	 m+38PVQDMhe6EmN6fk7/sy4d74FK54/IWkBUbcJSVudwpF607ogznkLW5IYmu7SMINxYF
	 h3JNn9NMx7BtFJuvonwPNeHT9T/mDpS+sNxuIYL8at8TVu/WMggtjoDH++3kIESCEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433985;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=fgP+h6zMq8UftWwzSxL1rRZzPNNrS7M2709BHXe5cYQ=;
	b=hu+YyDSVESeFvvCO+LwhWLOPoyh+LoBorjFS0llo1YtiqSCXpF97GNJfAYtwFLudgBAV
	 cPxfZeMaE6Dkma21JZff0KM7ThbjEntukPzJlosFWPF9HNik6pn2dgJf8kINUuYB6attW
	 yO1hNVjGglkBfnMpZ05HXIb610ig45BBTqY1gKBR8gpZgyvbsQKQtUStEr6X57VNHHn2+
	 nfvazo0G9Hk1JwjumUrhPZiTDo5lvAdo3j2Qn2Ig0TlkHG5l+Hz+keECnoolPHTIHugXH
	 BsMGtHnt+aV85IHZ4rZPHKmmzA6ynT7Om73FE2IAeLGdFZooyzkfTePrcUqM7jWSHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJYfkiJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4053F606A31D;
	Wed, 16 Dec 2026 15:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJYfkiJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531A01F00936;
	Wed, 16 Dec 2026 15:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433985;
	bh=fgP+h6zMq8UftWwzSxL1rRZzPNNrS7M2709BHXe5cYQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fJYfkiJzvePt9Zmvvtph24BhIwXi3XNF9XQ2t5IR+YtJAN40LrA79s3yf9dQPTWPQ
	 waSjjf+u61ckLA6xFX9sagKJry0r4XJvkuihYn8G+baafvdt6kkvuBAfb4bvkZDcwW
	 7YduHZNpF5teUHCV/o9BUxvM6OjLe37Iqo+g0XY+/rpM611UZayL6SUZMt2BOGiEG/
	 XyJIIjtiOzwLsHa9QpEywfQ+2WO7F2/VVcYyS3q6Kj3/5APRnM7XAc/EgW2pqcJzxl
	 CDh6hAR22vPX5VJ1O/s3HUnhhqBaEMDyXtxsIpI3IQSAgjZw4trJrMmPFJtZ8tknHE
	 Eia1HLYsuywww==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] dt-bindings: arm: qcom: Add OnePlus Pad 4
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>, Markuss Broks <markuss.broks@gmail.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-iceland-upstream-v1-1-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-1-2476ee171ea2@nergzd723.xyz>
Date: Wed, 16 Dec 2026 16:13:01 +0100
Message-Id: <179743398157.49586.6387447699835017074.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:27 +0200, Maksym Holovach wrote:
> Document the OnePlus Pad 4 tablet (codename iceland), which is based on
> the Kaanapali (SM8850) SoC.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
