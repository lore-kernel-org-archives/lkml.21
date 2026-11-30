Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047558;
	b=x0mQuS29ZjWHa+7iwoL5BCu52h7HR0Up7DgNzJBltLr4y2y918FlzzYT4cw/JPlQfQXQ
	 8O4p7eDh2MoW38rtKWQpz3mKbRUtb0nt3Iz+Lia9SHMIY6kF5VA0cW/J1ip4vmzccW4uF
	 BsPkCmHwhtQg7CMwR9DX9+8g1nLnAApwvYErMSsVsfM0KTPqrdUueLSY9r43N7ez++JgK
	 vOQaK07EkxdWOQiCR7TPFwb8SqeVQHe032Kxl31H8rbvjRVoosE9d03l/rIwqtJcpDIyo
	 H9fjtcDHFQbE1xW0ZDT1wUckuiZ8qK7ZgU9W5FWVgY5VsKQ1bQLrfG1ZnmuiBP0zVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
	b=QqTCUJYy0Y4HFFbi7T6yET9TBfCKYAuJ2sS3PBpLDqymwX7DrOdRwv/08ZFuwq+cAgAf
	 sOzzsGrMcAUH4K4Uucsn2XS9PAwNPsRvBHDDFDzBc1UCY5d7TpzVlziwweilFVN6Kl8ZJ
	 UmkRVXdbdCc+cmQrVHnEAa9buV3v6sd9N2C1o8PqPbUukDLLhXD05Hkrq/nLPp0LJgRNB
	 SjcnXp4FkNEG6ymlIrweH2WcfQMrggYmmdA0ElkUi9rRALmYn+0HwLtRMFMk5ahVxdFpm
	 iwC4V7e5Yp0aiM1tC/B5BGSqQ3oq8YHYKdSyhQTnG899SeL8xuL36XArZef1z2vK3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZwekB1m;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A42606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A42606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZwekB1m
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100849355e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047556; x=1796652356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=nZwekB1mu6+nPrSahTF73DwvqFP9JV+2rwUBWRGyj5RABl9y3kn1xO7kbWCNwfHv8u
         cSbYMcQRhFifdsjqofbQVdZCrj6N3u6RRo/mLw2ZGXRcBri5lvFDpv0yNHpUqQReKUJI
         MeMKx/QnnN8MacQxB3G3fIcgIKT2uoLyIHfjeEG7E8yuZc+W5YXxsjrsSqWqPa21pTnF
         OJLArGRKbmvvujH1WYS+PJPrAEJOuF+qP6BGn8UTQ5cd8aSZPyXiD+eBVUXxP2OK9qnv
         9bKzKsjCPzD1wThqDkfiO1N7miemCzH1U3v5o/m2BU8oMBgzQwDZf2rbI82fRufoBPli
         Dajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047556; x=1796652356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=lHC2JJ4gvZWPtasX/eeVyVtbtQ7kSgaN4PQnerhQ6WV6cBHBjGVyAaFjhOfEg7ovS0
         pIfq+zBJLDC/aG+4b7IZvw+N3KdcBwmOPk9q87fp5V8VUv0Y3E7MI0WeG0t0/0BgssnE
         Q5X9HU085skq6Vai/Npg0HmMh7tefjlhz4t/oScN+dFJOgHNgM6q7+S3RpwPuv+scNd0
         ieQNa8YBxGcpILTpqgjUrYQETHIRdmE2e06n5eNRyoWEyc1iNGIZ7JJazB86c8HDJ9TO
         sjDojy6UOGxiDQ5iSZ5TviJS2VYYbQd24b9CIUtz8vp1viXGrrrFzw/VBZzYqF5z621Y
         hymw==
X-Forwarded-Encrypted: i=1; AL+hErGNHFoqbZg/g/arOzgK09k9PNc5O5l7R4KNxRNDMLIHW7mB/x9FLJSmv9umwHZfRT5zF/ZOUx0j0SOpqM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WZWieUZVMXxjwwFZNv/pU/WiiXD5pxQKZM58JCWIUqJljNzBv
	ajzMNLhofCq80t5pdz61Dg1C22qWx34yBYoZwfep4M+cpgGfzIDfowXH
X-Gm-Gg: AZFdTZeN1mlGFmUI7kx4e2g9cG8sDspTjNnzmPduWCaYxzkqzNHys1TqT43BiZL/b08
	LokO9KSjTadKJOWLZwyPnVOxVueJ/u48+XU/ibJe9IIZUDbd6zyt6VWdG9k9YTNmFZ+TlUwX0Fq
	cPuSsWZHVzFI7I6aRG+pXp6IC7xbK35bU0Le/Yx5w2xO0bzJPm+rhLxW1VyR3+jQEETVqz8Ggvh
	O6bcsElwl2NHUFUe2bul6P7ZgHnEXrAoX9CRs0X6bGXn4zZEHxPjc/SJDMSEMHePcegxx/5KnSr
	R2MBLihqTDoRyMnhLTIRF7glfK54PAwmgiB7/gX7H2bet5E95ayIzf3xj5t2Gj6cP+DzqpCKRVw
	UxGA79Qygu8PBvr6sX3DMSDZSFhHuQlcmeWfBSAn0WzWAvvgUqEN896gUtK1DEg08MMWKs1BwRi
	iw9uYeI8gOH+g/LwvH7J0ZWNoI8IF79dwvrEadMQO6Pj6qUmPKHTxiAfXrU1zr7A14/6cfWgu8u
	9lCSsGG2SNyPnV9viIZskDfraEsi7LwuCUekyo27Ql+8EIXjbhULWqtRzPvqnf6svAhnDQiZMKN
	Zx0At1VXpGvcJUTRQfABo+9xA3vQ2Ri2eeTKwJKWkMAGtgZ99ALkkgHGlTo4synsXFO4srN7Whb
	gnch/YIgEfi0T9vOAUklZYTOJMi/QrxaHI3cu0mJ50gA=
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bb88800013mr711415615e9.6.1796047556103;
        Mon, 30 Nov 2026 06:05:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm500595475e9.7.2026.11.30.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:05:55 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: wozizhi@huaweicloud.com,
	yukuai@fygo.io,
	linux-kernel@vger.kernel.org
Cc: shuah@kernel.org,
	me@brighamcampbell.com,
	linux-kernel-mentees@lists.linux.dev,
	syzbot+422b372cabfbaa528725@syzkaller.appspotmail.com,
	song@kernel.org,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	neil@brown.name,
	Maciej.Trela@intel.com,
	linux-raid@vger.kernel.org,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com
Subject: Re: [PATCH] md/raid0: don't BUG() on a bio that lands off the end of the array
Date: Mon, 30 Nov 2026 14:05:53 +0000
Message-Id: <20261130140553.8067-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
References: <20260923161729.122240-1-raghunathpalla.0209@gmail.com> <7f55f471-867b-47a9-8f02-f65adaf6cd29@fygo.io> <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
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

On 14/10/2026 07:31, Zizhi Wo wrote:
> We've recently hit the same takeover issue on our side, so this is
> definitely a real problem that still needs fixing.
>
> I noticed the thread has been quiet for a while. If you haven't had the
> bandwidth to follow up, I'd be happy to pick this up and send a patch
> along the lines Yu Kuai suggested.
>
> Please let me know if that works for you, or if someone is already
> working on it so we don't duplicate effort.

Hi Zizhi,

Sorry for the slow reply. I haven't had time to do the level_store()
rework, so please go ahead and take it. Feel free to Cc me and I'll
test it against the syzbot reproducer if that helps.

Thanks,
Palla
