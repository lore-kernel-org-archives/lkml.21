Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971909;
	b=UsQct7vdgacIAiR3RrHsdTIbV1Zg2ZdSz5fSoFQzisCJUdnlPXhvCPi1cRzQh1MyuEyy
	 +cht0UX4xZsmYP6c3oztnskMz5u6FnQytuivUpU14CWK8rCRONIlFsi5qnxuERK8VaHue
	 DTL2V6xSB2qxiKEOG5GiemdpQgk/JMVRVJm9oDnMiDk5MsKG3Ad3+yImmby8Rkakso8Xw
	 Xv0LKI6C7YIbc0m2DGHLjMjweix29Yq+hbDMmlGQcmB08U/9IdjnmZeHiGyo4pSRz+Gfl
	 jUi48EWE9NtZQIfYmTgs9UeuuCc/nw296h/Q0KFX+SfWzHiaeQ/kX580QHJtkiYYrYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
	b=tQhuWGyGw/rtv+a9a5JcTYjvQYimEDgrwUAaVOJ8WcN7ooLGKPQQFTRFROkkMa6wLpE3
	 KRu14+GAgNShHJNLyvTJWd3KekDo6E5tP5KqkwhG1T21hDpTCkn60Tw/eXwRRiIHllTZA
	 ENv0bTtBik8GggCJ4tbV8LEUgJ1LtCTAhliI0YfbTqVL0PC8miVMsdBRF0gkGpeLM03yW
	 pZ17wi47XXSarEJngw67Y5RC/hO6i+kuB1zwW5XX/W3Q8Ox0GcGbG3N5KIoa8Y4ottSuP
	 EBDMrk02i54wy0fsBicaUpXD2iQukJWEKPtMMtmI5qRUmQQ9mvmrgVw7QW1wIbSDDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B9lDsFQr;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA155606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA155606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B9lDsFQr
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56ac34384bso209082766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971907; x=1798576707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
        b=B9lDsFQr0r5178AE3yNsZRcz6nB/asX5NrCuzjdMSgxVxop1AyrIw/ODhm1YT5To7j
         VL1w+c0lOm/nJimijNZ3RdStxzdnEZ9pitgQn9rDE6jwGgwmqy37s1XsVqPo7E042huH
         1ELmkFQj+gaEOkhumdq9ce+OOhjzkRhpWUGP4mEhjlVCxHnEbs55/vbezei7yv49Jbcd
         0ZAkr9B15OA1E7BNwnTISTN3s7ELURWkd3uj/V9q6jbwskpKB6CAu6ztkilkquNp5wqu
         vR4u+PDFJa2oKZgzJmpm0HSK9wWu6GQFjeDR2nQEM5AT/oMb4awDXogZpbjNZzOQLfqp
         UCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971907; x=1798576707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
        b=BgoLJsvitqEH0bOqJu23SHGVqmbCMs9E3N5J8OKhPgUt/x5PtKVaLvSG9s9AThIaJJ
         Az8KhfzkiXyD5vFIyByAObzIoSMSl3gs87tBldPoJzrlhZzeAyhVND/XlQ/wFnBn7ypC
         3Jh6Stm3z0ANS93QRSYV8/caRu4IAGgrjUqwhRuxIcAwROQPHTb9CXJhEIcekgqUmCLW
         pNF80ODSWhoV4FfQkoA0+y1/v7rU8hJ/7gv2HTHyhbalM8xS4PmqfjW9WHmavVVM6C3R
         bYBELpotUEinWJc4RRNbp4NhepYLVDi5wwYkrfZHXg0NArWRp3w3Vq4+XkXojlXiuNii
         ODfw==
X-Forwarded-Encrypted: i=1; AL+hErESvDNv6F7VUOfeyukGwO7/4nUV2YudxJlZsmjt+7ngRvOF+7YCdRFeLUg5r0/I5FPVKqD/eoOAY0mMpdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh9EyRzeq7xMoAyTsD1KXbRYtCEnm5X88N06XVL4eM5NSKNo9k
	7VM6cYwQwgS9RHXpIuiUPjOITMtXdE8E7q5xB/kRCfTTGdp+fYi6/GpEMvnIgeCDAw==
X-Gm-Gg: AZFdTZd4LCYVyUvLEoTfIJKwg+4X0hC4hOKH565egWEPJUEezQaZ2QnzclUZTdXr8PV
	jzC4PukUtm3uSKTUXjL5v4SGgqgkWQLZoEw14e61147fXlSKm3qgCjZhfsk5M6RSeXE+PTNaFB6
	rjzT/IvSIR3lb4fbDrzIrn54fm/ErkQ7Svw4XbDZf2kDDMqZ+ePm+BeVgVCcH7SyQdosojz0h5K
	1wUbaoYVo6ENmPY177vw5iQVvOrAHjh5aglOEJymn6Zpj16eGxOwB851G7Kun+5b4c5eBwssX81
	CmUVwOjrpNRY0f7HN6EHlIVGjE2e0Sy85rF3qMMkVp2qFdqkAhK3b1U/0CtOqPIdeF9kopGxMV3
	oc3IkVb4hvXFbqqH7gswB8Q0oj7lQQ9Of0y2T89A450un5O2GISqmyfOTvtyMomFvVaP56r4Gpy
	WuL3t4VbDsPQgAE0CRzGkVvbUJeZcGt+6XRmiCDF+4+sIj53EIaLvMsDnHFD4vmWMo/k4cWPpM4
	oDfh96AB1g6H995ZqH66eihmdvwR0iE1BfMLy0dyZWQZk1e6qUk6cXhMlqlzFgQGZL/lU44w72I
	uvBy3cbc4Zq5h5l5DsXS/nVCFynNizwh16I99Tv6G+yC/jN+P4Dt4svZX+OBOcz8UNrPn4fGmuW
	B+YGeV3cKHEYXpEgv3dGrSKWai40y3A5l1EDfKahSTpreopOz3zsDr6KZV5nGFIBEY7VwXvLPe4
	yDsB7k60gdvQbjOkFjEtiaJHUMIgc0MztVrxAq2R624urghqJSH5ZXblxFU/mJFKJc8TJiuRxW9
	X+q3WoFGGzjWsynQjvwDuw4iOAvxMm9gvoinIv23l/Tac3HD3wGpfWG5nchYkNnrGT+GhNL5irD
	JaoMV/IhWFPe2Ch1cUYZe3FMU6mQ1Ds=
X-Received: by 2002:a17:907:86aa:b0:c59:894f:49d7 with SMTP id a640c23a62f3a-c59ea92e7e5mr222433666b.40.1797971906989;
        Tue, 22 Dec 2026 12:38:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm267452366b.32.2026.12.22.12.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: kuba@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	joey@tinyisr.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Tue, 22 Dec 2026 21:38:23 +0100
Message-ID: <20261222203823.3013120-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219174515.5eba631e@kernel.org>
References: <20261218102258.3270851-1-julius@bairaktaris.de> <20261219174515.5eba631e@kernel.org>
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

On Sat, 19 Dec 2026 17:45:15 -0800, Jakub Kicinski wrote:
> Looks low value, no time now to review given the merge window
> Please repost in 3 weeks if necessary

It is not. I only reproduced both bugs with dsa_loop and injected errors,
and I know of nobody who hits them, so I withdraw the series.

If someone picks it up: Sashiko's point on 1/2 is right for vsc73xx and
sja1105. A tag_8021q_vlan_add() that fails after its first step leaves the
PVID it already stored for that port, and 1/2 does not undo that.

Julius
