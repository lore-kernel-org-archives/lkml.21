Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794825;
	b=dX67GCDPyD9tHSeG59NRiCU2qb8Miq6Urd35jbf4JbdCq0ApIDkjxmWNbrvVdqzx0hyp
	 QNFpL5PaN/sxZq3C9fOkOehWaKP6HZeLeqaI29lflqhOWE1N6frr56jf4sMae9m6swHUf
	 Qo9W8F4z2RXc6CVMcWjatLZy31socKzKBUyLPcb4QfQKFv3OdAgJCm+OaZVJAot3N768w
	 1YWtAg9BrlyrvvgDUT9fkXJlpkg/bsfeILXsZOxepDuND73z3S+MW1Xm9S2IHZjkJqIdJ
	 tZG88g8goNx6oKsc4koJUWj+imsoZWCSyrpH9oPB2DlJw/LA5uM/tQ2lsseuS+VhlVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794825;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4n5n+TNf9r2AkYTecnMt4s781xQbkUzPkRNpjI8VHg8=;
	b=5U7guj5kIWauGRrdX5K635BVmYXCTJRabgrlrDfiVCG4O69ZxGC1+CtnaVTMLomEtwum
	 dgpMtyhr9ADuVjsaG0WRiHEMnG/mqy8YsRrmXvZQo0AhhqaQzStlqUO1CaP1/2f4Oq4Yb
	 d1IwmoYKRU4ZtMdcaLhqtt03y2njIwRP7OIRMHhu738qTES2c3Tp6RowwoJ5yYgjOUvHc
	 5rlVsPaWVV98hUquuUvhkhrAdQozFqkgjfKXUd+0VfTYde5+HNectL6DKDvmaEDmXUrR9
	 imvbXUizNwGgT+W3FfvfdtVBJjblMhR6YHWZ/qO3rwSrMdGuRaxHQkYKQB3lzO75t4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DE6MvtQ9;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3DC9606A31F;
	Fri,  1 Jan 2027 09:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DE6MvtQ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=4n5n+TNf9r2AkYTecnMt4
	s781xQbkUzPkRNpjI8VHg8=; b=DE6MvtQ9XyFYdKO4G2byibf20cDkxOJHzOShG
	EZ76U8LLmpAQNEUH3NLffHMFGrUtr+LP86TztLJkF7zwB4EtWUBHnNZCYMoaZ752
	akAUeOShVueVxXgfipcIeePPvPCdJOXTmEl/QsOQ/FJvsMxgz4VsfE9Vvmbc9Ae8
	S08Ijw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAXxx5Bbjdra4rLAA--.4363S2;
	Fri, 01 Jan 2027 17:13:37 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S5;
	Fri, 01 Jan 2027 17:13:36 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: mctp: i3c: separate per-bus device list lock
 from busdevs_lock
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478468.8468.3331336987722271757@whu.edu.cn>
In-Reply-To: <20261230103437.7e8fec36@kernel.org>
References: <179787429364.243262.16531032434996920426@whu.edu.cn>
 <9bd2071733d61474a029ac6ce471d6c3aa1a06e6.camel@codeconstruct.com.au>
 <179792231619.288180.4602136242679614453@whu.edu.cn>
 <20261230103437.7e8fec36@kernel.org>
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
X-CM-TRANSID:Bg4BCgAXxx5Bbjdra4rLAA--.4363S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYR7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWx
	JVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vI
	r41l42xK82IY6x8ErcxFaVAv8VW8CwCF54CYxVAaw2AFwI0_JF0_Jw1l4c8EcI0Ec7CjxV
	Aaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvj4RR_MaDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcTCGs2dWcTSAAAsJ

Hi Jakub,

Indeed -- I checked netdev/net.git and Felix's commits (including
9e50f59f80d8 and 3282dbe6cac4) already fixed both the busdevs_lock
deadlock and the mctp_i3c_remove() drvdata race.  Please drop this
patch; no respin is needed.

Best regards,
Keqin Zhang

