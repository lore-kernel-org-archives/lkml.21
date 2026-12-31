Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722448;
	b=oTJuAh/NfrwwkzpoY5ZPxiJbP239iBDY933gU0eQ0t8wTLU1qyF2sqyBHNnq2UUC9u54
	 nP5a1Es5AwmkznNNMfkKHvYKTmS+RxliAzxoiEDeU1FHQPPPxx18kU9t3uznWGn0JiRya
	 7ZmfeD1IK2p0pCYkqJpMRxLEl/Ba5iwBwBipLYfynOluPFSmAWPVlVt4WZprnbW2nHOB6
	 9CBeo8c7jR8wwuIbj/yunvcstGyPOMo/Kak7LOl4leQNNra1BTBUcs+bclqKDU10Iw+DM
	 1Nm2cCmK2ICYAdhCvvuX/WK6l7bSJUh+rRk1tnrPuGVNqERKK3GfYnL+H6nOsyPD7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722448;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vqQKe7anz89H1k7yA7HMlG5i6HosL4sp6/i0Z/kZVXU=;
	b=e5au++4VkDPEFhlQuyjjaDiog3o0ouI90pxAO5UhrLADvcs5wspsiCJbp8hDnPq+HBz+
	 iW4m0pYGuE/bEszMMhVVq7CO+za0REeu5i5yL9PwDxlf3KwnkmawlGtKurCzUPPkLHtRH
	 7hTawxqgWz6mer1dVjw8+/wWnXXsk69G2fiVBVsui3Gqe/StstWuKRYjUiCmpOL5WTfAV
	 W9D2i29BzzptS55PlPjKbaduZ+Hu8/BljfKJx/Q1d2JOqksUl7c66QPIniYQbzM8a/BMt
	 PulQ962I5DKGlikdSXZr1G96O5GldkqfguNMdrvleZ1tEDeTxYVspxKjLrFIgRsrUbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474D3606A683;
	Thu, 31 Dec 2026 13:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474D3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id C745720076;
	Thu, 31 Dec 2026 13:07:20 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Thu, 31 Dec 2026 15:06:45 +0200
Message-ID: <20261231130658.16355-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com> <20261230151352.19935-1-erik.inkinen@erikinkinen.fi> <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Dear Roman,

Thank you for clarifying. I used scripts/get_maintainer.pl and put
ChiYuan Huang and the Devicetree maintainers in Cc. I understand your
point about addressing the binding patch to them directly. The
phones were indeed running our staging kernels.

> If I understand correctly,
> the indicator driver failure shouldn't prevent other parts of PMIC
> working?

Correct. In the UML test, the MT6370 parent and the flash driver both
remained bound when the indicator probe failed with -EINVAL.

Krzysztof pointed out that the controller is present even when no
LEDs are connected. I propose keeping the indicator node enabled with
no LED children and handling that case in the RGB driver. That way,
we no longer depend on the kernel retaining disabled nodes.

Best regards,
Erik Inkinen
