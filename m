Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739254;
	b=3Mnj+CxWMlUVbBGBh8ZK37ETfpvCQXWZf7IwqJXX1+CL1BuwrFtcLeeyfy+enKm0Nz44
	 R+reEboV/6pQoA68QdE8dHt7+mPYbjd9p7X0f7S9q5Q1OReEtMRrp7U6PqlvWZdiwJp3B
	 k0vW4Gi7hVRZF6PJm5ybicpMGQWxo3H39oB+z4Ps7T37HmKVOz8cOBR8XegbQxkuDimew
	 XFanS5j9UfzjokH735kF0ZySdbdsFBwmHx1dVLh0znpaWgZPmSdWp1a2+mM3yQMMSCKYp
	 3hK9ofPXKEYqupV4MHn6IgCLwMsetoGpF4+vhKlDrq+nF3Tcd46xqrIYNGxlpPtfprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739254;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=g8zNXp/8kkwTY9Q6msah18b9AhVc07C0Wdar5yTcVeQ=;
	b=oI2P3OLe96ON9JqolTRuBL0GD5GN62m4NxEnS0b2oT/vlliGwMTvewsL/P1svxTNJcFS
	 gz7jT0w8Ve+rbwQ/15oeQ4VrEEU+DyWflpSe6ZJfBtPrOm5/ukhP52iaJmNnhbCtT4qFg
	 dOFHVJqyICosMVL6kM/9OkuD/qhjQ02noL1GtwyFPzhmoFy+WINoX0XCY73vlnGDfMykH
	 b3zGakmR5wXDa4gNFI5+VhgTCre5R0YyBdNB6HeFIb7RJ3OwuVqPAsd7qEneX5woMQo5q
	 FR8b+j6iqE3SV7qIbBmR9kSCVYXLGTJMvLBPWJBJH71Wl2M9onh4/7nzT32ne4JTZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OcsJh/nb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A3E606A68D;
	Tue,  8 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcsJh/nb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5991F00936;
	Tue,  8 Dec 2026 14:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739253;
	bh=g8zNXp/8kkwTY9Q6msah18b9AhVc07C0Wdar5yTcVeQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OcsJh/nbEmmGOeIZYdZKMVJy9YhBcb4juLTOWNc/iuE2ybfw9DOz9lLrClsAbCKcR
	 nRdI+A8fopXr3JGpt4rRFag9yaMXXsJXFbZ/o13k73NDoZTwpnMeMeM5iamv0MZ4Tk
	 76M5IcoDbJ/Ys8CawrRXODiMdTImaU8aknUoUNEVp3Q7B543fRVpzeNmgatHke5a62
	 dc+MSyaVDVMad8zdEBfCmu5K1DSKDl1Vx/HRwZ7cWuG2zB/+4s789tp4yGYk8KLSmn
	 KKK4OUUhsU3raGdQm9VL0aktY5qgSVA1v4t8k4T0M+84SL9LRyH0WIlAK+VKPtArjX
	 U9gbM17GVwOeA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, mfd@lists.linux.dev, shao.mingyin@zte.com.cn
Cc: tharvey@gateworks.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261127115402117TMtE2xcPXch0CpM9te7-L@zte.com.cn>
References: <20261127115402117TMtE2xcPXch0CpM9te7-L@zte.com.cn>
Subject: Re: (subset) [PATCH v4] mfd: gateworks-gsc: Propagate I2C read
 errors
Message-Id: <179673925104.24305.3617581381607194898.b4-ty@b4>
Date: Tue, 08 Dec 2026 14:14:11 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Fri, 27 Nov 2026 11:54:02 +0800, shao.mingyin@zte.com.cn wrote:
> gsc_read() retries the SMBus read, but reports success and returns the
> low byte of a negative errno if it ultimately fails. The MFD probe can
> record an incorrect firmware version or CRC, and the hwmon driver can
> convert the error byte into a sensor reading.
> 
> Return the error from gsc_read() before writing the output value. Have
> gsc_probe() check the version and both CRC reads and return the original
> error before registering the IRQ and child devices.
> 
> [...]

Applied, thanks!

[1/1] mfd: gateworks-gsc: Propagate I2C read errors
      https://git.kernel.org/lee/mfd/c/06f5377a4b36

--
Lee Jones [李琼斯]

