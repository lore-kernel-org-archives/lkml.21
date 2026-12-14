Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214197;
	b=jLE+r4Hfn44bRrlSofrE9Guv8dN8Tvv2vSY0ZsV01tmTUQhcunHmrlkftICb2WdcJLIT
	 r9M+2qs0/XxN0zSN/UJszHtV6LtQ4PMn7UrlsTiFmb9D3BGFu4j6cYJlZCzGzQmbEBjHO
	 7Wn6JTtWSFS/eWEWs9RU6PnlzqCdlu1Py44PSjbnIw/34OgfheJgzMIjXt4qGMB+PA2Bx
	 HrVkrr/sKAbbbJxDpd6aTuJM3uEQU7vtGocIFtUPoFltaPDEFGfBhl/cIUY7pkGxjN1uI
	 rzTiOK2IMtWTyaUW5ghYIKj18TPLvN/ULeRqD4ZlF9wq0sy4H5p8WxzwjMYtrH0djtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
	b=H25oV2GsTHvh4RNEOZBcLN9QUmwirOVsu4bn0E1p78klS9Xk5MxpCT0kpg0djt2gulsb
	 ix+yZVlAesvePPZH0Vy2CP9iwNhXEa5y+LWoZk1TPS8NOLOmiXbFqCxii0sJW6UbwPwPF
	 sfs+zAcCDAlasSlmyD8hy8ypgkRpZyGz3M1pY8dgcjN8Y4CxYEXtqPXMmWUqj2lUEUu5m
	 u4ROsN3rKeTCUUkeHium3GZhkyhUValLKnha1yVSL96PGU8wy9DReklLfg8VOZ/R4EXWk
	 pyXVUNv4YXTirZkPFEZggNBhYb8cAXhWXiGiFmcuQaFj865OHSn7HSHk0R/sdPPv+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCrp4V76;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68300606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68300606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCrp4V76
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-483d290f398so1240414fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214196; x=1797818996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
        b=QCrp4V76tZ1EO09jN+Nz3V4+Bn8nVaxJHEx0WmCz0eIbsVO8UxscJ/bOCeaz0MEVNa
         nkWRbfiaNp7w1ocitI7F63yMbMcGXw1pUhHYuft3UsDziNq9WBEUzHemI2MN3Btttqvj
         Ho4Hu3LHSsRZDk0XwRjC7p//kDHulEmfuTPJCI4Ygx4eGunxzRciHnp8ftfaJSHsAqnC
         bOPSfY0bOu+M8zbqfx5yvFvFsOw3Womufjy0fLlW6OYehgfAyS7/ohHUumBUvZk1i66x
         2sVEIEgp8/OvCxC0+gyM90/5PZvivPXmmh2Ddzgr87j2b9uIY6LMhK6i7W8M+TywQKb3
         dlvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214196; x=1797818996;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yGwfnLvYdh0eoGSBR3P63QNaJ2axWbqrdmiR5lnwQk=;
        b=GnHaIEIxnchbaF4nklTr71Eh3xSiuf5SPpNNIpHJuJKh0jhuvEhKEddJ4rCt6IMWRn
         0KvxwQgloy3BAyRrgKSyWpBARRW1wDnunjjnjBh3LhFkqc5iT9Rjqr4ta+Or+btn510j
         yoRh4RwTZ2NFogbln0I3OWIPybycm94dhBlEhJ6kflYCVQaxii+k8dEBEpNUqmg3T0ho
         0G/geVT+ACrXv6HC2YGRSEoHVVM/isTF479bPHNHRg9ErMHDu9Q7uNrL4AW9NAVYvE4S
         yI5qng6ZLiiQdxT3xsWthUPc6Omi02cLSxHL8rpWn43IB5OGf7R0AxLb2Wlt3sg7sGby
         MR5w==
X-Gm-Message-State: AB4q+uEj9S+0XM4lasFclnxn/dM+0LbZLPrtGtMFogA9Vv6yyUzFQPyF
	kieqHx3K9GVsn5H9l+BT4dOFd/NZGrIZFqAh4+7dhOW0IW0O1mho/csrNtUKRsFy
X-Gm-Gg: AZFdTZdAni9Iua5z6G/ZUXzsfc1r8KMwqAfWGw0hMNVxct/QglVccq9YO78oQbUJDvn
	L1jZ68doYLhUqmw0rq+qKEvTl4+7WV3YHCmQOSmOxe1rhrFt9YuqHWXvqW6i3DR4/O0dqV0kLtJ
	/uR8vxApJ8kmTa0lTLbTSdj0b8AA6hRA0YnljkUKfTxV2llqwEkJLl0OA/uvE5qAZqJfBJgbFdn
	IHypRwRMTMF0isHt1FDAFEZY21TtNoJqNMQmGVD1zrm465J+7nQhIuhX/2Gp5M3gWopTq60iXaV
	J07s96vGL17faHu+gz+LxSqvGgdEu6DVxwa7Bc3CR4q2Ih8iRXT4nObnCIOg50DaBVji0Z7LSx9
	qflD9uMU1Lg6vHD6Gmwc14kJSzTlK1ul4z7aPPxb31DdC6tGU5Rsm0w6/8jIK3766pWjxp+Pkc0
	ZhO3HEljUuHCuG0wVmEERM7ruvAjVMcR6C4uU5pbunZWHZk2qMCfTpYiHuauCC4ggNCnpW/bvXH
	1sU7X4Ul9Qlxp/gN4Rh7l3aJFcw5UrwGY0ryOLS/VUj9NWu5jWYiHO4uJDfAQfn6qhA+pbzqSzj
	B6BaB38CE/8IynyfTIgABgzy849NUnfS/rqfW7V2ADHagECfvfnI6mRulvtvjAlQktV427voJay
	P4ZYF3OFADKiavspH/CcYFih7yjshHw==
X-Received: by 2002:a05:6870:4ccb:b0:493:186e:b51 with SMTP id 586e51a60fabf-4fe2aa201b6mr5386885fac.20.1797214196344;
        Sun, 13 Dec 2026 18:09:56 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff561e3317sm4421369fac.2.2026.12.13.18.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:55 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mailbox: pcc: Release probe resources on failure
Date: Sun, 13 Dec 2026 21:09:52 -0500
Message-ID: <20261214020952.2367253-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028154841.3315321-1-sudeep.holla@kernel.org>
References: <20261028154841.3315321-1-sudeep.holla@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/1] mailbox: pcc: Release probe resources on failure
      commit: 8aff4512a72e

Best regards,
Jassi
