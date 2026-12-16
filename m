Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431397;
	b=eH74jnXU0wOcOOcFrgdD5b5revSwn1Oy2fGN5V9O5LSaIDVg1eiWLyl3aYGQc6oXR4/Z
	 H7VvuezDHJg0arulNXIUWHjEJn9RPqtYvkj4Lc+YnUBsPEtujNGzMUkE630cDt624r3VQ
	 Ut7JzUplogdjP9SikNFtordbqBgI8VrMqpgFo4msfCJYp2TDgJLeGV4yAQeH7Y4Zbmr2A
	 rz4ebLodNPwNiZ2vkji2XoB09HqNhzR0iSh5uVxzgNNiKAErM+AB4nTVvJEXMjTRXR7cN
	 Gd4z04bhXnGzkZmrmJaJ1vTtrNTjszGQHTWuVJ+N5VjnKck89EHct4BBnDtBct8qKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431397;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ql/W+k1b9R/jurCdOLt5BlQfW/JtAg4qyeafBQM1RWI=;
	b=knNthWIN+l1NtWNghS12+0d5AOmve/bdvFIJshlzfQnpRqgpvSJIhZgm47qk9L72DVLG
	 C7LJ7jGs0pHmgB5iFIvEpwWZjiUP7Qzfmnkz/Fnt2BVlNCXUPufzKi8whFBeSJaP3Cg1r
	 XYbiPjoo+i1SjtUq5FkOUE4Sz2cSyPhPfOxWZ1S5XbdwSu/kz/lluTpx+WmO+DvpZT1oR
	 bWo6dgO8M6A6LaUPUJ+swxjesXvTwQ5sstYyYlq1Mt0OnakRO+tjF+2eMk43xGG9Irif7
	 L4XVq4qf6WMqj++vp/zjm3bdvzuQx7H8jNQ1GeMvGLuj6v+DQkwA39H97P53kRY9WZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FDFYkN/a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B45606A31D;
	Wed, 16 Dec 2026 14:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDFYkN/a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69441F00936;
	Wed, 16 Dec 2026 14:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431396;
	bh=Ql/W+k1b9R/jurCdOLt5BlQfW/JtAg4qyeafBQM1RWI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FDFYkN/aa49Khy2F+eG7I2EwFhtTF7B2XVf5BgklIJXTw0HdMm+kwXizJDr/Qom89
	 EnHVPOiiAhe6D+EQ8s+adl7/kKHVROggsNhbl/UYRdaqKOcy97d9O0jMk3iN90uqns
	 +Qgpov4DrSQbMO/OHiE/+oOljQtC8Uklb4chPVuYLEbUIH7+qhdBCKgQQCmaBcXUn5
	 EznRhdyDJXcwYvobJTopbNgA2msEMffqyiRNb4XDaYVpCXI3caCwcx4hh5PUNKzCYI
	 DkV7rzUK9nCXfuPkBOB7R9Q7i6zx86urUBizsaWI6188nE3OUzUlnSnA6eUR6UthNR
	 QMFMsuwAmDE0w==
Date: Wed, 16 Dec 2026 22:09:26 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <ayKbltY-I09V7Oh2@xhacker>
References: <20261215130541.17085-1-jszhang@kernel.org>
 <20261215130541.17085-2-jszhang@kernel.org>
 <20261215-sprung-devourer-e269335e6e79@spud>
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
In-Reply-To: <20261215-sprung-devourer-e269335e6e79@spud>

On Tue, Dec 15, 2026 at 07:23:22PM +0000, Conor Dooley wrote:
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> pw-bot: not-applicable

Oops, thanks. You acked the dt-binding before, I added your ack
in v7. I missed the Ack in v8.
