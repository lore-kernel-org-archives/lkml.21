Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235264;
	b=aP+CrQ1zKFFpM2YkzelKTeLpRTJg/sWLCdD6SdbSar5xHbw2WfiJI3SYk/jouU1HyQaq
	 ynWGeSTojwyUz25Ge88Sqnkgb8GdR+zo6Sa574iqlDIC9eQkX7bieo23y+TcTWaERhwl0
	 DVkrVOEz7h7bX6RgATb3/2hyZHrZs6NYocvdl9rCK17O9LMri+dzMAizYt1ZbOBHZUQdF
	 SkkHmlK89mkHfwOBwEpyMlgupMyUQTU30CV27Kd9caCjhoOFC3qcI6YKe9vLRLpPQTelr
	 vRb+jdEY13yXTi0zv5BVqiBN6zw74o6fWrn0vw0Iq/0cqx8AVVqNkzQTfUzM43fdCug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235264;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=;
	b=MSnXaM5+ImFAVgCnZeYWAtlHa15ot194M9eJhtYCQJvmEUh6+aqAo+KhANRDvLcm9ePl
	 8b+e3WhNJLzIDPdgT7iDeb5dleQ8l62fD5mXTuPTnZb3xhAXWHh/RhpCfEjdzN2kPOrAe
	 Oxwu7Jh1MlIEUgunQ+zhE8SA6zCfsu/X1A+a39/Yp/kwf4d6kcjpMtrodXdVkH/2nVJIa
	 Y93zLRmudrj/GU5Hlp54D72bOuI7h7H+u0d+bOqht0icYz+Oc67xqHy9LkrVaE/puimAZ
	 7UFCkK0G/57rykSch+aoDht1W83llxd3jXhfeDZNgVm+2+zkmIU5i61Pev7n3Qr+x0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjX7b6XM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C86C606A32D;
	Wed,  2 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjX7b6XM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235264;
	b=rXiSyGOuHU2ES2MLJIDjyJOG5eH5JFFVZ0jWW1iZp3XzOqmmCDYjySX0EPwKH81ycVmf
	 Tj69dtkH2CcmB9WCvZfTPsGoFYlUMIy4PH8mknOP6Bvk5d3DfIwFRiJDRfEAMXLqIhF2Q
	 icx/kI6eUM0OwZDxEC6xXQgQjXTh9H+QxnMQxObf0SCo3vvV0TVJUonLTI5HAji5sBx39
	 tfvOFimeV4gj9QNiFHHKs/c9QgcEPBoEG38Q8LnXp2j05aA72AVL2JeJRjaf/t8FuTqlD
	 BZm8ck+vrkOpwYtGDnvJih1ZeHR6zRaJqQvZvtKwXqH8p6j+DWxHAZ0xeQGuZ5KMhUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235264;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=;
	b=3ETQjhl46hKVLyYt8OLPWrxxS/U9S5m483JqHOHQmz2quUdzlfb1EGRKpcYtDQH/2V2m
	 hRNVjojuQUqdnRMFkXZFQJ04nyH+MJhsw+0gffHaL0W78JGchnWV7V4V9/shvkjTqoVa1
	 k3P71EqCl8fr2SYTLhwTEiV4biHEotgDdn00SUGYaiaHChRpTNuhCW9jEOuysskpapMp2
	 RDTi1eYtNSvro/wMmx6YRw5L2kfRU6c5rCfPNpPJAb0mbDS1j2Rtzgg93ph4mYQ+NTZs0
	 f56zwiI2ClKzSZw0jQhCovySHVibCq3eG2ANw1Yrmp0JoA9wE5PdAohq5kfgpyn2GCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 716D61F00893;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235264;
	bh=a97qq8GrspIesaBFkLG3CXzBndUsDbOh6ZyQShJe22A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XjX7b6XMBMaki9Cce3cgVoW0ZapiAX/MsGBqLTynOzg++qjnt6OKfW3aGOOfRMf6H
	 Vxxfp6AFB2TKExcKyRajNm1SiKUjgxXouzLl48X/5jnC0fyPI4+8HeR+wCshUctPXv
	 RA6qHMKtaFkr0eEp/rKO/3k+OnKlq1VdTppy9fkaDOVbbKrBHtw/E/vebNhSd16Nx2
	 ylgscOx7aczpuXrWCUDqdiWQS5t0UkvAqXY7Xc4dKzRwhRY9Ep8mYI4NutVQiimpYa
	 nuiDQttGjeIdigh7B8+ygiaLKsiEQm/Ele0AF0Y8Rxzr0uxg5rK/4jRB9H7ATC1XzA
	 B3hG0ub370vFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1A1D4F5D0;
	Wed,  2 Dec 2026 18:14:12 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/3] memory: mtk-smi: mt6797 support
Date: Wed, 02 Dec 2026 20:11:45 +0200
Message-Id: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFrZm5prlucm6mbmmSSZGpqmWxqbm6kBFReUJSallkBNio6FsIvLk3
 KSk0uAelXqq0FANLS6sBsAAAA
X-Change-ID: 20261202-6797-smi-eb4b559c5772
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=1032;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=Acuwi95YTt3oFFW0rnI0yQbBLI87E+uAZa1xz7AkU4g=;
 b=4W7gbTErdEaT5AviWpmNdC9nN+sCN27BUycwuq8U6su5BWi+EcQn33QWpeUz3bUUax4hs4H/S
 BZ6pg2+vtMxDuWjCg/9m3sF/+xjE2t9AhFE/TxqkZaHJu4zONAi2oiB
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This series adds mt6797 SMI common and SMI LARB support. SMI common
requires both dt-bindings and driver changes, while SMI LARB only needs
a dt-bindings update as it falls back to mt8167.

The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
DRM support.

Based on Krzysztof's for-next tree.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (3):
      dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      memory: mtk-smi: add mt6797 SMI common support

 .../bindings/memory-controllers/mediatek,smi-common.yaml |  5 ++++-
 .../bindings/memory-controllers/mediatek,smi-larb.yaml   |  4 ++++
 drivers/memory/mtk-smi.c                                 | 16 ++++++++++++++++
 3 files changed, 24 insertions(+), 1 deletion(-)
---
base-commit: 053e91673408465255387720172bce7c2ba20404
change-id: 20261202-6797-smi-eb4b559c5772

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


