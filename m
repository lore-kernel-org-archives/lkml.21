Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512047;
	b=FA40J13DrOE88RZanouNBKxEEBiWIzJvrCB30q0u9FOVwdnYNxKlbk8bmd7nyEQC7KEU
	 eT95DGOTN+TCVttHi0dYW+PzdxkNKDFS2gH2a60kCsX/MD7toqY9wYiVa+FHO9uoE7B8s
	 Zeusa1koqJUjMxqaOfnvDE0+mQ2mTC8LGU7UAkEE8XM+XNpWzzMSwvajSJiuKmWk+mUPf
	 bT5ZAdR34V71WXZqlCLV/sGdBQjywomrPokcBgZGeUSoNmStCP3v89o0EDttwZnTLrsld
	 bX8HB1j6Y2vBSSsq10Rdhr4kqZ5fpITMkN109EEWA1w7t8udCg/PcFCbQybQnJUDKOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512047;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=L+w10l852yJThum0kXJq9cyPjvgPlw2vP33RLc8YiRI=;
	b=SL8GRK3JbtRCTcJypsyy6avErcWKunFK2l/TMFGZLkO/zFsu9WmTroJrNDWYkdVhhUbq
	 sDqsEmI7zlqtTiaSyYO/1h9m3aXlluhOxOy15Nu/qOFsdlF54muMBK91kVBtQmPwxtFcl
	 4KlizRc5GxMI9j0G0Rfbz5DKnRM03vR83hlA3NFw3BJS2wneP1boIIwW0zVLd6Px/cZYO
	 cq/C2aP9oRlrHqArNvYCShWgUlXFX5mYyegDpoNthrQCYUHDYfcfBhuS4Q5osI8Pao5xv
	 2XQXUUwKEO2li5tjAG7CLBdv1LRIzL7exkoJ4G8DvhvjHs6+bkC65mXIRQfYkpIOmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1A9606A335;
	Tue, 29 Dec 2026 02:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF+bHTNrnYQeAQ--.61402S2;
	Tue, 29 Dec 2026 10:40:27 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Francois Romieu <romieu@fr.zoreil.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Hillf Danton <hdanton@sina.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: sis190: fix lost TX queue wakeup between xmit
 and completion
Date: Tue, 29 Dec 2026 02:40:27 -0000
Message-ID: <179851202747.207009.7842315837827064407@otcaix.iscas.ac.cn>
In-Reply-To: <179844752402.179043.1567926827474746080@kernel.org>
References: <179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn>
 <179844752402.179043.1567926827474746080@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowAAntF+bHTNrnYQeAQ--.61402S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYi7k0a2IF6w4kM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Jr
	0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkIecxEwVAFwVW8JwCF04k20xvY0x
	0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07bn8nrUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Thanks for the review. Both High findings are valid: a delayed lockless
wakeup can wake a refilled ring, and without an index-based full check
at the top of sis190_start_xmit() that can overwrite an unreclaimed
Tx_skbuff[] slot or hit the unprotected OWNbit stop branch.

I will send a v4 adding an entry netif_subqueue_maybe_stop() guard in
sis190_start_xmit(), using it on the post-xmit stop path as well,
marking the remaining cur_tx/dirty_tx accesses with
READ_ONCE()/WRITE_ONCE(), and fixing the commit message wording.

pw-bot: cr

