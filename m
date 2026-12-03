Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267894;
	b=fgqHP0cpNuuYVGcL4tV/qYe57vlKByOG6gEJUCtJPvHnZ6CNHz01gaz233Raujx8GUAj
	 iqWuLPOGUBG2+8JdO6ubnqnv9nIwBiz7g2xx+QD4huASy0T/S36fua81pRSstS/T+rXk1
	 SwcADdXskdCMrWHxM1HJEbmXTaEmQYKQBRWjWf52i/V/eTccFf3EAKIcV0hNjUABUliOV
	 5wXfgOSPvLRT8N8PM8/5oJw6Ld/TDWpJzGtPA4nEFze34s3zab+QBz4C1Q0DhCK43AYfy
	 x7mCMWDs6lRTaJXSUpfT8d7N86Z+VK7rvvBIsB0s5eZs4+uApMWKBv5JUyejkwTk9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267894;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=W4NbOkBAyIl8GyK3X5OLeRcv41WlqIvMpk2rQeHg/es=;
	b=FKl8zWeE2uB+rVQJNyfrldpsp+74ulFNRkWK1+hJF6xzfOKD+3zTpJqlvzi1Eb00lMjv
	 mjfq3e/eDG8QQFhirJHRF3QMmOYXCC+Y/0ZmJ51Otd93UE63RwBGCoGk8uTLUF7VD+FMR
	 gCIjfM8eOmaor5PmO4nQT2oqK5KaVKugUpGollLSrqGNhVMtnoJdqYn9WtUkp08dSxTaT
	 JNeDy4fAara9xERmVW1183CTT13MkltPvvbgwStbFbsm5YNZ5OHqu9PQ0IjU8YhlLUVUy
	 mazeGLN2a58qFpIXHal5Uf4NPA69qMTGR4ymvLPjO7oyXnXK3NlLo/UDUVGtLyn9NhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA15B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA15B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn75Bu3xBrFGRFAg--.30514S2;
	Thu, 03 Dec 2026 11:18:06 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: nayna <nayna@imap.linux.ibm.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	kees@kernel.org,
	srikar@linux.ibm.com,
	nathanl@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/pseries/lparcfg: size the scratch buffer to the system parameter payload
Date: Thu,  3 Dec 2026 11:18:04 +0800
Message-ID: <20261203031804.50277-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <5f37b3e3b411b8711793b637561326e2@imap.linux.ibm.com>
References: <20260401160316.88551-1-pengpeng@iscas.ac.cn> <5f37b3e3b411b8711793b637561326e2@imap.linux.ibm.com>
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
X-CM-TRANSID:rQCowADn75Bu3xBrFGRFAg--.30514S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbKsjUUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Nayna,

This was a static finding, not a crash or a particular firmware
payload. I don't have an example of a shipping system returning a
single token that long.

The size of the reply does bound any one token, but it does not
show that the token fits the smaller scratch buffer. In
parse_system_parameter_string(), w_idx advances until a delimiter. Is
there a PAPR limit on an individual vendor-defined token that the
parser can rely on? I would distinguish that from the maximum size of
the get-system-parameter buffer in the change description.

Thanks,
Pengpeng

