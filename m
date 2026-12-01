Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093560;
	b=lDkFJalls+Lz0/jhXgITOqNi5zJttJP0Qxs2fPXPi+ndOJulLpSYvpVrE23zQe7vpfkB
	 s7Tr4MyXinU6mKdsgUUl+L6z/nktC1NHPfbyqWRUeyGFzgyHMXasvMeSxys+L3CaCR7Lt
	 KusWcSr+68gZJ7mDY62lTTGhbg+UObjjwGLeAuFILXCaKW2fYBZBdFmV1g+2olcAgk8VZ
	 LfJbAc03AuC0Es+wVC54b6hqqNI5OFMZNIG9t1rGDnpQWJ8WP/8SZj1rPyd9V79NEbdlw
	 /ttta7ZR3yTeDH8LPdT68e/vJbtxxouABcQ9HNP1Po47GPQfHZXnSLt0WXRzOCQGcVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gt8gePihxxoHwY3Juc/PLrUs6XaJbZBdiaGF0mu83dc=;
	b=1eAYKZOkYdHk/yeasBx6GlgFdNW0vP4ehrrmNa8XPP3FYi4HYY8bUW3OWFGLUrK+SHl3
	 OYAyqLdsbJZkSYfUI5QG+ufJkdcAiFVKuaPpxfDXmjsA1JDWrbWXtKZL89TzCvtn8CYi0
	 erE0aKXt3jHQyXkND5kQRTwbKYi93b5llv8/am92Bg0CysDlb+u/x92Wm4usXjF+gxx9+
	 C2oALYB0YPyd9svkUw6W8jkclWgilVW0sLxLDQn6HXYo4PuNKYhKpvf8ZFm1d50NctV8K
	 v2iO7xgo9nV6cpvXQxlM+kexYKhwTPpuLh7RwcZtd6MT6mjKqckHwnjeHIrDLIJMuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFp8scBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C0E606A31A;
	Tue,  1 Dec 2026 02:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFp8scBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8311F00897;
	Tue,  1 Dec 2026 02:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093559;
	bh=gt8gePihxxoHwY3Juc/PLrUs6XaJbZBdiaGF0mu83dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NFp8scBrNJG7HbbgF5hYi5MLg6OKW90tdinCWauqqhDU7QhENZyJWNFTFx0f5Z5P3
	 5Wy+jujyHz5wl5798dyHQ5QFacbTJ9TB2g5RUuTqbZwxHeaYGVyLITDGxfPOB+FU1S
	 qCsaz/940O/NNbKLbq2H71DQD94RLF90gyv1FBDBVFHSUK6i37QKfF2nfYA5We1DNR
	 WtfLLKdBx27hf2efNtCSrNoYVNAw+qeN5Q2Jwh2Y/7RDN9I5SzkHP5mHFCKiZLHHuS
	 gHnQ41ydJH40W+eJ1GgNtXVewkxw32KHNMiQrTW1VXHhYg98SQ4LwicSSDb5rw6cGE
	 W+/qSeiDu24KA==
Date: Mon, 30 Nov 2026 20:52:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vitor Soares <ivitro@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, ath12k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>, linux-kernel@vger.kernel.org,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] dt-bindings: wireless: ath12k: Make WCN7850 supplies
 optional
Message-ID: <179609355655.4014732.1808063728783682256.robh@kernel.org>
References: <20261117174154.549590-4-ivitro@gmail.com>
 <20261117174154.549590-5-ivitro@gmail.com>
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
In-Reply-To: <20261117174154.549590-5-ivitro@gmail.com>


On Tue, 17 Nov 2026 17:41:55 +0000, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> The binding requires all nine WCN7850 power inputs. This matches designs
> where the chip is placed on the board and its rails come from the
> WCN7850 PMU described in DT.
> 
> WCN7850 is also used in modules, such as the Silex SX-PCEBE, where the
> PMU and its rails are on the module and powered from the slot. None of
> these supplies are connected to the host, so there is nothing to
> describe. The DT node is still needed to set qcom,calibration-variant.
> 
> When the binding was introduced, it was agreed that the supplies can
> be made optional for cases such as M.2 boards once the need arises [1].
> 
> Make the supplies optional. Keep requiring all of them once any is
> present, so designs using the PMU are validated as before.
> 
> Link: https://lore.kernel.org/all/87ikyenx5c.fsf@kernel.org/ [1]
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> ---
>  .../bindings/net/wireless/qcom,ath12k.yaml    | 33 ++++++++++++++-----
>  1 file changed, 24 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

