Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348462;
	b=Y5NcxGA7Q7dKWSpHanUx2HCdZFWtrLUbRqcpHt34RjDg41VlOEr1H+OmSK4mI67gtAa2
	 aA7YsMVmQ+nVgog6bKtiYMVtjyuVDjs2aGKFF2NWsw3rPXl6S7u+UvjBcB/pExoA3ykmS
	 64Ne4JstJxFbt6fRewDDKWD2N91MSInW+sofNexAoO2mlMGqKppt+u93q4tcUuAVC8Du7
	 VGWGW+zKBXuSdf361cQIDyelYR4w+sJaqTiK6bGDjK/2WTky9+r4ZDHt1yWgX2d61U2gZ
	 hkstvEAzCjqB+xeFRq0jBpcylFc67SX/jfXT+fv8CdcR7KvpbtwbhpBRvejBVwB45pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348462;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=+IwH8gjbAUBqw+0pBTEzeMwlgonS2MwmqF0lAIvmDLE=;
	b=22Wf5tHLp26o7+ksuCl4MWu6wiLhjiZGyDqNGx4kK7zE4iYh5H9fDc4I55Ksdg6owfPy
	 rMfW8JIAR5LI2SgVMp4M2ZbG5xGxbaHTNXZyHG5Dx5hu3O/S7z7Zfnk3V+bc94Vn0F1J3
	 kLo8fAwFhe+ptyO1XHiCEaLTet7cidW/c9RzHaXSZyAfwntoGrZcW27F8XWvagZoec2kG
	 4OxelWa7irEoUgDAk+HVEfwPWHc+rM+PKlhXfb6n+JAAnFeZDUqhcdM0RxzpkGiaUOpmO
	 dIRDuFh2R8EILzxF5szHDFVcKSs22AenGCGjPZ35QfxIUd2n8Klx+mVg+8/WOnVJ1ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Gc+teRRd;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E71A606A31D;
	Tue, 15 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E71A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Gc+teRRd
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97D9BA167C;
	Tue, 15 Dec 2026 16:27:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797348459; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+IwH8gjbAUBqw+0pBTEzeMwlgonS2MwmqF0lAIvmDLE=;
	b=Gc+teRRd7qqpSzB+grB+Zaux/phrCMvjHYhKLba7Y2zEP12EOk99lCzY1/V6YkfeRkYXw+
	OO+Iq3OCDC9aVXvapUp1pt+Y9DuFwoM6cukVD0zJ+YOGrK/zmtwpv1mS+Aayu6Y4Mff5cD
	VZcft3y7qm4aHUs08RAFqeZ28IaQQJlYzH8U46QgLiSVISoNimyypDJgpy2K0bIfZ4nC64
	x9XrZ+Y/U1+aqpa6heHgllqNeQSA2lA73KorBLc7G3bWZFyAYFzVmC8BzPq6X3ih54bLPj
	CLGtM0HGDkAH0yz+LdZmusOehDrwRsPBlvRzi32MIWwZ3vpXwwxLLX5AnbtFNw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:27:38 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Conor Dooley <conor.dooley@microchip.com>, Russell King
 <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 2/3] net: macb: Disable copying received pause
 frames to memory
In-Reply-To: <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
Message-ID: <acf266cbba057547484200e814f46145@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 15.12.2026 11:31, Tarun Maddipatla wrote:

> [...]

> @@ -990,6 +990,8 @@ static void macb_mac_link_up(struct phylink_config 
> *config,
> 
>  			if (speed == SPEED_1000)
>  				ctrl |= GEM_BIT(GBE);
> +
> +			ctrl |= GEM_BIT(DCPF);

With rx pause off, pause frames are now dropped without any action. Set 
DCPF only with PAE?

> [...]

Regards
Nicolai
