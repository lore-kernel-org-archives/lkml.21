Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888842;
	b=lDOCE0vqIYYYeGB+eQmkkiMYmnL+u/NBX0/BfHjJD87XYM7BFjzc94m0DAUI2NC4WuRS
	 01ptcyezTH7RLVKjC+EfmWK4Q32/kDH10Q5z7TBXNZyaURcXpIffieOiJvfw2xhkGBYsN
	 Zg5VJ/vu/ouoV4j2D9D0CBwY0tedB5ZxFTL/X5HQvknGveGDlFedpQhBLE4BLpD0F7VUl
	 GE0dEMQzOK/vKCNcQU0QicIddTpwMJoxfm9JwEjDvrPlYrsLK4+D8wfA3WWqNNuX9pDr+
	 qgJyS47bksOrt8dWoeiysmlOeVB8cBV/BaF43kwBLAppsw6AwewH01ft40RCrsAz0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888842;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=qCY7SrbeCL3qw4Im/YBKeAJ6kP3hxKIokKPiNQvw7mA=;
	b=iM1AviIAU4VN6xahPyyoc9DDbnYUI6vVftK4IjWLmUvpCJpuNmSjr6bAXGRcvFVGQl1C
	 2qM/fne1ZrFNhYX/hmJB4NvtaI3AzTwU4FjDa7jS5lNjbKbaN3QPa+NsDLCR0H+xqcDxc
	 fQu84UunY8K1S+SqS2NymUyUbjmX4NIJDe/2J0Mn50XkO98lqj7WZQR4C+i3Wn7lkpqFo
	 KGaFQ1pI2L5h5M18iBH9mu/3Lj+Z/neEta+mg7jCXNFo04kosiyFlP31INQb3AQUlQW7g
	 B+RSm3k9JYK6ZLElcOfdRJ2Ho+xXDp2yPoWpvPNcB8HBUWgogoJmi02iBxcpp5Jt90A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ANWKfRYK;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FE4606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ANWKfRYK
Received: from [192.168.2.221] (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 070EC4C0E00F26;
	Sat, 02 Jan 2027 12:20:17 +0100 (CET)
Message-ID: <42f6e942-37e9-4771-834d-cb34085d11f2@molgen.mpg.de>
Date: Sat, 2 Jan 2027 12:20:12 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] 9p/trans_virtio: set up the channel before finding the
 virtqueue
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Eric Van Hensbergen <ericvh@kernel.org>,
 Latchesar Ionkov <lucho@ionkov.net>,
 Dominique Martinet <asmadeus@codewreck.org>,
 Christian Schoenebeck <linux_oss@crudebyte.com>, v9fs@lists.linux.dev,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261215182251.3099912-1-oss.patchbox@gmail.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261215182251.3099912-1-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798888818; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=qCY7SrbeCL3qw4Im/YBKeAJ6kP3hxKIokKPiNQvw7mA=; 
	b=ANWKfRYKUF0wu/7xBIP+SCNlH1cPeTuRZdPbc+b2J08oQc5cIRVYgnO5SwzrQ8rr++eajB0CHxef
	nt3e56MSAIHBOjQ1ZtvzmzAdO8mIPANiSq4214WxxpbDSaFGL/g2NsCfFE76PXds7BAjXs2RzCT+S+
	q78fdn8RXNoHtL1fiWiYM7DzGx9m4EF7qJ0D6xYKzlnbdLp6bRXt/lwnoQ3T6PlJ+TDG5Ac+1UKiPv
	gx+fwfto4437RQ31tkKPdQ82j3Ho8BLF4Auh9zBtcAEPuAPAitWDv655gAOJrl+h2vhBYENKA549no
	y/YdgSRLd3Dqbi12P7T9OgWfML8H1Mgw==

Dear Yuho,


Thank you for your patch. I ran into the same window while working on 
suspend support for this driver [1].

I tested your patch on top of 4282ca8931bb (master) in a QEMU 11.2.0 
guest (KVM, 2 vCPUs), with the channel on virtio-pci (q35) and on 
virtio-mmio (microvm). To emulate the early notification, a test-only 
change calls `req_done()` in `p9_virtio_probe()` right after the 
virtqueue is found, and before `chan->vq` is assigned. Three runs for 
each combination, with x86_64_defconfig plus kvm_guest.config, and again 
with KASAN and PROVE_LOCKING:

                                     virtio-pci     virtio-mmio
   early call,    without patch      6/6 oops       6/6 oops
   early call,    with patch         6/6 mount ok   6/6 mount ok
   no early call, with patch         6/6 mount ok   6/6 mount ok

Without your patch:

     BUG: kernel NULL pointer dereference, address: 0000000000000004
     RIP: 0010:_raw_spin_lock_irqsave+0x17/0x40
      req_done+0x3c/0xd0
      p9_virtio_probe+0x27b/0x3d0

With it, there are no warnings.

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul


PS: Assisted by claude-opus-5.6.


[1]: 
https://lore.kernel.org/all/20270101101024.133121-2-pmenzel@molgen.mpg.de/
