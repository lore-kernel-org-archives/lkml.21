Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586176;
	b=CHgc6irxdS2j56ulcilT8qSidOu/xoaenguZJ+pg7tSDBpU8w6heRRDy4tB/7tIA9qEv
	 17Bb7t5Lfo2Ju+5CQ4rxPpO/9zrQcskZlznHZiL4L/GF5rvSGBDFAAy+Nli4ADp9Nz5GQ
	 O+cQ53/4SCJNcNL8C0uj5U8xMdCBhO8kl3B/eP5olY7KIWiZnIJWL1NFiqM0cTK86G4YA
	 xzggy7xnHvFDgIglCnidh55ixysZMj11cCG/xfIdH/E6sULdx5qFRc/ENy9Cndvlzfofg
	 HEhRrjBSoghK2A/QhpxO6YN/knXNq1mJqctPhk4yf16bn+34ACUw4yEw9+6/yUIPy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586176;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JfO5lUtnNWe3Ah/spmgIL9ZV/2WQUEjpjowaMp0nwBU=;
	b=f7SjLlRcDAyypB0TzDDbGkxr3i1WGyJiIzAmNx8CyV5Pqsza44Vcp947+sQ/6Z33TMRs
	 vPtInWFtf5gLN7HoSRinnp2IcDevxi+WI0LM6UsntcYt4au+4NOqtQkipyAuD5Ll+KVyw
	 kW0AyZfy2bJeRPHfo0bF8RnQa1P0atKM7ZydW3avepnFzVTHsiofVD+MC8v1GZCAJ+3d7
	 ZxtloWS9lVxaaOAaFiW1lqJUhG5gjjh0SKuNM308ERq9WtQ9XtfTFAx+dxJq1gFoKhYXg
	 hMtsML7vS7CmjBx21ALApgOvBIyEVnksmOvEVo/y0KWe/o4grqkxStwVK7kG+IC52Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="icbv/2L/";
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1860C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1860C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=icbv/2L/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Yl8FKz/CI0y2TnrHG1Vmq+WNmkK0pLmPpYwni9RzSoY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797586174; v=1; x=1798190974;
 b=icbv/2L/WUPMx2PXnC17tSQWM6nZDIp6Fv4xWvgPOvPkD0tkGzBI+hFhe+uOrO7BrhC28/zn
 TBQWgOca3Le5ygjNY5YsKBa+M//IZH2oZeRFgubbFc2BKNuUeb53zzLngqMnnRvgDRfhyVGGSdQ
 Y/LbLLAuk6J9iN98TEJXdHLM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4457c6d4963c14f5;
	Fri, 18 Dec 2026 09:29:33 +0000
X-Mizu-Trace-ID: 4457c6d4963c14f5
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a9838af-892d-4564-86c3-17fb8e047237@linux.dev>
Date: Fri, 18 Dec 2026 10:27:51 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF
 SoundWire machine
To: sravisar@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261218083903.776845-1-sravisar@amd.com>
 <20261218083903.776845-3-sravisar@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261218083903.776845-3-sravisar@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 09:38, sravisar@amd.com wrote:
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> The SOF SoundWire machine driver supports platforms with an RT721 SDCA
> codec, but the codec driver is not selected and has to be enabled
> separately in the kernel configuration.
> 
> Select the RT721 SDCA codec driver so that it is always built along
> with the SOF SoundWire machine driver, as is done for the other
> codecs it supports.
> 
> Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> ---
>  sound/soc/amd/acp/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
> index 08577dfaae9f2..a3bff14026826 100644
> --- a/sound/soc/amd/acp/Kconfig
> +++ b/sound/soc/amd/acp/Kconfig
> @@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
>  	select SND_SOC_RT715_SDW
>  	select SND_SOC_RT715_SDCA_SDW
>  	select SND_SOC_RT722_SDCA_SDW
> +	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA

nit-pick: can you keep the list sorted by increasing part numbers?

>  	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
>  	help
>  	  This option enables SOF sound card support for SoundWire enabled

