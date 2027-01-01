Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834360;
	b=Rd7DCg59EOGiFjj07mTC6VQRogcBxYVvNTSaW2LtIjafOPO2tI8KX6xADVTBFoIqoe7b
	 d09umM92fF+xaJ66Qk/hQywIxMLyCl34jDT8dbs8my84nIfS0mnCUI/91W2aY3c6sF+jm
	 bRkUJ1TznPjAtqdZhCHk/Ik6gKvtONYqITAo+WYh14omI8vzszzOZ3iNvSJzRQpBzW1I7
	 qYcQGVcA+naK0wxaXLUZpcOe/pMcJsPXwd10gaXFp5frQrqkq5EW1fKZH6lsaNRQsnNas
	 GgrLwEMAP1/QTjtRIaFspiW6lNWxo7MBF6uUKPC6nYnyV4c/kIWufjabDpYxYxp5GTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
	b=tEmaNOuglHWlQu7P/q7/mA3cwDoPj1NuCs5MPZ+POrwBrp9lOf3t/tPJqZ/kOxDit/BX
	 egWI33YCOJjyZ0Ky/hd3CVWwlzNjyEnPOfi7TRI1a9noFYqBT7a4IwjTr0ZLkyecureN9
	 xWkKe3ZR8DTs+/JWROa6glK7eLHxJ0YtOpVbjzB2bqXgA9opDBrNyAPBitR29bcuR7JAh
	 5CZKKq7HJZRg3uEUeY5AybQrTbgthXn3obdox+r4aJWqQ8Jh4DS1tCCV0H2UFkOu+utii
	 3Ww0W5miHrZv+iQYJO4bg/q79iZDRiWi8PpcGxJm9hiVUU8PG7DsF1Qg/5H9x453+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=alv3+xid;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1231606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=alv3+xid
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55f5dd35dd8so92439871cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798834358; x=1799439158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
        b=alv3+xidZawszN2gqjJw7KZP8fSl8p6IgdYNoJb5/aY7xvfeeBV8S4xRw9oDzxT01z
         bnomacjyC1E9Q0jGVTurh1xeqMlqwoL3jiyoWm6y39bUVciGtU9tIpmOoff6CI/N0uMU
         l17Koupq47m5n8vgi2OhZ6zgrTSjyCCQ3TYJOuJatO1NbTu+ZFN8FFGZgrj6DVZglDSK
         dZ8gfAQgj4MTCNuHzYAkb5JLl5OzfUvqldxsnvxhzKkPAHlU8+aLCIw6nwk9xCsLPb0O
         mBP/eFj5SoHTxFL0ijjB33Qh8oDTYcNwctp/iPVP41lUspEnfyMX5TRHim+OEahWrv4P
         f8Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798834358; x=1799439158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
        b=r21t3hZPc0bN9OdfYTFQyLTTHrM0B594/CEld4gUUNUxYNjTbXxNVGGxTP+ZrhfG8O
         wRdh+HK8fpmTUo7wen06ICLy1PaQ7jMyV0QefuQTKz+RBDL95UzMOtdjdopwJqwVLfOu
         ty8NUifxY2SpBxtqeOmXSkYuXWbiNiOSaMuz58Bzdge96xWQfLOxgcjXOPlzcjKEIKSn
         adyBM67GnEGIf203FuYpnempSClu782/0t/2cVxwU48f/1/yNbfB37zV7ORP6msOcrTS
         BD/AXMYs38ayO/7mREVc3y5/ELdaU7VJeIQfxARXPFOhZkIcaj/HryGWDbp9P1n0+xO6
         9CMw==
X-Forwarded-Encrypted: i=1; AL+hErHCt26j84Lj39YfeWislVpcqBVnBkZdUeFdMuplx7X/92ybs2ZyWr+DkjVBFLtItcAz+ZYQbjm0hJxBsFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV4yTORA9g29/0+I9BCa95pfRwXGdWG455wgO0SV+lk8ncI+r5
	Do69U0p6d1dFaDDtpxoTkZhLfBE090J37hhU6ofsTLEq6ltYbL/2ptxk7wNprd8l7bxKUX4VXzg
	hXoxz
X-Gm-Gg: AZFdTZcWrkHtu32FWzw+H13DmfTSvgxQ8V3ShESUrDXOJLU3XZWKSnoDTpB7AmNT1gw
	6WMyNjsaue/qiljgVcBIDonFyLGWq5EMSXWT4I8llANeshH0XPsvikuoF2BKZseBvjU60nUpYXZ
	IwL/E3uf3JCdHPziba+jO9sqMkv9dBgHGODfGOSA8RfXS9KzvqO4mDxuo8qdPB2eWlOkpCS+RIu
	mKT2D8KZ9WRWxoHf3KCKUL6HHuN5amd/KhxGxKgvm8sAK9i2taN0rIg64wTiQIhIlqa5Yz2sqpS
	yVHJW8/xMLU7H+lOJizK0wzFkjsREHnZiDcoqV5/5M+Cqgn3yHzXRuIMHwaWTysqttH1A8Yf7wE
	ukFOwSm0qsQefgpFjyaBfQ3B0/k2VUdkGjADhYQUiMJAVgVyHfRtEfjHSgJs5yW6ZNHRn6/DfWL
	WjK00CZHll3NcDBPZ40dCyi0sW/J1IJxGs7hW/B0woB3kH08XDvyB/XyCyX4uyfl4BuDe9OeRqj
	cOSpJFXoSQ0oCBPm/xd6Pw/P7sV84VWdPv+jdWAcCjD0lMsxQ1EjCmYhUSNANk/FpDkiM9zgXLv
	0Ovpu5AhDivWTMOJpNbemn1xlYni+2tJDlaBUtJnDxzdx+dFMdBB919+Nt+FiURIUvuT+/hFJ5V
	eC5kwQwHVUKZ3mWaNhIEe
X-Received: by 2002:ac8:5f08:0:b0:562:2a5a:f943 with SMTP id d75a77b69052e-5622a5afca0mr339520161cf.28.1798834358684;
        Fri, 01 Jan 2027 12:12:38 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-927fc48d868sm6202366d6.7.2027.01.01.12.12.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:12:38 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: composite: skip functions without speed descriptors
Date: Fri,  1 Jan 2027 15:12:37 -0500
Message-ID: <20270101201237.4489-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101160625.44487-1-bugs@stellman-greene.com>
References: <20270101160625.44487-1-bugs@stellman-greene.com>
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

Please don't apply this version.

Sashiko's first point looks right to me from reading the code:
set_config() accepts a configuration that doesn't support the current
speed, and this patch lets it become active. I'll send a v2 after I've
tested all three points.

Andrew
