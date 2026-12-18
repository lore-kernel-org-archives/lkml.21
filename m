Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=2.58.53.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607215;
	b=mmDcAG6ZOSuFQS6eTBsFPtzp9k6OUUFzHyCybkDrgCdf+vv6HKh4qplmoyZtYCpa/aYZ
	 qrxkVfqK+rTcl527O2wR/9tRZ0mgijXDPPIiGRQxMT4XbQGxVNlxQjo2DhGf+er3u/K6y
	 wfWPfcLNXTw5kY9CIBJ7fv8TL82xv3XvNeDSmS1k7/AAZDHVJojTZFwg88GDQPRZLbQPv
	 SK/dVOnzkwtgok/JLle+GareWoKlsvjuKSswZu+A5iA7kAwU9DPEBWiiPms7cp/UkLO29
	 bTh0yR1v1CM4rBuAFpeRUsmYMeqoWOQR77zyK103Lxmz4ks1R1zcTvYke3CpF65ayiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607215;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lDDsGmntgZDHc/4uqCvwjBJBJyO6GaLkcmCDX04gBgE=;
	b=xJANwXiJqkeNPLUnLTK1ZV0h07fdGWuSqFovyUclPgW5tan1NM0AD2s5Jjddy6c7Xnsn
	 2RkgbGTm6zMUWg7WQ0/JRoQQRYtjjI3XtAxLn+GTPuZ0/NbJXNctY2bJqTylwSYSSkoV3
	 MH8zJuNOWWaGk3nN1GPHUYb0/xhVw38A67BdFLd/TGUpyIo9YN7SDPZ1d2mKoP+KRnvk6
	 a6p2c9ntnjOyO8+j3nDQSGKfbO2M9A1WES4RF1+rbWYV/dVoomyYX+R34UcSm7RK06dJD
	 y9+jA7qH04zNt3MdhgeGzriJwU/D5vS78P3zYveyFhuXll9D/dRxUfDH3Q3hjSpXrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tioan.org;
	spf=pass smtp.mailfrom=tioan.org;
	dkim=pass header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=l9pG0Q4j;
	arc=none smtp.remote-ip=2.58.53.33
Received: from sunni.dunwyn.xyz (sunni.dunwyn.xyz [2.58.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B48E606A6A5;
	Fri, 18 Dec 2026 15:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B48E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tioan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tioan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=l9pG0Q4j
DKIM-Signature: v=1; a=rsa-sha256; s=s202612; d=tioan.org; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1797607154; bh=lDDsGmntgZDHc/4uqCvwjBJ
	BJyO6GaLkcmCDX04gBgE=; b=l9pG0Q4juehIxgGO5cp9rH6jwti2mW1iWpAShn+coiyhpT1BB3
	YOirgq1KuZNxxw5RlWzUFKADnDDy4xHGsc3ZfXmqCZPWUNk4yb6dbk2Kl76bO8RXQx7KM1XgaRa
	eFiHpI6OBrIaaa2wiE0jr/NMX8RQENgU/hMLHGH+BOAdT2uuY0abZy45uDKH+AtlIXkL1RSQv+M
	5zwkT3Jq5DjBlUqOMVRvf8cGPReSOXkg7ojgk+6x3YKJ4aUn6Sbib/BPMokRSy+fK8zqBYqsPAR
	iHct48Ly4DbkeIQEqdlyH7EEkSfjSxP6LelTsVwRK2gY2xuUCvLpUTEpGQ9guC0IZJpxeRoCGw0
	izOpM2ZJORsvjyftnwGx+P9Fnpyc2bbXOS2n0dlIYGu8C04coEffvZLsDpdaAYXx4NCUa9NBoki
	3T39t3zHpLEcUIaVvclL5dVnZyaR+nS1fKrv5xvj4GXyMMsWSjoj8bTRvRkmwT8tvtLreqcnVjk
	VL4MPsdxDyR8;
From: "tioan" <mail@tioan.org>
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: <andrew@lunn.ch>, <olteanv@gmail.com>, <davem@davemloft.net>,
 <edumazet@google.com>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <mmyangfl@gmail.com>, <horms@kernel.org>, <linux@armlinux.org.uk>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <david.laight.linux@gmail.com>, <ming.xu@motor-comm.com>,
 <xiaolin.xu@motor-comm.com>, <jianmin.wang@motor-comm.com>,
 <wei.zhang@gl-inet.com>, <sijia.huang@gl-inet.com>, <robh@kernel.org>,
 <willemb@google.com>
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Message-ID: <mxt4vx9y.d4518312-81c7-4a2b-8c72-0b708fe084e8@tioan.org>
In-Reply-To: <64690681-6e6c-4038-be25-f24f563cc0ed@motor-comm.com>
References: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
 <6dfca8b263e042cf85f444bbbe3c0a13@tioan.org>
 <0b17e0b0-343a-4027-95b0-15e9c5d9747d@motor-comm.com>
 <64690681-6e6c-4038-be25-f24f563cc0ed@motor-comm.com>
Date: Fri, 18 Dec 2026 15:19:14 +0000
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
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

thanks for the quick answer and the details on the hardware.

On 12/18/26 11:56, Kyle Switch wrote:
> 1. Round up to the nearest multiple of 1024 if the value is not already
> a multiple of 1024.

Good, that fixes 1500 and 1508.

> 2. If the value is greater than 9K or less than 2K, return "not supported=
."

Please do this check after the rounding: 1518 and 1526 are below 2K
before it and exactly 2K after it. For the lower bound I would not
return an error at all but use 2K as the minimum. Otherwise a small MTU
such as 900 is refused, although a limit of 2K is fine for it.

> 3. For the global configuration, the current configuration will
> overwrite the previous port configuration.

I see two problems with that:
- With lan1 at 3000, changing lan2 from 1500 to 1400 sets the limit to
  2K, and lan1 loses its large frames.
- dsa_user_change_mtu() calls the CPU port first and the user port after
  it. With an MTU of 2030 the CPU port needs 2056 (rounded up to 3K), but
  the user port then writes 2048.

You don't need to read the register back to avoid this. DSA already
passes the largest MTU of all user ports to the CPU port. mt7530 and
qca8k also have only one global limit, and their port_change_mtu()
returns 0 for every port except the CPU port:

	if (!dsa_is_cpu_port(ds, port))
		return 0;

For yt922x that call could then set JUMBO_CTRL, the GMAC global field and
both SDS watchdog registers to the same rounded value. The limit always
fits the port with the largest MTU, and there is no per-port state to
keep.

I have only read the code for this, not tested it. I can test the next
version on the GL-BE14000.

Thanks,
Mattheus
