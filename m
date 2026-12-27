Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389936;
	b=cKUW7tTtgeyP8DUWyAbnNT4E7sHhTtVSly+QRG0ggLQJ89Q+dIAzz+2SBnCfVryp285Y
	 iOaZZkJn0AO+xyQNjXdzwA61rVxhg2A2qAb8IMe6eAuzBxXeFC1tCBnzi5KLaIZKQ7B7M
	 IiwtvNIEPRsjhgvlIcaq2QwyyQ14a4sj3bFL0/TCNcvfHvaYSJo0I+1YVK9M9ILUKcWa+
	 FpXI803gTKeEiiMXbpN0F2ST86ffxeyTVqND3KfeFTyGlaEH/oo0G4WmlUH6ACwEd1URH
	 kwF4XO1LpK450hF2dpmFB+lBI5Sf0nV7skPu9Yklcpgc7JNQma/euIix2z2OIFm9Qjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
	b=446lrE92Z9H5o6mYpm5nlH5fr99FHiN/bQpmEpkTARRz/xfOEcnUmi6ItKxM2Bhh1YaY
	 x795gI62zcm7iZfNZFp9cTYEykfkOO+TA/krll/x1PqGfOhYjK59psd1chTIPoJALfkDJ
	 q9oGe+bGttER1UZqvIXkcBZZe9fZIPTbrppwMCnnTCPS9joXiRh/WW/ANCfBafWSirSae
	 6VsDN+SgDzZARNNUAMmllPyECL+v8hWtjipdZ0biEq9bkx33ZSnT5gX8AtmWvGHYaC0eB
	 uxp1E39AGVlyRjc1/2cDkgWsk380WmfVLddXdJ28nZeBxLEavkxAgxSBZTm4ZD5Efrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSCG3Ph9;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD72606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSCG3Ph9
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56026665960so72304461cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798389935; x=1798994735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
        b=bSCG3Ph9NVc9S5K71kchJboPO3IiBmYRrVKqwu1ekd/BPQxLRRp9Eo0+vzzgqHZ2S9
         krj9EftYt5AZ07Zk6zxR7wtmWa6sd1lDrLD/UUZBFg4jhGITp6he+JCAXu2ubRBkFkhM
         tMkrl0Q4rg46vNQs/Enc60EBBdy0quQ7F55sIELMNS2FtHGBvt0lHFA9Evajt+XP/D50
         2XgMd5Hm8kI/5epWLA3kNVtwS8S9MiDtvKpS+IkodGUBhz21dfgm9ubKyxp8jv9Suvfu
         SFImPHjs0Yt9oROJMvTZCtEG8BsRie5ZAAKFO0s2IpxW7ovf1WCDJx1rqo3q6wuwqP2q
         JV7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798389935; x=1798994735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S5OHZScFHKST/jCLsDYfgT0sZ5UzNSxph5KLtjnc+ng=;
        b=iCk+kzOqFTjt2AEg5kA99Cuz3rdPQ1IzMpsgszhtZ9QR4JDlDVdMEM1Bp+ymVpxlP5
         gra4Xkmk3+EKrh+3aIdNkT0ICgXpTEjTwVDrb9Vb44Uc8gIhaG7eDdJDCj+CKjSzFdCo
         pf3gJMS4vSALuOlCJpsKofKgiUZqSzBDwMXeA+HkxxLCum4zNL8JeQVQFUvzZkUzL6DM
         9AJbhnANLfSr+N7CdwSP+hhCmBDqfDlp57wpwQTnZGfE9Mk6BGLRaHrvtMdagXZsoISE
         2DCYySE191P/KzP1U+x3iqk+AneS51s4JI+5knqZ6pJu8ZvVaPeYegIH0Lo1NNw1gvMk
         FWBg==
X-Forwarded-Encrypted: i=1; AL+hErH1vNQxeKs2R5Affck/ya6deupl1OO8wjZ4SN/D2KjEn3n7ZFHDC9Ld8F7t7LMXyH3FC4C9sak4YSgOLAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVvDF9dq2MGegRJ5FhjYesfNBbzE40nGfp/bIB8NYD0t0NPmM
	ciiU3+qZ4TrBbvndxPlOe074MJtu9E6zjdJ5c/61LzQ/gwleUoUWHeEX
X-Gm-Gg: AZFdTZdMaESbPSGiDuQp6vH/69qPyRmkvN1Rn+PTRKkwZM9tAb+PktWR24Aq1vwkWmN
	arDvxCwls7f9AME2rwQEIIqktKebEeqIURdNoSEC1Ujej2V+CoY6OMu/imuf/DIDZypRF+XqEBt
	MPQZAr2dOpx0ZUK9+VbgMillSmqWeleVcuT7TqxHBi0EnkXllcMKjCpRYWVJJEW4uL3/IwdN09z
	YswMrImrWwkqW3B97umdwDO8dsmSutSi2Lht58v9rsGGrOoqyEMUIKL9DIbcdsFeQhCke0PMK8b
	uYI4cen/eub7uk1BARbOoQgNj0v8ueS7RQ3a0OvOwoH/LG26Gsry4qPHQGYbZTKNKnCXlMytVFF
	vvuxRY+XPGhKgnx9zvf0xHEGcAbNJDLBV/tlRFVO936W6mr9i0NtY/HTV2PQgFFJjqqGfhppICl
	cfVhY4qizWpYl+BTND0+pNtHr4dAsoL4JkXBWZkHiP+t0kKbh/KTgBX+lxGq8aczyKiSkY4unMd
	6PrdtMt8N/1WPsF6Bj9YURC9SeOoxZmcilez3mqVjTHPl66X8uw05wMS3EkAL3kcigScJYema+I
	DhZwHD+IMW0AE644alOQNgKM2sDoRSyFelJ+Vw3ytMqsD3I3hfcP8ZjMjcBAtxxzjd3TLDQ=
X-Received: by 2002:a05:622a:494:b0:560:80b8:495e with SMTP id d75a77b69052e-5608f504947mr331801121cf.59.1798389935034;
        Sun, 27 Dec 2026 08:45:35 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623925cf65sm15030181cf.8.2026.12.27.08.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:45:34 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: git@younes.io
Cc: a.hindborg@kernel.org,
	leitao@debian.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: Re: [PATCH v3] rust: configfs: fix object initialization cleanup
Date: Sun, 27 Dec 2026 11:43:51 -0500
Message-ID: <20261227164351.2860388-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260818-fix-rust-configfs-registration-state-v1-v3-1-28b5cbfe0a72@younes.io>
References: <20260818-fix-rust-configfs-registration-state-v1-v3-1-28b5cbfe0a72@younes.io>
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

Hi Younes,

I independently reproduced the duplicate subsystem registration issue
on v7.4-rc7 using a safe Rust module, which resulted in a KASAN
null-ptr-deref in configfs_unregister_subsystem().

With your v3 patch applied, duplicate registration correctly returns
-EEXIST. I also verified successful module removal and reloading,
without any KASAN errors.

Tested-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Thanks,
Georgios
