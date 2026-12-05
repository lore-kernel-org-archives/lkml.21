Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491515;
	b=Om3jjwiUl6E3rN9+xM6beV8G0VJyEEA9ndoinkU7O4G1KJWMFJVdgPrZy9cpwa6uhWKM
	 GAAzCrswUGTEiuFdBnsU4VpZ3JZtjY9njUX4q8NODRI0ahMB9i+MNDCgpzCPbX7bP6QEv
	 VvulWRQqalJHI6ksNPChmZx2Plpqp4MtMt0gW9v7TqU2f9L1iOLKjM4lHLkeRXAt8BRsO
	 pDjfj7nZ57ENNj94PSUx9JfvSi1++1ad4TP3fFwPEYNVeXJTThXOf/FTjGsIRLE7IkUPq
	 VtlzYIrOnca08bDTMQMQO+6fHhdDcC1ewwyLD01eEq9U0xpjW6dym87NmS/BbRrijEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
	b=a+3b93df8KSh1EKDNj/FTQdhb5H7ORgUCD7pMnqZM8BjRsEbSbMCjua7wAW4TQbtmTFF
	 w0Fpo81rDr11H1XM25kkZXCmcaKgMtcxK6eOwR/DkVnXgkwbG0fKGu/ShLvIDUQmiIQE1
	 YZBAxwWApWpJUF1XCD9uMKRfUiEEXI/wmJwQUNyQTLf+/2DtED36w/+7z0pWGtP3xDc5M
	 2DozUKR8xOukcxlRkEJEgp6MSxjzCYgvWjHqbtRGrsL0CNJHf0bt5eKAVqzjrmfri4uER
	 xTscIIGR6qnfuaVNhGYSIr30fGJ7n4ApluEARSj4AEDgUqczTVGawxudz0CEvrC5bXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7;
	arc=none smtp.remote-ip=95.215.58.227
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5722606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5722606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491511; v=1; x=1797096311;
 b=w6hjFoP7ucyukwRP0Qmgx3KwSj56u3pO4/4EMMjT5/XGeZ1Ea4ZkSbFRu9es4yGBXkLrTxkJ
 zwy01kH/44bf2qmBZjZa24RXYgVZ4FxZbQZGnpAQd3+PvEPOv9PSLGc//5ocTLX9LBA8FKRPP96
 4cloEMCDkXz6zQfaNM0rTLG8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a745f4f3c09128e;
	Sat, 05 Dec 2026 17:25:08 +0000
X-Mizu-Trace-ID: 3a745f4f3c09128e
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sá <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
 Joshua Crofts <crofts@kernel.org>, Markus Probst <markus.probst@posteo.de>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
Message-ID: <1796491506619.881647aa7cfb4cd9911375a2c6afa7c4@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:08 +0000

Reviewed-by: Igor Korotin <igor.korotin@linux.dev>

Igor
