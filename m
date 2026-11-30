Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047819;
	b=pk3M4NkvkZZ/5YLCiyeXDrdTBfmsABn0n3KWq1R57Wf1joJ69FEjgYEBg5xWo0cabiEE
	 8+cowuWi8Q5v0SCLWfeX4uV0djjcHiemWdiGYJ7BEvccNzimg3dFFHEw8IYRJa/uxfGEU
	 ph/9fOBsywHCwiUrcxzBPvtlBiOgjaWASh+5vX7+UMwI28nU3ollInsdTWtOJNmIj8fmQ
	 puTvWiRio113KZrtB2ccH+9MGDJHcJJ+zC8vXRBagRaAAR/FlhiAIwfZ7XxtKI9ZfbK2z
	 6lybXEck6ULOn8L7oBC7M9nTpuSH+IQXERAUTFd2kLtHMurd50C53ekGSs3KT8xzeTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=niD2wsMcuBCeNU7RVPS9SlrKmuxqOQk0d9b6mdLEv6Q=;
	b=W4XcMGIpuGEtbl1Kgy/Offkq7yx0QGljhPdmV0dVd6pi374259IFr92UXFHuy5LOR7sj
	 KrcR6XCo75LoPbsj54EUX+mQLRgrBBrg8kgDQ7bZQQ5HVsdKJvejIT/yOnOqi4x3BKwsO
	 +nWr8gI38REokekXm+/2F/mj2+SB4iGOarhPU3pQI52iSIDe22K8d25dQ5UsTTJS+aU9Z
	 6guEUMis7j9n43Ue/+Z51PQP4Lfpv2wv/9cshfMfULvCgxqloaqe1qhGREzL60FVGrXVq
	 77uZ0fIWZlCI5eoRiY50S8foOzVloHfvYj9RCELnPqy0yQ7l4CGiNGwPLPorukuaV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LmvWq/9E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08537606A31C;
	Mon, 30 Nov 2026 14:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmvWq/9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2DDA1F00896;
	Mon, 30 Nov 2026 14:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047818;
	bh=niD2wsMcuBCeNU7RVPS9SlrKmuxqOQk0d9b6mdLEv6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LmvWq/9EhlPuA6qFYGT7dVjRJ0EsS3eATj3MYesYRkTlK+TpLE6UMBpsyxCiA7N08
	 P9drraU53GWVWveJXclS3WpG5J5rWEUz6rq0B0PQz290r51OdH6G/cy1YBvQ/ZLnDD
	 JavfQXJqfS5H1lOX/3n2QK5xLPIxQsqJExwlfRcyNU5SsY24HQmeyoEtEV+xalg4sC
	 4QPykJxTCjDaWNFqJ6Dwvu+eBPya8McZ4/rozb9gf4BRVeIDwEWieJyVgGn3Vh/SUx
	 wI/Rpvcvw3w26JsNIakMGv0D837dn7p/tmvFWkOVBxZ+UHJNEEQ7+PIecucH5L+sva
	 ZPwc18XaytQJA==
Date: Mon, 30 Nov 2026 15:10:13 +0100
From: Benjamin Tissoires <bentiss@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Dmitry Antipov <dmanti@microsoft.com>, 
	Dmitry Antipov <dmantipov@yandex.ru>, Jarrett Schultz <jaschultz@microsoft.com>, 
	Jingyuan Liang <jingyliang@chromium.org>, Benjamin Tissoires <benjamin.tissoires@redhat.com>, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the hid tree
Message-ID: <aw2BkMEPj9umiu2Z@beelink>
References: <aw13iNLdNgERMTe5@sirena.org.uk>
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
In-Reply-To: <aw13iNLdNgERMTe5@sirena.org.uk>

On Nov 30 2026, Mark Brown wrote:
> Commits
> 
>   2fd9dcb0aeb85 ("HID: spi-hid: add device tree support for HID over SPI")
>   5650fa1193f20 ("HID: Add BUS_SPI support and define HID_SPI_DEVICE macro")
>   13e66e46f131f ("Documentation: Correction in HID output_report callback description.")
> 
> are missing a Signed-off-by from their authors

Oops, sorry, I missed that.

Looking at the history (the initial series dates way back), it seems
even the very first submission is missing the SoB from Jarrett:
https://lore.kernel.org/linux-input/20220707165902.3184-2-jaschultzMS@gmail.com/

(not sure if Dmitry and Jarrett are still working at microsoft).

Dmitry, can you reach out to Jarrett? If not, we'll have to change the
original author, as the very initial SoB is from you, Dmitry, not
Jarrett.

Meanwhile, I'm going to drop the series from for-next.

Cheers,
Benjamin


