Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745800;
	b=X7Gt7mIK5Lzz+1yO6XYYUBQbfbaqDq7BZtBU1PQ//6w+8Pv16c3Pfrtr9n53lELUxYjQ
	 2lhgykx1jpej9oYbtFhMwI4S2KBKc4aM+uErum2Z/htH91vsoT5Hzz8ZVtjm8EYuIdpUh
	 IbC4JvLqAFL/4PXAZLIajTPIIvKRDf2DFXgne92z6Cj2IE66cnuxmcrWDN7ss13nx8TFU
	 iv6k4X2c4Uy5C4fMEajRmhIZe7jegXuVV4C4RnbZ+0s/bwAZcqCoYv4ZgzHmwloPSJDuS
	 b13Sijt+1MJ4b58hDQ1c5HyH57wWsg43WIL9eO+IHL3ww/jrdZ4YN8A52CAT0jy+5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WZpzfB6b5vj+JW+Ixl+Tk5cjvd7OEUL00LX76YIlKzQ=;
	b=5Ee/wj6mjuesF/58+MOZ6koqic1AX9qJd6xfMfsx3KsT/HjXXVSRyLhTvoHQQmXqth9q
	 +wz7ALsGvs6j+BbGvjsjaqH4wFxezq+yM9eC4PaM33x86Nyc67SbCC8q6dj6MABruPYP7
	 YRCQp6LHx+q/C3eotLqsfAOZ/DamWF8Kj+RQDhIlip/EX/+PgCRlQFIPe3qtOKseWt4CM
	 s7vOfTNMmlaETVOcIPMMP3vQfBo4zI+Zo0FxwBX0CTRA537AbhMCGrb2nuoj+fMMFCv1P
	 n+eQHrNFNR8f65RERnSNICVxz5KiQtDCyvMH7zfEp6tfF+l857vk4hZM0IUExjFIxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJrIn7U9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA30D606A338;
	Tue,  8 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJrIn7U9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9A21F0092B;
	Tue,  8 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745800;
	bh=WZpzfB6b5vj+JW+Ixl+Tk5cjvd7OEUL00LX76YIlKzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cJrIn7U96iXPAr7e94mmKmH4giV5+UNYd1G4gkdem7DSjdHn8trh6aGpiu6Q2E0vf
	 qxzrQnHYVOI49IiWlZPsXMcoOrqq9IhMmAPtjDWgBwP0g+Eunnowev7n0tAYflPZIv
	 jTVy/pteaXQ2eBem+ZVcI+he9pkOR98gW21WfFZlK7kmHqD/rh+ZJ3RZe+xbUmQYWt
	 TSYWJtOiq4+H5U6y84JOQIdwBeLmWPBl1TD5kgHAybp94yMKhaj1kWaLNJ3XPkEihF
	 0dByxMQ1uLnJHzMoSy9QKhDRtWxXUpcCm7RYGtJfsT5giUrP97wC4i+UCBCsx+ByGS
	 c67CZ2NKdJiJg==
Date: Tue, 8 Dec 2026 10:03:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: linux-mediatek@lists.infradead.org, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@collabora.com, Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
Message-ID: <179674579768.429712.13868961360710636282.robh@kernel.org>
References: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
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
In-Reply-To: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>


On Tue, 01 Dec 2026 08:53:01 +0100, Louis-Alexis Eyraud wrote:
> Add compatible for XS-PHY IP found on MT8189 SoC
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

