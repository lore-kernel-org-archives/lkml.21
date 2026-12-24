Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098544;
	b=dXtK5bG6mFLfQR7But8BUbNMy3PYS3oltNV8EK5NT6ug6EPa1b3FKaVh24/GzL683iOZ
	 ob9ozok7DRqdGE9sc4+ao2JdcpJyUw6gR3XcKdBwc+hpupBDCnDh0Fq+HgnW8YQ0AQIwP
	 deShjuYTtOHBDVrdc6BQN9Wu/SPq/ysRT4kb1ERKB++ZfRY6VnQ6HKiGmqgcaKfiVUePg
	 m4uQfs4f8bPAAaFLuZll+39hGK5i4RrqLXjGSzSPRlT52DPXC2fmsQyYoKjPSbCpq36oS
	 KPc/EeTIrPI6FQ33F1RyPLT0tZgdRXKrA+nAsD+B9OvhBGSIq2K+MvFkGwB7z4iQXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098544;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NfkFVFrt+gVJdFinbm8QvHw4OK5sc0bHg7Rb5GbyWc8=;
	b=bCOt5Mhnc2q8aR3w5MUpGreAvSlO8eLq4ppxwIrKbvKGs/AzXXQ3ymwjFqM8wpcjEosn
	 XILyWiflRL8zA2E166LZh+SHZpdWGZIOZH42Jl/gG2keReDiwlWpvPjOSDK/e9J42nEkB
	 40yEjV1Yzd7GfI9GqGNhCANph88abUwFju5WNAxth9FU+BY5hjMIb2eCYFETfozfMdd/Z
	 iTu/pU4YN3NJnYtK+Q//lZ2b/LXYIzi4VQjvg53oFilj4/jOP094n10gULelmyWHftZch
	 ISNQSL7txm2zAtjP6Zi2jrhbmSa554JVSIPh9B0rbb7BAJQvlgYjDkC6cbtXb8HzorQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A6D606A326;
	Thu, 24 Dec 2026 07:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A6D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S8;
	Thu, 24 Dec 2026 15:48:57 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
References: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
 <179809184239.179043.8846016813971340437@kernel.org>
In-Reply-To: <179809184239.179043.8846016813971340437@kernel.org>
Message-ID: <179809852538.2423894.14677375589586884381@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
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
Date: Thu, 24 Dec 2026 15:48:57 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S8
X-Coremail-Antispam: 1UD129KBjvdXoWrtrWxAFyfCF1UZrW8Gw4rZrb_yoWxZFb_C3
	yxKryDX3yUAF1vva1Y9w1IgrWvg3yfW34avrZ5ZwsxJw1kXFW8WFs3ur1vvr1Iyay8Cr9r
	KrsIqF45Ar1jyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbHxYjsxI4VWkCwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kK
	e7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jFwZ7UUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Thanks for reviewing and for asking for testing. The v2 description has
the architecture behavior backwards. The generic SMP fallback is a full
barrier. In the arm64 SMP build with ICE=m and RFS_ACCEL=y, removing
smp_mb__before_atomic() removed a dmb ish from
ice_is_arfs_using_perfect_flow().

Static analysis flagged the use of that helper before atomic_read(). That
alone does not justify removing the barrier. I have not tested the
filter-profile change on a NIC. I will hold this patch until the ordering
requirements and hardware behavior are clear.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

