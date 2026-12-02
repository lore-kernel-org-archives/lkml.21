Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212799;
	b=sYcwsttA1/j+QGNEn3kALsJtsXV/CYEn1byopQL8QgPC3Eqk6S+PDDKdKTU9pi7wQdjf
	 vxgG2J3Ae6SEuBZPkrDvErabDtnoCII2AXpUlcA/SyI+9jxqXw86NsEPYHMGwqyTKkcR0
	 SoYBbcg5/PBRV08XCU/HKWp73j7l3IjiYR71oCZz63aZpl9waZbUlaft69u2iuNacTOmA
	 9W1i7ddf6ySNeUCejJvS2ANcZeZBcze17CKM894NZvRq4dZzopB01dwzvQvzcuJZi+9bO
	 1e30Vjt94H4uCiQk4UWV9+umz9/0ZtoEajiu2MQmYhRjXsyhP+mqUiOexNUKicyVIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
	b=utbblW/4YYu/Y/Id43yWKPfpsIFa/EEFTuEvr+2pG/6SySqJXbPhLxhMTReVUzgOQPkb
	 nNyEEFMyKPzXhzI2iysFdtQoHYFauWe7S4GxWDohXWpT+grl1EEZrJethlaBVjKWL0AAy
	 vp5L8n9DkVu0XmKSadDHYshqm8OgmNd+vfbWbNRFcvJ3SNdCjdzzQzUTJziwj9TvWEMxq
	 /G7G2DQR5anZGnRpF5udagCKN9xe1Tdiam9qw13I9ZQvtY+cOTm91t1PsHQ8wU1jgqpW2
	 1wHgCbeDCJmiw7x4jUKgRyDEgkPIyJ2AE3YyrGd0I0CIN1/Xr8A7oKVZGng8oiniWGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEKBoz34;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50011606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50011606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEKBoz34
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so1807541eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212798; x=1796817598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=IEKBoz34v0VP5tApuGgnYsXIz6l036Osc9C7W/9506V3ZUzgZUhD5gdViZNUPrVpKR
         yTFJzO9UpteIkmJMjPv8sNRB/u2kfQxETPQhQ6AA0zJKKUEBwFtAse/ibli2sCyU+x/U
         4sJSu9xDq/qdJmSs3eKzT5fxos65SoRjWz9Vb98P5VLKZShO61WbOxyeMDFbfxX5t10J
         0sI9QDieGED/fvpthECjt7mqQr0l4ckASiG9/dzxeSlfehqnev36VPwuHQAAJG7wBdwV
         t5hiusVZwZQVvTim4nlE0Nyrfs7W1Ell+SGNBPQP52zFH0hLKIYUAxWxHUCSUx9pAi/C
         7Kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212798; x=1796817598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=p2Lgm2svvfr+u8lkgOoOMZdnCIze1EvbL3L4284pyxwHgrAHMLS00v+DWLbdHHKAu1
         D8D642EugIsYZ1b5o5joP1bFhrOsOIDPgiU8aZBNlp1Ynazmpl4fRzMU3dWeNgqtegVI
         aO0fnC/9nq4MeGuq2HlhVwv1BMucCnNvqtRtgwxDGURofOGcQwHMhVPaLedYLyWGOie2
         e2amJnUK7E658/2/nwr4OzuPtD0PaU/8hM6WPQFNG+Q6G1qf6WTpksOGserHupBRtiJm
         8Kh+bVRWIEPEwWE02R02k8gbX7DJpqZqJGqsYIKqhlBqVG8A0w9KsvQiMxwgDDtZh2q6
         z66A==
X-Forwarded-Encrypted: i=1; AL+hErExBr0u9st3MuUGlQ9Wpn75AgQt2cfUBN/SBlqXKf/5HA0vwyZONs1yszH/jT7SuewVx6MGXLf9dD+tpeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JH4fjWoo8Bl98VXrSSgz3CN60uHq2bboHUFbCwOSWgd3E/NKc
	O97kv7r0eZC0QY5gle7wDihrA+tSWYRyY/UPKwkweejNtFPl4GXckfyN
X-Gm-Gg: AZFdTZdPuac5XCspMRxT/HZBxWOtn4ftNGIihO15WqCor8GahS2l7UJwh8G6S702o55
	vKwO66BZkbLDMLsXKf2kWk1xGZ8RgVxHeOu9RCe5S+z4T4ESpmWBu6AKn92M4giIQICCMbiNHPk
	2IPPujBs6NLBe/jFGcmhm06IKQVEiMEi9P3RyTAjhOOyQe/mOxxuARcV/Nv231dYNHOG9X68PEp
	h1dqlhWeuj4xgEQdZwuKm3dq691CeRTvnbaepUMA6j/PYnnfwQDGU+i1vuYFrm3SaVQBkoOyAM1
	zFpOW8Hhp0BOzw22U20VLHkdPiNy4OAS6KxXgy17maYTvW/UVfZRnCo3/1NOuRo7SaLcYF0dU2p
	UUjzPe2rYOD/b7pPRrIHKBY2LC8ytWPf8peWJyZhYxeYJ0TysBJ9IouFPl/J8b4pTu0XTwZL7zr
	pRvxIvNNs2LlPL1j4zB3qJyNaaPmJg9/lxZu/AgV12VP8LsU6w3TEVvAxe2AxOJnepfkKQkA6M3
	0nLlfdziMHG3a4jdjZ5ebc34v9kKOWqbenX+TBKO0Q3pZlfVgUSU4YZ02QH8h7Ao9zSO2pOG0x3
	wApVVp2NDcaHbgwVa86SGPJpLaIMO8ZDw41SzwVAOu3WRlSf3I37foxx6YeeZw+Kt2qeoaG36Q=
	=
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr37149250eec.32.1796212798217;
        Wed, 02 Dec 2026 03:59:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm149837317eec.11.2026.12.02.03.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de,
	sashiko-bot@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v3] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 11:58:52 +0000
Message-ID: <20261202115852.2662-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
References: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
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

Thanks, Sashiko, for the detailed reviews and feedback. 
I also appreciate everyone following this patch discussion.

Honestly, I've decided to raise the white flag on this particular 
patch for now. The runtime PM and device cleanup interactions 
turned out to be more complicated than I expected, and I don't want 
to risk introducing further issues.

Sorry for the extra review traffic, and thanks again for your patience 
and guidance. I've learned a lot from this review process!

Best regards,
Sreeraj
