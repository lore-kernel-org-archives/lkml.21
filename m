Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046146;
	b=RE03S5fLpx/AZO7eK3/3mWT640z62fo17Yzsi4yctyzfZ0cWWvi9stT/lctLib9R+RWU
	 rpwegPJH537jJzkOpmrcuD3KETFKXvNuI1KsF6DjQKKqq3f2LuFqSb4TOrkWg6fTRvJJ4
	 ZMBNa8zLK4J2oOljV3xlZp9OvdE/FInP8+q8lzYW4VulHIRCkcfZRY2W89uCMBeCzqSpC
	 g/igSDfb4dzetiLbOrNHCtBRdP5JQv6dE6yMCpiA+vFvSx4iV1IBf0e12p7O6GzBp3p0s
	 L0VFXwTv+GxcN1FfgxqtHBkK0eoZ3kcSSXJbvyDYFm8n0whHveYSG1EnxwkVNPAUBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046146;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OBLZQg42kVabXOhxkrXba966XBUHdGNyFACXtLngbvo=;
	b=deodGGYZCUVESRCTUDgrsCxJHf4XGgQY7BOI3ZJoctacUg+cqBpor2rbrAy6P3r4I11b
	 KERxkNmL86Dtn/D2B8MZmLorm866B+7JP4HEXcd7YsuTTAsbtcX+pIQQkYrFwlSOhyZWn
	 i1wZcfE39/IwCZF+vVyVVRGguuSvTA40Q8fiPyDSaYchcs2vXWTiCxEeovzUyKw4XtfS1
	 V5sE/jGTuhpK2RkAXrsimhUw65U8Muw19dg3aag02fr4O0oHvct9pA7obFAwnu2NuTn5e
	 jM4E8Zx+WQI0zvuTahXRutmBmQHQ4xJJJZTy3PMCUnyVVmhCDim9tG/2OhFuZytY7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="DEk+b/0p";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2F6606A31C;
	Mon, 30 Nov 2026 13:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DEk+b/0p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OB
	LZQg42kVabXOhxkrXba966XBUHdGNyFACXtLngbvo=; b=DEk+b/0pXXu2d6VvJn
	LBwtKzYShwxY47gB7tdCUSE5l2l3xhzTiZVKP0XlcqOcl6ODSmNvdMiFUnJD5QHd
	+h9APqXFCbUA5/dwsNE46+bVFAq0WxCBOM7F1I5P575CA6DHFDCtXsvA2BM/w2AH
	8wRmd2YHV16mPl5azY98lrVOw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3v0kOfQ1rQalvMA--.57058S2;
	Mon, 30 Nov 2026 21:41:35 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: propagate ME IRQ registration failures
Date: Mon, 30 Nov 2026 21:41:34 +0800
Message-ID: <20261130134134.1411961-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130112655.xv5igtnefscyw6e5@DEN-DL-M70577.microsemi.net>
References: <20261130112655.xv5igtnefscyw6e5@DEN-DL-M70577.microsemi.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v0kOfQ1rQalvMA--.57058S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUx89NUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g+A0GsNfQ++nAAA3H

On Mon, Nov 30, 2026 at 12:26 +0100, Daniel Machon wrote:
> The fix looks good, but I agree with sashiko that the fixes tag is wrong.

Thanks for reviewing, Daniel! Indeed, otx2_register_flr_me_intr() was
introduced by 547d20f10dc5 ("octeontx2-pf: Handle VF function level reset").
I will send v2 with the corrected Fixes tag.

Best regards,
Ziheng

