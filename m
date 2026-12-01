Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094165;
	b=qKkNcDS35XhFqxJZ1ypUlqlt70PDAmUe7o4VGf4+gA9zr8kh5rDM8KQ0YVS8k8EIkpPO
	 Szmp6a+IOUbSbU+C4vBlMwzibujnJn04oN2cpJDQMeW+eH5B2sL+2/v6iADRwjKA1cI2x
	 ZFbs0dNQZn8W1nwXr90T13ibf0AeGSeoSP8O63qjuZg47umHhjcpJCcAhUF+u9pz/9j33
	 8DMEACD3E/okkxZky/2Dq46bwQ9nOWymuf46wq36GLGrxFprKxGfaSUqRhwudpUrkSUlC
	 65AaCpzEkJgOxd48qF+Un2Q5KwsZOqe/wodiVlcdQFl0wT4yJmMBSwT0TaiGetsc+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XlBLcFJeMb4R/b9DJSZTgjmp1IZkUU7O3v+tAZ8w8EI=;
	b=k+46/O5lOYs0CttN829doReJ//U3/WZpReClDtNH2Zq4nGc+eyA1ZFnzMurkgZWfcEEv
	 W8yw55AITYj0Jqv3fZpuqk5E5XZX/FhnEFFJuXcjCcqEfuX4u3XAPhLr/IKod1HAcE2hY
	 vv3+UQ9pSxx7BeY+MYkrB4/gBJIKscMB57/tuRn0FudVcLEZXLwrJ/rrIrifQ5Xg2R8fH
	 PGPSnoHc37kquwj5Z4V5rwLuYcPasE3Snib7fNuUU0PosDHgkHeZdJC+i9ROAQuOV6z3b
	 fZFcb2EJScivYA8kPd5zvq+ay+5hTr2UnEvvmrCeV/7Jck8f1pIXpNhAMZCp8TTZYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ep5szvug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F50606A31A;
	Tue,  1 Dec 2026 03:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ep5szvug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9E11F00893;
	Tue,  1 Dec 2026 03:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094165;
	bh=XlBLcFJeMb4R/b9DJSZTgjmp1IZkUU7O3v+tAZ8w8EI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ep5szvugRdLp/a+P778NH3iUzNDVpTHw/JWA3JCoU0oIAEyOC0rIZqknFRH98Mg2i
	 CxveKZPi4Q0cMnymhZKdlvSKKqlcxXnW9jnstEKZV9W8SOLrdxc6IXbHfky3uLaNfV
	 Qr8lKQALfLVaFpnd3PY+Etwhn6YjJUlnCy+ii0FKo4nxWE63RVO1+S6cBRARf42GiU
	 /jfEcjEDhyKoTF1K4TwrXTPnZ63b/KeyHge5ZGsxKbF3blm0nBeXZ8CUBcJhQ4lIiO
	 zkUiHm1fK9/al2jj1hZ0qyTbD+hLMRqYoI6ONelX8DFocxfRUwN+tMWdS7eQS6yWRg
	 9LOKzcG2nqzUw==
Date: Mon, 30 Nov 2026 21:02:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: =?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-mediatek@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Jens Emil Schulz =?iso-8859-1?Q?=D8stergaard?= <jensemil.schulzostergaard@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	John Crispin <john@phrozen.org>, UNGLinuxDriver@microchip.com,
	Daniel Golle <daniel@makrotopia.org>, linux-kernel@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
	Marek Vasut <marex@denx.de>, Conor Dooley <conor+dt@kernel.org>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Hauke Mehrtens <hauke@hauke-m.de>, DENG Qingfang <dqfext@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Woojung Huh <woojung.huh@microchip.com>
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: dsa: nxp,sja1105:
 Properly apply ports up to 11th port
Message-ID: <179609416219.4035596.12043024099927951818.robh@kernel.org>
References: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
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
In-Reply-To: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>


On Sun, 22 Nov 2026 17:09:08 +0100, Krzysztof Kozlowski wrote:
> nxp,sja1110 devices have up to 11 ports in DTS (highest port@a), so the
> pattern was missing applying schema to the last one.  Fix this by
> dropping the unit address from the pattern completely and adding proper
> constrain on the 'reg' property, so child nodes beyond port@a will be
> properly flagged as incorrect.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/net/dsa/nxp,sja1105.yaml | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

