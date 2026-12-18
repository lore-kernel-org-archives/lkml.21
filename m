Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583133;
	b=BqXvzj4eDUVLJ5ITSwF+l91/qXKrc5AqIvg4gUXtmXeTBEfzTsNz4gTiNFTaGwuFIILV
	 KxQa+VkecaQCZRH7mUsGp5XTcTjmnEXXo6YcIHvCmqX4I80K16TXB7TQOkyzIBGLbpr5a
	 v6SaenJ2vS7nP13AEvvJNeczfpGnB189xSPS4unBy0KF0MfIQkIALkQUu3CWfGFP3fYHW
	 HB5fbPdcHc7q4SMruF/Mw5mG0egEDQYCLUINySCCxFJP7AaxzKonyz15EMrexjYKIHR/1
	 tAVBJ7z0hVBxHp42dCGYKAJyep7QqWvRs04xOlMSAnfcQj873wiV6oTMhFvd7X79Wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583133;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RiD/AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=;
	b=5rD9ZNMFKh4iVpb0Eu/v0HCsk+Htr13FANc98Xv/0rCP6QR9Ps0581e5TIjSnGyaGkT+
	 xhEjDvsMIdQDt6ei6f6DJeNfbQS5j11ITP9zbFuNVARjzh7jZhzhxPr8oSwIbf4qNnpBu
	 O4degsMKGofidVMw7KmlxCWbG1CN1XYAv7kJZbnUdh4ywz2EYX5kZqRlPv8Rw/TKbeY+u
	 36LSVRg0QMyq6Sphve0SlYOEPjpSfbiaFVhxqhJDjelPVFnp5ReVfIxZx9JWtYU3UyZga
	 3bC1HsCE8WHqRVeX+kEvko36lvpUqZNTHBZ5YMbj790Wte2xpQYBeP2z8h9McipnAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="itYf/Q5n";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F5D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=itYf/Q5n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=RiD/
	AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=; b=itYf/Q5nU2ExTTB0k3W9
	Gw2xV1bEQ6x5YCG1e3K/HLu7VPcEstHdlJdT0Foat39twDHsyQ0hiQv3otYopizy
	Spchj8DX8xl1Wuq/jUFGnVP88A5uJ2DHLnk/lqoFKSILYafp9IDdBFDEEvr8typQ
	e3fERjCyacpZTl4Li+jnRJf2RtxyoDsci9mQi8FNowu9Bwh9NhDqnKMHZDolvW5J
	ZLUuMoCALQdLCcsd9uEw59TPR6X7iJKXFS2GSF7FRZu2/MZgky1J/LRqiMZpiOq1
	zEfV6SFLuHeTrCCg76on5kmrWKp6tdkN23VN3E79MfgbzYKGK9TFLCRncMggjaVk
	OA==
Received: (qmail 219669 invoked from network); 18 Dec 2026 09:38:50 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:38:50 +0100
X-UD-Smtp-Session: l3s3148p1@ijvrb+RiWuIujnuQ
Date: Fri, 18 Dec 2026 09:38:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 6/8] i2c: mux: ltc4306: set correct idle_state in
 i2c_mux_core
Message-ID: <ayTxGcMI3uA1T6lT@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>


> +	if (idle_disc)
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_DISCONNECT);
> +	else
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_AS_IS);
> +

Hmm, while here, what about renaming the variable to 'idle_dis' or even
'idle_disconnect'? An idle_disc is something else ;)

