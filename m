Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679404;
	b=M9gJWVan/AjKgJKI5OL2jvfFdjTmziLv5iJiiJEpIJkYRrsLQPGSswge5jGRCBx9wCMx
	 iuRhszIqCed93KzpN+JI+hz01Fz71RnV8FU7wskawt+62TC2UEVmUCaK0Tq3NSeEW5cuo
	 pvxoM86rrk0zyHVl3cky1uQMJWFauAGKqZbAzz3S5tDH0/vs+x92XhQ/Mc3Qu1PTShSU0
	 I8FjiEuVq8+vxmhIXmS5sXblJdfYB1tsd0AeIYaC/36LqedKHhzMl7qfR6q7rcXXgXzfx
	 a1m8PKWAsK6XNH35T4jMnYNKRXrt6BkIEi/eoenxqjuqO92CgbxkHLZf9KU+9LkIlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NyUkjo1pFez4O8xp1G/ZeB+wk5ANSfKZBGo7Yt77yuE=;
	b=gLyFCSW9UaON/l/9un4IscXZ1DHc3630R58Vpb2zdBIxb2UE47031beZaqIWjUDWcCtM
	 1B/Wv1jFc3X+AWm5911ik7L8vMT2lyCXNhakqnpzl+hSu8uyn/1FzqhfkSXyVh3mGC6gy
	 aLu5EOCwenk9yahiFVdYHrLgxDf5lS7ik1uqjrDmb9J9ByUmq4wab9BxLkXiMo69+cVl3
	 GDzSO2TdP6kGJpXQC938xdIQM0sswl3dO8ueZ+tMMOGiuKbN7om5r/2wDEKrA/ScnS44u
	 w1i+p+GtKSCd3Hdn2TcTIIBmhSJVIIUiWaDlMDuG/9Jt/enreaovK0krdTPmHFiC1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGdk7c5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2460B606A31C;
	Mon,  7 Dec 2026 21:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGdk7c5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F8E1F00936;
	Mon,  7 Dec 2026 21:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679404;
	bh=NyUkjo1pFez4O8xp1G/ZeB+wk5ANSfKZBGo7Yt77yuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oGdk7c5AkEIAbUMy9jDrgcp5rYHvl9ddFSMRZUuLz925bhT3HLe18Fpf/FNFCI4I+
	 e94F5ErxlftaqouwGFzMaBLn9rGpiL6x8jVPHCOKXrOd+KubCVtXnK/l1xKNGlIdZU
	 K2kOYJACF2wwtdqQXlHb/9MgDHC80VZtZkVqkHWfSZcALYVm4P4OhCRxcNLrN8m/4L
	 ltknQORYNiq/5Sw+ic3gaJSZtzwD+9nhgZFOUVcPOiQnns0blSI/vxN1+zfPD8gPsS
	 9TezBkWEtbxga9K1vw+2j0LwOFmySXvVLj9diZX92DVM1kBQheHxy098ZjEFJCcoBD
	 6pJGFxka1qQFQ==
Date: Mon, 7 Dec 2026 15:36:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH ath-next 5/9] dt-bindings: net: wireless: add QCA6006
 binding
Message-ID: <179667940140.3396522.5099975770619107069.robh@kernel.org>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
 <20261130095042.41330-6-pepe.schlehofer@gmail.com>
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
In-Reply-To: <20261130095042.41330-6-pepe.schlehofer@gmail.com>


On Mon, 30 Nov 2026 10:50:38 +0100, Josef Schlehofer wrote:
> Describe the QCA6006 (AR6006 hw1.1) USB wireless chip as a USB device
> node, so a board can give it a MAC address and an ieee80211-freq-limit.
> The Xiaomi AIoT AC2350 router needs both. Its QCA6006 has only a
> 2.4 GHz front end, and its board data carries the Atheros default MAC
> address.
> 
> The compatible follows usb-device.yaml, with VID and PID in lower case
> and leading zeroes suppressed. The common wireless properties come
> from wireless-controller.yaml.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
>  .../bindings/net/wireless/qcom,qca6006.yaml   | 56 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

