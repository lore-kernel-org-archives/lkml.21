Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705439;
	b=05lBE9t9H80Wv+eZb7v7H+49Us9EhXnX8vlAtKbMzn3LfMR2jv/BQ+OCIEZfc7CRstUk
	 W6nfki5ugdKLV/8nf2qCZcgFRgKztnXP2cDc+CzgzWZLRTbTdY4Ol+fT1fHDWlvcdF5Os
	 HEuijWIwEBa6ZP83Ffvs0Bdn+6tEtJ2sVwYdJ3F8bgMqSa3ZQEAinlh9K70HpoFo8Ut1J
	 4FhCv/8n08R+uCGlJdDBp7Hq5/ijZ6PpSyel1lCOLHAu0BWx1PjxF50e5wA3PR6BMRQ+a
	 8DurgDTc6pokezeez0kmxxmmRXgGbmQq9lWkufV8LsZ7177Wst0ZUrkHR9WBXr9Q/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705439;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=51oQjAGDNCc4IQ7aJVa+Sbyffp4Cm1xkmgaz8xf9EAg=;
	b=qujZnvVMzrhhX1T27YXZmkrG6WO6A5ZgPVd+z07MZ9SRpQbb++WwEWmSwrvhH445EHbL
	 fyxZlVA50b0pWsYiaQw+AnaaqweBkONm3timvxw5nMmOTcgODZv54tKK2NmhBjR3PvXDp
	 PRDLMSPpHK93QjCtQzu3JQS6+BwIW6CdraejuacTxl5mVWHI+/AlRk69GoJa78OOIlHSq
	 IJoYBrh7RHkpsx30zeyVHOFbRCjzuyVAbwWIYLZlL/jjiQnK7qvZnt0zlY+NLjiBzMgoS
	 kvoqMJGndE9JGqxz/aX9t0lsU/Aj9pzeBr/fOZxyvlm0zpJw72P7WumYrWuB6T24wKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfXijN73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4398606A683;
	Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfXijN73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159261F000DB;
	Thu, 31 Dec 2026 08:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705439;
	bh=51oQjAGDNCc4IQ7aJVa+Sbyffp4Cm1xkmgaz8xf9EAg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YfXijN73Y68s0+XK3YWHtr8ernksS5E/GRib9AtSOJyoAvYk3Yu1IJgmHEaRbHMp9
	 +S73fy2qRCfz1IEydS6VajdbIA0dhMuNKCHJYAJ3WpxSOe66oxpkkQ5KLqUcuy5FG9
	 fQhOj4PHgY/eLC1D70V7Gy812744qktBqZgsZUx18FWYcQxwztTpMnbiGXeFpK2YiV
	 zmqJJ6QG9vwrynpji7uzEwGnAbpd75EbfiyCnv1Y07KrRM794Aco/QLr3vQb147cI7
	 Q/p5dUM8xpA6wrVreK0daq1D8te60UXnlSIFSMOZd/XlrCbwwp3kfszLLLy7M6JSfh
	 eC8WGgF0kHWjQ==
Date: Thu, 31 Dec 2026 09:23:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Robert Foss <rfoss@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Chen <stephen@radxa.com>, Maxime Ripard <mripard@kernel.org>, dragon@radxa.com, 
	dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Dmitry Baryshkov <lumag@kernel.org>, Songjun Li <lisongjun@radxa.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v2 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
Message-ID: <20261231-magnetic-diamond-bonobo-c1d26e@quoll>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>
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
In-Reply-To: <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>


On Thu, 31 Dec 2026 14:44:30 +0800, Xilin Wu wrote:
> DragonStation 6 combines the rCore-Q8280 system-on-module with a carrier.
> Add the board and module compatibles for this SC8280XP system.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




