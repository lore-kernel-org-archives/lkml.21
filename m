Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214208;
	b=2Y4BkSJtJaZIAo6ZUUHP11elu3beWR07IYgTkK5u/wBgmHoiZ9P2VAXtMyK/jdTt8BP3
	 5sCruWVKHYveCKcccRrkoQPlEx1uyGdXbYW91oSTC3mUxgEDjcp6wtU6Z9hV9tlVEeBUl
	 o9PjNQF17mdD/SjXniYn4quo09Lali3lJNdjYzLbXzDQyLMzeqNKY8P1I7qrJp7aSaXgc
	 iikaPriBcBBbTU5kfUbeaRDRGXLODZTUC7y+meKYIR2gWK+l71r6wqUk9kBW3IwmXeHc9
	 hXlhEbv3dqKMu91zuH0JiGoOPu6OSbzLYDuld/KYyo2sKdXoR/tlwf1fdjOf7ugsbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
	b=avvf7N2iNTgRmXrCEbjlibo6Yb/3DIIYObmgTfITCqLMTojd0K4/TX8TzMFQRZRQ+0qp
	 quyM6xcUBaWLabXeyiEHi+PG3PPTK9/bv1DuwnXu2tZfbQNwW4TOTg9VCRNWv/4JWxHNl
	 G4SrgHp2tDQOg4I9u9+E+MnhQY9jx0Cqpg6zKA4aVEae1cQOs+JjreTKYJhxB5NepQ3rY
	 dp4GHlG8Pl2klVUH1jIAwSCzihA4zYzkM+74yG6J+mWXdvsVKnOaVoSOrTQYcyHoksgRw
	 igXj9gRvz/iKtbRpz+CSItdrFvuKtoi3kshc5OuQL1xKmCLr52RmgUPb+AvRRTvWHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B461F606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B461F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4c5d8c7f326so1110153b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214206; x=1797819006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=SuWzYRflUWT6YORNp7qdRKiGNURj4DgbPktGwCQsAUvIcl5X4zMaCuP9gWDgNQsLaR
         0BwJ/JawEwNwH79vN2EcLLOz9E9aGJG4ZbbnMwVRPuqkX4fV4ZZaeKMjKJB4iyZkBTkn
         MaFdmgOfvuWBOVx0/lxTpEeyl0fTzY+g0g80gonenQ9JltQpCpwqnHgqRavdpDX2V33r
         Hhx8Tniq3c+7C2TsX0zX1ts7aEivr2/9npS0jxx/9gfQ7cSyNiWj7ylrpi/5wbAZL8UH
         MtJpvH5CFQDZz3H23L+G+lLTJh1Ug84AOiHNHxsKN6F/TeVrnoZWy0YxQVXq1EYYmhjh
         c8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214206; x=1797819006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=xyN8O3m8ZczNW8ZqhgIsjp5sgDn/z2PxBqm38JGUbwhnbA9rBcDYbTNid599q3XThw
         O3IvePGTAJZhP6KcLrVSEHW9yROxdi3YfJH11Hy69gtzTg/KkmM6d7eZZIZEpKndlID3
         bKDseQvP7bPhFrEpJj4/fah5/0IsWCgH5X1fc7lAATN2PwKBl9WoCDV0pzN5hlHKd0NC
         7CCgD264R7LXD2eD5ZufPxySD5MN3w+kluRuSJMERVl9hRPiYjl98TUxOmQU00Gd+X0c
         CaqklVee/VFEenEXJrXN5+ocUEYF5o3rgElIjHzSGhWIfqnpmr4GcA8OD+eF6n0wDrId
         I6Ng==
X-Forwarded-Encrypted: i=1; AL+hErHeOZ5/N2uoLybFIlpoCG3e8gNpDaGCjDlee5ijrhcPHJycZEi+I1tPvOXJX9CfiZVbmO3iwgKYmwHihIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OBiDwTSwiBWsM8nh+T7lMJ30nacWnrJlZSD61gMOzv27ro+UU
	sFFiU9E833F7O5aU0fFyHrwTuXM6N+1zVbhonMgGu6YGfDlu7dVmggPy
X-Gm-Gg: AZFdTZe8aB5eVqNrg0zo5HpaGU3pNX50AHupjmhHZ1Wq8XOZJdlaZdZ5V8Vp+lDz1Q6
	JwHEXo0ZDHaWYX5P/JUGdayIFYOUiF18TynpZTxeMpESV/XXPeMBP3Rtc+i5eJh5Ho4OZ9tdBoS
	kW8c3GBAjeL3CyOXm22qwCi2BPXPP100yq88mfAj8cuojhX4wk3EUClcBjC7G1nO2kx5vydN8Ke
	4mahBM2C8XANL8NKPj1qQpNUwr32AOUrYzzgiViCuOgriVyxDioEWDCnUPyktgEE96OQekmWS9V
	ieEu+HfI8S39f5wqzV7FJxC8tknLXNaLF09PlYvnBa9hHegxJVjNMecwXFu+kvDGfkipT5aVKmY
	eYlM3tW+ndEG+vFqWKTHUVEGE7cJ4hVA7WN71zVD5BtN0T/hTjHt1WHMlTKkdFxfsgB54fOsq9c
	XhcUwoJ/lJzLxkKec02fbvXjD/N4iKOliGCZLOJhSfCEPcIJDt6Mm94WZmGCbSaCvhzsVlPALHo
	y+sLpFi/AJygmeurYgplL9ECtjtLMu+7xfdX5BdB5k0rf4R6JftXd2j6X1yzrZqby9XOGOvZUsu
	jR92pJuciqaWsU65HJ6ZQs+5SL4fr+tIkFpVIT9tTEcFb/ETd/AVKTHOV9xdDfADgG/UnqNHLWe
	W2w+JLwRihgd1TKvZpfshz3+Vcmyhsg==
X-Received: by 2002:a05:6808:1b2b:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57fedc7c8c7mr6556218b6e.45.1797214206649;
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4541245b6e.11.2026.12.13.18.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: gaohan@iscas.ac.cn
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Samuel Holland <samuel.holland@sifive.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Anup Patel <anup@brainfault.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>,
	Inochi Amaoto <inochiama@gmail.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Yao Zi <me@ziyao.cc>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	linux-serial@vger.kernel.org,
	Han Gao <rabenda.cn@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Sun, 13 Dec 2026 21:10:02 -0500
Message-ID: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
      commit: 093fbea62bbc
[03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
      commit: b4cfbb827ad9

Best regards,
Jassi
