Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044581;
	b=G+xDuCz4iLSTWwwdvTH/yFp4kqV01mixcpcJL1odklr9DxIrrDTafSLTh/1EqJCHGdcF
	 TcSyBwrnpEtqzsQbu7EXmVYtDYUywqnjA1V5W32zfoXq3jQSDKwDbrsNvyl9TryCh16SI
	 bLjawHpl8EMA+mpUWzBg2iMzUVG/PAlA8zyV/ywnYmrARO0VHYjPFveVNrQJfNemIfilQ
	 9hdDacUk/9eo20WoGoaNqgVEtYzZYfyVFXPqBc+8WDU/PduHjdXeB2OmPdHgtgwrMqA4Z
	 gAeM8W83wZAQfebe0ZWPMNOdUrWbvoanh4Rp/sZplarPHSYqgXpcWZwSBSttE0dZsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RDlOs7yIMkV352CIzhtfMNHO2Xjxw5qyb2PkZFEmNXQ=;
	b=JpKT2frCZis/UB/IGWROQz1baQbZl7bIs/janIp/riH5hyHzNahSG1TS0Xo/Awp1nlxF
	 F1itGvvujn6H+DYAti5nKtb/aH0mrJkY6EsBe4ni1L3R8DwBCdPEHUfOMqWHWDqEDV5Jy
	 nI/fxaDxkCaefyQysVllmdh7KaO5Y81wBKxBX77Cy9yxLaA6wsbxptlTjRu7aOH5IbKf/
	 F6FOf0YSIHUowE2aO/h6eU/6tbEAA0w6xCrsh23xL7slQJ4HD7hB1OvA7HhmmiWm6zPLn
	 Ej/pWvk/n+djRpEJBwbI/91G7Xu1kwpaGsmHKCRTFPr4PEvA25eseedkp7YLMcsro0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBik9wP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AFF606A31A;
	Wed, 23 Dec 2026 16:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBik9wP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7171F000D9;
	Wed, 23 Dec 2026 16:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044580;
	bh=RDlOs7yIMkV352CIzhtfMNHO2Xjxw5qyb2PkZFEmNXQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nBik9wP4oZzoauKdOUuAk8METpkrDdjudbLK/Ik5kEsd6Df8mD3So3R8zdFmGN2SX
	 z09SKzZ9PSo/mfC/Ju3zMPG/RvXMQZTUM11j4kkf9g6C7EypQOHRDDfGgf5cLUaCED
	 FPkAA4wfKF9asOktIzRPjxb0jjKkuoOaBE7V1laGw26Q7TVz9TEBZBbYMqrVryIAKL
	 ZuwmUPVSOpSqlfpluleC0Gfce/xSiPU+hZ62tx2XYbYksOarhlT98XSUyut8llQvZD
	 /UXx/lkHNt5M17UmIc7Xl/eyocP6yANozaXzerbJJuTbhQs7Q8JXCKAT8wnKNqoS/v
	 vAyIsWZusKh9w==
Date: Wed, 23 Dec 2026 08:49:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Cc: veltoscore@proton.me, Felix Fietkau <nbd@nbd.name>, Johannes Berg
 <johannes@sipsolutions.net>, Kalle Valo <kvalo@kernel.org>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, linux-wireless@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 2/2] wifi: mt7601u: add Access Point
 (AP) mode support
Message-ID: <20261223084939.7beeee79@kernel.org>
In-Reply-To: <20261224-mt7601u-ap-mode-v3-2-85e71a813470@proton.me>
References: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
	<20261224-mt7601u-ap-mode-v3-2-85e71a813470@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 00:02:57 +0800 Veltos-Core via B4 Relay wrote:
> - Expose BIT(NL80211_IFTYPE_AP) in wiphy->interface_modes. Intentionally
>   omit IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING because USB has no
>   hardware TBTT/beacondone interrupt to release buffered bc/mc frames
>   deterministically after a DTIM beacon.

This is why AP support is intentionally left out.

These USB chips are not suitable for AP use. Please point your LLM at
something else.

Nacked-by: Jakub Kicinski <kuba@kernel.org>
