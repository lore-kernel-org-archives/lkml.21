Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643524;
	b=P3hj3E+/hshDFpqDR50M+50MhK3eHLzFPIBHzNs65MywHGQc02bUr+ttjnClquVrMo3T
	 zIXNi425F4xyo4XeIYAHS/npKr+1SImd3rC6OqJ6NgYL5PUyI5O1aVli/8OtuLSEaazbC
	 LrtFl809OcXOtj9D1KY8Q9eimpIvNxIaU1SxpoedcVP9zBC+oW018ufNhT/LKX/rCpGMm
	 /bIMBqkHOkhpCHGEicfJ/1StUNwxwazOVJ5rmuZh93SLKL55ZekxqAn3IUJSLVNwi6EqD
	 5T8novbMa7IbK/rIsEAGIJhWRHrxooJcbYxs5+P3pwJsliW8n9NUcETc/ugtp2EjoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
	b=uQx0Kp0NYpNLdbE4nbbE5DeFvzl0bLx9SdIA1T51bxjZa9+yoytJdrskbaZ8tCbPjKVe
	 IwBZvMS38MokUUkRlSb7Hb9HnwOVOEpruYLNCzd45NRuyXppTSapvbc3ayGm6eYFCvS05
	 HbVjmgiKAgZ0AoJvo0tRQUpSkg1zxAAX8mLjTb1GucQs3SBLEHAGAC8tCsDQPpC6KFSy4
	 baRWQzfDcXqVDpdFYqUNKkJxoTnlJy6ERJlLC1dZ9qWUazdmWhR5XrKJzUQdqgu+mngZm
	 PaaZiobMVx9DH/j65B82wzmqQnr0Gff6RuzwICdIGwFIAssRUYqmcz3GqRxyJYK+MOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbpIu46;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3696B606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3696B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlbpIu46
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7794a8faso3971264137.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643523; x=1799248323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=tlbpIu46EoxInrAHgMDSyfaKf40RYPJpTfwAWps35C9vo5pjau44yZDxMPSAnwGwjT
         uRm7HZegykIO5YYK5XxVpiULuQlxFiZ5sabB9SuP0sJ3HBLlKOb1hsEzBC+915iW9ond
         NYqJlaBxX6wfueKa10ZEh53TBqAHwL2x0Gq5sEeclfEnEyoK2xPVe29H4mOaSp9YWEGA
         Z3JQom4Q8BzCPpjpUYPNGVFdFv6uTFaLXxSjTgcVweSaK9SXU6IaHnu86rwKPYz8cmuu
         8gG9R6b0f1u+r3zAhe1+ZGd8pSz+rUhES6AakfDm7ACjuaUCLVwZn7w/rXQqbjV1ZdSd
         gKiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643523; x=1799248323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=rtEDAfJoZWUI6FW1SpBzZ/1vWGOxd88QCq5soe/zMhkwx6Rim7/B34sZY1fqk3ixfd
         OhTsjalyFRbTeAFp0S/NbwomZZAebQqdqoH50FKlZNOaAUKpViPj/x5d6qpGlpX50v1O
         iCCcU9vzamsNYapvT42r9CC16Nn+1O5JFEJ6lNIipkosQGLmss5ugtjm7To5djw2uri/
         KHpWXHxSO2czB89v4Fnoree063Wtdsl8oj9KBQLFi/TZYTjOhrfG8FWlIAZI9SNvDgQt
         dsuGD7ohgVbgu40OUoqihA5MAPxdILtowF7MUUfwTr0IGlr/89LbD0sKlqfAuIRy4i7J
         T9KQ==
X-Forwarded-Encrypted: i=1; AL+hErHi9ys6i7AePlhWE/ZUCXC1ZycLjXFjuWk3PZwTC1BZPLo7TQFv/r8nwnOWNs/K+/MHiLKzK+hP9Kz53jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsqWVJYv7OQA9YGPoEh9jeZA/eszXF85vFm96yStYzwGUFSM9H
	dr9lx1SDeD07edSynrkc+EXEQ9LTK6mY7li/EaTkH1aS9sxvS/BnnpDm
X-Gm-Gg: AZFdTZcRa8qsIHEPFQRAZ5YG5eSwY242uAOvN2Xgy8ePj+RSRzV64EPPE+/+CQPbxfT
	c5cGto9Lc3J8m6AVuK+5JVOhHQQqA1CZHgQkVQP/MMO/77TJLu1av8c/qwrmqv8knWgqOsWUZRW
	XV+q9GwCLJ7q25w8NR4vFBj0UNFzSN+LAWMzpFHt0ThHH5w/FQsaqnQC1zH5raMQb6l9CrFZaoG
	vhL9Dh9hAQ/ZhrBTTRQLk72DRSbjYZ9pC4mWcCiI2VhGFlf2Di+3xR1JfuO26pytaOudVQE+Ujm
	HxzFjddhqxz4ke+Y891PvM7H2rl2jNVTVe8KVnR3bL1ZB9cna8V/9cbiv+KdeaVNe1AneRL+eVO
	v78vbT4yZc87gVHYwj9C4c7Q4KeFX7XLtQxZTu0IGI8shiTWplwyv1mRizcW1wuJO5v9Gs3X93y
	3nUKYBQq5JKRnsAEjx2zHV/x6xn9kyvCcD5S8FZ1+wPaP+HHhPP+E2lbwq4tJzJvGjFdHhrMVyG
	KQuP2/R10QanMOc66w3gubmwwynLw0Mh1ehb8FvBNXv4bGatnWt8RmMZKn2J5MM7Ow3WbioJKVt
	CZkeSxXwA8nWN1eVePtRX4Xmy9aluV7+udsPNp1/JIlrgahri6hqAttjKEanYNg9pfutwQxzPJk
	8yE0o1IMnnFlOmq4iHooSUcRAwQknAebeNCAMxdztdZaaW+HrmYE=
X-Received: by 2002:a05:6102:3912:b0:7dd:7b87:2140 with SMTP id ada2fe7eead31-7ddc010e2c9mr8308127137.37.1798643523062;
        Wed, 30 Dec 2026 07:12:03 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm221010476d6.2.2026.12.30.07.12.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:12:02 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 2/2] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:12:01 -0500
Message-ID: <20261230151201.75107-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229225313.GA3522784-robh@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-3-zhangfeionline@gmail.com> <20261229225313.GA3522784-robh@kernel.org>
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

Thanks for the review. I am sending a v2 right after this mail.

On Tue, Dec 29, 2026 at 04:53:13PM -0600, Rob Herring wrote:
> I'd like to get rid of all users of 'name' and make them store it
> themselves if they need it [...]
> We also store 'name' as a property. We could probably just get rid
> of that

That would save a good deal more. It touches many users, so I would
keep it out of this series, but I can look at it afterwards.

> It has never been clear to me when we would ever need more than one
> try...

The loop over the names is gone in v2. I left safe_name() itself as it
is for the nodes.

> And we should probably modify the node names rather than modifying
> property names.

Agreed. v2 has a new first patch that creates the files with the names
of the properties, and only nodes are renamed.

One case is left: a property is added at run time to a node that
already has a child node of that name. Renaming the child then would
change a path that may be in use, so I print a warning and create no
file for the property. I compiled the 4369 devicetree sources in
mainline and found no property with the name of a child node, except
for the one that the unittest has on purpose. Is that fine with you?
