Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122951;
	b=5kLiio5NeJ6YHUo7L/nnMTKvoQs3VsG/jsh/BHoCQ3ExjQafHn/FXAtS1r3xP3TxR9Bs
	 27WGtYcy3X/wPj7WmQWf69YTAovLZm66+8pxNy67tKWMnDHTsLlol3HsfTAykQCMUiflY
	 O+oqDpz3PYYzm6ZipQJSWo9K8JzYecWOLqeVJX9EgeRI7XpEjhNVgkX88gODofuK7FTpo
	 8uzQOYeFaCKPQJYOgqvCQTovIPgwLnHaVpwSu9O8yagHNVGCMGPNcPHxIPuuyhTS4je73
	 ZxqNk+rRJtlmcUsA6r+SrDXa6qPF2WmKwFjtrmEA8u0qwvjH2we9ILDrRDHKJ8YIfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122951;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=diF4O6KF3cSykPRy0TxGC22D/2WlUP7ZWBjAOghZDKU=;
	b=ChCJkyVQDKckAmaN69BH7utt4weJy+ADObDOGmjmVAqaxp7/DPEmbjMVHFZGPi0b1zby
	 m3FkjRNQ1AE8NXypxxgwTnLHgnRVNeERklDTKK8OtDZFWb85FJkNGD1WOB7YPWEBSQcOv
	 x540zz2VtYaxVKSrqY3trjyrJ+wzyhGbIr1J915EqMb1UJ+ZpDTwaub9WRYZJjN4JzxHj
	 /qLhNSPvJasHG+lNO/rY2Q+xb21XeN/jKgugdTLLUZvoMaQ8YUwljUl2bCXfshNRgkJod
	 3Jb1Pm5NgVc3R8TQz/DjL5gAv29gcuyJd+PNHjAvUIQBmItirFdaSwrGpCBsOrjJxCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b="cjOe/F8F";
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177FC606A688
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177FC606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=cjOe/F8F
X-KPN-MessageId: 00917017-f68f-11f1-8e60-005056992ed3
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 00917017-f68f-11f1-8e60-005056992ed3;
	Sun, 13 Dec 2026 01:49:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=diF4O6KF3cSykPRy0TxGC22D/2WlUP7ZWBjAOghZDKU=;
	b=cjOe/F8FDcETRSeQUwSMz2GlXFOiv31m602jrNKwsS275J+SStofnWHw2iwXdN1H2znhBtf+fNqun
	 g+n6RkKQJZLtvMm+ZchUOnU6SJLNkTF6HFXtS60INmV42jmPRP6TG/2mgjTnB6araQ7GKkbgltqLrv
	 OA3Rppfyd02XEkUeKg/bxNUN+8Qg98e1iKNv7WRSxIhf2sK1Bnu9ckI6wcNe8ebMAVBdDiZoAdm83j
	 CJhv8H0hIUPb3QZ/x7TAFjrm/Se41e7G7TrlDYppFC+BGfh/MiMlwWC7Wxw4pUHXNYU0yHFvMhlftU
	 VV+6mtJkzHOneuWKnlCcLdF0mC/8yjw==
X-KPN-MID: 33|rc3kCRXhu0kXLB1dtdcWtRjoR7UIkPu6G+h41aZGS/yyHpDiBV5JkEWXtf970X9
 A4hLsqpUJikc8XAM+C9FI5S9l4e4S7ypBE7Bvh7TbKWQ=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|JcOgG8a4v2yNmCiRysMgozuS6JtEK0fARdNVf+Mz/N3MI8T10Ta5RNAUIHyA6lI
 4YH8O9acmWaORpDHtxvkZwQ==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 006ed4c1-f68f-11f1-a96a-00505699b758;
	Sun, 13 Dec 2026 01:49:07 +0100 (CET)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/9] vfs: only set op.mode when O_CREAT in
 vfs_lookup_open()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-4-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-4-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 01:48:54 +0100
Message-Id: <179712293434.1594668.773716439135097585.b4-review@b4>
X-Mailer: b4 0.17-dev

> build_open_flags() only sets op.mode when O_CREAT (or __O_TMPFILE).

Nit: ... is set?

Also: maybe then also return -EINVAL when mode != 0 and set op.mode = 0
if mode == 0 (copy all the build_open_flags() behavior).

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
