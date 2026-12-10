Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920627;
	b=iVpUkYUdkCES+wqYzcSsVYTH0/TpCdDM+L7Rq7RXvEtFw05wLS0xEn6+pe53yhVScfXA
	 49y9RvieKjCX0keIngs0wkD5E89ZZq4i0c36DNxvbkU/KlBhL5FP+eeYu5RC0dw1DyqMD
	 BZ24S+EUjBudjuLcYHGm0WsvrSpWru5jBkcjPMftXld1zbZSs4fN6lEH+TgdqLYHsj8eZ
	 a2UeYmEcUBOT0ZpAZrv+7fbS0vGiMXjBFJKEN6cPV1XX09SWn3UkBqvXxz0ggfDUa2lFv
	 HEfIDOpj/XePWEH3W+g5+H/q1L7vnTs6GdG1tJIMTOueb1lx0w+34rW2SmnH36T3rzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
	b=3XShXJzUB9I3mMS2nhRDc5a0u/J97H4UarGat47O5gRhS8jPPejFqXDS062oFaX2xdmP
	 i/fO+MY9A7+rcaK/KBLgaOcO3k3bGNLSjNvJxpnAhS+bDlQ/+DyC0cHqIz647KA8b5dQl
	 LUwt8v7N5pvOz5IH0zU7F/293UOq0O9OgQwCgbZoiS2xYjcz2MKJDDr8iFMOkkejD4R7c
	 H2C5aNjT4lz+TAqNHvnWEFREJ+j/uUTMNNEIu/czbLPyxJc5hzm2o635UFTG9xFSYgJXQ
	 XWOvhpn8zYbl70tIRAOE06UmygMOXYnWa2JrRvljrVJZgCpn0UmQE0hOkBo//1Rdmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A35606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1457219b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796920626; x=1797525426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=OPm97uygB08C9VicNIKp6tBeTtGzgaNpxzLJHb+drpPDXLxVGtT7K4WB9A2u1nSuVY
         hiQQSuRFrb4EjWPqM2AnzbMo9fMZ5DkKCkWjtjN2hTaQsy/OfR7jTueuxHN5cSMNyeUN
         t3zbzCOTSprr5tMCrbNTRDrQfAXw7+5PUclO54g1OqXtht8PME3EDwPjL8/cCVlVbW2b
         1PAMtlPuTdXkICagEsD9waHtW78FC9axTnrMTE/8yklFqdVwTPv70y/LV0h2ahQ430K9
         SHOSYYyPdo6ytm7X+SSAB/MU3wosvVaZBCmjHJez1gxx6dM1FurUTKROtSdsQ2ARgPn1
         k71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920626; x=1797525426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=gBr24BIAIkyOcIYZOjL0XUHGrDRR+CVe3wdMmqhmeypWQCbeWcxHXgghXF5qmdtsPz
         JVQuu74ij/EhNHyMcAD02MZhwpi1e8/ywcd6hWfwio/lVyG4m+Bp4Om6UGNoEgc0ymli
         WzJ5pcy0iQi8YZlrcEZh5V3Or3fMXBsh2tpIZ9hEDW4ATEWoEbMDzsxI+RtF+elbf7Xf
         Q/eXj7VS8jbNfl6voUt0JkoHa/lJp+CcwkWPOnI9wVW6d43baDhXc1lE1ffJZyJKVAFm
         IvzHhPvpfxZthXqQL9Cm1jruF0lx34D0A8/WTWUFHS072Ov4hNXr06O3MP9ud5lzSksF
         hQIg==
X-Forwarded-Encrypted: i=1; AL+hErFgS3odwhNmcxytwMxhty0i9SccK4Iw0LL9rx8d9HdEmWIS46YSufw2VvCP/rjO36+pR4t4NtwSQO6fhLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJKKuEXWNglAOp+DY/6qrqZF3XgUwHNDQmpoTPrAD5AbrDUMFB
	C83pmnRk4Mn+PqhwdpGX7VKkkMmWZnj/YdEW+0UZjlqSUZdqCzchngWowrb5BZRWTGkQsomtk9C
	VIXPGmVlGz5QFPCrp/lPsuzXD/49ZB1nJudKr
X-Gm-Gg: AZFdTZdeeycp1WZreoIR0DQil/N4DMorcwTUvuuE6jb+6VHvCHLXhnomhZnMn2/87Nn
	BFDxS3hL8QN5KWKAZkmZcP8r18uFc9x+JsQYRHOB8qGjfdEAYKsBRZ0jV7PGfn6F9nWuAibACPK
	by+Rcu46rUtt12Vd6bkaQyxA3bdgAbv2npepu9K1hrQkdrmg7eeSJ6xD6fOg0vQMGfwlRBVxAg3
	VU37xB8oe8tyt05cfXo3MlCaWGgF0Jh98vbL+nCVz8N7fYVUZP9WfhcrH+mBHv81hYhbxhL3VDe
	yEPQDea8xdMnhTx6OEqDkkKFt9hAikwTMUoh6DBwFSd1Yv7Ct9d/ewXNWskj48Pb6NIQXYSWK7w
	10WFD11EM1AmjtT6RevkeSXeXROzJBQgfqFOBt8g=
X-Received: by 2002:a17:90b:3c8d:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b86f102427mr6716092a91.8.1796920626078;
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm911425a91.5.2026.12.10.08.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2D6FE3401AC;
	Thu, 10 Dec 2026 08:36:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	idosch@nvidia.com,
	willemb@google.com,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Date: Thu, 10 Dec 2026 16:36:35 +0000
Message-ID: <20261210163635.106131-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

v3 is posted with only the RDMA patch, for rdma-next. The IPv6 source
address fix and its selftest are dropped, since Ido will fix that in
net-next.

https://lore.kernel.org/all/20261210134729.4294-1-tmenninger@everpuredata.com/

Thanks,
Tim
