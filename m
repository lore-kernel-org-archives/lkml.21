Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008397;
	b=ajCGxUTG9R3Sa1M0tJIXkpyi9s2LiF+yycCkyVwtBSf6STb8QocagP5yZXOkLgkADuc3
	 oXNTGocnJVk9dsXj2GzjpbDiYnzsI1e+hpmUYDhwzqfNFFBy5bq3bVMD0JjuAaN6Vwl5h
	 wGBKLBY0WfcuJQPX+oDtB2Tbw1W917t/YD063HKdcBA7dkEJONq1CYJPZdCv4tEKPlzG5
	 qv53XoBvRSbfxfLbHt9VKIqbH1tT4QtlYiZVOK+lyM6tcmqtsn4+GRrkXL6CAaL2TKNly
	 Hd5JQ3gdIDA/hgFXQSAcmdki9czLDH+eDqhldYXWxGd9n975Va5w8J14HQySjxFQNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
	b=w/cJl7dudj1HON7pX4RtHEwFsPD5U4q8qEVC/SdwqzPUwLnwKv0SRHtqzh3RUNSgmhhx
	 jfYB5NDYzL2p8ztBo73zFfWFp6EsQB4m4ExwD/KAaNgTE2RKPwhVeUdDFrhgY6ezMfuG0
	 Y05x9M6tEfN2ePvCWuPhfv6hFyAYtxU+x+CfoGab29yt7G559NyzqToR2vbQb0VZYKDW3
	 lY+y0tJSugjxsGPcnxNRDfbpSi1QUY4xPki3TUJvSvd7SephjTjlPQ5+p7U7kNDlq5SVt
	 ktLO0J0OaHLMxNPGLDlTp4sw+2Wh4BT0vg7oW9O/t5oehSXQ1sSw5LH2FGF2cqYVueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwxsTR2T;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AD4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwxsTR2T
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso596558eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008396; x=1798613196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
        b=cwxsTR2TQCkPOwhb/2O/hTyhaS4W5OZUJadrA885B+A9Cyv3yYtTQ5qBAbstBFDonu
         BccuWxI+gVCF+TvZT1V6jqH5xwStL6Obp9f21BRfLEYKVfcVZCd9gBV9/YmZE2gJPx+a
         N2rpmpVSyPaL4G2Z+LJ9z5NCTtrmb06CIkhqhcFrvzSfdLctN2E/hDmyBGgjeYWXFpii
         hfQxmkzgbDYviXJMk12rfYBoSM+tzm1Fp47KlHEboxuJNjdjS1Ng0drzagrgtmzT83Yd
         hOTZ+X5Fi1qx9dj3U0NQMdK2EVaBrrN4fSs+jXDz98h0PekRXl3t1yXbXh9u/4ogju9s
         lNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008396; x=1798613196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
        b=Qp1uiQJj7Ut1FMRQ7eImQs+BeOG+snvwTrmeuUKnrUPoeW25HNB3NQgzx4gmnqBHIe
         ODvlJxcqMRDWUHP+8f2MpCpz234AxjbVGG9wOUHjGVj+TDPc6tK3qnYMGutMlZfOT0N0
         ZIQoQNqymsQHhK0C6K8y+6S2XV7d+Wu4FGiZd4deuPUEFuK9N9tDM5Kyzb1lx9zuIpuT
         40nfFL3E7YaFS53TRlU+jy4AiWX4AKDhfrqyfJQJ6vVsbPiDRdnt6Eqat2YV80y0Ychx
         KhU9CDa7xFwMzcVOeiSA8k3l7K5ByL22DvDEn6NQs+QAPcWCibp/7UZE2CkfconJRCoJ
         ZaXQ==
X-Forwarded-Encrypted: i=1; AL+hErGTtZgKaWBcGGtZFPdNYT8Ck88iuBWgOhe8uz5kOmObuQ7AduF/qFrgJ740P0y4A1bNegYagX8yJhwQA08=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ANYo0uHmB2SeZQY8MiFz4Aua53NONejaIj2wl2y1KQWkX/di
	hVEru8yvv357plv0JIHOS6vEW5RSGYRJLxfsjSAtI7UPoPQIVU5Eyo0F
X-Gm-Gg: AZFdTZe4a78MvOgg+uR9WxIQd7xj01tU7JgkOMJHWtzLfYPXTYsBIntMH1PwaN1Lbaw
	zTZvjkyVzxinOifhDQneTaXnpFIaAoRH4dkUcH7XLdEak81jMCI1dFyfHtWWFBqcvM8T+SEm95Y
	rs1ZYrWIzZx57oOr40kV5iWDwpyR94haxfuqZ6dYQwdeLCUej7LAVoLgQq0JjPsRN0AXAdtXEG4
	brEsIquofzJ7zgTvGvkz9FKyKZEZdz9shy/CdKYULFbd5JyNshKc9XXl6GRbrT9Q+nswAAEiUDo
	TiWv5CSJVHTg1TEEGKCj1jQLn1KGgzpehnvz4+IfSjMCPBGwHrrorRnXef1Iw/ptvdKLum6ixz5
	FaELmRg4EXAz9qAQTS7ovNIPmvrwbTKlGLYFDI0dWfu5qBGdDUFoXGQwXdQkOWy133gzHF6IyNm
	zyxn7ouMupIDWgGKwkUhAsQsXTzrSs86JF2tz+Ypk4udageChd9MCtcMrQOMBx5wVqe6HrYsi6y
	ivgH2gG7X1uwvjD+A2af1LwxnB7NsW8kRkKBWTa+Ri2ewqMYoSGHzmbq5CnWT+Tj/1t0i9smiCA
	gAGC5ZbkOOeZARojjTalrrFW0n4M1QxNsYXeYAWjtpIZqdk7ld0zlN65wIeOgiwm7FTzmfVlGLK
	sJg==
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr5484261eec.4.1798008395746;
        Tue, 22 Dec 2026 22:46:35 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm42291758eec.6.2026.12.22.22.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:35 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression pool count
Date: Wed, 23 Dec 2026 06:46:20 +0000
Message-ID: <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com> <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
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

Hi Qu,

> I suggested nothing, don't randomly add unrelated tags

I disagree. None of these tags were added randomly.

In your review of v1, you explicitly suggested:

> Why not just if (READ_ONCE()) other than taking the lock?

https://lore.kernel.org/all/5bfd69d9-5922-481b-b992-1a89a30216ed@suse.com/

I incorporated your feedback and added the Suggested-by tag to
acknowledge your contribution. If you insist that the tag is
inappropriate, you may remove it. Documenting any Btrfs-specific
conventions on the use of Suggested-by would also help new contributors.

> nor I see any reply from the other person mentioned in suggested-by.

Hanxiang Xu proposed this approach in the "Suggested direction" section
of his original report:

https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/

I would therefore like to retain his Suggested-by tag.

> Now I also strongly doubt about whether those tags are really useful.

I find this remark unwarranted. Kaixuan and I have put genuine effort
into developing this patch, and the tags accurately reflect his
contribution. If you have specific concerns regarding our authorship,
please state them explicitly.

As a new contributor, I welcome constructive criticism, but I expect our
contributions to be assessed based on facts rather than assumptions. I
believe mutual respect is important, regardless of how long someone has
been contributing to the community, and I think you would acknowledge
that too.

Thanks for your review, and happy holidays!

Best,
Jiayi
