Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740219;
	b=rVPg3VSA6RGqpgQDTrEcKa2IWmbJXPZVB29HmUrkfiYZ4jZEAP3poXXU+nEUYUkEOF3r
	 wmkMvMcZDHibK+Btp66AeJf4jBY7hCYyBpOMoNIldVkoRHlX/4wb7L6DHjXT8Jd1G5Bl0
	 OEiFHsZ/vROQAGEMqD2RiOyvWm8JpwRuZ1XSsDkxjWAfd0kddvKcOaQYQP0J1LXvUYPs1
	 EpOo2wEUw+t1lFQ+rgWqxfOxx3eIcDBdN7aK4v/+y2td5uw7ETFAGkgJYkBqBVD4yuJ81
	 0zU1rOKyXUW30VhKgO2CsXzcrUmNhd4FaJ7KuzAt+iThB1E0nf9dEEPeHtSQ+p51zGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vLeI72XQ8sYXVFmVcOLm+Cgi/xqhDLtCRzNYVPnjTXk=;
	b=0fXabMWskCjk9mId32+zXdv0MAwCN1Kd1Yi9BjHDXyUWsFGO7yit1XxgkTB3h3QfFWmR
	 n9ozGtP63ASDu+oEvJlAkhf/wN5rBWBtmyS648/y4eYarFzCCrHn2kneHhXYl6e4tXqSm
	 hCPrtCDHveVn0hXtyqOilzr19JZVZa9DrOEyOJmqJu979ImxkRh81V/S/s6Hx9ZXPtmU3
	 Fx2qM9Z1iB2pbNI6fwiXAm3lS7Cq2yj13ob1jBgNcyI2gYbHXTMqCKHRGHVMFV+2Em4X2
	 BmES2QqJOFYDMB8XW2QTzQEdhcPLnavVj803qlZ5eykCMZG0bJt/1OpmiOllQR9BpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psge682e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015A4606A32F;
	Tue,  8 Dec 2026 14:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psge682e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6071F0092B;
	Tue,  8 Dec 2026 14:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740218;
	bh=vLeI72XQ8sYXVFmVcOLm+Cgi/xqhDLtCRzNYVPnjTXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Psge682eEhnetzuA49j8yHtYA1Tuvde7hpf0go/sGUiIv0EwgK3TfDUeAUHEB689o
	 tnVzACXAE4IWG1dybcpwYd3i3RmlgnTM5mT2YHJIyz+46tw+AqMi00K36IaybO/ErM
	 DMGTDacwA7tiEh+jmAtm2Eupmj1UmtqTG3LEIFWxnPOxifjpGafYCt5e4M5gKOpJ69
	 lmdVsEpWK0cFWjo0JpuK/KIK8mEK4DgCrPY+LL7IKKuBMRe4Pv+FOflaLumYxF9ZCE
	 OR6yE+GT8Bg3zVkmAnw/a6oELDvihunMhApK+L4L8kt2E+dl/D+hfyStWW19azfi1g
	 RbnE9goR/glLw==
Date: Tue, 8 Dec 2026 08:30:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, coresight@lists.linaro.org,
	devicetree@vger.kernel.org, James Clark <james.clark@linaro.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Leo Yan <leo.yan@arm.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mike Leach <mike.leach@arm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 TMC
Message-ID: <179674021625.45141.12642530091376464588.robh@kernel.org>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>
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
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>


On Mon, 30 Nov 2026 15:11:35 +0800, Jie Gan wrote:
> On the Qualcomm Hawi and Maili SoCs, a CoreSight TMC is owned by the
> Qualcomm Embedded Co-Processor (QECP). Its registers are only accessible
> from the QECP, which configures, enables and disables the TMC on request
> of the operating system. For a TMC configured as an ETR, the trace
> buffer is provided by the operating system.
> 
> Add a binding for this TMC. The register region is described as for any
> other TMC, even though it is only accessible from the QECP, whose
> firmware identifies the TMC by its base address. The firmware service
> used to control the TMC is fixed for each SoC, so it is implied by the
> SoC specific compatible rather than described in the devicetree.
> 
> The Maili TMC is compatible with the Hawi one and uses the Hawi
> compatible as fallback.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  .../bindings/arm/qcom,coresight-qecp-tmc.yaml      | 83 ++++++++++++++++++++++
>  1 file changed, 83 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

