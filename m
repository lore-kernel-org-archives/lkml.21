Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267969;
	b=L5/4sGmqQpzlQ4doQkfZH5GykBrrYXdJClXK6IEXL1HoJ3GP0PFxa5X8Sv7GruOv/6os
	 TSkfz/vzJgolgk/ECxaf045se1RvJEpmpNf+cc74g3vOSF0z1AnvZtpc8fm6VXMRu8Gkl
	 XqgICAqb3QYxRj1jFOGzKgKFAd6sJocGw9BEZ4go8s0nQuPRP/HDlu0yf7w/GIJWSqtt8
	 Lkl2rETZNmwrq0r8ZEVw1RCX6qthCRWeDwUEHCOgcGA9cyi/wSwrh0nFLzVnLNcav44fN
	 6wcO5s1mjLJOgQHR0QNBDHN9vHVu5TuzJ9IOaH36NJ5LV5pG/L8RG/MGUc9VAzvtYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267969;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ZNQsW3NHwPQAHrWUyGGrIGPRYQF1Pz8Atf8Mg5AjVEY=;
	b=LCIqFrFvoVFJKXSg/cgUhs3KfLCLm0Qwv9QLruzzsOfj5aOvstK2Ix4aQvQe0iGnQUq/
	 XdHtFBOK50UGzFmLPgThDMThTlahwDZ/HXNsvTsMEqmArY+LURiP0z72WfOwWix2fNTEY
	 CYYlYQp0R5Cn7KT3UpfcLjo2z3TCuNy/wPOPR9hfxZXWLM5UPYG05n20iTwdeDO4z4y99
	 rGZx2lPI0P9KHdSHsbRqehBd5hjIgou0+YCKoLqY5j4ZaSkIlyStDT6UOkgZwyUwXR3MY
	 /H5e6cjCrusWfHEI3UmAbj9K2GDj7JmeGjHj8nIagsW/LYcQse+RkHNkNvmSTOsTA7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E89A606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E89A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3xpe63xBrLGhFAg--.17973S2;
	Thu, 03 Dec 2026 11:19:22 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Hari Prasath <gehariprasath@ti.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: ti: knav_dma: remove debugfs file on teardown
Date: Thu,  3 Dec 2026 11:19:20 +0800
Message-ID: <20261203031920.50932-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <b47cd486-5f64-41b4-9cf1-2f6bbad523c9@ti.com>
References: <20260615091200.2373-1-pengpeng@iscas.ac.cn> <b47cd486-5f64-41b4-9cf1-2f6bbad523c9@ti.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAC3xpe63xBrLGhFAg--.17973S2
X-Coremail-Antispam: 1UD129KBjvdXoWrKr4DZr48ZFWUXw4fAw17trb_yoWxZrXEk3
	yfAas7t34UGrs7Zw4xt3WUZFsakFZxCFy7X3WrAr9xKryfGFZFgFyDZryYgr47tay8Ar1Y
	yryrWrnrGr4xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbx8FF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU6v3
	8UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Hari and Nishanth,

The file is created with debugfs_create_file(), not the unsafe
variant. The debugfs proxy takes a file-data reference around read();
removal waits for active protected accesses, and a new read through
an already-open descriptor cannot enter the driver after removal.
An open descriptor by itself therefore doesn't require a second lock
around the seq_file read.

Ordering still matters: the dentry belongs with the DMA pool device
and must be removed before tearing down the list used by the show
callback. That only covers debugfs readers, not other users of the
global kdev. I'll keep that distinction explicit in the revision.

Thanks,
Pengpeng

