Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603678;
	b=it9IkibDRr30gNBSDQi0du/3gs+KR1tTvkZ+aiUFUiIw2ifopLPz4nES3x+uzHeZkz8q
	 oR1edsv8RFLE4bmVO5ykxYEdNCs0pzbT9qqyjgJIQxgF0LfvLeF+zbAr3twBQy1wGTk4H
	 Fym1bdJUHdfysh9MsuYDsuU1+TvC5IxUO9y2AdT9c2afQBgbukZypKPYNU9KzoNUsBoBa
	 gz2mxN7yJfn7db92mzTUHA0zzrTo/O1UuXINYcwAn2mdLNr391kQE2BTQx4JSC1N4sgNU
	 lUwydqeK9IzMSJ8ZsUqo4hZ7RIBI0XOMlBG0bwGxSwfF3lJkpfK5mHOc8LpDs6rXyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
	b=CkT8IqlKHIAAivEHW7ayN/t6GVVU91XJaFvKRwFdKEd7GCvOug7xZ5c8FWHxpP6HWuvZ
	 uw2GS8JWG4c3TDbDeO+hIU6ALyUl4uBBJh4jHPZi6UShPmvsDzy9NzP9T/APM/tHpfjzf
	 BsldXkr4cCZ8RZSCI13Qow2ligF+fhNSlY9FUk4r3GQl35IN3UOacV4MlhTQjk0x8N7BX
	 ew5OACMwK7Qi+WcugwQGICXPjn3QCMTMFS2+lM15O0jFscCzIeCXb1aqFNNC54hK57SZo
	 QweYZ3+3dqy5BfyStUIar+YvWCyu2BNZgiD/yMlB3UI3F8zKZeBifJyoYsQ3cJV2Q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OX60ikvQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EFB606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EFB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OX60ikvQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so4765862eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603677; x=1797208477; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=OX60ikvQVIKm/s3DdHNWbg6KXU8iuxh7X2goACd4n5I+AUwXxZgTSZANOsdba4Xiy+
         mIJfcj9zU1GNTOqp43PmjSXLQSxyhbxSSYPTwIyN/oDTqp/ZQ2f4mLi6dGiDX79aoFwD
         BguCc4j6suJd0ww5XOJ+jB4908gqLErFHi/uBFtppFPDgLstTDOiwRYBZnNQvt0svBa6
         EOpbQNMcGinWcULJSEOgfdo5RZxK0fEZPcynD9Zo+NllenlLRaTfzEj5TVw2wzc+nqvZ
         Ik1y2rNuJQyd1kpKqzAHqipr+VolE3z16YX5vRCOh5+gGZakCTho5AdArWpspJTVtkfW
         z6fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603677; x=1797208477;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=XBSR7P1kTbg7HxWcOUIQ9sRcdSVZuyE/zzkZudaNFJ+MqfpJq4hOYzFhPTYrCXQ8/H
         LWZQ7CQHNdI9fuKJNXVh7WKDYtiAibT+ilNz73PisD7Bpj+sCjt6MdhIkiSrP4pU59vB
         VeK125pZVLRzZ2aj4mCRsD3PcO8Z+0nXL9+YncInQ+Qj4CKUrrOeuBFu+ey8Pi3LCMJd
         76C+8UtXkoaxvCSjYZi6nwWdZDItKaGwy1sbOdL7Hozi9Wdgpd5N+JVovqq14UYEJ1nn
         EJiV2CW7RArIIgbD4muT0Es5s4wea9AJPa0RCwAqZstWUkLF9yhFeaaPm10a28IiV8He
         GM6w==
X-Forwarded-Encrypted: i=1; AL+hErHbfPAWaaOAdfiH0vtZCJOhKvs6bvclGVZlS9xX7xjUsBcO+4Ll+XQ5Wk0LJxGgvehPjHhn10fHqNlcNTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ehjzwURfKoj9fhc+9mQOUpRNMfH6duWd4HsjuE/gmXc7uj+cU
	fOz/vyrSITJ3158Hw6Bpo5jCTV9yevRGtbAR/YJWPK2xYn1eGDlK2ZM6u/dwfVxW6nvHjaGGnOL
	dpqA3XEL72Q==
X-Received: from dlfz7-n2.prod.google.com ([2002:a05:701a:8447:20b0:1b5:5697:15b6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f
 with SMTP id a92af1059eb24-1b5d70cee21mr7711012c88.9.1796603676964; Sun, 06
 Dec 2026 16:34:36 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:31 -0800
In-Reply-To: <20261206172229.3911254-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172229.3911254-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003431.551528-1-irogers@google.com>
Subject: Re: [PATCH] IB/hfi1: Wait for sdma_engine kobject release on unregister
From: Ian Rogers <irogers@google.com>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. As Greg pointed out on a sibling patch [1],
using a completion in a module's kobject release callback has a
module-unload race under CONFIG_DEBUG_KOBJECT_RELEASE, and these
kobj_type::release follow-ups should wait until after v7.5-rc1 anyway.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
