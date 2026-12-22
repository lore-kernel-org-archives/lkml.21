Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922363;
	b=4ZzsoiHyxR48IqxD7kLuI7oo/47+WCUHo4RXOfWbSsYttWw5fRSHfeqnTrT8qWxFAc9c
	 nB4EnerjSgmyeekAA0jy78ysgPGzY0FPMtW+ZD09r3j0pvk2yl7EUopp6yPlzzFbw9UyZ
	 RR24f1TZ6ivnIkCAgOrS+PfChkLBFbOlfsAIZK+J0SyLmgbUy60VdYqlAxsKFTkmKAM/y
	 LnWCaHLElj7bgt3N5W1gTvRGz7O3gsqkan8mVHJY6X5qAg16xg9iWDgyiTvDef+lSlDhd
	 HtSNIGbVsU0s0HKDDIcxFBa3NV/i9+AppkDhEQmiFewYOwgAcrpt4bl8uGaxT+HZMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Ndq2lYGrZqSiYorB2TUG8SyP73CTlylXHBmVWvTeLnM=;
	b=M2TVHtM0F7Pu3RUX2g6CsAhoBpSpdId5DGCr+sb/woA20zJkzCF3LHxtitHR04kkgiZG
	 lQ0u0mUf4y3lH7/mr0X+dd8rQMY/kSy2G0zwFHZ84fCanZAkOCNmOBNdPb36TiMf+NeGH
	 AujFkXZOPJibfvbpB/Oijrj8/qlKTnqvjEMtSc0FGbtERZaPGgYBK25HgWN3EHCIHWnwa
	 JJYEo/rsAOuOEMLH+NiAN5uEua9pEs97ztjPQS5uq2JTgxMs83jlizUytAeF45dBag7zn
	 MaSdtIRsiLZ+rmww/Szous6Li8tciNyNklM2sFGky211DN4rWFuUoRDXXydhxbPutHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SnWIFE13;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99C7D606A33A;
	Tue, 22 Dec 2026 06:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C7D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SnWIFE13
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Ndq2lYGrZqSiYorB2TUG8
	SyP73CTlylXHBmVWvTeLnM=; b=SnWIFE13jXUO7E1IQA1k/HLNA/SIxO73V9gxM
	sdbtNbwH3TVBiRBYG3N4/uuQ9E44PJT82UseozVEBWUQmSnetYVQUMMmsyiONqoZ
	rsFwqX906sk6GCdIAIWMiv/cYScd8yPRjNoAJ4J6SF6QagvolPTnOpKtOZSHyB2a
	F5ZA9A=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCHvxo2Hiprw2mMAA--.49700S2;
	Tue, 22 Dec 2026 14:52:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S6;
	Tue, 22 Dec 2026 14:52:36 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Zhu Yanjun <yanjun.zhu@linux.dev>
Cc: Rain River <rain.1986.08.12@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231621.288180.4980754070606958598@whu.edu.cn>
In-Reply-To: <f294e08c-b290-41b8-a920-3962e45159bc@linux.dev>
References: <179790171360.243262.2506138150114285040@whu.edu.cn>
 <f294e08c-b290-41b8-a920-3962e45159bc@linux.dev>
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
X-CM-TRANSID:Bw4BCgCHvxo2Hiprw2mMAA--.49700S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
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
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1q6r43
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7xRRRwZ3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUfwgAAsp

Hi Yanjun,

Thank you very much for reviewing the patch and for the Reviewed-by tag!

Best regards,
Keqin Zhang

