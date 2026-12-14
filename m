Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288123;
	b=B0ZlzBuIREwI37CLuvEhQRL2ppaHXYzoImv3BdDarfGGqT4NiC5acYj4zmzsISbEE1AA
	 zUaSvvdEAqcMM68uuKV+ZPwl+JGlHwW23BA/hlzp69mS8echy3E36TxDyR7C9xhz3jF/i
	 b04Ub9fM5SmmjzCErzvuw6FEVgr0iMICgSQlH6FXoMXY8RWr3wS86z2Vb5YOviHF01ZTh
	 YaMN9H1zTjn9ERZsmxgYIwjoncgPyBtfGXYimPqnmOSwwDN8opzO7AlYrM8ifzGTNIRVQ
	 npBrIq5TnnLcivkpKY2ULQzAj/PUgSndC0qY3JeM7E1nyKGo4T/CtWhp9Hix7eAlUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
	b=qCM6ERUP4p3oRigh3zR+WXJFv0jg0UMczbc9C4yuUeXPMB+Bl7b/7bhOACySqECsRpqj
	 Eh9TcRkVat9Da+XscGgM0zBDLNQHEBIworjle7hXhw3Mpb1TPJVdtmvG7Xtd5sRePhivD
	 Jo35duHpmBXIVzULuIuVkWxBTNpcaPXgGWBIEvf7Ouxfr/POXndOBEs5HT0RlpIYcyi51
	 JYWs78jeWqbmMdYAhVKRVM/SRf8dx+gigrdiv+mJIHqfy7mBGbMFb8TZ8vUk/X6dShAuy
	 Q8rBiMABUXmmm/xOsbPkuoJDYBC1qhV+4jCBzPdfSl1fGCzZy4BeF9i+XnARHDmGm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bit3zdDy;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F18B606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F18B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bit3zdDy
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so170846eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288122; x=1797892922; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=Bit3zdDyUhoHk7CBsfBq2UjHdLuqHmD7w1bGB886CKYA4KkbGNMcFsZIgGEYjGRtv3
         /mMtHxChwiFtAdR8yTV/goolndfSnT2N2twIy2iswWqQHG7t6ULVGhhdbn84s55nTFeV
         ixrq7NQ2Dl2TsQ4ch8IHXdP5JCVxSPTEchuMnQu2UZiReZtVOPwrPdtY27xYHxThT+/M
         WDDEMNA7ghNd5vKsXVwbY61SA3J0eY3oDOKJHm2Ki7zYQ24rXygx1C0mCSGps2OIrfKx
         5w+f1HIkNj9R+wL/n8lEjga7TXH1KRqZq+OLIYE4dNA14C8U97TS1JTSi8t85yecGWB1
         F7bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288122; x=1797892922;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=1XErVxgcUI6Z4TeoaQJ9TbrXheujPjhbCGscmzr+3loSCBNqhBFfldcj8lPBdJf/vf
         SJbjCr/PIeUbZLdw29qEO3ZhjxolLIA72d2VotmNmrTQziJN5Pg5GzIBm4IXoeo1W/pz
         jj2HuKYVoQ24snttA25hZV3AG8qjyppOxz3bMT2NgyX6rTS7bobvOWwxHxOq43tqDyuA
         1zc71jOpVDHBBKXjJIwV732xCDrFO0bZ/PM+tAldnjp83CQisWQu/IIrUlqp4SZAJPC1
         SIgerFm/KcQzYTJBh9zSZmFnU0vToOuj/ZG5J9Hht51oC/5hbXHw9bI7I0tVJ1t6hUHU
         D+wg==
X-Forwarded-Encrypted: i=1; AL+hErE7c2dr1/AG5pQ4+Z3R9Wnjc/pdvbtKWL42zJEZFDxJ3YgGAwp1COgdyX0xd7UDi6wjdznsRsbEGWsSE7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFduYxtF15gBFAVDX/3gL4abz2NWOXOFxUYxN0NKEkT5F0r8o7M
	6AeZIDlyNr+Eo2v3kkJOkG+KgD6/nriYiefsS9omwg2lpW3bgMZvbee8tGcnpN7vT/PjWl0vd2/
	t1Q==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7315:b0:381:c532:3d88
 with SMTP id 5a478bee46e88-389fc95358emr10614875eec.23.1797288121906; Mon, 14
 Dec 2026 14:42:01 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:57 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224159.2498481-1-elkin@google.com>
Subject: [PATCH v3 0/2] usb: chipidea: udc: fix enqueue error cleanup and
 deduplicate TD freeing
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v3:
- Patch 1/2: restore hw_ep_flush() on hw_ep_prime() failure before err_unmap (without resetting TD_TERMINATE), per Xu Yang and Sashiko review.
- Rebased onto next-20261214.

v1: https://lore.kernel.org/r/20261125222212.1434148-1-elkin@google.com
v2: https://lore.kernel.org/r/20261208231741.1857255-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue
    error
  usb: chipidea: udc: factor out free_req_tds() helper

 drivers/usb/chipidea/udc.c | 52 ++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

