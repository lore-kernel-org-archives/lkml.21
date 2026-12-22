Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908276;
	b=fLpZftw+yA+ornrJm4f03CWrOBD6YXlUtNhOFhQoNY0FJaKY0+qdnl1NujfS1QID21Aa
	 WmACM4mVBv5e6T2zxVns9AWjNezN5QSi88/ROyMVmAzX6vvuo1CF7p6g40ikM5Z6jb0Sh
	 elseldfGTHqhJpCpCUPypFcLmJ0Cl9e4mF/gb/8yoljWATkC+7sBAK+n3ua28DBnC8Sl1
	 l9uUVdxG/RtIHwLmJ08be49ti49leBcWbpahEMmHw4WqtTT91Ub72oy8UzTdKYB8t/Wxv
	 SECkY5+ymcNlPoImLo14KIEOz6tVhP9CDswtmJ0g338RY85c2d5R679/grynCUlClEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908276;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NTyQwgqKuw9N4ZNGpsW+AiQL4S7P1jqciot8aHZlytg=;
	b=mr5V6tZ2A9m7C9yYk5CVF3jMk5Tpvc2AMqkZ6kikgdoBmUxnEDcEaRi8UGp+cXisXZca
	 4DyotAppGYIhIvSwKOwh7Vr2lQ2szonSkcK9fTOXeN9cXvcAp/DaeJIvLCNXFSp7C69fd
	 ybMcOcwiciBCzh8IYEmZ6ARQr4l6M4HL7pD55FYfBKA2lynVC2VjjWb/KX5Q1t1OL2xcS
	 z1hKS7ZqQjG0Hq7AgJ6ETvLIxJtivaMEtQ8kcBiMvWAwh3BX+zMVfgGGHkxtn+YWBiuDZ
	 lFAQ0a1VKu7q2rYAf6U/2Q5sx2tH+o3FyfjV95MUMURTayulkntbvcKsySappkW/6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE6E60A3831
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE6E60A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S20;
	Tue, 22 Dec 2026 10:57:48 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in io.h
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806015.1290947.16030829927055409107@otcaix.iscas.ac.cn>
In-Reply-To: <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
References: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn> <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S20
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOh7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AF
	wI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8s0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Christophe,

Thanks for the context. My patch assumed callers relied on the same
compiler ordering around in_*()/out_*() as
arch/powerpc/include/asm/io.h. If boot/io.h does not promise ordering
for surrounding accesses and the twi/isync sequence itself is a
historical remainder, I am happy to drop this patch.

Regards,
Yang Wang

