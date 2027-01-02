Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888613;
	b=4dfdeajgOPFNuFcZVev8Xv6ME52aQV6fIJWluWQqomXhZEGuU0sTQrey3oYWOh2VidHb
	 UJwKifkJeAvYhManAJVDPg9aSvRABaBCfDZwFNyFO7uB5Ped8y0PNQD2F+5I71SUM6tuF
	 NcOasu8YAvJdfYTGtx1S9vI84nYlDoLR9sCR9aZlDn5u1NWN1Gs+wRCk944vD0hvMyOsE
	 LyfPpf9vAQTijfx7txKzPA/d8xwqJuu4AKnoSItb5fkuo33ceRUTZfYwTVjev3W2sPUtB
	 RCfRYkItw8XlWB3UlxnoAQldYKe8reHVDEAhPGI6S+oWx3jVlokpIm1fKT2aGBz9ZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888613;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gxRe3ghImYdzqMOWyJ40ixDuFttu8shnTww9Hx1kYY8=;
	b=WMOfwSxZTnDo/Pva7GdKPZsNj0LvA26fOyPO65Lkr6L1JVHfCEL/AC5b5dItBpuBTPXj
	 g0JTTC5TISI5NQ2nxW0n8Ibx/EpzfhqFMX2gZtkFcM6okiKLoCfHJ8lpRroJcRsz/rql1
	 iVQfE1fiR0LRGxa6xvKWNzmpt5qxP9ZQ03QZI335DmGDINlPIA80lW80a92cz09opu4/b
	 FAEBOtW2qcfDgXah+nuo4fEN3DF+wLdnHgLhLnzpyt29mFaqlpPeihTFFQdm/AszpvmrO
	 K/6tfl8I5Q0LQJt4sXZhIvP9amd3hWHxgYJhJNaBLHoi72XfqISb0zb8fLTZkWL9CBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDnP3lmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C367606A31F;
	Sat,  2 Jan 2027 11:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDnP3lmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066151F000C4;
	Sat,  2 Jan 2027 11:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888613;
	bh=gxRe3ghImYdzqMOWyJ40ixDuFttu8shnTww9Hx1kYY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mDnP3lmynf975HxcZ1K9hM/50BdM8JjoQFDkgn7rgKSwKwkvt4APG0IWRj/+79bfX
	 NkPodlvZpy5G5bHN4DFdBejMaZ6kfTSfq5bBPrk8VX14afbx61ommRZovIxG2JO9IG
	 Q6b4sIbBN3WdvVKZfE/E3pI4G375vVX8Qmbeqnv1M3HAwceR3y0KlxCQmUbY65FJoT
	 3PLFoJ/D4SLyx3+VaN7xW1He9HMNjr3ZCOE4WS9RnuauLDn7K0qn0Y6A6ydBsVbQGr
	 3N1MVzxREEjKdJ/ps8GhDVaG1aqmfUuEpV/LhBNZdX2ykYmBuO2gYpXMPImo1551z+
	 tIkZFwgpiMHGA==
Date: Sat, 2 Jan 2027 12:16:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: HaiFeng Zhang <3168522529@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: rockchip: add support for the Firefly
 AIO-3399C
Message-ID: <20270102-inscrutable-juicy-serpent-7acf8a@quoll>
References: <20270102042755.113414-1-3168522529@qq.com>
 <tencent_8BC5DF082AA729787B337CB6E0014304FF05@qq.com>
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
In-Reply-To: <tencent_8BC5DF082AA729787B337CB6E0014304FF05@qq.com>

On Sat, Jan 02, 2027 at 12:27:55PM +0800, HaiFeng Zhang wrote:
> Add a device tree for the Firefly AIO-3399C board, an RK3399 based
> board from Firefly.
> 
> The board is largely compatible with the Firefly-RK3399 and reuses
> rk3399-firefly.dtsi. Compared to that, the AIO-3399C needs:
> 
>   - a fixed regulator for the USB hub enable (GPIO1_A0) and the USB
>     host supply on GPIO4_D5, with the hub power pins driven high;
>   - the suspend voltage selector of vdd_cpu_b set;
>   - i2c7 enabled at 400 kHz for the external connector;
>   - GPIO1_C6 (hp-con) hogged high, which is required for the analog
>     audio path on this board.
> 
> Tested: UART, eMMC (HS400), USB host, GMAC, audio (RT5640).

There is no such tag, please do not add custom tags.


Best regards,
Krzysztof

