Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911451;
	b=e7hW9KVW3GvSkt+66v506h7mgA6xiuS+8FJXqk40CSw3pVI/TVT3H5+IY3LcDTrAyRTA
	 v2lI69H6PHUAWDqWzJ2WVBzgkWG6bNwlpKMrSe3WusgahkQGtcsMdlwrr+aIzR7YKdm3U
	 fGhR0zsmBJ5oZX9xjXl9yJS9gCfmqDwVCGHXJTg5YdpBr6wCt3wn1y8y1HXY8KNNj5qPj
	 3Z83f1TEVQO0BazGiceIppyv65FTUZ9uuVa8eNhG5LMuiL9Z/OVR4LNrLB3c0a1RzeBRM
	 cy/UfyqDVmXfHbWYIvMlzjDbh4Ss/bGbpRt9TWFnm3QKB3v/p3IRDr9rckbDpSNJDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911451;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ufmUNtuObiEzr1nmRfc7sP+nhxG9CQdpK4ZanFWJeJk=;
	b=1TWPwfXoXJnx2q4nTgIp5edho9RY9mWM/EOurhvWlouW6GL0vcIwU/e7/mDIj/OWJPgf
	 lTkoyinFEPudbwjccF92h2sleVvAqsSHfOufjJSnS3FQCmTLj7tJi8okA3gLr2EEqSy/0
	 xmK6jvGXKUiqYED8UUfH6TE9XnTAIsVpvGi07c1ejNqSDLyX3dW9XcsaUi9/oZ1rLTZEM
	 NP7J939nt8AajWAt+42Abfdnoj/ZTYv2cYXd7TsKof3+qhUl6RORnVP6kxr3A7LxrpWFC
	 gAIypCia0lytZkKgV1IkA92NZBIIzUU7F+Ho7o2yKkS6i42BpHsvL9Mdho5gfvZXh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmMtO8fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C766606A325;
	Thu, 10 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmMtO8fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFE01F00936;
	Thu, 10 Dec 2026 14:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911451;
	bh=ufmUNtuObiEzr1nmRfc7sP+nhxG9CQdpK4ZanFWJeJk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YmMtO8fDlqTR088kUEe/TVwFrBadN5kWsBvx7VwXfNFVxXcZ6PJFpgmApudzc7cNB
	 1aDJeGZnBOiodUPy+QYzLhoo4XnC6LXLSu+dy6qBovRzJYp30WrFrZ2+QSd8T0Cbc7
	 alp7m5ub5wujYSbKtLCMLzU9JuAf7ZMxvwAF4Usdw/UdvM8OyUVuRJzXXWDa8Gd12b
	 SpWhFowaxDFfGtAmIxPRWHxm30UnOfRwh1OmPoOZ4vSeZCjIX1KYVojsANOC4ENsV7
	 lGGGbj+gZOGwlRWJIZSZPXjl+bRjNFeNGEzF9SJCKmN3n6Xmnf37vuiXhLEB6la7GT
	 +HAswJ4PlCt9w==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 1/2] regulator: dt-bindings: Document MediaTek
 MT6373 PMIC Regulators
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
Date: Thu, 10 Dec 2026 14:04:06 +0000
Message-Id: <179691144689.176092.3311439368049187803.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=358; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EPniUu81lkD6gwu8plTDLsmebSLeF4sxO5+W9TgrY3M=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNoYr5TDVrOV8axv49Fnc2599sj5T5NtVb528Nt334
 52q5duNO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARxaeMDL0L8n+eP/P2yprq
 pqz2+zWP6rZv+Kggwd7jFe+1fPeS2zIMf6W7KpI6eJdkt+/QNtvmIbVsovJLLmbzucIOK58+PVf
 KxwQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add bindings for the regulators found in the MediaTek MT6363 PMIC,
> usually found in board designs using the MT6991 Dimensity 9400 and
> on MT8196 Kompanio SoC for Chromebooks, along with the MT6316 and
> MT6363 PMICs.

> +required:
> +  - compatible
> +  - reg

The driver says interrupts are mandatory.

-- 
Mark Brown <broonie@kernel.org>
