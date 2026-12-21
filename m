Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846331;
	b=ePFi93sK2iYmqI8tPD8HzBW8bmq+gV0Nw/jaB+sw0xpkiQm+6830H4+aUxsv6Yu4DZWH
	 iWHQ3IMkHSdk+15BbwAqFXewJlSEl76l7ansORFC3VNDF1GnnlDfiYW6IPNakNKryqVm2
	 TBKCdSoANRVCuMvYVnN5JimTJ8RZuKmW197R7UBSqSuviMs9akntGRNiSlkaGZu2lPVu/
	 MTTXSaABSJocji8Y1uqMAV2HpO1YOO+iLWIlLM0SWUSONHGskwyUMGSy6+ypJCTKkEM09
	 wTuZeh71BE6XhM65zjcq5JUozB2kp4gqb9sUkzA/fF6AHkUoatvedLG2Ef86aoUz8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
	b=DxhOYC556OXC057IRUGKF/1CjZRg/cH1JeKtTQUkkRmI3FlWc3XiNxj+YU+tWI7IItZ5
	 iBxzQghPuTHBBBTD285TRgPAnqEjLpALYF7QDgpN2JWQmdUpCviSNDW+1IINacBY+g0Aw
	 lGFWP+5UC4e3bRXMwMrboqAwspV2a48HVqT/Joz5BtbyXnEJ+lltUvxXxT5qFjE3w6WxU
	 rjKwqWhBTE3vVQUhjtikFL3cK/lQfuPkqDfrBOl6kgRkOWSo5dKzCQlXCEgWQGTBJxSmV
	 RYtPHmnWHo37bx9Cal0TdifX6IIMXQCVkxFyY9tgJKNh/Cs5zWZYn4AZqOTGJ9votWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHKewomV;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB14606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB14606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHKewomV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f743644693so3343405ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846330; x=1798451130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=KHKewomVo72GttpuMGHzk0x+I/GnO+z00wB1ABGjbbhqh0v0CEXs8oQcTzw+wT+apJ
         Bn7v23Eqd1XnS3MagEMfeTxd81wqKWdVDuM+1JTb27czeA8sv1bbu6UM1kkkdiqS4un6
         tWwGZjMvf/qcySPKYivRUBTcbzOXk0zkRko1LcVRxljfHA2EMU1YGMaktpTdk5flpXwM
         iCCz4PjeAVhAgjFQqoAuxMFQJMBaGtwAL5Zhmgbt0Pde5mYPj3xshozmjr7dx078QYar
         qit65l7UGqarhcnYfmvIrBFFGUBAcrwwDpoWA5elIsihsC1Cf25BWjb/yAQzO21AedH3
         JvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846330; x=1798451130;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOreGvhTyxz5/u+/2rEVSeqBcXd8YIKajUn7f8UH8VM=;
        b=GxIwlq8xqe/PVkwSVY4BYQfmH61FdsPzWGKVbq8eJRq9eErDNWQcBkelGCiGyBPzrf
         UmZvIoT+qoRQ7UnD8xlXuqYX9cPtbmWprQLyWHoNsgUSoTqbeZXNPVeWInkb4J0PRS4w
         msp75rK3Yp0f8x10Sk6xIa4YjmLa5nP0OOKdI7G8uiDTC5X4p1ISlc6S02EmKKh2W4Q2
         jOf2qAuqZ+iL8SiXTCjcOEATZ0D9OJ2Ch6ViFtnls5dtk/du8qrYIRnZhG/R0YRkuf7f
         5nhbUVONKefukLqgd+KqL5lmtiT7CidHEgRtKqHZUsg0CitNLiqYX+liQsMGViM0ja6h
         nEUw==
X-Forwarded-Encrypted: i=1; AL+hErE5FDPmWvZt5bvHnoh6/8cl2kCJLAmOxf//9E3AM2H4WuJF4blRVL2b0uW9zDllKwRybqjNTmMpRJfXPVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5zdnqlZdzZ1o/ZjbwwDhk1X0TwxVpc1lC5YBmMzOd8xEKi/+A
	uzaHWatqAH8nBzYrUOkivywOZN9Z/IXM2Vz9MC7+3JVDNDvTP55VpE0+
X-Gm-Gg: AZFdTZdUOzHRmrvEIL4SdffnOYwMPgzeyz6URXkDTuCeE+t97hBmCzdVvy3isft6b69
	tIE/EpmzcBoErzoUN5vxvaB0Y7D3iNHz3+O1IIDVRWdnCANJ1A4CVaJ16COukuwcuhqRokuxDp8
	6BFnyJrWJmjzqNVTi1YtM+WF64So9Q0vmtNJLeJA5oTpMASo4SCSHEbUNi51pmy0OEVahGSS09/
	omVZewPAuWobXH78em7JyqHpfMjupfrVRdoJK+1xzGV7xHjD2pZ6Pkfa1tXHxqgFvs+siar4B8s
	oZw016l9KjGOUUE3xfXrIrcNP/G6ZeVdwpyaetddXvwfd+Nr4sZ5RwHxIRfv9es3FnPK3/ZUn77
	urx6yjnrZKVgw7VvbVvLMy2gjCriURw/cbI3psyIZv9ov42bx7d2gZIKR7rqRte2oMdvvwezMaI
	hnlEunqTFM2+fXvttAlMNbAWsdZpwXK96f0bL7G7cwxZG3UKL4V8+Tp6MI5nOdcv9O2jujI5Gxv
	fvgj58n5ptishVURQjrIokr49zER8o8YcOLj2T9OcLOAKWbjAgTVMSesTQcW+bUZjKOulLHzxMN
	Pg1DOzjteBSAYIpofs4agvSgt2tgM31LvKLC0m/9nzODsAV/L1wOiS9dxTda++x+RvoZ+J4TNf5
	LhJXH+ag=
X-Received: by 2002:a17:902:f548:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f58cccd57emr58401465ad.43.1797846329858;
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm41914865ad.22.2026.12.21.01.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:45:29 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bgeffon@google.com,
	damon@lists.linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	heftig@archlinux.org,
	kasong@tencent.com,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@kernel.org,
	mhocko@suse.com,
	oleksandr@natalenko.name,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	rppt@kernel.org,
	ryncsn@gmail.com,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	sj@kernel.org,
	steven@liquorix.net,
	suleiman@google.com,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
Date: Mon, 21 Dec 2026 17:45:04 +0800
Message-ID: <20261221094511.51383-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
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

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
