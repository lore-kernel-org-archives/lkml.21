Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624519;
	b=aGbvM1sctFHHlVcNgIh1udVAf4g33FdrKM7mdVQDXsGuKXfFCrRGRVEJBudXfwCc7bOh
	 pGKag2G35DS9XMazvblkUfbXrCJ02IbLGuA+oxlrmVO5k6oHElhJeqF/Rzq63hcwAt5eU
	 SIsSbX2oGGtAa5+r8yXNsMK/wOYIzGsxLamt+HMs7BZyvan01+rOsLeDAJBFu3lqC/ROh
	 8LNJiM4ckZ1DHLBxPJJSv9faXLv5fEpe0ENcdAa4OaXCHfhrybKcXEyriUO0fkZAn6RsK
	 7gENrheZk0+PvflpT8ea0QMMBvagHy9TLWU/EXqL4UyHvdCTCU5wmCKWkxE/QMJQR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
	b=4cj+xozTtHnWywc8bDDUiaoa6qHfKVfWKG9ECcEVOrepfCV9zCXOWIfRUKNROSQiIF2U
	 qoOdrADxKBn7P0x4osgQ9XwsIKu7P2P4JCfPVkznP0sVKDwS3JPvaLg/DxTvHn/dJBVb4
	 f3T2EaJJDbwbMA3xCnkLSBO1MQ8oLZNg8cRVMImTSZbVLZcobCoeYmVyLQ8zo/pr2z/HC
	 WhV/jO69eiwHBWa3Otb2hFYDEfDEzblc5oROWWUJxJoU+OM3OVNK9Sb6oVkZoLblQr8vi
	 ouwZ/LtmqOkmbHA+I3McO753taMayF/NQlHqqnKBCuIiTqO+vkIsrp6O9WmMluiw8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E3Zl/szk";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5785606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5785606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3Zl/szk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso13439555eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624518; x=1799229318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=E3Zl/szkqa8fhpOYLT3VbkfnXA4613GQhJ2AJBonBLVFqR/pIcdkEsm4rLN+tjAB/f
         GJ9ZVuYZ/0U52KRbrlprWxYKoN9hfWr62TbLGJ+7skH50BNUGcXFiKB8KUhX7Bc3nXQG
         muRjM1laGZVpfoWqYlHsB1JnAhhcutjmmR2nhWcILtRDyHOwfq437TF8zo1IEcfXCGO6
         Q8WafnhwCYUSQDdHkHbtOGgNh+W2q2l1RmCGi17z6ty5zknTVI5C0M849lbRNz6iGnvS
         1VuTccCzuG+FklcATJdbfLG6N99sovIqegirEBB1HU7RF+9X8zFLT1d85CZCg28xYRcr
         WZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624518; x=1799229318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=BPO/gy14W+0DY/CtXihUf4ESUvy4t9iX9uYybInrMaBWDgK2KJfsoUzamiz18bVsOC
         SR8Yzm6tv0wixxcV6b23TS8stFjI/EZJQkijZ/TBpPEVJgv82OHlBEu4AnQYsEzqRDkk
         Zf0l7F82Ebs4QcJH0tkT4x4BNLezvTrtGDdi259D+l9O3v8LDwbcRm5CO9xDXY875+Ip
         QCGKlMC1jbkSRBj6XENMqwyUvopUyWgdkdHSxbI35aupb0HOBb+8rkL5YDe4ZzM7ZCtE
         GZocjOzOKUNKAJvvYZa4W5YrVqD4yz2zsD9taggUFcpHoQu3LEGBC01iRdXUVeKTdLx7
         sQsQ==
X-Forwarded-Encrypted: i=1; AL+hErFojxRllv1WnqaeZ0G00r/Y+WPFouZoSp5QlBSeWDJuHzqUibXBeF0wxZoB3UaMV4ermnT8lRPL/vUmyTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIqEW8XCDvu1cRLkhG+A+ohLFAXc899/4D7pitiIbgDw3fK0SB
	2CA6IcaOvhC1xoPeQkR/VFXMDKVB8kORiSRm5c1qsPTz4pLLz4V5n377
X-Gm-Gg: AZFdTZefSSR5OlUAi9T5clIIT4Jk+4D4BrJL8UJA4AOBYkQBSinrj2Uq4Hau5RFF4x2
	4YUzNm7IZxmqxkz2qip8S9W6T0eUtr2OVFg9+qcOuaoeQOtbWsrkPKMfcjHpSErLPRPBrV3TeqQ
	A/g4QtCBKyNK6qEAZo11yNk9Z83bP8M6LmkdfwnpzM6zywl/Nkp3sUwgkVqCqUUCYowvnS/o+JT
	wxu8fU05HAnIXHZn76+3jbO2wB9V4a1rzb5vJhO5qFo1tTh5AI0iBEAzQ/jxjph6auCg6oC2/IU
	H3eb7TZY9qEmjNrp5yuPCPEBzPJ+b2UyTYI1qSELTw6lgegoGhtnM35XESEvrgaC3RoJl36u3WI
	Hplx0EZ5gyUYHlLndauBRxAM9Gr9GUMi/mdRtICjfx3TD2O+mgXvIIi1qmWAWvSkehrfTR/EmZN
	GXrzU6/gJg68YjnMSNfaxHxZBtpqWIxSXKaDAkI8Ja/NQoU8zLGm52NDrH7x50jRmD8YtbXmnuP
	j2INTJ6M7/LGgVKUyp2mfcgDwNu15DP/29jo35H2SVOai3FUqU6l+PVSBP+fWKJCHoN5gPAJgR2
	RrhU6bK93NeRnNMcpqaKLFFknFbfIwQ8mz1ryaO1GvR9NQ==
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr36867201eec.15.1798624517039;
        Wed, 30 Dec 2026 01:55:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm68383119eec.11.2026.12.30.01.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on  HCI teardown
Date: Wed, 30 Dec 2026 16:55:10 +0700
Message-Id: <20261230095510.195881-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179856999764.2435140.15593998066686844261@kernel.org>
References: <20261227134418.612271-1-congnt264@gmail.com> <179856999764.2435140.15593998066686844261@kernel.org>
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

Hi,

Thanks for the review. The data_timer / tx_q teardown gap in 1/3, the
additional early error exits in nci_hci_data_received_cb() in 2/3, and
the hci_uart_write_work() / error-handling points in 3/3 are legitimate
findings. I will wait for any additional reviewer feedback and address
them in v2.

Thanks,
Cong

pw-bot: cr
