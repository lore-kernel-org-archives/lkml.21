Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922355;
	b=YoAAW6buGIpjIOuw+attSNGf9rHcxd9qXzrJn9TJZLIusJl/O0cDWa/IkJEeUlSbIR5y
	 uOPDntsgrmNEv+f3uHI2qWvEuzb89U+VSeQzv1MRJVT4ZXqY+X5FPiGGQno7k5H94lezf
	 EM+5iIs9RcPXGkOVARXRSjjEhDPv3miYeH1LfTlMGokVemG3g61Kt+G5/aanSU+yK6+R/
	 6nwS1sR0348pwr/qXX9iKBPbpsdDG5a6ANleg9qg5jgwupRtrW7Lx7Kds85DD6KmYI+b/
	 xscwt9OTdFTcwDa9jXFovAtGwhEB2DTRYLtYk/fzyQVyJVYwMsbflRXbIQ5MdktbSCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922355;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iRW4XCEXSg3BEEAUCBVD/6tfRquGv3Y+i/8nFw9Tif0=;
	b=aj5pk9zbh/jGDUMfp0CRgL+yjYcaqjixSRPPdVArOIe8UpvE+DPIWMZ9zYGYUu0n0Lx0
	 zvxUsxholtVsHKOpgPnyWJoDWGzd7EtVYJHHQw+BBhNsYHVfSFQTpORNGNMdrXKxO5DUj
	 Yxmgqf8eamJXmyaF+mX788qgvI9S0zJXGyI4EEjmotvepKtqjBI/IS6rcB5FKHrkrGsAX
	 W/b9ViKKzcAJi1EJsTuxEv9yvg7R3YuQt5Fc6ftsCyXmgeyhVdKCyM1bMYVQSO2hnFXWV
	 eDKvRShBrgsLhFsexOIpyqs45TMfWS2qYr7bj8KF6jOG5ZinNWV+1K7s7uRMrVCJy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pZFtisUe;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 126F0606A31A;
	Tue, 22 Dec 2026 06:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pZFtisUe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=iRW4XCEXSg3BEEAUCBVD/
	6tfRquGv3Y+i/8nFw9Tif0=; b=pZFtisUet0RIM8d3momK/u0gvERol0wLBlRPX
	jb6+o7n/XXJye9oXafVhY4cYIMAR+jTX0GtosHGRMqqtRUM7kabCRNqE5MuMG34B
	08IPfueaiPogp9ZGrZ9BHZOAlsAOV2KvIgg/Lodl05XUQvPhpho+yLFVvVld5oGk
	CipjE4=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCXRBwsHiprECPAAA--.38528S2;
	Tue, 22 Dec 2026 14:52:28 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S5;
	Tue, 22 Dec 2026 14:52:27 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Rain River <rain.1986.08.12@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Zhu Yanjun <yanjun.zhu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231620.288180.8000005039608820325@whu.edu.cn>
In-Reply-To: <179790212276.3287.5246004440240476150@kernel.org>
References: <179790171360.243262.2506138150114285040@whu.edu.cn>
 <179790212276.3287.5246004440240476150@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgCXRBwsHiprECPAAA--.38528S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO17k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I
	0En4kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1D
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7xRRRwZ3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUgygAAsO

Hi,

This patch was found by code inspection on v7.4-rc4 and compile-tested
only; it has not been tested on real forcedeth hardware (no hardware
available).

Target tree: net.

Best regards,
Keqin Zhang

