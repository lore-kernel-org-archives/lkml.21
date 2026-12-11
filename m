Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013733;
	b=KoophN3KQYWsVDZeqhRFumOAekFrJUhmSXTHSbY3QKzqJwrVV8geJ2FZAjZJ7l91fbge
	 QnNsa0e15ySzKJ9zI1saoVB8RsIBJs8Azqp2+/KwEhkw0nJwCQHHjIL0LAiSvFhpCK1oF
	 kq/992z/DsRlqN84q7zP1PqTCkOMbY+6fWfN2Z7OY/pKlXiKfejBO7eIN1XBQEqJEHLPm
	 tQs23RGjiNlrta9xVkxpI5g6SxYKe8dz8ENyywxj8QrNaI9TxjTijWNqeq854R3iytEfH
	 BI+IE4neGAKM4IjxQNcU+RizDOBxosB2thbNWojUUng7ykDvJGB+WgAJJb0x5kl7RTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
	b=vjmUpyXyIPN17FTfghsZLpNLfK+YRW9IUjYcDS0d/EK9nhqxjDxr70npMWzq5rLx6A2x
	 sSoERbgHBf2+TwhaZ9W6sSyR7EY2lXvr3quwFcyblAQ8YDKaPL2N8914hqCAH3Uu9zX6K
	 w7MiprxGU5KC2cMoba4G82imaVyHIIb2qFkbA5DapthMjjZDW8ArZ655p5Fn1RwzovWpk
	 lhnqVsNes1ArFh1gEF2WwRUnXWLeUIOUz7tiDvGaqALlxBqMUCqcgPzuE6PH2WDUSSpmH
	 qv5lXYBCQDUQ24ldVgNQUE0D5yNWMEMm9NHPiRVkQjsgXlPwyby1HbCFTGN8pfN3iZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UMXqVGn5;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319DB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UMXqVGn5
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso718494a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013731; x=1797618531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
        b=UMXqVGn55rgX1oYBHUPXZ2A8fk5CxSuAtBwng3NvSDhcSn2V53eAFCqj6aWTpKlFWN
         lV74/vNiK5oq2x/MVOIcurqvkmW5xdGjLsdZXzRzIFtSLPx/E4nSGfAON8wIHyNMmrb1
         05JkeLyfQVyfU5yIIDmPxTHLSGK3kagLQMusRDCXhwr5YlppLu7Lj8ajFyVc64cVzeS/
         35/Rfc4mRJQoAw/YZW1GEIwLjVz3YwecmHJ+deOblPmUOqU7LUyZe+lCaSEaedFUEmBN
         rgILpBqfrrGlrVU2KtKqjYPbxmGiVT7gXOTAF2PaAm/oMsT3qmTcT6p6uUqH6NEiQwwD
         tdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013731; x=1797618531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
        b=dHb+8wGbpO5kUzTvRVTtgWj/+c7Wuz8xGx46EzM6Q1M1b5qjxMg0UzrsYa3m/lZnQg
         x4cMUHWBuf+GNIDzhIIbZGl2PZGdKeoO1MLlwpMz7Wq1OAKBIvQdlcqmdxPmnOPD8PM3
         Qrt2QXw4Ckeh48AKUydTNFpR5vnOclvtC+iAPnq+u/MW1RR4m1J5X2+OGy+Kfq9NcUN7
         GiPmNujawl1IA8UJyzebzxKcZwzGLRyhdpRMqTrl4buvaW8CE2urwbn7FY4BHxBLoaYi
         yhx7ECitGaTGFvZZQB6athC03/HXZRJfW6HBFOaC6/znxQ2pfO5cNEOCPbvRknr9p7+J
         2z1Q==
X-Forwarded-Encrypted: i=1; AL+hErGDYj2ivTcKhZrrjTVsaH5E0yByHb5JHVqTUOeXtDKLvKgnwv52cZH595IWw3hgaI3m4iUau1+a+iEUfgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGan1ckNIDN2vhX6gxH9fE2ficfTfkflO8x6ueNrmmtPIY0b7IJ
	aZW0nJpQroGqpXL4VrF8a3pZ6LnxGCQhWmePTUEl38Yy6uIPzKlabyH6n4oeF4TBN2E=
X-Gm-Gg: AZFdTZfhYqgKsrGmoyX/JcZA/oueceeSeFf5MkAfaSXH0GXaVtwpptC/TYF3BaHQggk
	rFMSkMHr/E5mfBil+8yeg+VyYur6YH/5Emfh4EhhvGPMiCxK+q/eotu/WbrhPrF+VsMNwtrJbED
	kX0mzccwW6xZ8p/RExK1sHQdQ/jccMZJzD8Echqus91QH1ODPJ+x8gLQqafS6Hm4Eh9he/I4s42
	k1js27nBJ+V/cskLqwoWY/pGKAJzFxyobvLFqyleSrusdDPAd39IuX+Hibez2RSvYByp1jIEdpb
	2Z1kV1Q1MJ/kxNsZJEDBJF3gZLu+qfGgSnCBqWmEsPaSLfnfck5iTYyBInUgGvq0uBiCbuzOvo+
	O8bfVKN+fXXeueHmppS/oO6OqvMdprxP/n1lNLl7wdlcIGLbTYz4eKwk4zS36gzvAyYcXCCyhVe
	jyoSaGrmCDyDnc6UC7/11W9NTeaOjZmYXxkkOV0x9RNuf+9UOINlptmmlwbKUQk7W3YY+7IHSfH
	7Oib6LF5VSEfK3EQNjn/fxlDl75ascxFWyQyahbvQEILO0nVG8Rg306p6EDIVoE4/fBcWFFwmWm
	nv/7L5GTyg6acbZL49xfnXC7Wptl89CcnAi743oyYkPNYOL9OWvO8eD6U8Trh7wZhSEzRF5Pa6C
	HBbvC15BWaLP+WjlMfbctjVqlv1qgvYg5iQDie1seOZo+MRSo
X-Received: by 2002:a17:90b:6ce:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b8ba81bba3mr3101481a91.62.1797013731499;
        Fri, 11 Dec 2026 10:28:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm2998167a91.0.2026.12.11.10.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:28:51 -0800 (PST)
Message-ID: <1a109b2a-e5d0-45a2-bb9c-d8afde33b9c5@kernel.dk>
Date: Fri, 11 Dec 2026 11:28:50 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] block: release freeze lockdep maps before the freeze
 state can change
To: Brahmajit Das <listout@listout.xyz>
Cc: bvanassche@acm.org, ming.lei@redhat.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
 <20261211082547.447493-1-listout@listout.xyz>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211082547.447493-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Not sure what this is against as your patch doesn't say, but in any
case, it doesn't apply to for-7.5/block.

-- 
Jens Axboe
