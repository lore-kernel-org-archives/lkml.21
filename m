Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444099;
	b=HvA09q6vvzFki+n/lMqZ1Vm799vk5johJ18V5BlAOUVNKHVnKs+0ucDLmZg/d0xYJvHI
	 mxfI3KKy4w0m4hwZc/BopW9a8A5zMXLbc2P0SBsiOjsCDdsOgPIcjeyG9j/79bhXF2NN0
	 z/bJc43htno8AW/T974tx8NNbMH+ZaIwwCMMSszjNi6h4TlDcZ7Ekmy8G1sCKYQnT4efc
	 +B2hDWUjdzLmtnYST0jqLmC4teR2SCoJynqS1oi3J+VS/fQTWECl7cf/s7kAX7WSRA5+P
	 eD8OBEMG17a6h5/8VGxm+MF5B3Ba6eIjaxf3S2sCTgy7HYfqG5F2hrzscpKth6H3TKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444099;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZvA3TVY7gYS3m0/0MuX2Ky0rdJVuEb5W5trqz3f5q1Y=;
	b=1AZJLm5NRfQQJEJNBuHoSQJ8AkVKqZT88bHj+TJDudg00+elE5A6Rj1kaFmzolw5Pl5T
	 zt43JBEk+98+EeKoxhMyvFUYoHRCLrh7woRVRe9ZDrE0DqiTyq10wJ27ruHi3HI62Qrw2
	 139ygvw7uL+YUxGsgUwnjh4GkvI3kzJ7YuiPPGhlE3pO6/ZarFGbhmuiyrMpUlf99KU9W
	 wGTcsRkvmDvrMr5DKFwmm02RncSr4/MVQyPCNrfE9z/lpFQHVOWXeNizLb64r1IlKfxWM
	 8c3Uc9vuv9QmQTUEW2xzrB1/8odFSQNIcBQ847PlNxSxpD10eNLc7VdWhkQfivo8gMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfY4TVBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAE3606A31F;
	Mon, 28 Dec 2026 07:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfY4TVBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338601F000D9;
	Mon, 28 Dec 2026 07:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444099;
	bh=ZvA3TVY7gYS3m0/0MuX2Ky0rdJVuEb5W5trqz3f5q1Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bfY4TVBZG1U2hMqGsVrwsuenHGQzVAO+j1PC9ivFsPikAJdlRXHrTHHpPcm5SjaWz
	 q3NYL+1YncQfKJ1iFs2qv9V+y29u92yZKYjxiBJyFd1X2KQ3g0+t4yoNB+imTzLffC
	 uGrfJjawhbMwV1FV1QlB3Fi+WkrxyshUB2KlIfyQil4iq5KV30duRJXFt+pnOQJFSJ
	 EtFWMdqiKy/GtlR1gKePksbTeiDgLlPaDOgtH9R/jPy73fuNC/8B0M1ntmYzuaGYmO
	 4qIh30rHYhagnKv5PjQNeq5ZV+tOrlnTFnEzk12wdq3KVjBY8KGjWa5ezdQWvlzIJK
	 0XoT1uWNMjdUA==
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
Subject: Re: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rahul Pon <theflyingrahul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227125433.396-2-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
 <20261227125433.396-2-theflyingrahul@gmail.com>
Date: Mon, 28 Dec 2026 08:48:14 +0100
Message-Id: <179844409440.57310.959652345955903905.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-27 18:24 +0530, Rahul Pon wrote:
> Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
> Snapdragon X2 Elite X2E84100 (Mahua) SoC.
> 
> Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
