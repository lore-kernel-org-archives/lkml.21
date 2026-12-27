Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374753;
	b=ipBFFE4IvO4NaQOGT5QFVIDv1czGcqbLjwxYBMENig2wFdlGd6XWSJy6V7rzUXCopydz
	 ut78WZWns1JZ6hSEtsaF/4TaE0kV421QTbx3tn0XAq3yV6FRY/F4pm4D6Gj6rHfYOcUXa
	 EwLZRxOimo9ZTNOF8F6nHpoEsVRYdUlYtbp5R/JvWlpMq+EzE9YsESv62gp5qwlN4xvw3
	 zaYhID2xSYl0yhRHZEKfrgUGR4QsoZ9IT6hMLnsemPV2optDrYAvw5W54RqAopOOhiz2G
	 cItBDyloNy44aorOaJNOusIP1eEbCJHv+0B4i8Q6BXM+v0HQBFVlMVcRjY2+oXFrEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
	b=TCJQQ2imxSGlmE3d3TfHSzXEmZvA+Nhq1t0IqqDkL7kGhEGyufoGqTqcXZyDCeeKgY5F
	 /6NoFtbLsiAz+geCDRPZmhAYTFevneXxmaIR2CwkOK8DkroUry1anvDAeKgIc1QvM7dTt
	 4r/QvuICweOhiwQ4ZNeFQm4MB1iPOFEab4tDICqoUOIaowO8LMIZeeO5S3xSVhgoVqN++
	 1vNfsykPCFVh8hv1Id04e+5isvHj7YgC6Tbetpgj6a+dchG1agzWsiEtgUrBuRqD+Fqh5
	 QgFaGVWiW1a18swgXO175vIScsYZa4OnSpUn+J1NnrByX7MMbsZq8P8dJMWNCeqKWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbdx9Qed;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12040606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12040606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbdx9Qed
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so29869795e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374751; x=1798979551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=hbdx9Qed70TRQPGOd+yH3xsrvsHmRqqISa12jncVVxbKxumjTIlvMe3/CeGza8ON2e
         VRYoiRdHkdgnypokVHSiTOCbqaPW525nwsgIK4Mi4UdCvaHM1TjUnGltliYkri1LLMp/
         LjstB/xzo7bXJZEowDsy9nw1Ekf1vqBv0ul8G+WrQCSMbCgRKMKXBjzp+8w4VFbGbC2+
         v8zSd8PXAkntuMRz3b+VDW9+lHv1vSfhOmnNMP2NInQPzsUDxKfrXm9Czb91aS4sy1WT
         1eiNmtmN899p8WBxqIE+JNaVZNQtK8cNfVAeFX5Xe9UOVdTj4l8VDlnljQxoZSPRLiEw
         uCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374751; x=1798979551;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=fbquzAeSfTQ1w90dal8oSbX5T7MGeddw2ZYOtNuELV3aAuB7u3sPpucIf925D+v5jw
         4qQDeHtrwS/4gi+kDCdj9I0wqrJrFjrO9Kll0HpfnA0FD8qw9eVUGzXMkp05pg4RrYOr
         n793n2o/hH95IPzmd8u554tUZSnS3c0TYHiX3IQ3TGByXJJEal16oCLGLgCNrbbQC5B5
         VQ0ECnqwtqTPZAznoRQStKfcyb9Hj6yPl52TpCsqlC6sXjzqoyidRx0sgC5oqghTmPCw
         gkNqsZlAwwH8pnvLD+4FFX8mP0kMP+LBYFKyjb7EyhdOqiknqCVV//jpUnnjHXgmDqBw
         Q81Q==
X-Forwarded-Encrypted: i=1; AL+hErHQ5w2rY0Cnp2cTWT2Aoj5uxaIpGQdzaQrIwvpqk2D6HY7BLCBBFeZTLWSZ1NsxiT8HXJKAiS71Fq8yHVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYNZXeceSLY2GTRgW3PR2dUiECoBrBwiszSJaNY8SseFSn6awe
	0LUL4PA25gyxBkphxyse1teGyiFgUcR+2JXlu1p3zZuym0g9A+EOo9vi
X-Gm-Gg: AZFdTZfQWexxkqxmbwtnQqOj3Iwb97FnejqgHu3aZc8ua550LflLbaT+qTrQ/pRhtis
	iWup23g+AOjJh9o/vqmEtbrr0Ire9Ll4e72p8V9DvK0077wy+RYj6BPoB1yhu7KlES5AiNFV09H
	pVeEz9Q7dPZPrwiy1gzlZ4eVo9nxnghgY6Rm61DT2mGOQmgPX5Fcr4qMsZFvWl5R1NlE0AGbY0B
	EMbexiH4RRy3BcmgnFJlITXjk2iT24KfNAXFOcBNVipmSZUB3ABxU/8eC0jhDXKGidCxLgIui1/
	xrDGK6NqtVjqt7hYHK0kBHAdKIYU+j6A5KivuP6aW94LRT8MYFyRb+wfKnWV18Orn3TF0EX7E+M
	a2zEEcqaymrerIbr91/kCEbFKZARpyJPYfdft+ICmMIWtc189VFsBqvWtWongjCJXzcmSeBcrdT
	M8052dShoMhkcmBMeWfv6bSIe7jdHeMP16aDn49M9uylcwkHZRpmizTgVQKujE/WyyTv1WqRxw8
	XlDJT8DIk6GenOnv1mJ26i4WiW6NC0yfK63ugxq8s4AckX3N+bgic1Y8CNL2+eLf+lQyx0gvyGw
	fdmdIIA2SFA/VPvauovo3ZnOGSDWUv2E8dotgPSePX1vKMNMIsAGtbSRI/Wruk/CFVIDlbN5w65
	rs2f5WEYlCYp5S9IVfQ8MS02PkyDOmer6
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr273750055e9.1.1798374751207;
        Sun, 27 Dec 2026 04:32:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm448082705e9.10.2026.12.27.04.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:32:30 -0800 (PST)
Date: Sun, 27 Dec 2026 12:32:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: tan.hu@zte.com.cn
Cc: guoren@kernel.org, alex@ghiti.fr, aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com, dai.hualiang@zte.com.cn, he.yilin@zte.com.cn,
 iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn,
 joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn,
 liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com,
 pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn,
 tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org,
 wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn,
 yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn,
 zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn,
 zong.li@sifive.com
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit
 registers
Message-ID: <20261227123228.03335e23@pumpkin>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
	<20261226083806.1182153-1-tan.hu@zte.com.cn>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Sat, 26 Dec 2026 16:37:21 +0800
tan.hu@zte.com.cn wrote:

> Therefore, from a compatibility perspective, I think that on a 64-bit har=
t, the driver should=20
> access registers using 8-byte accesses by default to avoid relying on the=
 correctness of the=20
> hardware=E2=80=99s semantics for two 4-byte accesses.

I don't think there will be very much difference between the hardware split=
ting
a 64-bit access into two 32-bit ones and the software generating such acces=
ses
in the first place.

But I don't remember anything in this thread that says that the hardware
doesn't have to support 64-bit accesses.
That doesn't mean there aren't broken implementations...
So always using 64-bit accesses is probably best.
They are likely to be considerably faster than doing two 32-bit accesses
in software for all sorts of reasons.
You also don't have to worry about the cpu changing the order of the two
32-bit accesses (which the cpu may be allowed to do).

I'd imagine that a most of the write accesses are actually done under a dri=
ver
lock and when code logic stops the value of the physical register mattering.

I'd guess the main issue is reading counters where there might be a carry
into the high 32-bits between the two reads.
There are all sorts of schemes for getting a value for the counter that
happened between when you started reading it and when you finish.
If the hardware splits the 64-bit cycle you can assume that if the low
32-bits are larger than some value (which might be 0) the value is correct.

David


