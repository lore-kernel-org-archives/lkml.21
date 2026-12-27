Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372340;
	b=0U4mzNZi7iJex8cT+0ER6sp46nj6H6QC7Ak3XxMnUiYaqQOT0F2lFIR1IyI4QhRl7aNu
	 fhmAohCzvZf3hI9D3lyITn2BAATOMqIUljpGc5ohge2yS6wI9V7b8mSGqgs8+ItByorm8
	 dPH3yVq47hvPd7TV1P4yOkKZ4bz8xvKBpdLNB65BbO5WddP1H1sAuwi3Awbmq52ccZM6q
	 YAb4A6zJPL41J8CUH6zaA/SWreXrj+j9kTNsNnGfTRPd6av26ZdN4R7V8Fw8XYnt7tnOq
	 F+FbTYt9clHqR7QAtOPmUTqllf9X/CFaPX2pGdxqxjis1tYyxyN9x8b02Wq7ODk+7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
	b=xyVO/EG61+FTDAtpir0k58Gem3py10chm1VrJOthhvdSKCW6WoS0ROfMfO71sbztM7ty
	 M54Ffp3zOeuwGuVipRip3MN0ZK29kzfvoQWdIlxgT9tdWwGT3fkpXX0ikwwk738eyTPY4
	 dP6/HmvHZVJQuFHDEUb5jLZM3/T3X1qQZsdVRUXP6Ctz6IkAKpIEZrv1dCrLxJblPafE+
	 ifD4fyQz/rMyMb1eXfwgGTT7zqzpVM02udGvSMyTZiGqqhgpl3K/vWq3WcIklVUoMy5ww
	 VLapKqAyQZZUe+q6YkgBoor8rOKlzDgxP9PqXsQCPG8aBWFiYKvhjf0FgvsFVXbo1FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EwZAb9mL;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3B0606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EwZAb9mL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso34175675e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1798372338; x=1798977138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
        b=EwZAb9mL+N0mwUW+lJg0OGV/xf9nSeAP1UHLwc6SJRsjSfO6vky1N4dkdLZOUC+RGZ
         gcf0LegGKOvhyAk6GjAcsl64kD0mKhR059MI3PgPKfnWhTGAhq30mPAXOZe99ZY17WLD
         q5Cauo4RlS/Lopvbu5voYhWu9ahTEoK/WP5fd6WrxkALylHhON9mr2dD2l169E6vMT6Z
         IoxNczH2Y+lPfknAIC2KJ/wE4JhXUFjUUBsR24nK/bU9knsCW5HKd5plS4/6d2lIedzD
         DNDNj7ANHodcU98zS1waD2Lu6NMOfOnkJ4gj1OCGVYcsbzuGbVpffO7XI8PWyJvhB/0e
         9Deg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372338; x=1798977138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
        b=0idNiHtzbAJ8yAXSL16qSc6HsTrJz8GHmp0uAAkW6LtSvlL5YF4QFczlTZCvD+Qlhm
         /bGU++JHUDCRyhmt7cDooo6PUW9mDWTbmhdIjQzb8wfgasz0InO7Gua0A6ZqZMKSkK/T
         7l0WdMcwCCVeaH19Wj5/oA+N2r8yZgp+Iwrt/tKHCUiPJ1EaoV21LIj624xUu5X3WDWH
         6V7xGfKkI1svOuaHHU9oS6Xc1+lgVJbJNdRYNyHfnh1VYWlIctLwpGnJYGoxigWsuK+1
         swSDneP/wMBzwtmFkuLQjzqtXEWcAbwVRgnZgNZyGvHyRv6oH5CPs7XfWmi1vW68ny50
         B5wQ==
X-Forwarded-Encrypted: i=1; AL+hErHll7Y5bVxjusD2Sv9TsIr7jq9M+Yc1bTDjBVfOIFM+GIRAcuvkvmkh/QMCJqu3Q76UQD8NqzqKRHB4xEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDBFdtjcttUzFRM9m0GW6DJ1LaUNAWR6uh10oMZhvqMSmq4PAL
	WcB5Dfh10S2V3tdOusVhxMmd4uO0HCv5Nmx5IPMCs03n/MXCDtN7mU0uRElGYKTwkpiU
X-Gm-Gg: AZFdTZcld1t7m0ZQBODYsdC2RUijIlZiYXnPxGm/RXv9M5TFbMrkSitpdhfNWhrAjJ8
	M8kKAVuQQYXKHNjQR2y77IyO4z8w1Z3gvi8Cc1adF47WTnZP6/RacujBncDfdn0nJ6XErFfiJNJ
	4un1pK1dN1nZ8eNmu+AUqc6Kjh01JCUTgtLiDG0YXet6JOHb/WCNMBgBzYZDp5Tp829nbjGqA+a
	7QYOj0is8x0YZHpQCvZSX77wdJQV/hjm8MQHgswsIHY1KZXEib3auorgJKpdZTstzhUDj+L8tXU
	W6bJ+wNhOhafM+HAFqrscoVF4fppSRcROVd4kGqM8qfmNhIvwszUswdp/NqtDy/ft3EzO6Zi3lb
	YqOiXzAiuy9BczNvCH4nF6/vRPjT7cYMvpbSrtWoM/HNw7wHKDU59cgU0u5PbfLotKFokEmkL2z
	+Hu1r6I3jS2Xuh3KuDip2KCSaj7yVqJYphszjqRYWrxxRHuAH4YumkUkaIW9ckVU9YQGqGe2ylh
	46/byZEZAMDq6wz5vtNpVlrsTmEpzxeCunO4RkR0BaLyq1PLiA9GZMa9xBmGctQq9Jb+gM6gBsG
	C9uTKnEd6ka/owdUFN/Z4Gg3dTPxGuiYUTo70X/7emkl8U0HAXpeegOy35n8JoqvJQb6h0XFWLs
	DwElCrgly
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr274568625e9.26.1798372338029;
        Sun, 27 Dec 2026 03:52:18 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm434067585e9.13.2026.12.27.03.52.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:52:17 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Andreas Claesson <andreas@aclaesson.com>
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state stops a request
Date: Sun, 27 Dec 2026 12:52:16 +0100
Message-ID: <20261227115216.39970-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179827178738.1386268.16531540916144866288@aclaesson.com>
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com> <sashiko-outbox-288701@kernel.org> <179827178738.1386268.16531540916144866288@aclaesson.com>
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

From: RootSys GmbH Research <research@rootsys.at>

> I can test [1] with the reproducer if that helps.

Yes please, that would help. v8 is the latest version we have posted, so
[PATCH v8 3/7] is the right one to test, with 1/7 and 2/7 applied before
it.

Thanks for looking into this and for the [READ, LOGOFF, ECHO] case.
