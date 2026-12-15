Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358631;
	b=QoPvO5NZlX5GExY9WEjOHZBgqEZNIdeGq5GD1uOUnLFx93KcVsYNiKX5r1vRdTRiQzJN
	 PkvfR2ldpNNukSaarRJoSITlTP78KnqhZ1sfSgA0DNS5d2KxZxOhuDAVBAINdUUQZiIe1
	 7WsqP21e0fL233781TcgqUvSpmqWOw3+/prIEwQO2YrrukIfmX/W+a5Z+nrmdU+xZttyT
	 hXsAalBGSiznXWBEyKDOuFI65YZubUFixrn5BxkuLE81f9gB9jrTMngyQs7f0wRfCw0Jl
	 SQjeSWRNLNeK0nlOKb6CU6Q3szVeNXeyYQ0rf5u/NAxDXqHDNB87TOsgGyepw1WKOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358631;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=;
	b=Zr9Oo6FFGBaAn12fJlWASs4wfrHZctUE3UA2N6s0R87irGu+f5xTvaNUEQ24aLGuMDns
	 +elTnG3lBGgOsOn5q8lsD9nV0w/l4H6naamxSQuFNDuxrH0DiPPfArpBx12qvCWbnAqc8
	 P6ML7dVcUyXk6WnW1BziSGH/NhiczFBGkQTDgB3c+mSGlVwCil2f5SSBdQa5lp8jMfD/j
	 ZELcIxRu5p5zOHaNZLchcMhT7qok75J9vK4fCJYicN+2gWP+yTWvlSzuNfEtJ3fdLqYsS
	 MjICLEe+xZm8+U1ptc/8QOMsHcT/fwxoN7cHNUbAD6SLq6QerPLbyIa22zFZ93WkCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778D0606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37091F00936;
	Tue, 15 Dec 2026 18:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358631;
	bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YkO7zfJQu3B67WeWK3TTlXQB8FV+F9pSpS4jjxz2V3KdnPKjYv47fls3YqSKWqtqq
	 af+auDoCLvrNhHDAbt56Pz3Og8KygKICjaK584A5YldhOpDM1+hEe0i75mZL+cxV84
	 Tl2fRqFO7wUto6+oM3/7iVV8J2kzLyhL/8k1BS3sqoA/B7F4u/wPxfBrMy4W9ADLDS
	 J5J5YoW1nnSxZaNup2REDJV8f11WDNfW74uBLubRDpWl+PValv7fQ8wpUFXI4PnLih
	 o0HpI5tc2p1JHii0X2GML/X1UjKAXjXWWkUQz328cDaaOvYx3Zx905r3sMPIwMYhyJ
	 RwJo7FGgREmsQ==
Message-ID: <8f0537dd-b1fa-4b91-aa7d-3cbbe32f42ad@kernel.org>
Date: Tue, 15 Dec 2026 19:17:04 +0100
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
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
To: Ioana Ciornei <ioana.ciornei@nxp.com>, Josua Mayer <josua@solid-run.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Haiying Wang <haiying.wang@nxp.com>, Stuart Yoder <stuart.yoder@nxp.com>,
 Roy Pledge <Roy.Pledge@nxp.com>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
 <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 15/12/2026 à 17:36, Ioana Ciornei a écrit :
> On Mon, Dec 14, 2026 at 12:41:56PM +0100, Josua Mayer wrote:
>> dpaa2_io_service_register() adds the notification context to the DPIO's
>> list before enabling CDAN generation. If enabling fails, the error is
>> returned with the context still on the list. Callers such as
>> dpaa2_eth_setup_dpio() then free the channel that embeds the context,
>> leaving a dangling list entry that later list operations write through.
>>
>> Remove the context from the list when enabling CDAN generation fails.
>>
>> Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
>> Assisted-by: LLM

This is outdated, see commit 1e035297ffda ("docs: remove Assisted-by 
references")

I will remove it while applying.

>> Signed-off-by: Josua Mayer <josua@solid-run.com>
> 
> Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>
> 

