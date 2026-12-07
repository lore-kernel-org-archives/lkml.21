Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603684;
	b=Wzjmck4y6h/FcwnVQA+g5w8i5aKaHVdiRjRx+78oBPcKgF5K/pm2e/qhcL2DHME4WHps
	 qYDqGVx9xkIOwsF+uMA8G34NhuJecaMSwMogpQ7t6pZFdeOEYo1G869DfVemiIFnCKZYs
	 p8YVL74P8aYGdHnfFoFGMZpLTBLNnQqjm9q4H5mezxwe1t6cGgkuBEY4pc/WKAmVQBroq
	 4Z7oq5WJbrMXRy5xL/kL5QeAFRpCoDz/b8U0lgIPaysR26Z+VxtYj+D9A6RwojN1PZLdd
	 5sx1uIsfaWEK3p4/42V6w3n0QXzg8yq/KDZlYwhWfv9V06k5SQ3HY9ZJyhkeHKLBomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
	b=uvcNKU0VnCVe7one58MD7z3UZP7mEp0FFMBfm9MeodBls9LUCRyE1LysJEsZFqbwdbGe
	 YDxqS0x3E4nbrSWjyq+Ss/kos4K6o4O9Ql4tv9qmO5nEdDvvLUqKnBzbElw4FdfDNHW8O
	 P07/OOilBj9YEhFiuwc3H8Pq/Y07FVUY86/aOL/jAvQzfFDmj+03IOWxtztzVDAuU/cwi
	 hCsi0T+9IjWHJhsO+6GQFzIJWrB1UVtYm7wwj6ZhP+4ivcCHaqNyr30pdsPlVHC9axuI+
	 wYcoS5CBPEw/XVE0Rs5I0lDw4hyXffusEtaalEubAhMn+cLArfvQCV8ijTQMpgWRpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWoqVzj9;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19AF606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19AF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWoqVzj9
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso4002780c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603683; x=1797208483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=AWoqVzj954qOOll2SzcYm48EP467aiTyWf/xZND4T+g5SmgUf/rEiCiI9pI1ZNxefx
         XkMzS+5zEBg3kcQ8I4LjhzufIRFbEecpUMmPJM6eOJeufsciJ2H7VR+BF8Y5gYrCB6BZ
         cEVSKjhRoAJ8UGpnmrw8dJ3iKojd8e/wNsNoW0vmGwde3MvJRrfKpYCGDv8eE7TrgAcx
         yUgdvM9gWyGcjwtQ0VITgFUvTKD1ma6ehCoHD80nzAxyN0DeLu7xT6i8JETHoWy+0MeG
         kAh39c9I9rmxxVjgPPxL8FiJi3gcPqHT16VSOq7dgRXLeA9n5tIeDDLqr0tFH4PMdLBS
         QwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603683; x=1797208483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=X4PErP21f9fAOam4m9mLiKEl8aeiNYw+arGiDx7epe52n2QXkkYtfCXVdnWcmbhu9e
         FX3NopNnj1BBNO2PYRO0+yKq4MCcvbp2RKpGRxt2VvHZbC7Woj3rfBUe3K75rn0Vu+rC
         3et0t9xsq6KFvg2d+upZRxoPkZpdcxqupY7Pidw/stMi0jVPD0x7rOykcHeBlcbX91ZF
         fLmzoJGM32fHxWKwYhjWWGjbLiRinoFMRyzWVHg+dd4k0O0v0mHQKbLFThtnFetgzpsu
         N3dQuMPJWD7U9AeYcYJ6mN8Ee+7oB9oOF7Fwa7iMWQeWtXFg8UC8qXkOp4w377JFByWL
         pBQQ==
X-Forwarded-Encrypted: i=1; AL+hErGFbxiVY1yPAvq6apMnjZgE407VR+abCstcl+4dF/hHtqVJCA1xVmBeu1AzlyoO/Zfdg3EbRImgir22BQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y7WE7N+QZvBI8SSArG+PZ0P26MeXVNWzeYj2HL4Zd3wsM7PUt
	bDAkwq5XolKPVaw6ACGaSGuMTtZ5wVls0WMrAETpbuun3SzLS3szlV/CjL+rCSKaJAbqGvwxCDq
	E69OX2ucQxw==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b5:3444:f158])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2313:b0:1b5:2988:eba7
 with SMTP id a92af1059eb24-1b5d7125d78mr8875041c88.41.1796603682613; Sun, 06
 Dec 2026 16:34:42 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:37 -0800
In-Reply-To: <20261206172233.3911444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172233.3911444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003437.551965-1-irogers@google.com>
Subject: Re: [PATCH] IB/usnic: Wait for qp_grp kobject release on remove
From: Ian Rogers <irogers@google.com>
To: Nelson Escobar <neescoba@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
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
