Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293874;
	b=G0IARCqzrgyEG6jL6xn3dwRof3DwqjJRDrbVBJw8sqmqltj1TR6gJIj9lrNVL0pgbNWB
	 YtUDbDqxwA58szikrM5gpdyYv1jq2umgJ8YwxEIO9glHT/UE9ph83E8KS7jdpmUVkt157
	 Of6uCOqME/GiHT5HsCI4Gts5MKcYAAp9NNZ4p9biNDD5iBd3wVDVBqCtxUk5UC7YHLu2f
	 kwSGjumQBJzq2G3JE82I8Dti3dh5nMzcvKVXM9jsZnQr85Py5Vm3lPFQ5f+/y0GLKC9n6
	 bqbF/zN4sLVNZHZA0DE/GwHN7UHX41M1xlzMQh4ol0SUQBRpscgkqeWBlF1RHcOqFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293874;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=l3xbTTYVj7wPO7cDNskjZ/LH0/wPIT2esx9KdTVU338=;
	b=YqGNii7jzrhDZGdWuTWHjr+NxsJLkuxjFnnzIbiydu8hFQXwJP+fcUs8Za+/MN05BbJ9
	 WyghxQDZK8lzTTu4tMgac1DC0kAAhKyT3c47YkzIQCJSMkvonIGtbK0vivpZDSKdka1E0
	 D/LGeHTxYk8AFSjKbN92qTbsqU69CyvFgOfTGeN+pAqCD569XrTPWNQz982BYwxjRyJAp
	 Vw6QKG8xOeyMozrBG3xanUPq+76BQztY7ru3fp8cKhfya+MlQmIDB7Zz9COGAIstoGWBU
	 BYVmA2ymXyjg3E0wtw4nsf+Urz/CCN6aCyh8yP7mtAbL6PQKy1SGdhQoxFKaqC+DZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yvjci2Eu;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766C4606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yvjci2Eu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=l3xbTTYVj7wPO7cDNskjZ/LH0/wPIT2esx9KdTVU338=;
	b=Yvjci2Eua0bSvAVVGBc3xZLODEJ7A4VRzed/J7gQ9zr2u8UzQtRdg2vVnEK4of
	TULfhzU9cEomIKqxl6Zyo0ofBtqihQ7ye/xG5Df23HHnbDzhzFd0atXABUEhs3yi
	crm8QeYLiRB6K/BAdvQuugfWy3zcHQ1gIdryG7AXr2Dn8=
From: Yong Zhang <zy349931@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v5] ASoC: qcom: q6apm: drop the unused SPF state query from probe
In-Reply-To: <179726868063.34690.13261155075089122155.b4-review@b4>
References: <20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com>
 <179726868063.34690.13261155075089122155.b4-review@b4>
Date: Tue, 15 Dec 2026 08:17:39 +0800
Message-ID: <179729385921.13943.1204433054258532924@163.com>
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
X-CM-TRANSID:_____wD3nxIkhyBrOPyMNw--.2030S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUbVbkDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gTN0msghyQbsAAA3y

Hi Mark,

I think Sashiko is right.

That assumption is wrong on boards without q6prm: the query is the only
readiness gate before the component and DAIs, so it is not dead code. If
we drop it, q6apm_dai_memory_map() fails with -ETIMEDOUT.

v12 keeps the query and the wait, but silences the timeout log. Sorry
again for iterating so many times in such a short time.

I'm sorry for the confusion,
Yong

