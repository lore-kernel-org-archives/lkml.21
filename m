Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531464;
	b=BBWjhK+AhlNj/6HeFCzg2MN8e6J5ay5r2avmDWeud090t8Ezs1DG98rzyVtZn/r2OnpL
	 UMG4HgjBnst1b9+GUbLag5Tprs3DcIx1sd49JT7RE6geSGKg+B6hdhA1an35BP6+FN0vE
	 Je5Zr2rW22m3HyCQRT9AOOf1Cuq/GF3GS2bEFzgXUmbV3SG8OHnaiVhfzkyPtY876wSjw
	 dNX5CCx6H/w/vI04kLDJUlZ3kvcA4ScCllbdqL8qRTByorpKgfIi1X0ogBON5eI4/OxVN
	 2+JAZLRGvh3ioWbFtHvDvtfSTCZFZOr+LzxwJJM9bODcpy3lQDWkdNUftNe5ITwOOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MzGbrZVztyG3oAjm1WCsdiqpD3CRmmLitF4ShFza42g=;
	b=OCjpXYtnlCqSuX5EZGhr0Xpp5wGmc6THKISGNzA3muXpFq23bKhL5GGbnyBhh2+Bd0sv
	 +OPZB184ubBa7+GkOXn3L//9rrw3cfqaKqtvvklUGjm5qS+h9TnG7qHDsfUTr3eUQXW11
	 XfGesarYjhUa0rsV54bN/ZbxPaudTcK2UuXTHKsbkHgT6k8mFVCXakcApfikgKCZrTYCe
	 JO66Mvk2bARK3qlJz+SDUHZtcu8JuinuxPoSnvneJcdmvCy/HHYTCO3ruOYi1embGYILj
	 Yw9b0yYI5t9245jcBTX7zA2b+N3IOP0Gscly+LAbFPRoerzoTJpIW/+ecJk3Z5kX1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYi4JJKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F87606A31F;
	Tue, 29 Dec 2026 08:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYi4JJKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162A91F000D9;
	Tue, 29 Dec 2026 08:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531464;
	bh=MzGbrZVztyG3oAjm1WCsdiqpD3CRmmLitF4ShFza42g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aYi4JJKZTDROGkmx1kCO54X6yhdtLZ8R1Na6PNx0xjxLtG4+urUTTWY+J1IaEiLcG
	 VdNu4fmPojftc7p54qceO8qOxMU898cwuNBBpLsXUXLzlP9mrqdpHeq7vGtM6bCijW
	 mOS3uKzYrmVydL2Dwd75W0U4DqeJqCsUmwC40X3JOMSJHBLdBFdF2ECQUvTDgirXfN
	 3BnYZ2sWAJ09/ZOdBXNPtzsBE1Bi2Lp9PS60UQTUkrJEsrHXzvpETU6IIk/yhwdkr6
	 A1dzNheYQ769uOOigRfPSs81KlDgD9Pm1YoER9kGmvtXvQx+P5ivHzpUNdppecc+qk
	 Y5mU4XfJphGPw==
Date: Tue, 29 Dec 2026 09:04:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maxim Storetvedt <mstoretv@cern.ch>
Cc: andersson@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, lkml@antheas.dev, marcus@nazgul.ch, 
	marijn.suijten@somainline.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com, johan@kernel.org, 
	konradybcio@kernel.org, kirill@korins.ky
Subject: Re: [PATCH v10 1/2] dt-bindings: display: panel: samsung,atna33xc20:
 Document ATNA40CU07 and ATNA60CL07
Message-ID: <20261229-cute-turaco-of-plenty-bfc76a@quoll>
References: <20261228225255.16660-1-mstoretv@cern.ch>
 <20261228225255.16660-2-mstoretv@cern.ch>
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
In-Reply-To: <20261228225255.16660-2-mstoretv@cern.ch>

On Mon, Dec 28, 2026 at 11:52:50PM +0100, Maxim Storetvedt wrote:
> Panels are 2880x1800p eDP panels used by the 14inch Samsung Galaxy
> Book4 Edge (ATNA40CU07) and the 16inch Samsung Galaxy Book4 Edge (ATNA60CL07)

Please wrap commit message according to Linux coding style / submission
process (neither too early nor over the limit):
https://elixir.bootlin.com/linux/v6.4-rc1/source/Documentation/process/submitting-patches.rst#L597

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

