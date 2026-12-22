Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966438;
	b=N4QT/N42kGmBzmYtojaXfMiAqr/nyHMlVrS6Pk8V5rwgv5Jn2VSxLLJUtV+GItRS5BFN
	 gNhKbwj/bvkXqfBXps6qMlnvZ1PPLnVpaeIPHsLuFFC/z/lXBjkgeWQjqhpu0TJEWSdug
	 I2U8cufr+ks9FScnrIBwZOlXa8uariVZk4xnnJVAPOt/FlJ1vIHU2mzZhNY2rENPCysE/
	 qRAo3tmPLRn9LuY1wjo2c90J/iDZ4anrLCdlynOH14dZrqSnz/GSfb2ZAaM3/kQy26bg3
	 vSSod/V5p5pqxe9XN5leZKuNigGjcS6Cm9Q8ZdPc/h+3zEdriDMb3kaVykr6tWw+VRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L1j03vVdduH//efeyZwpaIhIo7m4DWnhtYJx9WotcLk=;
	b=S+azQYcW0zp7Til7NjqJEZMjrMjj18pWARc+mCwa9e3ffNlN5JGzityizkoZFFz7cWr5
	 So/B962y2J3+mqId69XAo8Du1Ly0jYRlEETnFbx738eCqLUKhM0/4sujZ9Fq9Kad5r+Xm
	 6+/l/IPVibB6l4UcCOJmEok3e5iSYWSEoq+f+U1J3MJt3AFUgewjK15uutRhtfAfmf9PK
	 MAXCcJcp+IQJbgrkSgFXz9o80pqwkbon6RmN3/s/cOFiVFiF1qca16ymBDvdRGqStHuz9
	 o9AOqJNMDOU9rPBQTN1nDf2/pifGPSqeveO7DY3fIGvwUHa03rbbX2WejXYstBcwP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUmoFXUZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E954606A31A;
	Tue, 22 Dec 2026 19:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUmoFXUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DF91F000DA;
	Tue, 22 Dec 2026 19:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966438;
	bh=L1j03vVdduH//efeyZwpaIhIo7m4DWnhtYJx9WotcLk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IUmoFXUZ9aVgDyvGGyADPuSEqGLz+D7dOrdbWtUUn3siMMJMxdw5Kg10pa2D1w/Ox
	 bE1pQ3AEyOLbF1+qMlGmBD6ytULcwLexPFV3+MF6nt/GRqhjW17lEGrWA17HPGx9b1
	 CcY4WLUlLMZ1I6RD4dUg1G47MWFeKwp5dQjXF8AdtlzCSb2yV+O5IDHg3r7of1llTl
	 Ra5DbseuU0z40jW39Wjc8jXDTB/GwCgcyZcQ4umWKVk+HUVhH3BOcBjHNkmPpzU40o
	 jL5j30o8aireQvAge2HbDKN37GOU3hWDkzW+YJ7WSzHt/ci8HIGX67XAHBqwBYMwU6
	 5cBBJ7QXsC+cA==
Date: Tue, 22 Dec 2026 11:07:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, david.laight.linux@gmail.com,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com,
 mail@tioan.org
Subject: Re: [PATCH v20 net-next 0/5] net: dsa: motorcomm: add support
 yt922x driver
Message-ID: <20261222110717.4e4f42c5@kernel.org>
In-Reply-To: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 15:12:46 +0800 Kyle Switch wrote:
> This patchset mainly adds support for the yt922x series to the dsa driver.
> Currently, only the yt9224 in the yt922x series is supported, and the
> corresponding tag handling for yt922x is added.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

