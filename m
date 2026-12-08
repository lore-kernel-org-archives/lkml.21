Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696928;
	b=MavqIUI0l4WWR9hHRI/IdyHP+Ems8TB0f36ReW3s3LFTF3yPXN5BYy9hBrBgGlO7SSsZ
	 CHa2YGmbq39ItC9UBH3dOScEH7k1Gjm1E2f7X5M6aev66iqNm52fDVuHX0nlyC6oCRo9+
	 y5ZUCQbzEGZme34Wm59NEylGPLC9K92eQjlhwl1t2TQLDcnLe39D5iQLDQ5QkWBAb04l7
	 FHJ70YP89vnxvGpyz6ChvPvO65kUtpXuOK9sbYrduNmAXIR3sYgiezYXX1EjsWgeN78cm
	 Ss2pBE9J/RZfCjy7ceyiE5Al6Z2xJdSK96YGmuTe+ttGw8yvH3a7zgMYD81w1v8ARyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696928;
	h=DMARC-Filter:DKIM-Signature:To:Date:Reply-To:Subject:X-Original-From:
	 X-Lms-Return-Path:Cc:Received:References:User-Agent:Content-Type:From:
	 Message-Id:Mime-Version:Content-Transfer-Encoding:In-Reply-To;
	bh=fJRd4Gl8b/stoD5iZm3fE7NEaZiofmp082lDyLIUWhE=;
	b=v54Pk3gCEESOqdjcrbuC0OSwM4HC5UsRs1Ygqc4KL8DrnpiAA0Q7mxEEzfEnfY2FW+Ww
	 zxZK7SwbGDSyVbWL+T0l6qgzbVXkw3t8dLskjzjydGzzZV53txENDQnHqJp65+wcyjOsu
	 qpQqQ+ltXPd8NRs7e7o2+yaic4HpZattnxZvUdwc3JhojHqEKYATr+lorD0xlhFxiGCkS
	 hE07k149HfszSaMDulVpRrhv1f1Z/oHDG4i65HFhGScqDgFXG+ZkjRPUY+Xziw1GM4G4m
	 QvmXNYsiPkhF+QCYl2g3c//i4QM+6piLtJ5U4diZ6Mc/YAXK0GBDZvvhNI9BBYRRRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=Ixz8Oh4o;
	arc=none smtp.remote-ip=209.127.231.46
Received: from va-2-46.ptr.blmpb.com (va-2-46.ptr.blmpb.com [209.127.231.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C012D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C012D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=Ixz8Oh4o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796696920;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=fJRd4Gl8b/stoD5iZm3fE7NEaZiofmp082lDyLIUWhE=;
 b=Ixz8Oh4oR0EVDs0zAl0VIckuxLFB3NEYQZP1vxeEyoIZySDJNsscSrAntuySeqNw/6Syd6
 LWsgjb8CiH4YN558jzuMWjzz0aa4MVt0vdJen6pgFs/ot5KSB790mYMUiHkQ78Iv8Tql5a
 bM1SFEmCNybbrWckxukpNa8yLk6dT8FD1lZfbiOUypas1CR59fz25TJwF/vTFPmkxhXcgW
 3bTek2Wyd1dqyoqNNRJdEaHGPsngV5SEyQ3NZGkLXUBmxWUr/Sr+RsMSfikwh1BAiixI6W
 CIz+shjVZS51Yq640wsJmXytUkcj7/7wI5ziuBdrhmcqiACaevcpeh8afG5W7Q==
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Tue, 8 Dec 2026 10:28:35 +0800
Reply-To: yukuai@fygo.io
Subject: Re: [PATCH] md/raid10: don't fail a replacement on a successful resync write
X-Original-From: yu kuai <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b176b57+e784f9+vger.kernel.org+yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"NeilBrown" <neil@brown.name>, <linux-raid@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 02:28:39 +0000
References: <20261203011606.408794-1-mc@raidlab.org>
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
From: "yu kuai" <yukuai@fygo.io>
Message-Id: <6ecfd2de-9c15-40d7-b9c5-c1c96700b387@fygo.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261203011606.408794-1-mc@raidlab.org>

=E5=9C=A8 2026/12/3 9:16, Miroslav Cimerman =E5=86=99=E9=81=93:

> raid10_sync_request() sets bi_status of a resync write to a
> replacement to BLK_STS_IOERR and does not clear it before submitting.
> A successful write does not change bi_status, so end_sync_write() fails
> the replacement on the first chunk a resync writes to it.
>
> Remove the bi_status assignment. raid10_alloc_init_r10buf() already
> reset the bio, so bi_status starts at 0.
>
> Fixes: 8be185f2c9d5 ("raid10: Use bio_reset()")
> Cc:stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> The assignment was harmless until 8be185f2c9d5 removed the loop that
> set BIO_UPTODATE again before submission. 7bb23c493405 restored it for
> the reads only.
>
>   drivers/md/raid10.c | 1 -
>   1 file changed, 1 deletion(-)
Applied

--=20
Thanks,
Kuai
