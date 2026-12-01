Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166843;
	b=thmDns4Wkak9OYGdr7xW363hC4mWcN/7R54kj80aR33U14rJ7cckN7k6jlmOtrRR5Xh+
	 SLxJ5cE3dOKHlPGeCB1AxPxeZCODoKlxbWBh8CdbJ2a7bOl4KIS7H7UR8/r+ND4s3t/Ch
	 xYtX41aisMstbuaOnwAb5KLyez0XZIboZAfyfgR8aoyrxd+saiQl/Oje3HvDJYmtRopXc
	 IgJq2itC+7QESl/DE9XrFIQ+jiY7AO5wI9FV7kWZSVSNbHcrvQai9LerrMKTNNYK+lEV7
	 y4Qt3GBlJuG26skWSL2DMoJdlbCCPPSSR6t8h02s4ewQUQ3XLCg4TapOC4pUe9fnkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166843;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8omVw135jWpwSsAZoMH+0yvrpfZmbpJV22uE9vHu5po=;
	b=mxeton5s3dDHm2n+18Mk6Yd9p+evMcTj+XkzkRwHzrDXf6ntTfBtpT8qH8mIxVy5hGC6
	 TlNL2g+oCDt2LJcs8c+CUwYM30P7nx5QTCrJRQznq53XIWfRn+CD3GbiBt8J1EOdsbRVe
	 B6Gfv4UytS3QuCdrluqMdoruE0GThsZaVUSRq3VLxJxVSLtnnClLxdYWbC5+4uHocwzxU
	 +DBJkQfGASCLqZ6S5Es197lztHibB2mDoC4NoCXp9UKZcFSFFid5oCuw++3Vfigr/YLQg
	 QAqlk8MSwRqt2JTnyAOLKL05qF4otBepQyOAgPeKeK7qRDrGUQPdTlab+sskLgnunhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV4Z8fa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD99606A31A;
	Tue,  1 Dec 2026 23:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV4Z8fa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745331F0089A;
	Tue,  1 Dec 2026 23:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166842;
	bh=8omVw135jWpwSsAZoMH+0yvrpfZmbpJV22uE9vHu5po=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kV4Z8fa3a78KRXK6HnIv4E8GIPYctT8S4coTrAH31oWGlpkNz16WDWYh8cNMq7h7Q
	 4fnzgA6PlTFFR4wxk8BXyknPpiG35GrKPE5ygUTilLwD5yK0jEClzlKr2sbwqT/6u1
	 dcuA0RxIXdc44nuA1kXgW6fklxhhamWJFEzi7HwMkGXcgymCm+7noWmFU5r7+f6QH1
	 p7gx6k41jmEieoI1DhS4Mg46Ij17nR47uPAd+zeu2wUtesYi6J0/7kvN3D3DVI+pXH
	 XovAgd5pIAS8k9DeUT54lvWv4HKhW3Wbi3lEhHIXq/WCQks3Fmea7HSVA/saDHD9Fx
	 Kkk2qkUF6z1GA==
Date: Tue, 1 Dec 2026 17:14:00 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: add ASUS Vivobook S16
 S3607QA
Message-ID: <179616683954.519759.496205002010418048.robh@kernel.org>
References: <20261120201127.90969-1-ingo.kubbilun@gmail.com>
 <20261120201127.90969-2-ingo.kubbilun@gmail.com>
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
In-Reply-To: <20261120201127.90969-2-ingo.kubbilun@gmail.com>


On Fri, 20 Nov 2026 21:10:52 +0100, Ingo A. Kubbilun wrote:
> Document the ASUS Vivobook S 16 S3607QA, a laptop based on the
> Snapdragon X X1-26-100 (X1P42100, Purwa).
> 
> Developed with the help of an AI coding assistant (Anthropic Claude),
> which drafted the changes from the Windows ACPI tables, existing device
> trees and test logs; reviewed, built and tested on the device by the
> submitter.
> 
> Signed-off-by: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

