Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794827;
	b=YKC8veeJKLvykrAN9/N5vrGaITJKsH6HiUBox17ewC6EAqMJ8tld2rHWv6pSGbKR/JFn
	 4YPHCvLTCQIA88PNTJHODhONZQhKOFTtbkmqLQcVslkpxM20pafrEXZneEM8eQuPd1lF+
	 19StLw/dYPFGzXMJRVjud+9mYEpyHmTv90jRF6xvOts0CohKWpGskhWH0LaW4AxUiM47f
	 ZlwbT65MCMXNJ446+QyADZ0PcccQ+q8QvxLqL0GPrK+oT7oDW+Xy0inqDTvn8uWRVuL2S
	 bd9Hr1EkxkLAEAW+YW95rI8aV05fl+idsaYJaRAEuTilYkNMYai8BbZBAu/nD7wliKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794827;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wTqTdzz7bARqX98VcpRtWjhQkV6Qdw0mkgL24DE2gAA=;
	b=eyCiU3dIiSfHoBz78gsQDZuwl8WhJvBDoqzvRoCLADMHvhREswDU4QuwV1c7/PP+l4Na
	 ZZalVq4pFuYJMDlOp9Yy/KNksGVSmNJLOyooFvZMyjxmg1B7xfe0GrqY6k3SWumZkBdwa
	 W8RJdp7tQ8iPAaEzLGcDzjsXDwN1YDmI8APihwsXqpHKBAZ5LLwx3CZImrP+WXOvb6aLy
	 Y9mci2vlWEUq+CAfjJnTbnptrLk/U1MKs5Wr5BTWH15a3wVcAeXr11E9kKVQUEwAVt0EV
	 TpqX9moTKN/Lel00N63IakhI4ca6YdcGtn+ORXtDtMokQy6UWbMMMEM4e+Ra5PpfkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fsXcm0TK;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CDB0606A68D
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDB0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fsXcm0TK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=wTqTdzz7bARqX98VcpRtW
	jhQkV6Qdw0mkgL24DE2gAA=; b=fsXcm0TK/aTgH8X0N6gRbmQLP7iZmCrpcd2q1
	cmZecFD7gQw88XoZI52/8JPjWjbfnxt4nDzrB3Bkg4SDkXsBSTFz1JUxUyMvNo/H
	1cDml7RIvnOGG+DdoYEQVOpkXI6dtARDCDG6WSzfb7+FllDhPb+f/WZk3Qc/Y5jx
	P9fMSA=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBdJbjdrHwKWAA--.50646S2;
	Fri, 01 Jan 2027 17:13:45 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S6;
	Fri, 01 Jan 2027 17:13:44 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Rodolfo Giometti <giometti@enneenne.com>
Cc: linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] pps: generators: tio: release tio->lock before hrtimer_cancel()
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478468.8468.16870772764174956216@whu.edu.cn>
In-Reply-To: <73917cd7-e76b-409a-8ec1-231f197b026d@enneenne.com>
References: <179788097201.243262.6654558425509082176@whu.edu.cn>
 <73917cd7-e76b-409a-8ec1-231f197b026d@enneenne.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgDXzBdJbjdrHwKWAA--.50646S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoW7GFWrKrW7ArW5tw18AryDAwb_yoWDtFb_CF
	s5W3yDJ3sxWrs3G3Wakrs5ua13KF4Sgr18GFZ2grW3CrZ7AFW8XFs7CFW3ur1DG3y3Ca1D
	J3yqkw4UCw13WjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb7kYjsxI4VW3JwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24V
	AvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l
	5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8CwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v
	1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0x
	vE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv
	6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUjE_MDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYTCGs2djYSyQAAsZ

Hi Rodolfo,

No worries at all!  I took a look at Intel's patch 5/7: calling
hrtimer_cancel(&tio->timer) before acquiring spin_lock_irqsave(&tio->lock)
when disabling cleanly resolves the tio->lock vs hrtimer_cancel()
deadlock I reported.

One minor thing to double-check in the surrounding PPS core (in case
earlier patches in Intel's series haven't already addressed it):
PPS_GEN_SETENABLE in drivers/pps/generators/pps_gen.c serializes calls
to pps_gen->info->enable() under pps_gen->info_lock, whereas
enable_store() in drivers/pps/generators/sysfs.c did not hold
pps_gen->info_lock on v7.4-rc4.  If enable_store() is serialized by
info_lock in the series, cancelling before taking tio->lock has no
concurrent re-enable race; otherwise a concurrent enable=1 between
hrtimer_cancel() and spin_lock_irqsave() could re-arm the timer before
pps_tio_disable().

Either way, Intel's series covers this deadlock well, so I will drop my
standalone patch in favor of theirs.  Thanks for checking!

Best regards,
Keqin Zhang

