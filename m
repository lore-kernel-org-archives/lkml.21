Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422187;
	b=XRFbbm8E/tX4XiXn+Os7BmA1EyuYaSloWz0kIlOcp5Yph3I0xyEKrDMZG22zWkHDgX0q
	 cOBahl7e5LluP6q9jofYzbqnFbfXYXBcTsO+pVSO6J0iWUteZkampX2lv/IhVoR2kOEDj
	 pItTWJPQA9BMVw7kAL+BjpvsNa/lenae+N3x6TO+yx+acJvwnGPS7K16i8WZY1T++DHOz
	 ZJ/RxPG9s5xTRl0A2dc+77CRGGRZ03LW1cGLHKpd77V8HfCDXKsuUqRKvyaGrgB6Tki38
	 BHLhPqEY7upeoaG0k91w8RzOeNGIHqsi1Sl5yrj5mhlr6emcaGFEITrpmnUYtxNqWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=37m5Ks88RuN2PZh8q+tB/5s/6dbB2Eoaj+eGmG/JncI=;
	b=D80wb705y25vtyHIf/xHKzO/j7rzSwrhdDeB8iNNgdrqOICxnt9QGVUYqK0/v2cWv58v
	 Ls0TGT+Zmu+XGxSw6AxiT3wMIBNvtxZwV/tVOamh2xcVFV6cib/vzFiX0qjTPUIAO10Wn
	 8hD/sVMRgZal0XgSrODoQLaGiUJejD//PPr7h9BM0OaPdUjXwClwdP+6zzw/j4LIABw6E
	 uVTyU3c7qqPBJAN054KOnhfRdrTvcyHUiFN3+ScBnlO3FEttQM9f72/SDuyp2I5KDMRCN
	 WyneupQqf3ct4X9+9bmONuo5UIfgm57XySSc1KxJii3+rOy5ulv2f2pM0N314f9jjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7E+1rkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266E8606A32D;
	Fri,  4 Dec 2026 22:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7E+1rkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280561F0093B;
	Fri,  4 Dec 2026 22:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422187;
	bh=37m5Ks88RuN2PZh8q+tB/5s/6dbB2Eoaj+eGmG/JncI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E7E+1rkg83joiU1x8ejMPjHDMx1NmQk4cWIeNc7gR614sOMgRpLZC9EHAZM7k8Fws
	 BUKsRt6OOP2nMkvKdubfSDbffF+yHO6M8LfJCk1qk7V2U9aVF40N4r+GstGNwPPJgT
	 nzs2ULVowOXeXFYSU2y93UaMLBUqMmjYb5F1X7R7To6vLDCvY8EX31mSkphFj3EWfL
	 bU0KD3DZ/jxhXSuglTDflYq13f0iBMtwcLatZWvoqExB/63BJxOyykcxu0mk51FeIA
	 dbU+Yb8hWygoU5Mes6yy/gJjV3XS363FImMUNoKcsTpJSQC+tkyQxMaIok/rOSTwX7
	 ML8GDAZXSyPlQ==
Date: Fri, 4 Dec 2026 16:09:41 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Sean Paul <sean@poorly.run>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] firmware: qcom: scm: Add
 qcom_scm_gpu_init_regs_is_available()
Message-ID: <axM6Eol0ublYe5IN@zenbook>
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-1-e99cdbf3121d@oss.qualcomm.com>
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
In-Reply-To: <20261118-adreno-scm-fallback-v1-1-e99cdbf3121d@oss.qualcomm.com>

On Wed, Nov 18, 2026 at 06:38:25PM +0530, Puranam V G Tejaswi wrote:
> The Adreno driver asks the secure world to initialize some GPU registers
> through qcom_scm_gpu_init_regs(), and fails to power up the GPU if this
> call fails.
> 
> Not every secure world implements this call. When it is missing, the
> call fails in the same way as a real error, so the driver cannot tell
> the two cases apart.
> 
> Add qcom_scm_gpu_init_regs_is_available(), similar to
> qcom_scm_set_gpu_smmu_aperture_is_available(), so that the driver can
> check whether the secure world supports the call before making it.
> 
> Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>

Acked-by: Bjorn Andersson <andersson@kernel.org>

Regards,
Bjorn

> ---
>  drivers/firmware/qcom/qcom_scm.c       | 7 +++++++
>  include/linux/firmware/qcom/qcom_scm.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
> index 030e4ba90812..f4f34b7dd0b2 100644
> --- a/drivers/firmware/qcom/qcom_scm.c
> +++ b/drivers/firmware/qcom/qcom_scm.c
> @@ -1941,6 +1941,13 @@ int qcom_scm_lmh_dcvsh(u32 payload_fn, u32 payload_reg, u32 payload_val,
>  }
>  EXPORT_SYMBOL_GPL(qcom_scm_lmh_dcvsh);
>  
> +bool qcom_scm_gpu_init_regs_is_available(void)
> +{
> +	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_GPU,
> +					    QCOM_SCM_SVC_GPU_INIT_REGS);
> +}
> +EXPORT_SYMBOL_GPL(qcom_scm_gpu_init_regs_is_available);
> +
>  int qcom_scm_gpu_init_regs(u32 gpu_req)
>  {
>  	struct qcom_scm_desc desc = {
> diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
> index a0a6bc0229c4..c9e88b2904e3 100644
> --- a/include/linux/firmware/qcom/qcom_scm.h
> +++ b/include/linux/firmware/qcom/qcom_scm.h
> @@ -131,6 +131,7 @@ bool qcom_scm_lmh_dcvsh_available(void);
>   */
>  #define QCOM_SCM_GPU_TSENSE_EN_REQ BIT(3)
>  
> +bool qcom_scm_gpu_init_regs_is_available(void);
>  int qcom_scm_gpu_init_regs(u32 gpu_req);
>  
>  int qcom_scm_shm_bridge_create(u64 pfn_and_ns_perm_flags,
> 
> -- 
> 2.34.1
> 
