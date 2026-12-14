Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214233;
	b=TdHysvVxamqyFumqW0augWQxzekbu7LCM1CJnykEP7VxczI19KgW+ZZTw60ySYNqNJVU
	 1arZrZi1ShKa7ongg4Z4rjBe0bx3OkmW6CTokb0VJ7sC25hSNqdl/cMIgWPiM5VFmeHHV
	 FVYlqFizqZfG7MRNG9CkP/ycL726ei/L9VqTmPnOpm62eLPTTxs2uOom1zHLWWbWtj3pc
	 iCdZ5jIJ/Mhuau1bTQU+hdgSK4uTZxqzLid2IgsxnkWE5SAi+Z3uoKZM6VYTJhnansCQm
	 EMZ092Q7B0mECT3JHOhzVKV+LyK33EAyVXBigxc5qYjeBSqqizBICnZfA4ilxw2l4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
	b=jiSvsW20FnsUHzjK9kvmGzAfHZ3W5o/gqSXIW0pHzd44wZqU/sNb700CfIYhtX2gmJ/c
	 1YIaCDQbmrYioYC9HT0HsctUHHtN2XQkPabhhSK8OrYUUlHy2392DbSGo8lgwx27NBwG6
	 V5GPi0m+iYIDDF/hb/KSyTApTbS1/NqctiPqrtXm7mu9twVVpBgU9jC4KPcsfTDcbCLFw
	 fWAK0r6uWJ3rF9qoPied/HC37Qznhx+hnkEU88Eo3kVvnqAYu333bTgx9x/dxFoTVccEc
	 F1N+CNzz4S4WNVXJekCl/nDYyaefHvTZFXICmU8lfN1ZAO+CTvnJEXd6YHFvcNkod4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA74606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA74606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57e468d51b1so917728b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214232; x=1797819032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=k7vxtG0ItZzgwrP7TC0nLw4nXgOf+A6GkDF42t2x6SpmpDwN+veJq1jUCgWlxwMJUL
         9P4Uej9gMsrV459bdMfKNVeGk3Rz/4cRI3R5eD/5MeyCV7SWssaSvqJIX+9jTyndB5R6
         PGWJ77mYEETSda9oAFjswBccqfwhD2ADWQm8IrC7uY02rg/YFYi08LsoRteu6R3+0gMX
         G0KQoLyK5Yv63q14a8mYIN9QGu+ZJTar/4rqNPcaAaqlsg2nKdIa76Jrqq6KCYdvI4TN
         HMRSSBlSjoyP7wbMUUxmgyUaRP2/sJ/RwRU8LxG+7IGWV+Sb50UBxPOxwFl0ZqvzXhEZ
         Dv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214232; x=1797819032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=AVgakRhoVylfc/u5q7IUjUnMDgndAiM6ZPICElLdzCc1Opqe/FSxtTBA/owuE+DSU9
         8hoYysmS/yX0rEs/6XLFSeyWyr6tY97odzN0BilOWzyHv5q/JkS8F4GPiI7/PGmXFIKP
         2maw+Yvjzm3OHm/D7lgKXIv9KmklJ2P2Ao9i+fYmlQkYHgfEdwLaGuYGseOOs8G54IIT
         8zkWctKw6pteHZ1lszRVnMOAYhJER+gSHSFDELMP1y4B/p+qEvOUOputr303Zwi5n0iN
         j1oIXpDnGGS30/2g9RuO0GARkJricRKe7kZ3rNtYfX2GqeqA5LESUVZpa603rsVc5g1Y
         nrOA==
X-Forwarded-Encrypted: i=1; AL+hErGtGpFaDbHniELmWpg93he3M/DlFGpzbdiNkaZ4ZouYgHgiW4ZJZXbKG9P4KjZPClIAQaxZZmWOJYw02Bs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SoHCUPROdHrR7rJKyMQy2gY/qdiMtiaeN9RjdfHx6ftOkpIAf
	6kE7uEJdkyFvO1QP04AdS1A63kwW/CHI2PeDktu5A5hq1GqyGQgeDY4o
X-Gm-Gg: AZFdTZdf1CZVq5tZvZHw8zOys+yCtP/yJ3eNk7rOtOm4p8Lu5GmmsJkuTXMhUR5zARA
	JyqdkPdR2+gzYSqlaxmTvMeryzfR+DAvz7O19FKsPbVC3DLTUgSPjCZDmvdVONiLmwA5TRighLl
	HnUzmpUQfzGLLlHseW6p11OpurQEedX1QWEjnrR2ZGE/uVD4gtkEFzJ9nDbKGtjVjBfkKbKup1e
	/yMBSeSWOAAFj3OSgvKhSwtmQAOl+gxHVLX2wnQeOZcfL6TQyi8FtURaLE3T0RAZq5SQNsZWsta
	nkOkzrZwB0mhGuuvhPJASvBdVsRkBaFx+isEPnaK/hYhpCNTGBC9ePWVQ3XQjMPUt3bDXcgJFr8
	c0Ug/k0+txGLD/AGh30ZmdcVJ7XngNlirSYQauNV5eT4G4tGV/ZHFTjodusJ5IXYEmJ/mkGKkQG
	HAh4EHDSn0GUnsWOc7FDylu9z/VOpfqYnWPKbaBz52YCL1syfGR0hVXx/Msn/zItoPCQjTH+NPq
	qp+aILIiBCqntfOh6oRVS5PdiKVvjcJpjCt4qT0g/rc6uOBszSMlgrADjNXiCh5CV98A6uPpekH
	vom1sJ9kUmtNNREmOCI93VbinXDsNVFCQt98/wdY6ongPzZyX28pOnWloBAJ/8mW0Ck6bUXxSqz
	bI29B+HuJ+LQJq8G+soqKr8VmJRXz0w==
X-Received: by 2002:a05:6808:221b:b0:4b3:98f4:f057 with SMTP id 5614622812f47-57fed868a5amr7942033b6e.3.1797214232571;
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bf3dfsm4655550b6e.14.2026.12.13.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Sun, 13 Dec 2026 21:10:29 -0500
Message-ID: <20261214021029.2367657-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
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

[1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      commit: 4dd747770720
[2/4] mailbox: Find a matching mailbox by fwnode rather than device
      commit: 7ba22da0ac38

Best regards,
Jassi
