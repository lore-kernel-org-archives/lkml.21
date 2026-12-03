Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309708;
	b=J0mrIhO8ahmtF1ZdMzyb1Ai12UxYL+Hm0GGkTmYoI0EhSU8DLgcDNetjz2fyLyB1g2ey
	 SxKN1bxK2tA5BXh43ZLW9KbJsHMOqVLZUkTMlDKrm/f32lnRskK/5UCpdIAm3YrYT4luu
	 nWTm47HaIrYeg5ZqWqkNs8tl5WwCFidUkf+jZxY1wDxpdZNvRZrGRWAwB3v/qvU+5FeS3
	 8pYGCztU4uMNaSG44L6wihKK54AKQu10LoZ2ux2CXtyKfdG+O2TWPKIGcUvkNTzn08HTa
	 pEAn4c97vU0LEK5Yrd/vzx7uuL6C7cyXzS3uYRguG9wkUmyim14cpxjcEUi2aGcJ+SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
	b=dCRHsnwdV1aANF/sXXJ3pO1HXEM2GPT8RnvTim2uGCu0/SMaaGTkMOdAVMiKuqy1x8Xn
	 ipFZs3LcJi+yn2XEuZrm7eWKiG5R9fi8hekXLO/b/PHJdnsxmsnspc8LShJlEZRBK6m1G
	 gGXvstaR+nzmNsE4TUg7wogVjdbwrcHiiDV3PMdsKO8ee68YknsTDo/cDU6gs8PKiVRLp
	 7//3cwKKT2llEHlIkrVoK/vhbWwn4jlRmtMaIftudrSm8dedV6uCoZ2FG0BYRefCHgRwt
	 kjFjg424PP4VoLq/fLUkPIaF+3ZwDYe6JXTUnxsJGv79LFMNR4EiBCaXD2dwyZus4fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15182606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15182606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso5055021c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309707; cv=none;
        d=google.com; s=arc-20260327;
        b=oHiuW9NRUJPSizOvjGs1YL1rzPkA2PeJZ4MBXIX/R1w8hK4mc9f2LZZR0L7SXTSLWa
         lBHVNvhDlaNvdS/+Rw1U538kONT+NyxSaqSlHDDm6xwNRsj1CMXpG+KdLr/VqOAWMJQW
         LwTussVtk50iC+CA1OkhAzokx2Lbi+icVy5fhMixUXubSGHQxLgNjwd+AUVdnb+Jz+7F
         rewS22R5BsTcTg1JDyd6RT7/eUfE/cjRCfCs1xVq8eK7Xi2scXX8P44fIDylerZLRzTy
         Qvlzjg/elMQ0lff4RAZosRqVCHsL+ETT9NCrcgaB9ll/kfT6hy2S/l1DSunvmY3TILW7
         I3bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        fh=9fHjfLPcP0aPMei8U34Au1a2flXgfSU0QVisFLLFq7w=;
        b=r3QPB19QoXZyHjVovL+Q/NB2bxzgpHHm1Hd/K4x+EL2rZKgjgSy5h/VyYz3AEOx5pN
         1ph06FYtXY7Z7dhkicKZ+Q7sAgsKdUsjbW2UXcvj+csL2GRDdigNQ0ePlW7RX+BnAuLi
         eAVTSwReqrw5QSj4e+z0jJeffJXakI40EreWGxO20QwRJXJnWUnXHZijbT6TPUl/NVks
         OxbNyxc+HAUo27Ncm/QovBq0IUEJQth3d5mfpTgPenj6Tv8ypi+O3P2vLcvyXWp0eUuZ
         SbuEZfda7ke99wujU9S7t/5FJ/CRW3ZZWGVH26EsGf2CgOR2138VtA5kq+qOdsQuJUUy
         6Etg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309707; x=1796914507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=gxhwCQQKOn3rImOG9opqi2jLD/cszFlD/kkYjAmDyyPGQb1Vt2ykg4kN4CWZPvdHTC
         39f4LtrQ3FfFHpjDX94HMAd5X3s+PbuGrQAX4HmjbGd70Y/nPR7MAq9O2nXsUpNCmxDr
         FJVWV8ZxlZb7pzqKWbfO4yjbtmAw3jMSUsF1r+xgfYc7Y4GjwHAEKPrwcL7kgz+MP6ZO
         fzoW0xdyj8N+Wg870BhTs02vDiX6UZsn4wZ3Eh7PNprwo78yQPKnDQyyEGNRGXRU1xgR
         yU9UGeA8u4ZFMTTu4oI9evUnh/Ak8V5bwzWo/UmlawV0wfD1bD3tmtxwzzmKCoBJ68l0
         b/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309707; x=1796914507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=se6gFIuGJNeMqAQYhe3Vphx4gjxCTMIMhkNzOXK0/XNiOUHbb3WZZ8EJ0EycNADwTA
         pNyh68//xYcMWnMyo+e68w7JYm0+Ur25fjbGhMBH738iVxZURFQPYGhVFzrlNLGi19PR
         rMRzUHlkFZTrJG2/sExxpWpamBzvOet8x3X5Pweqfp8JSqz/IsRDwy6Y0xtwE3Ucesyt
         oJiYGUl6kBb5JswX7XEJUg0mC8oeqIisYysbV6Sa0dlfvZypKyGaeBUhTTycltHcGnrU
         GNJ2L51r4DFgv/vK7HrtWrI0xet79XpgB0r/eh+Moi9S7cF1yfhwJHgVFIuB7AlQGMJz
         qc4A==
X-Forwarded-Encrypted: i=1; AL+hErFWjHba02mVA0vLJsVKXphHqYxzYlQwx0Nb5Y5axVzgd+671HAKqeLAPjVn3h9GEbH113U8/XT0HiU00pM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jKe2fbgCqjnNJtv8+D1NpVWh6Fl7VMzSiNfOaG6MgoQ68G526
	NiIRD3eh6slyuAu7tC0Cl+o7iH1rq56BRytKzF+LGWN5eYK/DcF048SE/5hqiyvgQIpI7tS5aA7
	MB3YX23aXVqA9RDpq1JUqVPR/BqjENIc=
X-Gm-Gg: AZFdTZdJUrmnMuWX/fosrIXSKz+e300omN5pl6/sJP4iUU7ydhR9xtKOUt5FRIkKWTn
	FS6lXrMX/PF/hF+UpFrB0dslzxbUzLrFmwmxB7UPB2rV3uD7qvT2AebDBdbC6tLm5D4KqjYd+8w
	kUT+rt7oBz1BTT2jDQRhvNLFBLhNk/o8jO9sGe9mKnB1gg97wUjD7eqzsH/YDUr47EnwTHBQiry
	kwe2tyqkZUkiAxrXiMlHDWNaSLO4cLo9JzcJBP/3rYctwnmpNdUw1cZE6rOsloYhzIUgGarhqn/
	5vb17INNRrHwMCB/iRXqE4aCIR0iVPsFdjPWZHIg1BfchbOgS387Ez89Yo1VbdDWfkAm0+o3d/w
	194xoKBhorRjnAWZopRitrKBYjaFIpNGH5w==
X-Received: by 2002:a05:701b:42c4:20b0:1ac:9ecb:acee with SMTP id
 a92af1059eb24-1b55feaa3femr40883815c88.39.1796309707112; Thu, 03 Dec 2026
 06:55:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:54:51 +0100
X-Gm-Features: Aa3M54oKbBSDqWxpyjG57z-JrSyYfgAvx0rXIqHLKMO1wzL5P6yZxfy8plr7FIs
Message-ID: <CAMhs-H-nt1tGZPqmPLvWzJoEjxkwc8Yz8Y9aPJ5QoDFg0wu+PQ@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:51=E2=80=AFPM Yige Jiang <yigejiang86@gmail.com> w=
rote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
>
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Changes in v2:
> - Drop the change to the device tree parsing error path, as requested
>   by Sergio Paracuellos.
>
> v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.co=
m/
> Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFa=
R50eqS_UxAkw@mail.gmail.com/
>
>  drivers/pci/controller/pcie-mt7621.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Sergio Paracuellos <sergio.paracuellos@gmail.com>

Thanks,
    Sergio Paracuellos
