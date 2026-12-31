Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712888;
	b=wt5q5vlaJ18HbbfP3MLDAwVPesCzOsKkflQBJA9+3+8PigevylxXqQHbJM8/UHqmmR1w
	 SdmpVDQkMZvxzUPCLK1vS5VzGoKo82OKcsM1m5ASK1ut54puH7wKDgpMOqAs992pqk/gI
	 BgP/SVqgqDTXkaxqZm0vVY+kjg8y83rdnIoARk0ovcPw2Lz3QQdGip+sAW0heqkc1OUCP
	 H0SGSAfpWq6zInhuEAWoxdqJl4AAep+5ioDXcy7WdQb05SZTCRlKsq705SiffAVb3+wVg
	 S4SDM6TEXdLktlX6ZuhiKhwwSUoTG8/oXnjUJI3KsBvwI+uf0lxzTJq/6kNt11kI1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zMX7mdCGkE7NJ+W0RFGSfHVKLpOfZeOZ+do8LUMTO+U=;
	b=3yWuJEuu5wIHYXzDkI7GS5MVGGrEJglKqoWHAHwl+b6Vm3BEGKpI4AFvRhgSzVC6CU4/
	 ZZr9jG4QUS7JjgjuHOPdcsEoUqbqBFK9bqnU09l97dBjT+o206uwfN+kcq+744jRtW1NE
	 nzOFfXsVrGi3vDjgPEgvvhSI4G/yohOI7/iTG9TJZ3IEWscP7GJrJaCgRhxOievMiq0xS
	 3hcWCH7G8Gp5FGJv5BFqcrJ9xCkQ0fdutVTbdYTOLWf0vhz0ni+1iMsd+/2zPc4IibKHA
	 Vn53BwYhdAth9hVQHb3MugbwIfZxpBrMECT/iXuWXf90jl8drW9vMal+nLGWpn9srTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwO85UDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44D0606A69E;
	Thu, 31 Dec 2026 10:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwO85UDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7C11F008B3;
	Thu, 31 Dec 2026 10:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712888;
	bh=zMX7mdCGkE7NJ+W0RFGSfHVKLpOfZeOZ+do8LUMTO+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nwO85UDkOBhPWFFeGbAEjpxE14ojIxEmRmYzwkVVaifMoq17TJZ2Py+TYJamFXwmo
	 DmS0/N6oaol9UVziuLXGzVNNJpCQwHhcNidTDwuzM8x2gjLL/0ZL4ZsGSXRr4e+zAJ
	 pplj8rSzTbiGRGWb+/KClXof0tkAj6m37kxfbuWeU9wMLSYpeR7SNsrw3muPOv1uec
	 rpixTR9srsUlmFd15oe+TDq+8riTEEcHChrEPPbMhxEfj+cK756AElg6tSsvhQD31N
	 1s9LhUikL/ewYWGuLjtv/YUr8D1jTxZAZXjU+KKOC/Qx5J3YyVCUwJwpxvOhJ27L3o
	 CdZOv9C4uZe2A==
Date: Thu, 31 Dec 2026 11:28:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ram Sargar <ram.sargar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>, 
	Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
Message-ID: <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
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
In-Reply-To: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 10:22:32PM +0530, Ram Sargar wrote:
> Add a binding for the Qualcomm APSS Shared Memory Interrupt
> Notification Unit, a SoC-level hardware block providing
> interrupt notification registers for communication between
> the application processor and other subsystems.
> 
> The unit provides doorbell notification mechanisms through
> the APSS HM CSR register interface.
> 
> Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>

A nit, subject: drop second/last, redundant "bindings". The
"dt-bindings" prefix is already stating that these are bindings.
See also:
https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23

This looks like a syscon, so why this can't go to standard syscon
bindings?

> ---
>  .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 +++++++++++++++++++
>  1 file changed, 38 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
> 
> diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
> new file mode 100644
> index 000000000000..0b3bc48cb217
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
> @@ -0,0 +1,38 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/qcom,apsshm-shared-intu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm APSS Shared Memory Interrupt Notification Unit registers
> +
> +maintainers:
> +  - Ram Sargar <ram.sargar@oss.qualcomm.com>
> +
> +description:
> +  A block of SoC-level APSS HM CSR registers used to trigger doorbells that
> +  notify special event notifications to one or more subsystems within SOC.

But OTOH doorbell sounds like mailbox, not syscon.

Best regards,
Krzysztof

