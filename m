Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512047;
	b=hVVuT3/hdypZWh38s2FYt+35HV2v9yhP30h/V9OGFvPbq0BRFmU5DejjiGHzUfpRCa/s
	 nxndE0mGkDdBb3gSJeKy/LjIGa5z5WfmDC3rd+zveh01GitxZ8B0pDk6wy5GpWX4PpBtW
	 fQ+F3XIxaYTqYNgsafe/4olqJiM1Q7vdq7Fs44a6on3BxbY1aa1vY1EhcYZdMaOrITAsm
	 Uq6pBXuIaH/gYs26arlNLr9zMTpA9i8dHkdoD8t7vZ+AO97eqUfJ41Vt+FfrBhGfdVJjc
	 npff1DREPithLasfNrXWW4MLzlcdo0RCsuNG53AqyZA8GuKhZ0UDi74g0xFznfKnO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512047;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=+fAsAb8b7N+uSJhEBSFrmBzpbPWuGmzaCivfNJvZlCc=;
	b=LW231soO9T+cbr4xO7i3RktLKcNJBSJ7xHQ7mHjcKodN7of9LqYl6m79hM9+refOKL9L
	 xoeppVfaLEf6E+cmCT6GOfrGbKAjbmi+bhO1O8F7qgaW66yQSHV31+7F10s3EwPzRbZqI
	 hi1+BohBnahh2B4LFIvyFv8vGqQ/CqLgZSu5S3w0r949vWytj2WLjM7uOeVJ/x01UoTu+
	 OG4RioxdlM8fr5heEjIIdj2j5Y8mJykS00FDLYRtPxJb0nUFBXNC76UDUf1ave4PuCzZD
	 FO10NNG/PFFE6/gFUtGJtxqtUghcf07wfpL9HMeih8x1+TLkkyWfjI2bA6LyiE8r21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D180606A31F;
	Tue, 29 Dec 2026 02:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D180606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowADHVGCbHTNrmoQeAQ--.48814S2;
	Tue, 29 Dec 2026 10:40:27 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Kevin Brace <kevinbrace@bracecomputerlab.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: via-rhine: pair full memory barriers on TX
 queue stop and wake
Date: Tue, 29 Dec 2026 02:40:27 -0000
Message-ID: <179851202731.207009.11896497955156225287@otcaix.iscas.ac.cn>
In-Reply-To: <179844770716.179043.15261604890672480369@kernel.org>
References: <179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn>
 <179844770716.179043.15261604890672480369@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowADHVGCbHTNrmoQeAQ--.48814S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYP7k0a2IF6w4kM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Jr
	0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcVAKI48JMxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU5qiiPUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Thanks for the review. Using netdev_txq_completed_mb() in rhine_tx()
indeed avoids issuing back-to-back full barriers under CONFIG_BQL=y
while preserving the smp_mb() when CONFIG_BQL=n.

I will send a v3 switching rhine_tx() to netdev_txq_completed_mb().

pw-bot: cr

