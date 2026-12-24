Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109161;
	b=5ICDvp+hY7nDw/Yfp55oRvgpE3ra8BVwgh6DuQIF8drkYO6rpu7oWT0NrqwnGHRf5t5Y
	 GgnWLczkWUVytsPXPxGFFkfYKOZyLdSntUk4WE6brNNVff3au//qUOJdopLsPK1C3RrnZ
	 HgdKUqbv6yvR7cffVuSVW49IfXMDwM3u2/8PkkocW1WeWH5gDsJgRtPr6/jIc0LeNsKL4
	 oUDXB7MKuXdFKW0u8CfVV8R9qWvpJwsxGscWrdHeao5Kk+7pN033yTMuSGoZvX9NOKASV
	 MJwxdBDfS8mWbiVNripMY0QO3t5+14Q3ITK3pfX501Bhbbxj00mWrVqm93tsN1zB9aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A4Nhm1lMimM8ZKuuWJIRTP2qXoOqXRFJZ5vnSW/f3ZI=;
	b=aIjky4VJQssRrFbMOtXZHPhZcL87YZHUlmsHXayMaIbyOGiQtq82JdqeRYmKHBwUVPH6
	 ilyCoVHW6zKa8eIN1xKpWj6/kKKMtmiM8S/2X7+H1jx0d5tKZSwStiywULv4NJwmOlVyd
	 Z2HvoFgf++GGg1KT34dqYgEfsHSMoAtKCIaWM5RRM1r1My46CHzkiyxpSGFWPkAuQl7P+
	 p2WPC+01fmwibTC3jyIO+J1eqw4O76O4z6AnIRhjEvTLgg3TRdkwGiySw34clDWFGdI6+
	 No+XvNquLo/TkQdt+6XOEtzuDjmZrDHgPDoXWNtQneQ5gPvuXyqdpcFOKL7+A4Rjq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmvIx0zL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA598606A31F;
	Thu, 24 Dec 2026 10:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmvIx0zL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0B61F000DA;
	Thu, 24 Dec 2026 10:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109161;
	bh=A4Nhm1lMimM8ZKuuWJIRTP2qXoOqXRFJZ5vnSW/f3ZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmvIx0zLox8b3gZ+00REX2+jpjEVGeeedN3h5P81Zwl6A+r2Aiw7rTxvn5MFHSjUN
	 K+B0rQ/3J46HNNu7IseUHwu9Vy1OSe24BvBCbN20jf9Z75JZeXEaDjhkWHeHvdM+c5
	 imQrxOyBKp42SGzKY3isHrLZvc2/zfHDbGiAN1WK0I9AwzfWD0sBl4vlTxZu6umWm1
	 MNP1C3rMnOG5xyfuTcgnkFeaHW5lBu1nfhekAVmAHhhZ2L4BaSfZDBhlkQysY53Oam
	 z1fBDthDh/ETzBitp20I1chHYB1sX4B19GhcAgJzFcOzBgN9pwBnCVLOf1v2QwVOuZ
	 Q56MCwA9rk4ow==
Date: Thu, 24 Dec 2026 11:45:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yushan Li <yushan.li@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/9] dt-bindings: sram: qcom,imem: Add dump-table-sram
 subnode
Message-ID: <20261224-majestic-hospitable-turtle-cceafb@quoll>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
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
In-Reply-To: <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 04:57:02PM +0800, Yushan Li wrote:
> After a crash that ends in a warm reset, the Qualcomm firmware
> locates the dump table through two words kept in always-on SRAM:
> the physical address of the table and its total size. Their offsets
> depend on the SoC's SRAM layout.
> 
> Add a qcom,dump-table binding describing these two locations as the
> "reg" entries (table base address, then total size), and allow it as
> a dump-table-sram@<offset> subnode of qcom,imem.
> 
> The firmware parses dump table entries in one of two layouts, 48 or
> 56 bytes per entry, depending on the SoC. Express this with a generic
> fallback compatible, qcom,dump-table-48 or qcom,dump-table-56, behind
> the SoC-specific one.
> 
> Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
> ---
>  .../bindings/soc/qcom/qcom,dump-table.yaml         | 66 ++++++++++++++++++++++
>  .../devicetree/bindings/sram/qcom,imem.yaml        | 13 +++++
>  2 files changed, 79 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
> new file mode 100644
> index 000000000000..78d8a4ceffd0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
> @@ -0,0 +1,66 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/qcom/qcom,dump-table.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm dump table IMEM region
> +
> +maintainers:
> +  - Jie Gan <jie.gan@oss.qualcomm.com>
> +  - Yushan Li <yushan.li@oss.qualcomm.com>
> +
> +description:
> +  Region in Qualcomm IMEM used to expose the location of the dump table and
> +  its total size to firmware after a crash. The fallback compatible tells
> +  which entry layout the firmware parses, 48 or 56 bytes per entry.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qcom,eliza-dump-table
> +              - qcom,hamoa-dump-table
> +              - qcom,kaanapali-dump-table
> +              - qcom,kodiak-dump-table
> +              - qcom,lemans-dump-table

There is no such soc compatible upstream.

> +              - qcom,monaco-dump-table
> +              - qcom,shikra-dump-table
> +              - qcom,sm8750-dump-table
> +              - qcom,talos-dump-table
> +          - const: qcom,dump-table-48
> +      - items:
> +          - enum:
> +              - qcom,glymur-dump-table
> +              - qcom,nord-dump-table
> +          - const: qcom,dump-table-56
> +

Parent device - so IMEM - defines the layout, thus nothing like this is
needed.


Best regards,
Krzysztof

