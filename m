Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248902;
	b=Bd9uHGTPcQp+ux1S9vBtMDbMdyM457sFq+detFJytnVeFuOr/wl0Db0Oea4sjf2HGRfF
	 Br0kYlamjZWUy+YvpApm7qZkFru6AJfrjw5ZMyTTjOcEZmeYpLl/vNNEzEm0P9A2C9bt7
	 gAw3kzzphLxZbeJYy6GZUEf8e/3/bSZGIU56blK8gKIwHtjivRVrMZYNtPVMW0f9sgkLx
	 al28Os1ivWjMuOo0ad8wqa6nmoP+6cPbqYW9QGsAP2ErHb92uBYHUOhuKjgcGDivkdO6o
	 Xk7ZmLKTi9vgy7PUHyhEt2zaM1Cd4PYL7VuVAizuZ+al0SwGJyC9zXej4Z5TGo0c0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248902;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=;
	b=a+2m2+0GeRNgvq428dIACRfQcLxpSYyXIWoyOqDXO8XaQDXfO1jlBKBM/y4ABaxbNU6w
	 x8lry13YyE3dwrLHA3IUPzMbKJmLA0FEreDeXxUn1xGDuJOuvyxr5sG+I85IoV8jTQxPd
	 2aH0OFXD1kuuM9+6zfAVtstfr9nGcKWQQa3GezRKJc+IvuA4XSFjS5RPmAjfx4caSuHBC
	 iQsnR2aFOSeHN5Oa/FsKHYrC67IY0CBnORHKHMoq0G1u0+VHsBmsQhdHBCXaAFRwHf5/p
	 OPzKYvQ+52RD6DcXkOwXSPUBOYJ6QyXhmIm6qyaTuiKTAsx5UCj68FgUGtEuFPsu47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rvLoR6tw;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF98606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rvLoR6tw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797248899; x=1797508099;
	bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rvLoR6tw+gRYCZM7qFAAKzNoyKk57iWcA9Mn3aZPmd/ipYmwwOJ3eUt8XCtpUcOUu
	 tfWK5H8RvdAZ24E8XgA6NFK/DYCKxyQq0bSoLNAwvdTmHp3iF1LxES2S9ahJ5/Xknn
	 OR5VLnovQuhjkS300WQ2gcqmee4VOxdX3YG6ZUVIMSt4tFQx+M/DckoCqeQiUvcarB
	 u4CMnDraoQWMFLHrSIPnXqJVtO53YSuRs599v/9SdsU7EtWCEzFq238FLlcHD2EJbj
	 mrqGso/ZIr7Y9bZaFVyfu+BNMSfK7ATdtEBL7P58eileczNRqWmUSIIYp+RAPiPfRS
	 lVPvpiMtrNQ7Q==
Date: Mon, 14 Dec 2026 11:48:14 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: nvmem: mediatek,efuse: Add MT6983
Message-ID: <j6VuA9Htk1IZ5_OsG1Iuy0K0rIW8L98paHtU1IWs3Ph5sLIHkAxeqR9oo0gzNwJ6H5QiG6tsZ_Ofj3_KodMd9t0NLh6w3tOqW39pLnzQ7QA=@protonmail.com>
In-Reply-To: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
References: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a0fd6d4c72b694a68aab29737faa06a8c92be616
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
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 10:33 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) eFuse is compatible with the generic
> MediaTek one.

Correct me if I'm wrong, but I'm pretty sure mt6983 has speedbins for
both CPU and GPU. In this case, fallback compatible should be mt8186.

Best regards,
Roman
