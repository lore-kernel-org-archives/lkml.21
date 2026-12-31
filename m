Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722450;
	b=vJ69Q2Du7nThXXPV9Ab2zMKTSfDHBtwRnVf4LAlKYG3v9OlocYQ79CFISC9AH6qlNVa1
	 C4mr+ri0C03+VapGMBgxk/KIK+DQBqcS5BjFnlLODRY8KAHPvB1kL6PBORTkI7ZBPFuvA
	 Mq1doMWEZ73LqmBnl1oFd2hoqrNKTEqo5GKa9M7f4DinCCo+Jy4Mw0n0O4LurvPI8TAza
	 IBXYi+Qjd7gZXR/Ium5EWe2OTKQqt5cXBONEWrYqwmAFUZCrlDaGvllP6YIMDvwRwmXDE
	 GrogHYfbK9n2WcTANXbvcjNIXQmOqjW7Vz7DqyLcL3JjiotpsGXEnnyvnfuh8XwCSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722450;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9L/CwYa97dT9qJSlkDHhavZt5WEBT4H6p1y+2pI2WoU=;
	b=vj6OWnP8NAnl5QxE7jq/Koa4enJF1z4LszLJZHTeYCcIfqLPYQalMACoZmV1lMfOkS5r
	 MoWbbExxilPARpL+Ou1/OXp8OclKuu5mptElRKql/L1mt/Fd91rbUGfPq/lV9yvQ2GiQe
	 p0u7Fs8pErB1haCgHgSJ9+KZpCeqg/Jo6XgsbO5F95v7nvtRh+mxcfbJUiBINr2C1uA6+
	 KIhjBCOxVJnv8n2506O+RnIg+Q295AudQw3ri7pq06CiFeD1Ahn/roZMqqWrDiSFuB0pu
	 RKc53NAzn2xxjA26Dv/k02e6Eid7UcSypcsXGOl3N/7wWvBkhVqpEEzMdBRbdBEJ0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10169606A692;
	Thu, 31 Dec 2026 13:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10169606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 9807D200C7;
	Thu, 31 Dec 2026 13:07:22 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
Date: Thu, 31 Dec 2026 15:06:46 +0200
Message-ID: <20261231130658.16355-2-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-brown-cougar-of-painting-02cafd@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi> <20261231-brown-cougar-of-painting-02cafd@quoll>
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

Dear Krzysztof,

> The indicator device is still there, so I would expect node to be
> still present, so driver can probe and shut itself down.

Thank you for pointing this out. I checked both Volla board DTBs
with the indicator node present and enabled, but without any LED
children. Both passed validation against the existing MT6370 binding.

I will drop the binding change and keep the controller enabled so
that the RGB driver can probe and turn off the unused outputs.

Best regards,
Erik Inkinen
